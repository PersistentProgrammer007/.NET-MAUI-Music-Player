using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using CommunityToolkit.Maui.Views;

#if ANDROID
using Microsoft.Maui.Controls.Compatibility.Platform.Android;

#endif

// Including services, model, etc;

using Music_Player.Model;
using Music_Player.Services;
using System.Diagnostics;

namespace Music_Player.ViewModel 
{
    public partial class MainViewModel : ObservableObject
    {
        public ObservableCollection<MusicTrack> Tracks { get; } = new();

        // current track position in string for UI
        [ObservableProperty]
        string currentPosition;

        // current track duration in string for UI
        [ObservableProperty]
        string currentDuration;

        // for slider 
        [ObservableProperty]
        double sliderPosition;

        // for slider duration 
        [ObservableProperty]
        double sliderDuration;

        private GetAudioFiles androidAudio;
        private GeminiBot bot;

        public MainViewModel()
        {

            CurrentPosition = TimeSpan.Zero.ToString(@"mm\:ss");
            CurrentDuration = "?";
            SliderPosition = 0;
            SliderDuration = 0;
            CurrentShortTitle = "None";

            currentTrackNumber = null;

            CurrentTrackImage = CurrentTrackImage = ImageSource.FromFile("no_album_art.png");

            androidAudio = new GetAudioFiles();
            bot = new GeminiBot();

            LoadAudioTracks();
   
        }

        private void LoadAudioTracks()
        {

#if ANDROID

            List<MusicTrack> filesTracks = androidAudio.GetTracksAndroid();

            int i = 1;
            foreach (MusicTrack track in filesTracks)
            {
                track.TrackNumber = i;
                track.MusicSource = androidAudio.GetMusicImageAndroid(track.contentURI);
                
                Tracks.Add(track);
                i++;
            }
#endif

        }

        [RelayCommand]
        public async void loadMusicInfo(string musicTitle)
        {

            // bot.MusicName = current selected music name
            // string response = await bot.Communicate()

            // info variable 

            if (string.IsNullOrEmpty(musicTitle))
            {
                Application.Current.MainPage.DisplayAlert("Something is wrong with the internet", "Can't load information", "ok");
                return;
            }
            //else
            //{
            //    Application.Current.MainPage.DisplayAlert("Information wait", $"info: {musicTitle}", "ok");

            //}

            bot.MusicName = musicTitle;

            Application.Current.MainPage.DisplayAlert("Information is being loaded", "Please wait a bit", "Ok");
            string response = await bot.Communicate();

            Application.Current.MainPage.DisplayAlert("Music Info: ", response, "OK");

        }

        [ObservableProperty]
        MediaSource currentContentURI;

        [ObservableProperty]
        MusicTrack currentTrack;

        [ObservableProperty]
        string currentShortTitle; // In short 4 words, current title: 

        [ObservableProperty]
        ImageSource currentTrackImage;

        public int? currentTrackNumber; // current index usable track number !

        [RelayCommand]
        public void loadMusic(MusicTrack selectedTrack)
        {
            var androidContentURI = new Uri(selectedTrack.contentURI);
            CurrentContentURI = MediaSource.FromUri(androidContentURI);

            // for UI labels besides slider:
            CurrentDuration = selectedTrack.Duration; 
            CurrentPosition = TimeSpan.Zero.ToString(@"mm\:ss");

            // for Slider binded properties:
            TimeSpan tDuration = TimeSpan.ParseExact(selectedTrack.Duration, @"mm\:ss", null);
            SliderDuration = tDuration.TotalSeconds; // for slider back-end.
            SliderPosition = 0;

            // Current Track info: 
            CurrentTrack = selectedTrack;
            CurrentShortTitle = "Playing: " + TrimString(selectedTrack.Title);

            currentTrackNumber = selectedTrack.TrackNumber - 1;

            if (selectedTrack.MusicSource == null)
                CurrentTrackImage = ImageSource.FromFile("no_album_art.png");
            else
                CurrentTrackImage = selectedTrack.MusicSource;
        }


        public void loadMusic(int TrackNumber)
        {
            if(TrackNumber >= 0 && TrackNumber < Tracks.Count)
            {
                loadMusic(Tracks[TrackNumber]);
            }
        }
        private void showMsg(string tapBtnText)
        {

            if (tapBtnText == "Previous" || tapBtnText == "Next")
                tapBtnText = $"go to {tapBtnText} track";  

            Application.Current.MainPage.DisplayAlert("No Track selected!", $"Can't {tapBtnText}, " +
                "Please, first select the track.", "Okay");
        }

        public event EventHandler OnPlayRequested;

        [RelayCommand]
        public void PlayCurrentTrack()
        {

            if (currentTrackNumber == null)
            {
                showMsg("Play");
                return;
            }

            OnPlayRequested?.Invoke(this, EventArgs.Empty);
        }

        public event EventHandler OnPauseRequested;

        [RelayCommand]
        public void PauseCurrentTrack()
        {

            if (currentTrackNumber == null)
            {
                showMsg("Pause");
                return;
            }

            OnPauseRequested?.Invoke(this, EventArgs.Empty);
        }

        public event EventHandler OnInvalidNext;

        [RelayCommand]
        public void NextTrack()
        {

            if(currentTrackNumber == null)
            {
                showMsg("Next");
                return;
            }

            if(currentTrackNumber >= Tracks.Count - 1)
            {
                OnInvalidNext?.Invoke(this, EventArgs.Empty);
                return;
            }

            // currentTrackNumber can't be null here: so...

            currentTrackNumber++; 
            loadMusic(Tracks[currentTrackNumber.Value]);

        }

        public event EventHandler OnInvalidPrevious;

        [RelayCommand]
        public void PreviousTrack()
        {

            if (currentTrackNumber == null)
            {
                showMsg("Previous");
                return;
            }

            if (currentTrackNumber - 1 < 0)
            {
                OnInvalidPrevious?.Invoke(this, EventArgs.Empty);
                return;
            }

            // currentTrackNumber can't be null here: so...

            currentTrackNumber--;
            loadMusic(Tracks[currentTrackNumber.Value]);

            //if (currentTrackNumber - 1 >= 0)
            //{
            //    currentTrackNumber--;
            //    loadMusic(Tracks[currentTrackNumber.Value]);
            //    return;
            //}





        }

        public static string TrimString(string input)
        {
            var words = input.Split(new[] { ' ', '\t', '\n' },
                                    StringSplitOptions.RemoveEmptyEntries);

            if (words.Length <= 4)
                return input;

            return string.Join(" ", words.Take(4)) + " …";
        }

        // Loop button code: 
    }
}
