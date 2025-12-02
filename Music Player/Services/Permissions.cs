using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Music_Player.Services
{
    public class ReadMediaAudio : Permissions.BasePlatformPermission
    {

#if ANDROID
        public override (string androidPermission, bool isRuntime)[] RequiredPermissions =>
            new List<(string, bool)>
            {
                (Android.Manifest.Permission.ReadMediaAudio, true)
            }.ToArray();

#endif
    
    }

}
