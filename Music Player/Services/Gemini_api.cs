using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using GenerativeAI;

namespace Music_Player.Services
{
    public class GeminiBot
    {

        private string musicName;
        public string MusicName 
        {
            private get { return musicName;  }

            set
            {

                if (string.IsNullOrEmpty(value))
                {
                    throw new Exception("the name of the music is either empty or null, please enter a valid music name");
                }
                else
                {
                    musicName = value;
                }

            }
            
        }
        
        // Doesn't deal with Resource Exhaustion: 
        public async Task<string> Communicate()
        {
            
            var apiKey = "AIzaSyDWtpNVqL5fIKBG6grVpIjtqQbacJVvN2U";

            var model = new GenerativeModel(apiKey, model: "gemini-2.5-flash");

            string query = "Can you tell me about artist name, year in which the music was released and" +
                "the music genres (only the main 3 or 2 genres) plus where is it famously featured" + 
                $"of this music: {MusicName} and if its a song with lyrics, then provide main chorus lines of it" + 
                "Keep your answer short and simple while using bullet points.";

            var response = await model.GenerateContentAsync(query);

            return response.ToString();
        }
    }
}
