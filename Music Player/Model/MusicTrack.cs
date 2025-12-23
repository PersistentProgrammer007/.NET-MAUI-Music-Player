using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Music_Player.Model
{
    public class MusicTrack
    {
        public int TrackNumber { get; set; }
        public string Title { get; set; }
        public string Artist { get; set; }
        public string Duration { get; set; }

        public ImageSource MusicSource { get; set; }

        // File Path for Android 10 and lower
        public string FilePath { get; set; }

        // contentURI for Android 10+:
        public string contentURI { get; set; }

        //public string BasicInfo { get; set; }  // No need, as it will take time for each music name

    }
}
