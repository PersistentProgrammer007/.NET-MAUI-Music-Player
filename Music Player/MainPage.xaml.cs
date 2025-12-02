using CommunityToolkit.Maui.Core.Primitives;
using CommunityToolkit.Maui.Views;
using Music_Player.Services;
using Music_Player.ViewModel;

using System.Timers;

namespace Music_Player
{
    public partial class MainPage : ContentPage
    {
 
        private int elapsedSeconds = 0;
        private IDispatcherTimer timer;
        private readonly MainViewModel _vm;

        public MainPage(MainViewModel viewModel)
        {
            InitializeComponent();

            BindingContext = viewModel;
            _vm = viewModel; 

            timer = Application.Current.Dispatcher.CreateTimer();
            timer.Interval = TimeSpan.FromSeconds(1);
            timer.Tick += OnTimerTick;

            Player.MediaOpened += OnMediaOpened;

            //timer = Application.Current.Dispatcher.CreateTimer();

            //Player.MediaOpened += (s, e) => // elapsedSeconds - multiple timers problem: !!
            //{

            //    timer.Interval = TimeSpan.FromSeconds(1);

            //    elapsedSeconds = 0;

            //    Console.WriteLine("hi");

            //    timer.Tick += (s2, e2) =>
            //    {
            //        if (Player.CurrentState == MediaElementState.Playing)
            //        {
            //            //TimeSpan t = Player.Position;

            //            elapsedSeconds++;

            //            string formatted = TimeSpan.FromSeconds(elapsedSeconds).ToString(@"mm\:ss");

            //            viewModel.CurrentPosition = formatted;
            //            viewModel.SliderPosition = elapsedSeconds;

            //            //Console.WriteLine("hi");
            //        }
            //    };
            //    timer.Start();
            //};

            viewModel.OnPlayRequested += (s, e) =>
            {
                Player.Play();
                //elapsedSeconds = 0;
            };

            viewModel.OnPauseRequested += (s, e) =>
            {
                Player.Pause(); 
            };

            viewModel.OnInvalidNext += (s, e) =>
            {
                Application.Current.MainPage.DisplayAlert("Invalid", "There is no next track as the selected track is last.", "Okay");
            };

            viewModel.OnInvalidPrevious += (s, e) =>
            {
                Application.Current.MainPage.DisplayAlert("Invalid", "There is no previous track as the selected track is first.", "Okay");
            };

            //int trackIndex = viewModel.currentTrackNumber

            Player.MediaEnded += (s, e) =>
            {
                if (doSingleLooping)
                {
                    Player.SeekTo(TimeSpan.Zero);
                    
                    viewModel.CurrentPosition = TimeSpan.Zero.ToString(@"mm\:ss");
                    viewModel.SliderPosition = 0;

                    elapsedSeconds = (int)_vm.SliderPosition;

                    Player.Play();
                }

                if(doAllLooping)
                {

                    int TrackIndex = viewModel.currentTrackNumber.Value;

                    if (TrackIndex >= viewModel.Tracks.Count - 1)
                    {
                        viewModel.loadMusic(0);
                        TrackIndex = 0;
                    }
                    else
                        viewModel.loadMusic(TrackIndex + 1);

                    TrackList.ScrollTo(index: TrackIndex, position: ScrollToPosition.Center, animate: true);

                    elapsedSeconds = 0;
                    Player.Play();
                    

                }
            };

        }

        private void OnMediaOpened(object sender, EventArgs e)
        {

            elapsedSeconds = 0;
            _vm.CurrentPosition = "00:00";
            _vm.SliderPosition = 0;

            timer.Start();

        }
       
        bool _isDragging = false;
        private void Slider_DragStarted(object s, EventArgs e)
        {
            _isDragging = true;
        }
        private void OnSliderDragCompleted(object sender, EventArgs e)
        {
            _isDragging = false;

            // Seek the player to the new position
            var newPos = TimeSpan.FromSeconds(_vm.SliderPosition);

            Player.SeekTo(newPos);

            elapsedSeconds = (int)_vm.SliderPosition;

        }

        private void OnTimerTick(object sender, EventArgs e)
        {
            if (!_isDragging && Player.CurrentState == MediaElementState.Playing)
            {
                elapsedSeconds++;

                string formatted = TimeSpan.FromSeconds(elapsedSeconds).ToString(@"mm\:ss");

                _vm.CurrentPosition = formatted;
                _vm.SliderPosition = elapsedSeconds;
            }
        }



        private async void OnTap(Object sender, TappedEventArgs e)
        {
            var btn = (ImageButton)sender;
            btn.BackgroundColor = Colors.LightGray;

            await Task.Delay(300);
            btn.BackgroundColor = Colors.Transparent;

        }

        bool noLooping = true;
        bool doSingleLooping = false;
        bool doAllLooping = false;

        // the status and source: is 2 bool false values and img source is loop_all_inactive!
        private void Looping(object sender, EventArgs e)
        {
            var imBtn = (ImageButton)sender;

            

            if (noLooping)
            {
                doAllLooping = true;
                noLooping = false;

                imBtn.Source = "loop2.png";

            }
            else if (doAllLooping)
            {
                doSingleLooping = true;
                doAllLooping = false;

                imBtn.Source = "loop3.png";

            }else
            {

                noLooping = true;
                doSingleLooping = false;

                imBtn.Source = "loop1.png";
            }

            //imBtn.BackgroundColor = doAllLooping ? Colors.Orange : Colors.Transparent;


        }

        // Permission code: 
        protected override async void OnAppearing()
        {
            await Task.Delay(1000);

            var status = PermissionStatus.Unknown;

            if (DeviceInfo.Platform != DevicePlatform.Android)
                return;

            if (DeviceInfo.Version.Major >= 13)
            {
                status = await Permissions.CheckStatusAsync<ReadMediaAudio>();

                //Permissions.

                if (status == PermissionStatus.Granted)
                    return;

                bool showRationale = Permissions.ShouldShowRationale<ReadMediaAudio>();

                if (showRationale)
                {
                    await Application.Current.MainPage.DisplayAlert(
                         "Needs Access to audio files",
                         "To play those files properly",
                         "Okay");

                }

                status = await Permissions.RequestAsync<ReadMediaAudio>();
            }
            else
            {
                status = await Permissions.CheckStatusAsync<Permissions.StorageRead>();

                //Permissions.

                if (status == PermissionStatus.Granted) return;


                if (Permissions.ShouldShowRationale<Permissions.StorageRead>())
                {
                    await Application.Current.MainPage.DisplayAlert(
                         "Needs Access to audio files",
                         "To play those files properly",
                         "Okay");
                }

                status = await Permissions.RequestAsync<Permissions.StorageRead>();
            }

            if (status != PermissionStatus.Granted)
            {
                await Application.Current.MainPage.DisplayAlert(
                         "Permission required",
                         "Please enable Music and audio access in settings to play music\n",
                         "Okay");

                AppInfo.ShowSettingsUI();
            }

        }


    }

}
