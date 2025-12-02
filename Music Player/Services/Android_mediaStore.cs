using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Music_Player.Model;

#if ANDROID
using Android.Content;
using Android.Graphics;
using Android.Provider;
using Android.Media;

using Android.Net;
using Android.OS;
using System.IO;
using Microsoft.Maui.Controls;

#endif

namespace Music_Player.Services
{
    // The purpose of this class is to query through mediastore the data, create a list of MusicTrack
    public class GetAudioFiles
    {

#if ANDROID
        public List<MusicTrack> GetTracksAndroid()
        {

            var uri = Android.Provider.MediaStore.Audio.Media.ExternalContentUri;

            string[] projection = {

                Android.Provider.MediaStore.Audio.Media.InterfaceConsts.Title,
                Android.Provider.MediaStore.Audio.Media.InterfaceConsts.Artist,
                Android.Provider.MediaStore.Audio.Media.InterfaceConsts.Duration,
                Android.Provider.MediaStore.Audio.Media.InterfaceConsts.Id,
                Android.Provider.MediaStore.Audio.Media.InterfaceConsts.Data

            };

            // Selection: only files whose path contains "music_downloaded"
            string selection = Android.Provider.MediaStore.Audio.Media.InterfaceConsts.Data + " LIKE ?";
            string[] selectionArgs = new string[] { "%music_downloads%" };

            using var cursor = Android.App.Application.Context.ContentResolver.Query(
                uri,
                projection,
                selection,
                selectionArgs,
                null
            );


            var tracks = new List<MusicTrack>();

            if (cursor != null && cursor.MoveToFirst())
            {
                do
                {
                    string title = cursor.GetString(cursor.GetColumnIndexOrThrow(
                    Android.Provider.MediaStore.Audio.Media.InterfaceConsts.Title));

                    string artist = cursor.GetString(cursor.GetColumnIndexOrThrow(
                    Android.Provider.MediaStore.Audio.Media.InterfaceConsts.Artist));

                    long durationMs = cursor.GetLong(cursor.GetColumnIndexOrThrow(
                    Android.Provider.MediaStore.Audio.Media.InterfaceConsts.Duration));

                    string path = cursor.GetString(cursor.GetColumnIndexOrThrow(
                    Android.Provider.MediaStore.Audio.Media.InterfaceConsts.Data));

                    long id = cursor.GetLong(cursor.GetColumnIndexOrThrow(
                        Android.Provider.MediaStore.Audio.Media.InterfaceConsts.Id)
                    );

                    var contentUri = ContentUris.WithAppendedId(
                    Android.Provider.MediaStore.Audio.Media.ExternalContentUri, id).ToString();

                    TimeSpan duration = TimeSpan.FromMilliseconds(durationMs);

                    tracks.Add(new MusicTrack
                    {
                        Title = title,
                        Artist = artist,
                        Duration = duration.ToString(@"mm\:ss"),

                        FilePath = path,
                        contentURI = contentUri.ToString()
                    });

                } while (cursor.MoveToNext());
            }

            return tracks;
        }
#endif


#if ANDROID
    // if the method is not using instance data, should it be marked as static?
    public ImageSource GetMusicImageAndroid(string uriString) {


        
        var context = Android.App.Application.Context;
        var uri = Android.Net.Uri.Parse(uriString); // get the contentURI

        try {


                using (var pfd = context.ContentResolver.OpenFileDescriptor(uri, "r"))
                {
                    if (pfd == null)
                        return null;

                    using (var retriever = new MediaMetadataRetriever())
                    {
                        retriever.SetDataSource(pfd.FileDescriptor);

                        var embedded = retriever.GetEmbeddedPicture();

                        if (embedded != null && embedded.Length > 0) { 
                            return ImageSource.FromStream(() => new MemoryStream(embedded));
                        }

                    }
                }

        
        } catch(Exception e) 
        {
                Application.Current.MainPage.DisplayAlert("Error Occured", $"Come later! error: {e.Message}", "Okay");
        }

        return null;


        }
#endif


    }
}
