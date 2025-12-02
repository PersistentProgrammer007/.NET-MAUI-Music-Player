; ModuleID = 'marshal_methods.arm64-v8a.ll'
source_filename = "marshal_methods.arm64-v8a.ll"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128"
target triple = "aarch64-unknown-linux-android21"

%struct.MarshalMethodName = type {
	i64, ; uint64_t id
	ptr ; char* name
}

%struct.MarshalMethodsManagedClass = type {
	i32, ; uint32_t token
	ptr ; MonoClass klass
}

@assembly_image_cache = dso_local local_unnamed_addr global [332 x ptr] zeroinitializer, align 8

; Each entry maps hash of an assembly name to an index into the `assembly_image_cache` array
@assembly_image_cache_hashes = dso_local local_unnamed_addr constant [664 x i64] [
	i64 24362543149721218, ; 0: Xamarin.AndroidX.DynamicAnimation => 0x568d9a9a43a682 => 235
	i64 98382396393917666, ; 1: Microsoft.Extensions.Primitives.dll => 0x15d8644ad360ce2 => 186
	i64 120698629574877762, ; 2: Mono.Android => 0x1accec39cafe242 => 171
	i64 131669012237370309, ; 3: Microsoft.Maui.Essentials.dll => 0x1d3c844de55c3c5 => 191
	i64 196720943101637631, ; 4: System.Linq.Expressions.dll => 0x2bae4a7cd73f3ff => 58
	i64 210515253464952879, ; 5: Xamarin.AndroidX.Collection.dll => 0x2ebe681f694702f => 222
	i64 229794953483747371, ; 6: System.ValueTuple.dll => 0x330654aed93802b => 151
	i64 232391251801502327, ; 7: Xamarin.AndroidX.SavedState.dll => 0x3399e9cbc897277 => 264
	i64 250930237006106389, ; 8: Microsoft.VisualStudio.DesignTools.XamlTapContract.dll => 0x37b7bb898274f15 => 330
	i64 295915112840604065, ; 9: Xamarin.AndroidX.SlidingPaneLayout => 0x41b4d3a3088a9a1 => 267
	i64 316157742385208084, ; 10: Xamarin.AndroidX.Core.Core.Ktx.dll => 0x46337caa7dc1b14 => 229
	i64 350667413455104241, ; 11: System.ServiceProcess.dll => 0x4ddd227954be8f1 => 132
	i64 396868157601372792, ; 12: Microsoft.VisualStudio.DesignTools.TapContract => 0x581f57c947e5a78 => 329
	i64 422779754995088667, ; 13: System.IO.UnmanagedMemoryStream => 0x5de03f27ab57d1b => 56
	i64 435118502366263740, ; 14: Xamarin.AndroidX.Security.SecurityCrypto.dll => 0x609d9f8f8bdb9bc => 266
	i64 545109961164950392, ; 15: fi/Microsoft.Maui.Controls.resources.dll => 0x7909e9f1ec38b78 => 300
	i64 560278790331054453, ; 16: System.Reflection.Primitives => 0x7c6829760de3975 => 95
	i64 634308326490598313, ; 17: Xamarin.AndroidX.Lifecycle.Runtime.dll => 0x8cd840fee8b6ba9 => 248
	i64 649145001856603771, ; 18: System.Security.SecureString => 0x90239f09b62167b => 129
	i64 750875890346172408, ; 19: System.Threading.Thread => 0xa6ba5a4da7d1ff8 => 145
	i64 798450721097591769, ; 20: Xamarin.AndroidX.Collection.Ktx.dll => 0xb14aab351ad2bd9 => 223
	i64 799765834175365804, ; 21: System.ComponentModel.dll => 0xb1956c9f18442ac => 18
	i64 849051935479314978, ; 22: hi/Microsoft.Maui.Controls.resources.dll => 0xbc8703ca21a3a22 => 303
	i64 872800313462103108, ; 23: Xamarin.AndroidX.DrawerLayout => 0xc1ccf42c3c21c44 => 234
	i64 895210737996778430, ; 24: Xamarin.AndroidX.Lifecycle.Runtime.Ktx.dll => 0xc6c6d6c5569cbbe => 249
	i64 940822596282819491, ; 25: System.Transactions => 0xd0e792aa81923a3 => 150
	i64 943650302560566006, ; 26: ExoPlayer.Dash.dll => 0xd1884f3544ffaf6 => 197
	i64 960778385402502048, ; 27: System.Runtime.Handles.dll => 0xd555ed9e1ca1ba0 => 104
	i64 1010599046655515943, ; 28: System.Reflection.Primitives.dll => 0xe065e7a82401d27 => 95
	i64 1120440138749646132, ; 29: Xamarin.Google.Android.Material.dll => 0xf8c9a5eae431534 => 279
	i64 1121665720830085036, ; 30: nb/Microsoft.Maui.Controls.resources.dll => 0xf90f507becf47ac => 311
	i64 1268860745194512059, ; 31: System.Drawing.dll => 0x119be62002c19ebb => 36
	i64 1301626418029409250, ; 32: System.Diagnostics.FileVersionInfo => 0x12104e54b4e833e2 => 28
	i64 1315114680217950157, ; 33: Xamarin.AndroidX.Arch.Core.Common.dll => 0x124039d5794ad7cd => 218
	i64 1369545283391376210, ; 34: Xamarin.AndroidX.Navigation.Fragment.dll => 0x13019a2dd85acb52 => 257
	i64 1404195534211153682, ; 35: System.IO.FileSystem.Watcher.dll => 0x137cb4660bd87f12 => 50
	i64 1425944114962822056, ; 36: System.Runtime.Serialization.dll => 0x13c9f89e19eaf3a8 => 115
	i64 1476839205573959279, ; 37: System.Net.Primitives.dll => 0x147ec96ece9b1e6f => 70
	i64 1486715745332614827, ; 38: Microsoft.Maui.Controls.dll => 0x14a1e017ea87d6ab => 188
	i64 1492954217099365037, ; 39: System.Net.HttpListener => 0x14b809f350210aad => 65
	i64 1513467482682125403, ; 40: Mono.Android.Runtime => 0x1500eaa8245f6c5b => 170
	i64 1537168428375924959, ; 41: System.Threading.Thread.dll => 0x15551e8a954ae0df => 145
	i64 1556147632182429976, ; 42: ko/Microsoft.Maui.Controls.resources.dll => 0x15988c06d24c8918 => 309
	i64 1576750169145655260, ; 43: Xamarin.AndroidX.Window.Extensions.Core.Core => 0x15e1bdecc376bfdc => 278
	i64 1624659445732251991, ; 44: Xamarin.AndroidX.AppCompat.AppCompatResources.dll => 0x168bf32877da9957 => 217
	i64 1628611045998245443, ; 45: Xamarin.AndroidX.Lifecycle.ViewModelSavedState.dll => 0x1699fd1e1a00b643 => 252
	i64 1636321030536304333, ; 46: Xamarin.AndroidX.Legacy.Support.Core.Utils.dll => 0x16b5614ec39e16cd => 242
	i64 1651782184287836205, ; 47: System.Globalization.Calendars => 0x16ec4f2524cb982d => 40
	i64 1659332977923810219, ; 48: System.Reflection.DispatchProxy => 0x1707228d493d63ab => 89
	i64 1682513316613008342, ; 49: System.Net.dll => 0x17597cf276952bd6 => 81
	i64 1735388228521408345, ; 50: System.Net.Mail.dll => 0x181556663c69b759 => 66
	i64 1743969030606105336, ; 51: System.Memory.dll => 0x1833d297e88f2af8 => 62
	i64 1767386781656293639, ; 52: System.Private.Uri.dll => 0x188704e9f5582107 => 86
	i64 1795316252682057001, ; 53: Xamarin.AndroidX.AppCompat.dll => 0x18ea3e9eac997529 => 216
	i64 1825687700144851180, ; 54: System.Runtime.InteropServices.RuntimeInformation.dll => 0x1956254a55ef08ec => 106
	i64 1835311033149317475, ; 55: es\Microsoft.Maui.Controls.resources => 0x197855a927386163 => 299
	i64 1836611346387731153, ; 56: Xamarin.AndroidX.SavedState => 0x197cf449ebe482d1 => 264
	i64 1854145951182283680, ; 57: System.Runtime.CompilerServices.VisualC => 0x19bb3feb3df2e3a0 => 102
	i64 1875417405349196092, ; 58: System.Drawing.Primitives => 0x1a06d2319b6c713c => 35
	i64 1875917498431009007, ; 59: Xamarin.AndroidX.Annotation.dll => 0x1a08990699eb70ef => 213
	i64 1881198190668717030, ; 60: tr\Microsoft.Maui.Controls.resources => 0x1a1b5bc992ea9be6 => 321
	i64 1897575647115118287, ; 61: Xamarin.AndroidX.Security.SecurityCrypto => 0x1a558aff4cba86cf => 266
	i64 1920760634179481754, ; 62: Microsoft.Maui.Controls.Xaml => 0x1aa7e99ec2d2709a => 189
	i64 1930726298510463061, ; 63: CommunityToolkit.Mvvm.dll => 0x1acb5156cd389055 => 176
	i64 1959996714666907089, ; 64: tr/Microsoft.Maui.Controls.resources.dll => 0x1b334ea0a2a755d1 => 321
	i64 1972385128188460614, ; 65: System.Security.Cryptography.Algorithms => 0x1b5f51d2edefbe46 => 119
	i64 1981742497975770890, ; 66: Xamarin.AndroidX.Lifecycle.ViewModel.dll => 0x1b80904d5c241f0a => 250
	i64 1983698669889758782, ; 67: cs/Microsoft.Maui.Controls.resources.dll => 0x1b87836e2031a63e => 295
	i64 1996473713535492147, ; 68: CommunityToolkit.Maui.MediaElement.dll => 0x1bb4e643c2b02033 => 175
	i64 2019660174692588140, ; 69: pl/Microsoft.Maui.Controls.resources.dll => 0x1c07463a6f8e1a6c => 313
	i64 2040001226662520565, ; 70: System.Threading.Tasks.Extensions.dll => 0x1c4f8a4ea894a6f5 => 142
	i64 2062890601515140263, ; 71: System.Threading.Tasks.Dataflow => 0x1ca0dc1289cd44a7 => 141
	i64 2064708342624596306, ; 72: Xamarin.Kotlin.StdLib.Jdk7.dll => 0x1ca7514c5eecb152 => 289
	i64 2080945842184875448, ; 73: System.IO.MemoryMappedFiles => 0x1ce10137d8416db8 => 53
	i64 2102659300918482391, ; 74: System.Drawing.Primitives.dll => 0x1d2e257e6aead5d7 => 35
	i64 2106033277907880740, ; 75: System.Threading.Tasks.Dataflow.dll => 0x1d3a221ba6d9cb24 => 141
	i64 2165310824878145998, ; 76: Xamarin.Android.Glide.GifDecoder => 0x1e0cbab9112b81ce => 210
	i64 2165725771938924357, ; 77: Xamarin.AndroidX.Browser => 0x1e0e341d75540745 => 220
	i64 2200176636225660136, ; 78: Microsoft.Extensions.Logging.Debug.dll => 0x1e8898fe5d5824e8 => 184
	i64 2262844636196693701, ; 79: Xamarin.AndroidX.DrawerLayout.dll => 0x1f673d352266e6c5 => 234
	i64 2287834202362508563, ; 80: System.Collections.Concurrent => 0x1fc00515e8ce7513 => 8
	i64 2287887973817120656, ; 81: System.ComponentModel.DataAnnotations.dll => 0x1fc035fd8d41f790 => 14
	i64 2302323944321350744, ; 82: ru/Microsoft.Maui.Controls.resources.dll => 0x1ff37f6ddb267c58 => 317
	i64 2304837677853103545, ; 83: Xamarin.AndroidX.ResourceInspection.Annotation.dll => 0x1ffc6da80d5ed5b9 => 263
	i64 2315304989185124968, ; 84: System.IO.FileSystem.dll => 0x20219d9ee311aa68 => 51
	i64 2329709569556905518, ; 85: Xamarin.AndroidX.Lifecycle.LiveData.Core.dll => 0x2054ca829b447e2e => 245
	i64 2335503487726329082, ; 86: System.Text.Encodings.Web => 0x2069600c4d9d1cfa => 136
	i64 2337758774805907496, ; 87: System.Runtime.CompilerServices.Unsafe => 0x207163383edbc828 => 101
	i64 2379805940701141695, ; 88: ExoPlayer.Rtsp => 0x2106c4e4f1db1abf => 203
	i64 2470498323731680442, ; 89: Xamarin.AndroidX.CoordinatorLayout => 0x2248f922dc398cba => 227
	i64 2479423007379663237, ; 90: Xamarin.AndroidX.VectorDrawable.Animated.dll => 0x2268ae16b2cba985 => 273
	i64 2497223385847772520, ; 91: System.Runtime => 0x22a7eb7046413568 => 116
	i64 2547086958574651984, ; 92: Xamarin.AndroidX.Activity.dll => 0x2359121801df4a50 => 211
	i64 2592350477072141967, ; 93: System.Xml.dll => 0x23f9e10627330e8f => 163
	i64 2602673633151553063, ; 94: th\Microsoft.Maui.Controls.resources => 0x241e8de13a460e27 => 320
	i64 2624866290265602282, ; 95: mscorlib.dll => 0x246d65fbde2db8ea => 166
	i64 2632269733008246987, ; 96: System.Net.NameResolution => 0x2487b36034f808cb => 67
	i64 2656907746661064104, ; 97: Microsoft.Extensions.DependencyInjection => 0x24df3b84c8b75da8 => 180
	i64 2662981627730767622, ; 98: cs\Microsoft.Maui.Controls.resources => 0x24f4cfae6c48af06 => 295
	i64 2706075432581334785, ; 99: System.Net.WebSockets => 0x258de944be6c0701 => 80
	i64 2783046991838674048, ; 100: System.Runtime.CompilerServices.Unsafe.dll => 0x269f5e7e6dc37c80 => 101
	i64 2787234703088983483, ; 101: Xamarin.AndroidX.Startup.StartupRuntime => 0x26ae3f31ef429dbb => 268
	i64 2805351326970001192, ; 102: Microsoft.VisualStudio.DesignTools.XamlTapContract => 0x26ee9c2b2237b728 => 330
	i64 2815524396660695947, ; 103: System.Security.AccessControl => 0x2712c0857f68238b => 117
	i64 2895129759130297543, ; 104: fi\Microsoft.Maui.Controls.resources => 0x282d912d479fa4c7 => 300
	i64 2923871038697555247, ; 105: Jsr305Binding => 0x2893ad37e69ec52f => 280
	i64 3017136373564924869, ; 106: System.Net.WebProxy => 0x29df058bd93f63c5 => 78
	i64 3017704767998173186, ; 107: Xamarin.Google.Android.Material => 0x29e10a7f7d88a002 => 279
	i64 3062772059105072826, ; 108: Microsoft.VisualStudio.DesignTools.MobileTapContracts => 0x2a8126f5e2f316ba => 328
	i64 3106852385031680087, ; 109: System.Runtime.Serialization.Xml => 0x2b1dc1c88b637057 => 114
	i64 3110390492489056344, ; 110: System.Security.Cryptography.Csp.dll => 0x2b2a53ac61900058 => 121
	i64 3135773902340015556, ; 111: System.IO.FileSystem.DriveInfo.dll => 0x2b8481c008eac5c4 => 48
	i64 3188824379904900412, ; 112: ExoPlayer.Common.dll => 0x2c40fae0df563d3c => 194
	i64 3281594302220646930, ; 113: System.Security.Principal => 0x2d8a90a198ceba12 => 128
	i64 3289520064315143713, ; 114: Xamarin.AndroidX.Lifecycle.Common => 0x2da6b911e3063621 => 243
	i64 3303437397778967116, ; 115: Xamarin.AndroidX.Annotation.Experimental => 0x2dd82acf985b2a4c => 214
	i64 3311221304742556517, ; 116: System.Numerics.Vectors.dll => 0x2df3d23ba9e2b365 => 82
	i64 3325875462027654285, ; 117: System.Runtime.Numerics => 0x2e27e21c8958b48d => 110
	i64 3328853167529574890, ; 118: System.Net.Sockets.dll => 0x2e327651a008c1ea => 75
	i64 3344514922410554693, ; 119: Xamarin.KotlinX.Coroutines.Core.Jvm => 0x2e6a1a9a18463545 => 292
	i64 3429672777697402584, ; 120: Microsoft.Maui.Essentials => 0x2f98a5385a7b1ed8 => 191
	i64 3437845325506641314, ; 121: System.IO.MemoryMappedFiles.dll => 0x2fb5ae1beb8f7da2 => 53
	i64 3493805808809882663, ; 122: Xamarin.AndroidX.Tracing.Tracing.dll => 0x307c7ddf444f3427 => 270
	i64 3494946837667399002, ; 123: Microsoft.Extensions.Configuration => 0x30808ba1c00a455a => 178
	i64 3508450208084372758, ; 124: System.Net.Ping => 0x30b084e02d03ad16 => 69
	i64 3522470458906976663, ; 125: Xamarin.AndroidX.SwipeRefreshLayout => 0x30e2543832f52197 => 269
	i64 3531994851595924923, ; 126: System.Numerics => 0x31042a9aade235bb => 83
	i64 3551103847008531295, ; 127: System.Private.CoreLib.dll => 0x31480e226177735f => 172
	i64 3567343442040498961, ; 128: pt\Microsoft.Maui.Controls.resources => 0x3181bff5bea4ab11 => 315
	i64 3571415421602489686, ; 129: System.Runtime.dll => 0x319037675df7e556 => 116
	i64 3638003163729360188, ; 130: Microsoft.Extensions.Configuration.Abstractions => 0x327cc89a39d5f53c => 179
	i64 3647754201059316852, ; 131: System.Xml.ReaderWriter => 0x329f6d1e86145474 => 156
	i64 3655542548057982301, ; 132: Microsoft.Extensions.Configuration.dll => 0x32bb18945e52855d => 178
	i64 3659371656528649588, ; 133: Xamarin.Android.Glide.Annotations => 0x32c8b3222885dd74 => 208
	i64 3716579019761409177, ; 134: netstandard.dll => 0x3393f0ed5c8c5c99 => 167
	i64 3727469159507183293, ; 135: Xamarin.AndroidX.RecyclerView => 0x33baa1739ba646bd => 262
	i64 3772598417116884899, ; 136: Xamarin.AndroidX.DynamicAnimation.dll => 0x345af645b473efa3 => 235
	i64 3869221888984012293, ; 137: Microsoft.Extensions.Logging.dll => 0x35b23cceda0ed605 => 182
	i64 3869649043256705283, ; 138: System.Diagnostics.Tools => 0x35b3c14d74bf0103 => 32
	i64 3890352374528606784, ; 139: Microsoft.Maui.Controls.Xaml.dll => 0x35fd4edf66e00240 => 189
	i64 3919223565570527920, ; 140: System.Security.Cryptography.Encoding => 0x3663e111652bd2b0 => 122
	i64 3933965368022646939, ; 141: System.Net.Requests => 0x369840a8bfadc09b => 72
	i64 3966267475168208030, ; 142: System.Memory => 0x370b03412596249e => 62
	i64 4006972109285359177, ; 143: System.Xml.XmlDocument => 0x379b9fe74ed9fe49 => 161
	i64 4009997192427317104, ; 144: System.Runtime.Serialization.Primitives => 0x37a65f335cf1a770 => 113
	i64 4073500526318903918, ; 145: System.Private.Xml.dll => 0x3887fb25779ae26e => 88
	i64 4073631083018132676, ; 146: Microsoft.Maui.Controls.Compatibility.dll => 0x388871e311491cc4 => 187
	i64 4120493066591692148, ; 147: zh-Hant\Microsoft.Maui.Controls.resources => 0x392eee9cdda86574 => 326
	i64 4148881117810174540, ; 148: System.Runtime.InteropServices.JavaScript.dll => 0x3993c9651a66aa4c => 105
	i64 4154383907710350974, ; 149: System.ComponentModel => 0x39a7562737acb67e => 18
	i64 4167269041631776580, ; 150: System.Threading.ThreadPool => 0x39d51d1d3df1cf44 => 146
	i64 4168469861834746866, ; 151: System.Security.Claims.dll => 0x39d96140fb94ebf2 => 118
	i64 4187479170553454871, ; 152: System.Linq.Expressions => 0x3a1cea1e912fa117 => 58
	i64 4201423742386704971, ; 153: Xamarin.AndroidX.Core.Core.Ktx => 0x3a4e74a233da124b => 229
	i64 4205801962323029395, ; 154: System.ComponentModel.TypeConverter => 0x3a5e0299f7e7ad93 => 17
	i64 4235503420553921860, ; 155: System.IO.IsolatedStorage.dll => 0x3ac787eb9b118544 => 52
	i64 4282138915307457788, ; 156: System.Reflection.Emit => 0x3b6d36a7ddc70cfc => 92
	i64 4321177614414309855, ; 157: Microsoft.VisualStudio.DesignTools.MobileTapContracts.dll => 0x3bf7e8254e88e9df => 328
	i64 4356591372459378815, ; 158: vi/Microsoft.Maui.Controls.resources.dll => 0x3c75b8c562f9087f => 323
	i64 4373617458794931033, ; 159: System.IO.Pipes.dll => 0x3cb235e806eb2359 => 55
	i64 4388777479429739993, ; 160: Microsoft.Maui.Controls.HotReload.Forms.dll => 0x3ce811dd63a4d5d9 => 327
	i64 4397634830160618470, ; 161: System.Security.SecureString.dll => 0x3d0789940f9be3e6 => 129
	i64 4477672992252076438, ; 162: System.Web.HttpUtility.dll => 0x3e23e3dcdb8ba196 => 152
	i64 4484706122338676047, ; 163: System.Globalization.Extensions.dll => 0x3e3ce07510042d4f => 41
	i64 4533124835995628778, ; 164: System.Reflection.Emit.dll => 0x3ee8e505540534ea => 92
	i64 4636684751163556186, ; 165: Xamarin.AndroidX.VersionedParcelable.dll => 0x4058d0370893015a => 274
	i64 4672453897036726049, ; 166: System.IO.FileSystem.Watcher => 0x40d7e4104a437f21 => 50
	i64 4679594760078841447, ; 167: ar/Microsoft.Maui.Controls.resources.dll => 0x40f142a407475667 => 293
	i64 4716677666592453464, ; 168: System.Xml.XmlSerializer => 0x417501590542f358 => 162
	i64 4743821336939966868, ; 169: System.ComponentModel.Annotations => 0x41d5705f4239b194 => 13
	i64 4759461199762736555, ; 170: Xamarin.AndroidX.Lifecycle.Process.dll => 0x420d00be961cc5ab => 247
	i64 4794310189461587505, ; 171: Xamarin.AndroidX.Activity => 0x4288cfb749e4c631 => 211
	i64 4795410492532947900, ; 172: Xamarin.AndroidX.SwipeRefreshLayout.dll => 0x428cb86f8f9b7bbc => 269
	i64 4809057822547766521, ; 173: System.Drawing => 0x42bd349c3145ecf9 => 36
	i64 4814660307502931973, ; 174: System.Net.NameResolution.dll => 0x42d11c0a5ee2a005 => 67
	i64 4853321196694829351, ; 175: System.Runtime.Loader.dll => 0x435a75ea15de7927 => 109
	i64 5055365687667823624, ; 176: Xamarin.AndroidX.Activity.Ktx.dll => 0x4628444ef7239408 => 212
	i64 5081566143765835342, ; 177: System.Resources.ResourceManager.dll => 0x4685597c05d06e4e => 99
	i64 5099468265966638712, ; 178: System.Resources.ResourceManager => 0x46c4f35ea8519678 => 99
	i64 5103417709280584325, ; 179: System.Collections.Specialized => 0x46d2fb5e161b6285 => 11
	i64 5182934613077526976, ; 180: System.Collections.Specialized.dll => 0x47ed7b91fa9009c0 => 11
	i64 5205316157927637098, ; 181: Xamarin.AndroidX.LocalBroadcastManager => 0x483cff7778e0c06a => 254
	i64 5244375036463807528, ; 182: System.Diagnostics.Contracts.dll => 0x48c7c34f4d59fc28 => 25
	i64 5262971552273843408, ; 183: System.Security.Principal.dll => 0x4909d4be0c44c4d0 => 128
	i64 5272717148637201210, ; 184: ExoPlayer.UI => 0x492c744f85a1833a => 206
	i64 5278787618751394462, ; 185: System.Net.WebClient.dll => 0x4942055efc68329e => 76
	i64 5280980186044710147, ; 186: Xamarin.AndroidX.Lifecycle.LiveData.Core.Ktx.dll => 0x4949cf7fd7123d03 => 246
	i64 5290786973231294105, ; 187: System.Runtime.Loader => 0x496ca6b869b72699 => 109
	i64 5348796042099802469, ; 188: Xamarin.AndroidX.Media => 0x4a3abda9415fc165 => 255
	i64 5376510917114486089, ; 189: Xamarin.AndroidX.VectorDrawable.Animated => 0x4a9d3431719e5d49 => 273
	i64 5389233738419247641, ; 190: ExoPlayer.UI.dll => 0x4aca67881e079a19 => 206
	i64 5408338804355907810, ; 191: Xamarin.AndroidX.Transition => 0x4b0e477cea9840e2 => 271
	i64 5423376490970181369, ; 192: System.Runtime.InteropServices.RuntimeInformation => 0x4b43b42f2b7b6ef9 => 106
	i64 5440320908473006344, ; 193: Microsoft.VisualBasic.Core => 0x4b7fe70acda9f908 => 2
	i64 5446034149219586269, ; 194: System.Diagnostics.Debug => 0x4b94333452e150dd => 26
	i64 5451019430259338467, ; 195: Xamarin.AndroidX.ConstraintLayout.dll => 0x4ba5e94a845c2ce3 => 225
	i64 5457765010617926378, ; 196: System.Xml.Serialization => 0x4bbde05c557002ea => 157
	i64 5471532531798518949, ; 197: sv\Microsoft.Maui.Controls.resources => 0x4beec9d926d82ca5 => 319
	i64 5507995362134886206, ; 198: System.Core.dll => 0x4c705499688c873e => 21
	i64 5522859530602327440, ; 199: uk\Microsoft.Maui.Controls.resources => 0x4ca5237b51eead90 => 322
	i64 5527431512186326818, ; 200: System.IO.FileSystem.Primitives.dll => 0x4cb561acbc2a8f22 => 49
	i64 5570799893513421663, ; 201: System.IO.Compression.Brotli => 0x4d4f74fcdfa6c35f => 43
	i64 5573260873512690141, ; 202: System.Security.Cryptography.dll => 0x4d58333c6e4ea1dd => 126
	i64 5574231584441077149, ; 203: Xamarin.AndroidX.Annotation.Jvm => 0x4d5ba617ae5f8d9d => 215
	i64 5591791169662171124, ; 204: System.Linq.Parallel => 0x4d9a087135e137f4 => 59
	i64 5650097808083101034, ; 205: System.Security.Cryptography.Algorithms.dll => 0x4e692e055d01a56a => 119
	i64 5692067934154308417, ; 206: Xamarin.AndroidX.ViewPager2.dll => 0x4efe49a0d4a8bb41 => 276
	i64 5703838680789880885, ; 207: ExoPlayer.SmoothStreaming.dll => 0x4f281b0f589d1035 => 204
	i64 5724799082821825042, ; 208: Xamarin.AndroidX.ExifInterface => 0x4f72926f3e13b212 => 238
	i64 5757522595884336624, ; 209: Xamarin.AndroidX.Concurrent.Futures.dll => 0x4fe6d44bd9f885f0 => 224
	i64 5783556987928984683, ; 210: Microsoft.VisualBasic => 0x504352701bbc3c6b => 3
	i64 5896680224035167651, ; 211: Xamarin.AndroidX.Lifecycle.LiveData.dll => 0x51d5376bfbafdda3 => 244
	i64 5959344983920014087, ; 212: Xamarin.AndroidX.SavedState.SavedState.Ktx.dll => 0x52b3d8b05c8ef307 => 265
	i64 5979151488806146654, ; 213: System.Formats.Asn1 => 0x52fa3699a489d25e => 38
	i64 5984759512290286505, ; 214: System.Security.Cryptography.Primitives => 0x530e23115c33dba9 => 124
	i64 6068057819846744445, ; 215: ro/Microsoft.Maui.Controls.resources.dll => 0x5436126fec7f197d => 316
	i64 6102788177522843259, ; 216: Xamarin.AndroidX.SavedState.SavedState.Ktx => 0x54b1758374b3de7b => 265
	i64 6200764641006662125, ; 217: ro\Microsoft.Maui.Controls.resources => 0x560d8a96830131ed => 316
	i64 6222399776351216807, ; 218: System.Text.Json.dll => 0x565a67a0ffe264a7 => 137
	i64 6251069312384999852, ; 219: System.Transactions.Local => 0x56c0426b870da1ac => 149
	i64 6278736998281604212, ; 220: System.Private.DataContractSerialization => 0x57228e08a4ad6c74 => 85
	i64 6284145129771520194, ; 221: System.Reflection.Emit.ILGeneration => 0x5735c4b3610850c2 => 90
	i64 6313127126423224581, ; 222: ExoPlayer.DataSource => 0x579cbbac5056c105 => 199
	i64 6319713645133255417, ; 223: Xamarin.AndroidX.Lifecycle.Runtime => 0x57b42213b45b52f9 => 248
	i64 6357457916754632952, ; 224: _Microsoft.Android.Resource.Designer => 0x583a3a4ac2a7a0f8 => 331
	i64 6401687960814735282, ; 225: Xamarin.AndroidX.Lifecycle.LiveData.Core => 0x58d75d486341cfb2 => 245
	i64 6478287442656530074, ; 226: hr\Microsoft.Maui.Controls.resources => 0x59e7801b0c6a8e9a => 304
	i64 6504860066809920875, ; 227: Xamarin.AndroidX.Browser.dll => 0x5a45e7c43bd43d6b => 220
	i64 6548213210057960872, ; 228: Xamarin.AndroidX.CustomView.dll => 0x5adfed387b066da8 => 231
	i64 6557084851308642443, ; 229: Xamarin.AndroidX.Window.dll => 0x5aff71ee6c58c08b => 277
	i64 6560151584539558821, ; 230: Microsoft.Extensions.Options => 0x5b0a571be53243a5 => 185
	i64 6589202984700901502, ; 231: Xamarin.Google.ErrorProne.Annotations.dll => 0x5b718d34180a787e => 282
	i64 6591971792923354531, ; 232: Xamarin.AndroidX.Lifecycle.LiveData.Core.Ktx => 0x5b7b636b7e9765a3 => 246
	i64 6597152804937602598, ; 233: ExoPlayer.Dash => 0x5b8dcb85db471626 => 197
	i64 6617685658146568858, ; 234: System.Text.Encoding.CodePages => 0x5bd6be0b4905fa9a => 133
	i64 6713440830605852118, ; 235: System.Reflection.TypeExtensions.dll => 0x5d2aeeddb8dd7dd6 => 96
	i64 6739853162153639747, ; 236: Microsoft.VisualBasic.dll => 0x5d88c4bde075ff43 => 3
	i64 6743165466166707109, ; 237: nl\Microsoft.Maui.Controls.resources => 0x5d948943c08c43a5 => 312
	i64 6772837112740759457, ; 238: System.Runtime.InteropServices.JavaScript => 0x5dfdf378527ec7a1 => 105
	i64 6777482997383978746, ; 239: pt/Microsoft.Maui.Controls.resources.dll => 0x5e0e74e0a2525efa => 315
	i64 6786606130239981554, ; 240: System.Diagnostics.TraceSource => 0x5e2ede51877147f2 => 33
	i64 6798329586179154312, ; 241: System.Windows => 0x5e5884bd523ca188 => 154
	i64 6814185388980153342, ; 242: System.Xml.XDocument.dll => 0x5e90d98217d1abfe => 158
	i64 6876862101832370452, ; 243: System.Xml.Linq => 0x5f6f85a57d108914 => 155
	i64 6894844156784520562, ; 244: System.Numerics.Vectors => 0x5faf683aead1ad72 => 82
	i64 7011053663211085209, ; 245: Xamarin.AndroidX.Fragment.Ktx => 0x614c442918e5dd99 => 240
	i64 7060896174307865760, ; 246: System.Threading.Tasks.Parallel.dll => 0x61fd57a90988f4a0 => 143
	i64 7083547580668757502, ; 247: System.Private.Xml.Linq.dll => 0x624dd0fe8f56c5fe => 87
	i64 7101497697220435230, ; 248: System.Configuration => 0x628d9687c0141d1e => 19
	i64 7103753931438454322, ; 249: Xamarin.AndroidX.Interpolator.dll => 0x62959a90372c7632 => 241
	i64 7111139937678078858, ; 250: ExoPlayer.Database => 0x62afd818cd65338a => 198
	i64 7112547816752919026, ; 251: System.IO.FileSystem => 0x62b4d88e3189b1f2 => 51
	i64 7192745174564810625, ; 252: Xamarin.Android.Glide.GifDecoder.dll => 0x63d1c3a0a1d72f81 => 210
	i64 7220009545223068405, ; 253: sv/Microsoft.Maui.Controls.resources.dll => 0x6432a06d99f35af5 => 319
	i64 7270811800166795866, ; 254: System.Linq => 0x64e71ccf51a90a5a => 61
	i64 7299370801165188114, ; 255: System.IO.Pipes.AccessControl.dll => 0x654c9311e74f3c12 => 54
	i64 7316205155833392065, ; 256: Microsoft.Win32.Primitives => 0x658861d38954abc1 => 4
	i64 7338192458477945005, ; 257: System.Reflection => 0x65d67f295d0740ad => 97
	i64 7349431895026339542, ; 258: Xamarin.Android.Glide.DiskLruCache => 0x65fe6d5e9bf88ed6 => 209
	i64 7377312882064240630, ; 259: System.ComponentModel.TypeConverter.dll => 0x66617afac45a2ff6 => 17
	i64 7488575175965059935, ; 260: System.Xml.Linq.dll => 0x67ecc3724534ab5f => 155
	i64 7489048572193775167, ; 261: System.ObjectModel => 0x67ee71ff6b419e3f => 84
	i64 7554258198599408819, ; 262: ExoPlayer.Common => 0x68d61dceb5199cb3 => 194
	i64 7592577537120840276, ; 263: System.Diagnostics.Process => 0x695e410af5b2aa54 => 29
	i64 7637303409920963731, ; 264: System.IO.Compression.ZipFile.dll => 0x69fd26fcb637f493 => 45
	i64 7654504624184590948, ; 265: System.Net.Http => 0x6a3a4366801b8264 => 64
	i64 7694700312542370399, ; 266: System.Net.Mail => 0x6ac9112a7e2cda5f => 66
	i64 7708790323521193081, ; 267: ms/Microsoft.Maui.Controls.resources.dll => 0x6afb1ff4d1730479 => 310
	i64 7714652370974252055, ; 268: System.Private.CoreLib => 0x6b0ff375198b9c17 => 172
	i64 7725404731275645577, ; 269: Xamarin.AndroidX.Lifecycle.Runtime.Ktx => 0x6b3626ac11ce9289 => 249
	i64 7735176074855944702, ; 270: Microsoft.CSharp => 0x6b58dda848e391fe => 1
	i64 7735352534559001595, ; 271: Xamarin.Kotlin.StdLib.dll => 0x6b597e2582ce8bfb => 287
	i64 7791074099216502080, ; 272: System.IO.FileSystem.AccessControl.dll => 0x6c1f749d468bcd40 => 47
	i64 7820441508502274321, ; 273: System.Data => 0x6c87ca1e14ff8111 => 24
	i64 7836164640616011524, ; 274: Xamarin.AndroidX.AppCompat.AppCompatResources => 0x6cbfa6390d64d704 => 217
	i64 8024811125417330653, ; 275: ExoPlayer.Extractor.dll => 0x6f5ddb33881a47dd => 201
	i64 8025517457475554965, ; 276: WindowsBase => 0x6f605d9b4786ce95 => 165
	i64 8031450141206250471, ; 277: System.Runtime.Intrinsics.dll => 0x6f757159d9dc03e7 => 108
	i64 8059634771736097245, ; 278: ExoPlayer.Decoder => 0x6fd9931f84b771dd => 200
	i64 8064050204834738623, ; 279: System.Collections.dll => 0x6fe942efa61731bf => 12
	i64 8083354569033831015, ; 280: Xamarin.AndroidX.Lifecycle.Common.dll => 0x702dd82730cad267 => 243
	i64 8085230611270010360, ; 281: System.Net.Http.Json.dll => 0x703482674fdd05f8 => 63
	i64 8087206902342787202, ; 282: System.Diagnostics.DiagnosticSource => 0x703b87d46f3aa082 => 27
	i64 8103644804370223335, ; 283: System.Data.DataSetExtensions.dll => 0x7075ee03be6d50e7 => 23
	i64 8113615946733131500, ; 284: System.Reflection.Extensions => 0x70995ab73cf916ec => 93
	i64 8167236081217502503, ; 285: Java.Interop.dll => 0x7157d9f1a9b8fd27 => 168
	i64 8185542183669246576, ; 286: System.Collections => 0x7198e33f4794aa70 => 12
	i64 8187640529827139739, ; 287: Xamarin.KotlinX.Coroutines.Android => 0x71a057ae90f0109b => 291
	i64 8246048515196606205, ; 288: Microsoft.Maui.Graphics.dll => 0x726fd96f64ee56fd => 192
	i64 8264926008854159966, ; 289: System.Diagnostics.Process.dll => 0x72b2ea6a64a3a25e => 29
	i64 8290740647658429042, ; 290: System.Runtime.Extensions => 0x730ea0b15c929a72 => 103
	i64 8318905602908530212, ; 291: System.ComponentModel.DataAnnotations => 0x7372b092055ea624 => 14
	i64 8368701292315763008, ; 292: System.Security.Cryptography => 0x7423997c6fd56140 => 126
	i64 8398329775253868912, ; 293: Xamarin.AndroidX.ConstraintLayout.Core.dll => 0x748cdc6f3097d170 => 226
	i64 8400357532724379117, ; 294: Xamarin.AndroidX.Navigation.UI.dll => 0x749410ab44503ded => 259
	i64 8410671156615598628, ; 295: System.Reflection.Emit.Lightweight.dll => 0x74b8b4daf4b25224 => 91
	i64 8426919725312979251, ; 296: Xamarin.AndroidX.Lifecycle.Process => 0x74f26ed7aa033133 => 247
	i64 8518412311883997971, ; 297: System.Collections.Immutable => 0x76377add7c28e313 => 9
	i64 8563666267364444763, ; 298: System.Private.Uri => 0x76d841191140ca5b => 86
	i64 8598790081731763592, ; 299: Xamarin.AndroidX.Emoji2.ViewsHelper.dll => 0x77550a055fc61d88 => 237
	i64 8599632406834268464, ; 300: CommunityToolkit.Maui => 0x7758081c784b4930 => 173
	i64 8601935802264776013, ; 301: Xamarin.AndroidX.Transition.dll => 0x7760370982b4ed4d => 271
	i64 8614108721271900878, ; 302: pt-BR/Microsoft.Maui.Controls.resources.dll => 0x778b763e14018ace => 314
	i64 8623059219396073920, ; 303: System.Net.Quic.dll => 0x77ab42ac514299c0 => 71
	i64 8626175481042262068, ; 304: Java.Interop => 0x77b654e585b55834 => 168
	i64 8638972117149407195, ; 305: Microsoft.CSharp.dll => 0x77e3cb5e8b31d7db => 1
	i64 8639588376636138208, ; 306: Xamarin.AndroidX.Navigation.Runtime => 0x77e5fbdaa2fda2e0 => 258
	i64 8648495978913578441, ; 307: Microsoft.Win32.Registry.dll => 0x7805a1456889bdc9 => 5
	i64 8677882282824630478, ; 308: pt-BR\Microsoft.Maui.Controls.resources => 0x786e07f5766b00ce => 314
	i64 8684531736582871431, ; 309: System.IO.Compression.FileSystem => 0x7885a79a0fa0d987 => 44
	i64 8690461831448123647, ; 310: ExoPlayer.Hls => 0x789ab8fddd8e58ff => 202
	i64 8725526185868997716, ; 311: System.Diagnostics.DiagnosticSource.dll => 0x79174bd613173454 => 27
	i64 8853378295825400934, ; 312: Xamarin.Kotlin.StdLib.Common.dll => 0x7add84a720d38466 => 288
	i64 8941376889969657626, ; 313: System.Xml.XDocument => 0x7c1626e87187471a => 158
	i64 8951477988056063522, ; 314: Xamarin.AndroidX.ProfileInstaller.ProfileInstaller => 0x7c3a09cd9ccf5e22 => 261
	i64 8954753533646919997, ; 315: System.Runtime.Serialization.Json => 0x7c45ace50032d93d => 112
	i64 9045785047181495996, ; 316: zh-HK\Microsoft.Maui.Controls.resources => 0x7d891592e3cb0ebc => 324
	i64 9138683372487561558, ; 317: System.Security.Cryptography.Csp => 0x7ed3201bc3e3d156 => 121
	i64 9225789786819666723, ; 318: ExoPlayer.SmoothStreaming => 0x800896ee47d02323 => 204
	i64 9312692141327339315, ; 319: Xamarin.AndroidX.ViewPager2 => 0x813d54296a634f33 => 276
	i64 9324707631942237306, ; 320: Xamarin.AndroidX.AppCompat => 0x8168042fd44a7c7a => 216
	i64 9468215723722196442, ; 321: System.Xml.XPath.XDocument.dll => 0x8365dc09353ac5da => 159
	i64 9554839972845591462, ; 322: System.ServiceModel.Web => 0x84999c54e32a1ba6 => 131
	i64 9575902398040817096, ; 323: Xamarin.Google.Crypto.Tink.Android.dll => 0x84e4707ee708bdc8 => 281
	i64 9584643793929893533, ; 324: System.IO.dll => 0x85037ebfbbd7f69d => 57
	i64 9659729154652888475, ; 325: System.Text.RegularExpressions => 0x860e407c9991dd9b => 138
	i64 9662334977499516867, ; 326: System.Numerics.dll => 0x8617827802b0cfc3 => 83
	i64 9667360217193089419, ; 327: System.Diagnostics.StackTrace => 0x86295ce5cd89898b => 30
	i64 9678050649315576968, ; 328: Xamarin.AndroidX.CoordinatorLayout.dll => 0x864f57c9feb18c88 => 227
	i64 9702891218465930390, ; 329: System.Collections.NonGeneric.dll => 0x86a79827b2eb3c96 => 10
	i64 9711637524876806384, ; 330: Xamarin.AndroidX.Media.dll => 0x86c6aadfd9a2c8f0 => 255
	i64 9722368759809762166, ; 331: ExoPlayer.Core => 0x86eccae02fd0e376 => 196
	i64 9780093022148426479, ; 332: Xamarin.AndroidX.Window.Extensions.Core.Core.dll => 0x87b9dec9576efaef => 278
	i64 9808709177481450983, ; 333: Mono.Android.dll => 0x881f890734e555e7 => 171
	i64 9825649861376906464, ; 334: Xamarin.AndroidX.Concurrent.Futures => 0x885bb87d8abc94e0 => 224
	i64 9834056768316610435, ; 335: System.Transactions.dll => 0x8879968718899783 => 150
	i64 9836529246295212050, ; 336: System.Reflection.Metadata => 0x88825f3bbc2ac012 => 94
	i64 9907349773706910547, ; 337: Xamarin.AndroidX.Emoji2.ViewsHelper => 0x897dfa20b758db53 => 237
	i64 9933555792566666578, ; 338: System.Linq.Queryable.dll => 0x89db145cf475c552 => 60
	i64 9944345468791389265, ; 339: ExoPlayer.Core.dll => 0x8a01698437137c51 => 196
	i64 9956195530459977388, ; 340: Microsoft.Maui => 0x8a2b8315b36616ac => 190
	i64 9974604633896246661, ; 341: System.Xml.Serialization.dll => 0x8a6cea111a59dd85 => 157
	i64 9991543690424095600, ; 342: es/Microsoft.Maui.Controls.resources.dll => 0x8aa9180c89861370 => 299
	i64 10017511394021241210, ; 343: Microsoft.Extensions.Logging.Debug => 0x8b055989ae10717a => 184
	i64 10038780035334861115, ; 344: System.Net.Http.dll => 0x8b50e941206af13b => 64
	i64 10051358222726253779, ; 345: System.Private.Xml => 0x8b7d990c97ccccd3 => 88
	i64 10075958396420552332, ; 346: ExoPlayer => 0x8bd4fec6de42f68c => 193
	i64 10078727084704864206, ; 347: System.Net.WebSockets.Client => 0x8bded4e257f117ce => 79
	i64 10089571585547156312, ; 348: System.IO.FileSystem.AccessControl => 0x8c055be67469bb58 => 47
	i64 10092835686693276772, ; 349: Microsoft.Maui.Controls => 0x8c10f49539bd0c64 => 188
	i64 10099427421688105860, ; 350: ExoPlayer.Container.dll => 0x8c285fbb208f0b84 => 195
	i64 10105485790837105934, ; 351: System.Threading.Tasks.Parallel => 0x8c3de5c91d9a650e => 143
	i64 10143853363526200146, ; 352: da\Microsoft.Maui.Controls.resources => 0x8cc634e3c2a16b52 => 296
	i64 10226222362177979215, ; 353: Xamarin.Kotlin.StdLib.Jdk7 => 0x8dead70ebbc6434f => 289
	i64 10229024438826829339, ; 354: Xamarin.AndroidX.CustomView => 0x8df4cb880b10061b => 231
	i64 10236703004850800690, ; 355: System.Net.ServicePoint.dll => 0x8e101325834e4832 => 74
	i64 10245369515835430794, ; 356: System.Reflection.Emit.Lightweight => 0x8e2edd4ad7fc978a => 91
	i64 10252714262739571204, ; 357: Microsoft.Maui.Controls.HotReload.Forms => 0x8e48f54cfe2c5204 => 327
	i64 10321854143672141184, ; 358: Xamarin.Jetbrains.Annotations.dll => 0x8f3e97a7f8f8c580 => 286
	i64 10360651442923773544, ; 359: System.Text.Encoding => 0x8fc86d98211c1e68 => 135
	i64 10364469296367737616, ; 360: System.Reflection.Emit.ILGeneration.dll => 0x8fd5fde967711b10 => 90
	i64 10376576884623852283, ; 361: Xamarin.AndroidX.Tracing.Tracing => 0x900101b2f888c2fb => 270
	i64 10406448008575299332, ; 362: Xamarin.KotlinX.Coroutines.Core.Jvm.dll => 0x906b2153fcb3af04 => 292
	i64 10430153318873392755, ; 363: Xamarin.AndroidX.Core => 0x90bf592ea44f6673 => 228
	i64 10506226065143327199, ; 364: ca\Microsoft.Maui.Controls.resources => 0x91cd9cf11ed169df => 294
	i64 10546663366131771576, ; 365: System.Runtime.Serialization.Json.dll => 0x925d4673efe8e8b8 => 112
	i64 10566960649245365243, ; 366: System.Globalization.dll => 0x92a562b96dcd13fb => 42
	i64 10595762989148858956, ; 367: System.Xml.XPath.XDocument => 0x930bb64cc472ea4c => 159
	i64 10670374202010151210, ; 368: Microsoft.Win32.Primitives.dll => 0x9414c8cd7b4ea92a => 4
	i64 10714184849103829812, ; 369: System.Runtime.Extensions.dll => 0x94b06e5aa4b4bb34 => 103
	i64 10785150219063592792, ; 370: System.Net.Primitives => 0x95ac8cfb68830758 => 70
	i64 10822644899632537592, ; 371: System.Linq.Queryable => 0x9631c23204ca5ff8 => 60
	i64 10830817578243619689, ; 372: System.Formats.Tar => 0x964ecb340a447b69 => 39
	i64 10847732767863316357, ; 373: Xamarin.AndroidX.Arch.Core.Common => 0x968ae37a86db9f85 => 218
	i64 10880838204485145808, ; 374: CommunityToolkit.Maui.dll => 0x970080b2a4d614d0 => 173
	i64 10899834349646441345, ; 375: System.Web => 0x9743fd975946eb81 => 153
	i64 10943875058216066601, ; 376: System.IO.UnmanagedMemoryStream.dll => 0x97e07461df39de29 => 56
	i64 10964653383833615866, ; 377: System.Diagnostics.Tracing => 0x982a4628ccaffdfa => 34
	i64 11002576679268595294, ; 378: Microsoft.Extensions.Logging.Abstractions => 0x98b1013215cd365e => 183
	i64 11009005086950030778, ; 379: Microsoft.Maui.dll => 0x98c7d7cc621ffdba => 190
	i64 11019817191295005410, ; 380: Xamarin.AndroidX.Annotation.Jvm.dll => 0x98ee415998e1b2e2 => 215
	i64 11023048688141570732, ; 381: System.Core => 0x98f9bc61168392ac => 21
	i64 11037814507248023548, ; 382: System.Xml => 0x992e31d0412bf7fc => 163
	i64 11071824625609515081, ; 383: Xamarin.Google.ErrorProne.Annotations => 0x99a705d600e0a049 => 282
	i64 11103762113411436187, ; 384: ExoPlayer.Container => 0x9a187ccfd8544e9b => 195
	i64 11103970607964515343, ; 385: hu\Microsoft.Maui.Controls.resources => 0x9a193a6fc41a6c0f => 305
	i64 11136029745144976707, ; 386: Jsr305Binding.dll => 0x9a8b200d4f8cd543 => 280
	i64 11162124722117608902, ; 387: Xamarin.AndroidX.ViewPager => 0x9ae7d54b986d05c6 => 275
	i64 11188319605227840848, ; 388: System.Threading.Overlapped => 0x9b44e5671724e550 => 140
	i64 11220793807500858938, ; 389: ja\Microsoft.Maui.Controls.resources => 0x9bb8448481fdd63a => 308
	i64 11226290749488709958, ; 390: Microsoft.Extensions.Options.dll => 0x9bcbcbf50c874146 => 185
	i64 11235648312900863002, ; 391: System.Reflection.DispatchProxy.dll => 0x9bed0a9c8fac441a => 89
	i64 11329751333533450475, ; 392: System.Threading.Timer.dll => 0x9d3b5ccf6cc500eb => 147
	i64 11340910727871153756, ; 393: Xamarin.AndroidX.CursorAdapter => 0x9d630238642d465c => 230
	i64 11347436699239206956, ; 394: System.Xml.XmlSerializer.dll => 0x9d7a318e8162502c => 162
	i64 11366194298415195693, ; 395: CommunityToolkit.Maui.MediaElement => 0x9dbcd57e651ba62d => 175
	i64 11387716764763632936, ; 396: ExoPlayer.dll => 0x9e094c10167f3528 => 193
	i64 11392833485892708388, ; 397: Xamarin.AndroidX.Print.dll => 0x9e1b79b18fcf6824 => 260
	i64 11432101114902388181, ; 398: System.AppContext => 0x9ea6fb64e61a9dd5 => 6
	i64 11446671985764974897, ; 399: Mono.Android.Export => 0x9edabf8623efc131 => 169
	i64 11448276831755070604, ; 400: System.Diagnostics.TextWriterTraceListener => 0x9ee0731f77186c8c => 31
	i64 11485890710487134646, ; 401: System.Runtime.InteropServices => 0x9f6614bf0f8b71b6 => 107
	i64 11508496261504176197, ; 402: Xamarin.AndroidX.Fragment.Ktx.dll => 0x9fb664600dde1045 => 240
	i64 11518296021396496455, ; 403: id\Microsoft.Maui.Controls.resources => 0x9fd9353475222047 => 306
	i64 11529969570048099689, ; 404: Xamarin.AndroidX.ViewPager.dll => 0xa002ae3c4dc7c569 => 275
	i64 11530571088791430846, ; 405: Microsoft.Extensions.Logging => 0xa004d1504ccd66be => 182
	i64 11580057168383206117, ; 406: Xamarin.AndroidX.Annotation => 0xa0b4a0a4103262e5 => 213
	i64 11591352189662810718, ; 407: Xamarin.AndroidX.Startup.StartupRuntime.dll => 0xa0dcc167234c525e => 268
	i64 11597940890313164233, ; 408: netstandard => 0xa0f429ca8d1805c9 => 167
	i64 11672361001936329215, ; 409: Xamarin.AndroidX.Interpolator => 0xa1fc8e7d0a8999ff => 241
	i64 11687474876782398100, ; 410: ExoPlayer.Decoder.dll => 0xa232407a3feaca94 => 200
	i64 11692977985522001935, ; 411: System.Threading.Overlapped.dll => 0xa245cd869980680f => 140
	i64 11705530742807338875, ; 412: he/Microsoft.Maui.Controls.resources.dll => 0xa272663128721f7b => 302
	i64 11707554492040141440, ; 413: System.Linq.Parallel.dll => 0xa27996c7fe94da80 => 59
	i64 11743665907891708234, ; 414: System.Threading.Tasks => 0xa2f9e1ec30c0214a => 144
	i64 11991047634523762324, ; 415: System.Net => 0xa668c24ad493ae94 => 81
	i64 12040886584167504988, ; 416: System.Net.ServicePoint => 0xa719d28d8e121c5c => 74
	i64 12063623837170009990, ; 417: System.Security => 0xa76a99f6ce740786 => 130
	i64 12096697103934194533, ; 418: System.Diagnostics.Contracts => 0xa7e019eccb7e8365 => 25
	i64 12102847907131387746, ; 419: System.Buffers => 0xa7f5f40c43256f62 => 7
	i64 12123043025855404482, ; 420: System.Reflection.Extensions.dll => 0xa83db366c0e359c2 => 93
	i64 12137774235383566651, ; 421: Xamarin.AndroidX.VectorDrawable => 0xa872095bbfed113b => 272
	i64 12145679461940342714, ; 422: System.Text.Json => 0xa88e1f1ebcb62fba => 137
	i64 12191646537372739477, ; 423: Xamarin.Android.Glide.dll => 0xa9316dee7f392795 => 207
	i64 12201331334810686224, ; 424: System.Runtime.Serialization.Primitives.dll => 0xa953d6341e3bd310 => 113
	i64 12269460666702402136, ; 425: System.Collections.Immutable.dll => 0xaa45e178506c9258 => 9
	i64 12332222936682028543, ; 426: System.Runtime.Handles => 0xab24db6c07db5dff => 104
	i64 12341818387765915815, ; 427: CommunityToolkit.Maui.Core.dll => 0xab46f26f152bf0a7 => 174
	i64 12375446203996702057, ; 428: System.Configuration.dll => 0xabbe6ac12e2e0569 => 19
	i64 12451044538927396471, ; 429: Xamarin.AndroidX.Fragment.dll => 0xaccaff0a2955b677 => 239
	i64 12466513435562512481, ; 430: Xamarin.AndroidX.Loader.dll => 0xad01f3eb52569061 => 253
	i64 12475113361194491050, ; 431: _Microsoft.Android.Resource.Designer.dll => 0xad2081818aba1caa => 331
	i64 12487638416075308985, ; 432: Xamarin.AndroidX.DocumentFile.dll => 0xad4d00fa21b0bfb9 => 233
	i64 12517810545449516888, ; 433: System.Diagnostics.TraceSource.dll => 0xadb8325e6f283f58 => 33
	i64 12538491095302438457, ; 434: Xamarin.AndroidX.CardView.dll => 0xae01ab382ae67e39 => 221
	i64 12550732019250633519, ; 435: System.IO.Compression => 0xae2d28465e8e1b2f => 46
	i64 12681088699309157496, ; 436: it/Microsoft.Maui.Controls.resources.dll => 0xaffc46fc178aec78 => 307
	i64 12699999919562409296, ; 437: System.Diagnostics.StackTrace.dll => 0xb03f76a3ad01c550 => 30
	i64 12700543734426720211, ; 438: Xamarin.AndroidX.Collection => 0xb041653c70d157d3 => 222
	i64 12708238894395270091, ; 439: System.IO => 0xb05cbbf17d3ba3cb => 57
	i64 12708922737231849740, ; 440: System.Text.Encoding.Extensions => 0xb05f29e50e96e90c => 134
	i64 12717050818822477433, ; 441: System.Runtime.Serialization.Xml.dll => 0xb07c0a5786811679 => 114
	i64 12753841065332862057, ; 442: Xamarin.AndroidX.Window => 0xb0febee04cf46c69 => 277
	i64 12823819093633476069, ; 443: th/Microsoft.Maui.Controls.resources.dll => 0xb1f75b85abe525e5 => 320
	i64 12828192437253469131, ; 444: Xamarin.Kotlin.StdLib.Jdk8.dll => 0xb206e50e14d873cb => 290
	i64 12835242264250840079, ; 445: System.IO.Pipes => 0xb21ff0d5d6c0740f => 55
	i64 12843321153144804894, ; 446: Microsoft.Extensions.Primitives => 0xb23ca48abd74d61e => 186
	i64 12843770487262409629, ; 447: System.AppContext.dll => 0xb23e3d357debf39d => 6
	i64 12859557719246324186, ; 448: System.Net.WebHeaderCollection.dll => 0xb276539ce04f41da => 77
	i64 12982280885948128408, ; 449: Xamarin.AndroidX.CustomView.PoolingContainer => 0xb42a53aec5481c98 => 232
	i64 13068258254871114833, ; 450: System.Runtime.Serialization.Formatters.dll => 0xb55bc7a4eaa8b451 => 111
	i64 13129914918964716986, ; 451: Xamarin.AndroidX.Emoji2.dll => 0xb636d40db3fe65ba => 236
	i64 13173818576982874404, ; 452: System.Runtime.CompilerServices.VisualC.dll => 0xb6d2ce32a8819924 => 102
	i64 13221551921002590604, ; 453: ca/Microsoft.Maui.Controls.resources.dll => 0xb77c636bdebe318c => 294
	i64 13222659110913276082, ; 454: ja/Microsoft.Maui.Controls.resources.dll => 0xb78052679c1178b2 => 308
	i64 13343850469010654401, ; 455: Mono.Android.Runtime.dll => 0xb92ee14d854f44c1 => 170
	i64 13370592475155966277, ; 456: System.Runtime.Serialization => 0xb98de304062ea945 => 115
	i64 13381594904270902445, ; 457: he\Microsoft.Maui.Controls.resources => 0xb9b4f9aaad3e94ad => 302
	i64 13385736475199088545, ; 458: ExoPlayer.Extractor => 0xb9c3b0674d3b27a1 => 201
	i64 13401370062847626945, ; 459: Xamarin.AndroidX.VectorDrawable.dll => 0xb9fb3b1193964ec1 => 272
	i64 13402939433517888790, ; 460: Xamarin.Google.Guava.FailureAccess => 0xba00ce6728e8b516 => 284
	i64 13404347523447273790, ; 461: Xamarin.AndroidX.ConstraintLayout.Core => 0xba05cf0da4f6393e => 226
	i64 13431476299110033919, ; 462: System.Net.WebClient => 0xba663087f18829ff => 76
	i64 13454009404024712428, ; 463: Xamarin.Google.Guava.ListenableFuture => 0xbab63e4543a86cec => 285
	i64 13463706743370286408, ; 464: System.Private.DataContractSerialization.dll => 0xbad8b1f3069e0548 => 85
	i64 13465488254036897740, ; 465: Xamarin.Kotlin.StdLib => 0xbadf06394d106fcc => 287
	i64 13467053111158216594, ; 466: uk/Microsoft.Maui.Controls.resources.dll => 0xbae49573fde79792 => 322
	i64 13491513212026656886, ; 467: Xamarin.AndroidX.Arch.Core.Runtime.dll => 0xbb3b7bc905569876 => 219
	i64 13540124433173649601, ; 468: vi\Microsoft.Maui.Controls.resources => 0xbbe82f6eede718c1 => 323
	i64 13545416393490209236, ; 469: id/Microsoft.Maui.Controls.resources.dll => 0xbbfafc7174bc99d4 => 306
	i64 13572454107664307259, ; 470: Xamarin.AndroidX.RecyclerView.dll => 0xbc5b0b19d99f543b => 262
	i64 13578472628727169633, ; 471: System.Xml.XPath => 0xbc706ce9fba5c261 => 160
	i64 13580399111273692417, ; 472: Microsoft.VisualBasic.Core.dll => 0xbc77450a277fbd01 => 2
	i64 13621154251410165619, ; 473: Xamarin.AndroidX.CustomView.PoolingContainer.dll => 0xbd080f9faa1acf73 => 232
	i64 13647894001087880694, ; 474: System.Data.dll => 0xbd670f48cb071df6 => 24
	i64 13675589307506966157, ; 475: Xamarin.AndroidX.Activity.Ktx => 0xbdc97404d0153e8d => 212
	i64 13702626353344114072, ; 476: System.Diagnostics.Tools.dll => 0xbe29821198fb6d98 => 32
	i64 13710614125866346983, ; 477: System.Security.AccessControl.dll => 0xbe45e2e7d0b769e7 => 117
	i64 13713329104121190199, ; 478: System.Dynamic.Runtime => 0xbe4f8829f32b5737 => 37
	i64 13717397318615465333, ; 479: System.ComponentModel.Primitives.dll => 0xbe5dfc2ef2f87d75 => 16
	i64 13755568601956062840, ; 480: fr/Microsoft.Maui.Controls.resources.dll => 0xbee598c36b1b9678 => 301
	i64 13768883594457632599, ; 481: System.IO.IsolatedStorage => 0xbf14e6adb159cf57 => 52
	i64 13814445057219246765, ; 482: hr/Microsoft.Maui.Controls.resources.dll => 0xbfb6c49664b43aad => 304
	i64 13828521679616088467, ; 483: Xamarin.Kotlin.StdLib.Common => 0xbfe8c733724e1993 => 288
	i64 13865727802090930648, ; 484: Xamarin.Google.Guava.dll => 0xc06cf5f8e3e341d8 => 283
	i64 13881769479078963060, ; 485: System.Console.dll => 0xc0a5f3cade5c6774 => 20
	i64 13911222732217019342, ; 486: System.Security.Cryptography.OpenSsl.dll => 0xc10e975ec1226bce => 123
	i64 13928444506500929300, ; 487: System.Windows.dll => 0xc14bc67b8bba9714 => 154
	i64 13959074834287824816, ; 488: Xamarin.AndroidX.Fragment => 0xc1b8989a7ad20fb0 => 239
	i64 13975254687929967048, ; 489: Xamarin.Google.Guava => 0xc1f2141837ada1c8 => 283
	i64 13982638193275851912, ; 490: ExoPlayer.Hls.dll => 0xc20c4f5a85045488 => 202
	i64 13986004386608408317, ; 491: Music Player.dll => 0xc21844e37ad966fd => 0
	i64 14075334701871371868, ; 492: System.ServiceModel.Web.dll => 0xc355a25647c5965c => 131
	i64 14100563506285742564, ; 493: da/Microsoft.Maui.Controls.resources.dll => 0xc3af43cd0cff89e4 => 296
	i64 14124974489674258913, ; 494: Xamarin.AndroidX.CardView => 0xc405fd76067d19e1 => 221
	i64 14125464355221830302, ; 495: System.Threading.dll => 0xc407bafdbc707a9e => 148
	i64 14178052285788134900, ; 496: Xamarin.Android.Glide.Annotations.dll => 0xc4c28f6f75511df4 => 208
	i64 14212104595480609394, ; 497: System.Security.Cryptography.Cng.dll => 0xc53b89d4a4518272 => 120
	i64 14220608275227875801, ; 498: System.Diagnostics.FileVersionInfo.dll => 0xc559bfe1def019d9 => 28
	i64 14226382999226559092, ; 499: System.ServiceProcess => 0xc56e43f6938e2a74 => 132
	i64 14232023429000439693, ; 500: System.Resources.Writer.dll => 0xc5824de7789ba78d => 100
	i64 14254574811015963973, ; 501: System.Text.Encoding.Extensions.dll => 0xc5d26c4442d66545 => 134
	i64 14261073672896646636, ; 502: Xamarin.AndroidX.Print => 0xc5e982f274ae0dec => 260
	i64 14298246716367104064, ; 503: System.Web.dll => 0xc66d93a217f4e840 => 153
	i64 14327695147300244862, ; 504: System.Reflection.dll => 0xc6d632d338eb4d7e => 97
	i64 14327709162229390963, ; 505: System.Security.Cryptography.X509Certificates => 0xc6d63f9253cade73 => 125
	i64 14331727281556788554, ; 506: Xamarin.Android.Glide.DiskLruCache.dll => 0xc6e48607a2f7954a => 209
	i64 14346402571976470310, ; 507: System.Net.Ping.dll => 0xc718a920f3686f26 => 69
	i64 14461014870687870182, ; 508: System.Net.Requests.dll => 0xc8afd8683afdece6 => 72
	i64 14464374589798375073, ; 509: ru\Microsoft.Maui.Controls.resources => 0xc8bbc80dcb1e5ea1 => 317
	i64 14486659737292545672, ; 510: Xamarin.AndroidX.Lifecycle.LiveData => 0xc90af44707469e88 => 244
	i64 14495724990987328804, ; 511: Xamarin.AndroidX.ResourceInspection.Annotation => 0xc92b2913e18d5d24 => 263
	i64 14522721392235705434, ; 512: el/Microsoft.Maui.Controls.resources.dll => 0xc98b12295c2cf45a => 298
	i64 14551742072151931844, ; 513: System.Text.Encodings.Web.dll => 0xc9f22c50f1b8fbc4 => 136
	i64 14556034074661724008, ; 514: CommunityToolkit.Maui.Core => 0xca016bdea6b19f68 => 174
	i64 14561513370130550166, ; 515: System.Security.Cryptography.Primitives.dll => 0xca14e3428abb8d96 => 124
	i64 14574160591280636898, ; 516: System.Net.Quic => 0xca41d1d72ec783e2 => 71
	i64 14622043554576106986, ; 517: System.Runtime.Serialization.Formatters => 0xcaebef2458cc85ea => 111
	i64 14644440854989303794, ; 518: Xamarin.AndroidX.LocalBroadcastManager.dll => 0xcb3b815e37daeff2 => 254
	i64 14669215534098758659, ; 519: Microsoft.Extensions.DependencyInjection.dll => 0xcb9385ceb3993c03 => 180
	i64 14690985099581930927, ; 520: System.Web.HttpUtility => 0xcbe0dd1ca5233daf => 152
	i64 14705122255218365489, ; 521: ko\Microsoft.Maui.Controls.resources => 0xcc1316c7b0fb5431 => 309
	i64 14744092281598614090, ; 522: zh-Hans\Microsoft.Maui.Controls.resources => 0xcc9d89d004439a4a => 325
	i64 14792063746108907174, ; 523: Xamarin.Google.Guava.ListenableFuture.dll => 0xcd47f79af9c15ea6 => 285
	i64 14832630590065248058, ; 524: System.Security.Claims => 0xcdd816ef5d6e873a => 118
	i64 14852515768018889994, ; 525: Xamarin.AndroidX.CursorAdapter.dll => 0xce1ebc6625a76d0a => 230
	i64 14889905118082851278, ; 526: GoogleGson.dll => 0xcea391d0969961ce => 177
	i64 14892012299694389861, ; 527: zh-Hant/Microsoft.Maui.Controls.resources.dll => 0xceab0e490a083a65 => 326
	i64 14904040806490515477, ; 528: ar\Microsoft.Maui.Controls.resources => 0xced5ca2604cb2815 => 293
	i64 14912225920358050525, ; 529: System.Security.Principal.Windows => 0xcef2de7759506add => 127
	i64 14935719434541007538, ; 530: System.Text.Encoding.CodePages.dll => 0xcf4655b160b702b2 => 133
	i64 14954917835170835695, ; 531: Microsoft.Extensions.DependencyInjection.Abstractions.dll => 0xcf8a8a895a82ecef => 181
	i64 14984936317414011727, ; 532: System.Net.WebHeaderCollection => 0xcff5302fe54ff34f => 77
	i64 14987728460634540364, ; 533: System.IO.Compression.dll => 0xcfff1ba06622494c => 46
	i64 14988210264188246988, ; 534: Xamarin.AndroidX.DocumentFile => 0xd000d1d307cddbcc => 233
	i64 15015154896917945444, ; 535: System.Net.Security.dll => 0xd0608bd33642dc64 => 73
	i64 15024878362326791334, ; 536: System.Net.Http.Json => 0xd0831743ebf0f4a6 => 63
	i64 15071021337266399595, ; 537: System.Resources.Reader.dll => 0xd127060e7a18a96b => 98
	i64 15076659072870671916, ; 538: System.ObjectModel.dll => 0xd13b0d8c1620662c => 84
	i64 15111608613780139878, ; 539: ms\Microsoft.Maui.Controls.resources => 0xd1b737f831192f66 => 310
	i64 15115185479366240210, ; 540: System.IO.Compression.Brotli.dll => 0xd1c3ed1c1bc467d2 => 43
	i64 15133485256822086103, ; 541: System.Linq.dll => 0xd204f0a9127dd9d7 => 61
	i64 15150743910298169673, ; 542: Xamarin.AndroidX.ProfileInstaller.ProfileInstaller.dll => 0xd2424150783c3149 => 261
	i64 15227001540531775957, ; 543: Microsoft.Extensions.Configuration.Abstractions.dll => 0xd3512d3999b8e9d5 => 179
	i64 15234786388537674379, ; 544: System.Dynamic.Runtime.dll => 0xd36cd580c5be8a8b => 37
	i64 15250465174479574862, ; 545: System.Globalization.Calendars.dll => 0xd3a489469852174e => 40
	i64 15272359115529052076, ; 546: Xamarin.AndroidX.Collection.Ktx => 0xd3f251b2fb4edfac => 223
	i64 15279429628684179188, ; 547: Xamarin.KotlinX.Coroutines.Android.dll => 0xd40b704b1c4c96f4 => 291
	i64 15299439993936780255, ; 548: System.Xml.XPath.dll => 0xd452879d55019bdf => 160
	i64 15338463749992804988, ; 549: System.Resources.Reader => 0xd4dd2b839286f27c => 98
	i64 15370334346939861994, ; 550: Xamarin.AndroidX.Core.dll => 0xd54e65a72c560bea => 228
	i64 15391712275433856905, ; 551: Microsoft.Extensions.DependencyInjection.Abstractions => 0xd59a58c406411f89 => 181
	i64 15526743539506359484, ; 552: System.Text.Encoding.dll => 0xd77a12fc26de2cbc => 135
	i64 15527772828719725935, ; 553: System.Console => 0xd77dbb1e38cd3d6f => 20
	i64 15530465045505749832, ; 554: System.Net.HttpListener.dll => 0xd7874bacc9fdb348 => 65
	i64 15536481058354060254, ; 555: de\Microsoft.Maui.Controls.resources => 0xd79cab34eec75bde => 297
	i64 15541854775306130054, ; 556: System.Security.Cryptography.X509Certificates.dll => 0xd7afc292e8d49286 => 125
	i64 15557562860424774966, ; 557: System.Net.Sockets => 0xd7e790fe7a6dc536 => 75
	i64 15582737692548360875, ; 558: Xamarin.AndroidX.Lifecycle.ViewModelSavedState => 0xd841015ed86f6aab => 252
	i64 15609085926864131306, ; 559: System.dll => 0xd89e9cf3334914ea => 164
	i64 15661133872274321916, ; 560: System.Xml.ReaderWriter.dll => 0xd9578647d4bfb1fc => 156
	i64 15664356999916475676, ; 561: de/Microsoft.Maui.Controls.resources.dll => 0xd962f9b2b6ecd51c => 297
	i64 15710114879900314733, ; 562: Microsoft.Win32.Registry => 0xda058a3f5d096c6d => 5
	i64 15743187114543869802, ; 563: hu/Microsoft.Maui.Controls.resources.dll => 0xda7b09450ae4ef6a => 305
	i64 15755368083429170162, ; 564: System.IO.FileSystem.Primitives => 0xdaa64fcbde529bf2 => 49
	i64 15777549416145007739, ; 565: Xamarin.AndroidX.SlidingPaneLayout.dll => 0xdaf51d99d77eb47b => 267
	i64 15783653065526199428, ; 566: el\Microsoft.Maui.Controls.resources => 0xdb0accd674b1c484 => 298
	i64 15817206913877585035, ; 567: System.Threading.Tasks.dll => 0xdb8201e29086ac8b => 144
	i64 15847085070278954535, ; 568: System.Threading.Channels.dll => 0xdbec27e8f35f8e27 => 139
	i64 15885744048853936810, ; 569: System.Resources.Writer => 0xdc75800bd0b6eaaa => 100
	i64 15928521404965645318, ; 570: Microsoft.Maui.Controls.Compatibility => 0xdd0d79d32c2eec06 => 187
	i64 15934062614519587357, ; 571: System.Security.Cryptography.OpenSsl => 0xdd2129868f45a21d => 123
	i64 15937190497610202713, ; 572: System.Security.Cryptography.Cng => 0xdd2c465197c97e59 => 120
	i64 15963349826457351533, ; 573: System.Threading.Tasks.Extensions => 0xdd893616f748b56d => 142
	i64 15971679995444160383, ; 574: System.Formats.Tar.dll => 0xdda6ce5592a9677f => 39
	i64 16018552496348375205, ; 575: System.Net.NetworkInformation.dll => 0xde4d54a020caa8a5 => 68
	i64 16048255734569022341, ; 576: ExoPlayer.Transformer => 0xdeb6db90339cb385 => 205
	i64 16054465462676478687, ; 577: System.Globalization.Extensions => 0xdecceb47319bdadf => 41
	i64 16069846902195211555, ; 578: ExoPlayer.DataSource.dll => 0xdf03909da841cd23 => 199
	i64 16140845438590403091, ; 579: Music Player => 0xdfffcd6895aa4213 => 0
	i64 16154507427712707110, ; 580: System => 0xe03056ea4e39aa26 => 164
	i64 16219561732052121626, ; 581: System.Net.Security => 0xe1177575db7c781a => 73
	i64 16288847719894691167, ; 582: nb\Microsoft.Maui.Controls.resources => 0xe20d9cb300c12d5f => 311
	i64 16315482530584035869, ; 583: WindowsBase.dll => 0xe26c3ceb1e8d821d => 165
	i64 16321164108206115771, ; 584: Microsoft.Extensions.Logging.Abstractions.dll => 0xe2806c487e7b0bbb => 183
	i64 16337011941688632206, ; 585: System.Security.Principal.Windows.dll => 0xe2b8b9cdc3aa638e => 127
	i64 16361933716545543812, ; 586: Xamarin.AndroidX.ExifInterface.dll => 0xe3114406a52f1e84 => 238
	i64 16423015068819898779, ; 587: Xamarin.Kotlin.StdLib.Jdk8 => 0xe3ea453135e5c19b => 290
	i64 16454459195343277943, ; 588: System.Net.NetworkInformation => 0xe459fb756d988f77 => 68
	i64 16496768397145114574, ; 589: Mono.Android.Export.dll => 0xe4f04b741db987ce => 169
	i64 16579050217386591297, ; 590: Xamarin.Google.Guava.FailureAccess.dll => 0xe6149e5548b0c441 => 284
	i64 16589693266713801121, ; 591: Xamarin.AndroidX.Lifecycle.ViewModel.Ktx.dll => 0xe63a6e214f2a71a1 => 251
	i64 16621146507174665210, ; 592: Xamarin.AndroidX.ConstraintLayout => 0xe6aa2caf87dedbfa => 225
	i64 16648892297579399389, ; 593: CommunityToolkit.Mvvm => 0xe70cbf55c4f508dd => 176
	i64 16649148416072044166, ; 594: Microsoft.Maui.Graphics => 0xe70da84600bb4e86 => 192
	i64 16677317093839702854, ; 595: Xamarin.AndroidX.Navigation.UI => 0xe771bb8960dd8b46 => 259
	i64 16702652415771857902, ; 596: System.ValueTuple => 0xe7cbbde0b0e6d3ee => 151
	i64 16709499819875633724, ; 597: System.IO.Compression.ZipFile => 0xe7e4118e32240a3c => 45
	i64 16737807731308835127, ; 598: System.Runtime.Intrinsics => 0xe848a3736f733137 => 108
	i64 16758309481308491337, ; 599: System.IO.FileSystem.DriveInfo => 0xe89179af15740e49 => 48
	i64 16762783179241323229, ; 600: System.Reflection.TypeExtensions => 0xe8a15e7d0d927add => 96
	i64 16765015072123548030, ; 601: System.Diagnostics.TextWriterTraceListener.dll => 0xe8a94c621bfe717e => 31
	i64 16822611501064131242, ; 602: System.Data.DataSetExtensions => 0xe975ec07bb5412aa => 23
	i64 16833383113903931215, ; 603: mscorlib => 0xe99c30c1484d7f4f => 166
	i64 16856067890322379635, ; 604: System.Data.Common.dll => 0xe9ecc87060889373 => 22
	i64 16890310621557459193, ; 605: System.Text.RegularExpressions.dll => 0xea66700587f088f9 => 138
	i64 16933958494752847024, ; 606: System.Net.WebProxy.dll => 0xeb018187f0f3b4b0 => 78
	i64 16942731696432749159, ; 607: sk\Microsoft.Maui.Controls.resources => 0xeb20acb622a01a67 => 318
	i64 16977952268158210142, ; 608: System.IO.Pipes.AccessControl => 0xeb9dcda2851b905e => 54
	i64 16989020923549080504, ; 609: Xamarin.AndroidX.Lifecycle.ViewModel.Ktx => 0xebc52084add25bb8 => 251
	i64 16998075588627545693, ; 610: Xamarin.AndroidX.Navigation.Fragment => 0xebe54bb02d623e5d => 257
	i64 17008137082415910100, ; 611: System.Collections.NonGeneric => 0xec090a90408c8cd4 => 10
	i64 17024911836938395553, ; 612: Xamarin.AndroidX.Annotation.Experimental.dll => 0xec44a31d250e5fa1 => 214
	i64 17026344819618783825, ; 613: Microsoft.VisualStudio.DesignTools.TapContract.dll => 0xec49ba676cb0a251 => 329
	i64 17031351772568316411, ; 614: Xamarin.AndroidX.Navigation.Common.dll => 0xec5b843380a769fb => 256
	i64 17037200463775726619, ; 615: Xamarin.AndroidX.Legacy.Support.Core.Utils => 0xec704b8e0a78fc1b => 242
	i64 17062143951396181894, ; 616: System.ComponentModel.Primitives => 0xecc8e986518c9786 => 16
	i64 17089008752050867324, ; 617: zh-Hans/Microsoft.Maui.Controls.resources.dll => 0xed285aeb25888c7c => 325
	i64 17118171214553292978, ; 618: System.Threading.Channels => 0xed8ff6060fc420b2 => 139
	i64 17187273293601214786, ; 619: System.ComponentModel.Annotations.dll => 0xee8575ff9aa89142 => 13
	i64 17201328579425343169, ; 620: System.ComponentModel.EventBasedAsync => 0xeeb76534d96c16c1 => 15
	i64 17202182880784296190, ; 621: System.Security.Cryptography.Encoding.dll => 0xeeba6e30627428fe => 122
	i64 17230721278011714856, ; 622: System.Private.Xml.Linq => 0xef1fd1b5c7a72d28 => 87
	i64 17234219099804750107, ; 623: System.Transactions.Local.dll => 0xef2c3ef5e11d511b => 149
	i64 17260702271250283638, ; 624: System.Data.Common => 0xef8a5543bba6bc76 => 22
	i64 17333249706306540043, ; 625: System.Diagnostics.Tracing.dll => 0xf08c12c5bb8b920b => 34
	i64 17338386382517543202, ; 626: System.Net.WebSockets.Client.dll => 0xf09e528d5c6da122 => 79
	i64 17342750010158924305, ; 627: hi\Microsoft.Maui.Controls.resources => 0xf0add33f97ecc211 => 303
	i64 17360349973592121190, ; 628: Xamarin.Google.Crypto.Tink.Android => 0xf0ec5a52686b9f66 => 281
	i64 17375848869554566964, ; 629: ExoPlayer.Database.dll => 0xf1236a7c54ac3734 => 198
	i64 17438153253682247751, ; 630: sk/Microsoft.Maui.Controls.resources.dll => 0xf200c3fe308d7847 => 318
	i64 17470386307322966175, ; 631: System.Threading.Timer => 0xf27347c8d0d5709f => 147
	i64 17472189583225440952, ; 632: ExoPlayer.Transformer.dll => 0xf279afdab46ecab8 => 205
	i64 17509662556995089465, ; 633: System.Net.WebSockets.dll => 0xf2fed1534ea67439 => 80
	i64 17514990004910432069, ; 634: fr\Microsoft.Maui.Controls.resources => 0xf311be9c6f341f45 => 301
	i64 17522591619082469157, ; 635: GoogleGson => 0xf32cc03d27a5bf25 => 177
	i64 17590473451926037903, ; 636: Xamarin.Android.Glide => 0xf41dea67fcfda58f => 207
	i64 17623389608345532001, ; 637: pl\Microsoft.Maui.Controls.resources => 0xf492db79dfbef661 => 313
	i64 17627500474728259406, ; 638: System.Globalization => 0xf4a176498a351f4e => 42
	i64 17685921127322830888, ; 639: System.Diagnostics.Debug.dll => 0xf571038fafa74828 => 26
	i64 17702523067201099846, ; 640: zh-HK/Microsoft.Maui.Controls.resources.dll => 0xf5abfef008ae1846 => 324
	i64 17704177640604968747, ; 641: Xamarin.AndroidX.Loader => 0xf5b1dfc36cac272b => 253
	i64 17710060891934109755, ; 642: Xamarin.AndroidX.Lifecycle.ViewModel => 0xf5c6c68c9e45303b => 250
	i64 17712670374920797664, ; 643: System.Runtime.InteropServices.dll => 0xf5d00bdc38bd3de0 => 107
	i64 17777860260071588075, ; 644: System.Runtime.Numerics.dll => 0xf6b7a5b72419c0eb => 110
	i64 17838668724098252521, ; 645: System.Buffers.dll => 0xf78faeb0f5bf3ee9 => 7
	i64 17891337867145587222, ; 646: Xamarin.Jetbrains.Annotations => 0xf84accff6fb52a16 => 286
	i64 17928294245072900555, ; 647: System.IO.Compression.FileSystem.dll => 0xf8ce18a0b24011cb => 44
	i64 17992315986609351877, ; 648: System.Xml.XmlDocument.dll => 0xf9b18c0ffc6eacc5 => 161
	i64 18025913125965088385, ; 649: System.Threading => 0xfa28e87b91334681 => 148
	i64 18070190158559153715, ; 650: ExoPlayer.Rtsp.dll => 0xfac6363590ad8e33 => 203
	i64 18099568558057551825, ; 651: nl/Microsoft.Maui.Controls.resources.dll => 0xfb2e95b53ad977d1 => 312
	i64 18116111925905154859, ; 652: Xamarin.AndroidX.Arch.Core.Runtime => 0xfb695bd036cb632b => 219
	i64 18121036031235206392, ; 653: Xamarin.AndroidX.Navigation.Common => 0xfb7ada42d3d42cf8 => 256
	i64 18146411883821974900, ; 654: System.Formats.Asn1.dll => 0xfbd50176eb22c574 => 38
	i64 18146811631844267958, ; 655: System.ComponentModel.EventBasedAsync.dll => 0xfbd66d08820117b6 => 15
	i64 18225059387460068507, ; 656: System.Threading.ThreadPool.dll => 0xfcec6af3cff4a49b => 146
	i64 18245806341561545090, ; 657: System.Collections.Concurrent.dll => 0xfd3620327d587182 => 8
	i64 18260797123374478311, ; 658: Xamarin.AndroidX.Emoji2 => 0xfd6b623bde35f3e7 => 236
	i64 18305135509493619199, ; 659: Xamarin.AndroidX.Navigation.Runtime.dll => 0xfe08e7c2d8c199ff => 258
	i64 18318849532986632368, ; 660: System.Security.dll => 0xfe39a097c37fa8b0 => 130
	i64 18324163916253801303, ; 661: it\Microsoft.Maui.Controls.resources => 0xfe4c81ff0a56ab57 => 307
	i64 18380184030268848184, ; 662: Xamarin.AndroidX.VersionedParcelable => 0xff1387fe3e7b7838 => 274
	i64 18439108438687598470 ; 663: System.Reflection.Metadata.dll => 0xffe4df6e2ee1c786 => 94
], align 8

@assembly_image_cache_indices = dso_local local_unnamed_addr constant [664 x i32] [
	i32 235, ; 0
	i32 186, ; 1
	i32 171, ; 2
	i32 191, ; 3
	i32 58, ; 4
	i32 222, ; 5
	i32 151, ; 6
	i32 264, ; 7
	i32 330, ; 8
	i32 267, ; 9
	i32 229, ; 10
	i32 132, ; 11
	i32 329, ; 12
	i32 56, ; 13
	i32 266, ; 14
	i32 300, ; 15
	i32 95, ; 16
	i32 248, ; 17
	i32 129, ; 18
	i32 145, ; 19
	i32 223, ; 20
	i32 18, ; 21
	i32 303, ; 22
	i32 234, ; 23
	i32 249, ; 24
	i32 150, ; 25
	i32 197, ; 26
	i32 104, ; 27
	i32 95, ; 28
	i32 279, ; 29
	i32 311, ; 30
	i32 36, ; 31
	i32 28, ; 32
	i32 218, ; 33
	i32 257, ; 34
	i32 50, ; 35
	i32 115, ; 36
	i32 70, ; 37
	i32 188, ; 38
	i32 65, ; 39
	i32 170, ; 40
	i32 145, ; 41
	i32 309, ; 42
	i32 278, ; 43
	i32 217, ; 44
	i32 252, ; 45
	i32 242, ; 46
	i32 40, ; 47
	i32 89, ; 48
	i32 81, ; 49
	i32 66, ; 50
	i32 62, ; 51
	i32 86, ; 52
	i32 216, ; 53
	i32 106, ; 54
	i32 299, ; 55
	i32 264, ; 56
	i32 102, ; 57
	i32 35, ; 58
	i32 213, ; 59
	i32 321, ; 60
	i32 266, ; 61
	i32 189, ; 62
	i32 176, ; 63
	i32 321, ; 64
	i32 119, ; 65
	i32 250, ; 66
	i32 295, ; 67
	i32 175, ; 68
	i32 313, ; 69
	i32 142, ; 70
	i32 141, ; 71
	i32 289, ; 72
	i32 53, ; 73
	i32 35, ; 74
	i32 141, ; 75
	i32 210, ; 76
	i32 220, ; 77
	i32 184, ; 78
	i32 234, ; 79
	i32 8, ; 80
	i32 14, ; 81
	i32 317, ; 82
	i32 263, ; 83
	i32 51, ; 84
	i32 245, ; 85
	i32 136, ; 86
	i32 101, ; 87
	i32 203, ; 88
	i32 227, ; 89
	i32 273, ; 90
	i32 116, ; 91
	i32 211, ; 92
	i32 163, ; 93
	i32 320, ; 94
	i32 166, ; 95
	i32 67, ; 96
	i32 180, ; 97
	i32 295, ; 98
	i32 80, ; 99
	i32 101, ; 100
	i32 268, ; 101
	i32 330, ; 102
	i32 117, ; 103
	i32 300, ; 104
	i32 280, ; 105
	i32 78, ; 106
	i32 279, ; 107
	i32 328, ; 108
	i32 114, ; 109
	i32 121, ; 110
	i32 48, ; 111
	i32 194, ; 112
	i32 128, ; 113
	i32 243, ; 114
	i32 214, ; 115
	i32 82, ; 116
	i32 110, ; 117
	i32 75, ; 118
	i32 292, ; 119
	i32 191, ; 120
	i32 53, ; 121
	i32 270, ; 122
	i32 178, ; 123
	i32 69, ; 124
	i32 269, ; 125
	i32 83, ; 126
	i32 172, ; 127
	i32 315, ; 128
	i32 116, ; 129
	i32 179, ; 130
	i32 156, ; 131
	i32 178, ; 132
	i32 208, ; 133
	i32 167, ; 134
	i32 262, ; 135
	i32 235, ; 136
	i32 182, ; 137
	i32 32, ; 138
	i32 189, ; 139
	i32 122, ; 140
	i32 72, ; 141
	i32 62, ; 142
	i32 161, ; 143
	i32 113, ; 144
	i32 88, ; 145
	i32 187, ; 146
	i32 326, ; 147
	i32 105, ; 148
	i32 18, ; 149
	i32 146, ; 150
	i32 118, ; 151
	i32 58, ; 152
	i32 229, ; 153
	i32 17, ; 154
	i32 52, ; 155
	i32 92, ; 156
	i32 328, ; 157
	i32 323, ; 158
	i32 55, ; 159
	i32 327, ; 160
	i32 129, ; 161
	i32 152, ; 162
	i32 41, ; 163
	i32 92, ; 164
	i32 274, ; 165
	i32 50, ; 166
	i32 293, ; 167
	i32 162, ; 168
	i32 13, ; 169
	i32 247, ; 170
	i32 211, ; 171
	i32 269, ; 172
	i32 36, ; 173
	i32 67, ; 174
	i32 109, ; 175
	i32 212, ; 176
	i32 99, ; 177
	i32 99, ; 178
	i32 11, ; 179
	i32 11, ; 180
	i32 254, ; 181
	i32 25, ; 182
	i32 128, ; 183
	i32 206, ; 184
	i32 76, ; 185
	i32 246, ; 186
	i32 109, ; 187
	i32 255, ; 188
	i32 273, ; 189
	i32 206, ; 190
	i32 271, ; 191
	i32 106, ; 192
	i32 2, ; 193
	i32 26, ; 194
	i32 225, ; 195
	i32 157, ; 196
	i32 319, ; 197
	i32 21, ; 198
	i32 322, ; 199
	i32 49, ; 200
	i32 43, ; 201
	i32 126, ; 202
	i32 215, ; 203
	i32 59, ; 204
	i32 119, ; 205
	i32 276, ; 206
	i32 204, ; 207
	i32 238, ; 208
	i32 224, ; 209
	i32 3, ; 210
	i32 244, ; 211
	i32 265, ; 212
	i32 38, ; 213
	i32 124, ; 214
	i32 316, ; 215
	i32 265, ; 216
	i32 316, ; 217
	i32 137, ; 218
	i32 149, ; 219
	i32 85, ; 220
	i32 90, ; 221
	i32 199, ; 222
	i32 248, ; 223
	i32 331, ; 224
	i32 245, ; 225
	i32 304, ; 226
	i32 220, ; 227
	i32 231, ; 228
	i32 277, ; 229
	i32 185, ; 230
	i32 282, ; 231
	i32 246, ; 232
	i32 197, ; 233
	i32 133, ; 234
	i32 96, ; 235
	i32 3, ; 236
	i32 312, ; 237
	i32 105, ; 238
	i32 315, ; 239
	i32 33, ; 240
	i32 154, ; 241
	i32 158, ; 242
	i32 155, ; 243
	i32 82, ; 244
	i32 240, ; 245
	i32 143, ; 246
	i32 87, ; 247
	i32 19, ; 248
	i32 241, ; 249
	i32 198, ; 250
	i32 51, ; 251
	i32 210, ; 252
	i32 319, ; 253
	i32 61, ; 254
	i32 54, ; 255
	i32 4, ; 256
	i32 97, ; 257
	i32 209, ; 258
	i32 17, ; 259
	i32 155, ; 260
	i32 84, ; 261
	i32 194, ; 262
	i32 29, ; 263
	i32 45, ; 264
	i32 64, ; 265
	i32 66, ; 266
	i32 310, ; 267
	i32 172, ; 268
	i32 249, ; 269
	i32 1, ; 270
	i32 287, ; 271
	i32 47, ; 272
	i32 24, ; 273
	i32 217, ; 274
	i32 201, ; 275
	i32 165, ; 276
	i32 108, ; 277
	i32 200, ; 278
	i32 12, ; 279
	i32 243, ; 280
	i32 63, ; 281
	i32 27, ; 282
	i32 23, ; 283
	i32 93, ; 284
	i32 168, ; 285
	i32 12, ; 286
	i32 291, ; 287
	i32 192, ; 288
	i32 29, ; 289
	i32 103, ; 290
	i32 14, ; 291
	i32 126, ; 292
	i32 226, ; 293
	i32 259, ; 294
	i32 91, ; 295
	i32 247, ; 296
	i32 9, ; 297
	i32 86, ; 298
	i32 237, ; 299
	i32 173, ; 300
	i32 271, ; 301
	i32 314, ; 302
	i32 71, ; 303
	i32 168, ; 304
	i32 1, ; 305
	i32 258, ; 306
	i32 5, ; 307
	i32 314, ; 308
	i32 44, ; 309
	i32 202, ; 310
	i32 27, ; 311
	i32 288, ; 312
	i32 158, ; 313
	i32 261, ; 314
	i32 112, ; 315
	i32 324, ; 316
	i32 121, ; 317
	i32 204, ; 318
	i32 276, ; 319
	i32 216, ; 320
	i32 159, ; 321
	i32 131, ; 322
	i32 281, ; 323
	i32 57, ; 324
	i32 138, ; 325
	i32 83, ; 326
	i32 30, ; 327
	i32 227, ; 328
	i32 10, ; 329
	i32 255, ; 330
	i32 196, ; 331
	i32 278, ; 332
	i32 171, ; 333
	i32 224, ; 334
	i32 150, ; 335
	i32 94, ; 336
	i32 237, ; 337
	i32 60, ; 338
	i32 196, ; 339
	i32 190, ; 340
	i32 157, ; 341
	i32 299, ; 342
	i32 184, ; 343
	i32 64, ; 344
	i32 88, ; 345
	i32 193, ; 346
	i32 79, ; 347
	i32 47, ; 348
	i32 188, ; 349
	i32 195, ; 350
	i32 143, ; 351
	i32 296, ; 352
	i32 289, ; 353
	i32 231, ; 354
	i32 74, ; 355
	i32 91, ; 356
	i32 327, ; 357
	i32 286, ; 358
	i32 135, ; 359
	i32 90, ; 360
	i32 270, ; 361
	i32 292, ; 362
	i32 228, ; 363
	i32 294, ; 364
	i32 112, ; 365
	i32 42, ; 366
	i32 159, ; 367
	i32 4, ; 368
	i32 103, ; 369
	i32 70, ; 370
	i32 60, ; 371
	i32 39, ; 372
	i32 218, ; 373
	i32 173, ; 374
	i32 153, ; 375
	i32 56, ; 376
	i32 34, ; 377
	i32 183, ; 378
	i32 190, ; 379
	i32 215, ; 380
	i32 21, ; 381
	i32 163, ; 382
	i32 282, ; 383
	i32 195, ; 384
	i32 305, ; 385
	i32 280, ; 386
	i32 275, ; 387
	i32 140, ; 388
	i32 308, ; 389
	i32 185, ; 390
	i32 89, ; 391
	i32 147, ; 392
	i32 230, ; 393
	i32 162, ; 394
	i32 175, ; 395
	i32 193, ; 396
	i32 260, ; 397
	i32 6, ; 398
	i32 169, ; 399
	i32 31, ; 400
	i32 107, ; 401
	i32 240, ; 402
	i32 306, ; 403
	i32 275, ; 404
	i32 182, ; 405
	i32 213, ; 406
	i32 268, ; 407
	i32 167, ; 408
	i32 241, ; 409
	i32 200, ; 410
	i32 140, ; 411
	i32 302, ; 412
	i32 59, ; 413
	i32 144, ; 414
	i32 81, ; 415
	i32 74, ; 416
	i32 130, ; 417
	i32 25, ; 418
	i32 7, ; 419
	i32 93, ; 420
	i32 272, ; 421
	i32 137, ; 422
	i32 207, ; 423
	i32 113, ; 424
	i32 9, ; 425
	i32 104, ; 426
	i32 174, ; 427
	i32 19, ; 428
	i32 239, ; 429
	i32 253, ; 430
	i32 331, ; 431
	i32 233, ; 432
	i32 33, ; 433
	i32 221, ; 434
	i32 46, ; 435
	i32 307, ; 436
	i32 30, ; 437
	i32 222, ; 438
	i32 57, ; 439
	i32 134, ; 440
	i32 114, ; 441
	i32 277, ; 442
	i32 320, ; 443
	i32 290, ; 444
	i32 55, ; 445
	i32 186, ; 446
	i32 6, ; 447
	i32 77, ; 448
	i32 232, ; 449
	i32 111, ; 450
	i32 236, ; 451
	i32 102, ; 452
	i32 294, ; 453
	i32 308, ; 454
	i32 170, ; 455
	i32 115, ; 456
	i32 302, ; 457
	i32 201, ; 458
	i32 272, ; 459
	i32 284, ; 460
	i32 226, ; 461
	i32 76, ; 462
	i32 285, ; 463
	i32 85, ; 464
	i32 287, ; 465
	i32 322, ; 466
	i32 219, ; 467
	i32 323, ; 468
	i32 306, ; 469
	i32 262, ; 470
	i32 160, ; 471
	i32 2, ; 472
	i32 232, ; 473
	i32 24, ; 474
	i32 212, ; 475
	i32 32, ; 476
	i32 117, ; 477
	i32 37, ; 478
	i32 16, ; 479
	i32 301, ; 480
	i32 52, ; 481
	i32 304, ; 482
	i32 288, ; 483
	i32 283, ; 484
	i32 20, ; 485
	i32 123, ; 486
	i32 154, ; 487
	i32 239, ; 488
	i32 283, ; 489
	i32 202, ; 490
	i32 0, ; 491
	i32 131, ; 492
	i32 296, ; 493
	i32 221, ; 494
	i32 148, ; 495
	i32 208, ; 496
	i32 120, ; 497
	i32 28, ; 498
	i32 132, ; 499
	i32 100, ; 500
	i32 134, ; 501
	i32 260, ; 502
	i32 153, ; 503
	i32 97, ; 504
	i32 125, ; 505
	i32 209, ; 506
	i32 69, ; 507
	i32 72, ; 508
	i32 317, ; 509
	i32 244, ; 510
	i32 263, ; 511
	i32 298, ; 512
	i32 136, ; 513
	i32 174, ; 514
	i32 124, ; 515
	i32 71, ; 516
	i32 111, ; 517
	i32 254, ; 518
	i32 180, ; 519
	i32 152, ; 520
	i32 309, ; 521
	i32 325, ; 522
	i32 285, ; 523
	i32 118, ; 524
	i32 230, ; 525
	i32 177, ; 526
	i32 326, ; 527
	i32 293, ; 528
	i32 127, ; 529
	i32 133, ; 530
	i32 181, ; 531
	i32 77, ; 532
	i32 46, ; 533
	i32 233, ; 534
	i32 73, ; 535
	i32 63, ; 536
	i32 98, ; 537
	i32 84, ; 538
	i32 310, ; 539
	i32 43, ; 540
	i32 61, ; 541
	i32 261, ; 542
	i32 179, ; 543
	i32 37, ; 544
	i32 40, ; 545
	i32 223, ; 546
	i32 291, ; 547
	i32 160, ; 548
	i32 98, ; 549
	i32 228, ; 550
	i32 181, ; 551
	i32 135, ; 552
	i32 20, ; 553
	i32 65, ; 554
	i32 297, ; 555
	i32 125, ; 556
	i32 75, ; 557
	i32 252, ; 558
	i32 164, ; 559
	i32 156, ; 560
	i32 297, ; 561
	i32 5, ; 562
	i32 305, ; 563
	i32 49, ; 564
	i32 267, ; 565
	i32 298, ; 566
	i32 144, ; 567
	i32 139, ; 568
	i32 100, ; 569
	i32 187, ; 570
	i32 123, ; 571
	i32 120, ; 572
	i32 142, ; 573
	i32 39, ; 574
	i32 68, ; 575
	i32 205, ; 576
	i32 41, ; 577
	i32 199, ; 578
	i32 0, ; 579
	i32 164, ; 580
	i32 73, ; 581
	i32 311, ; 582
	i32 165, ; 583
	i32 183, ; 584
	i32 127, ; 585
	i32 238, ; 586
	i32 290, ; 587
	i32 68, ; 588
	i32 169, ; 589
	i32 284, ; 590
	i32 251, ; 591
	i32 225, ; 592
	i32 176, ; 593
	i32 192, ; 594
	i32 259, ; 595
	i32 151, ; 596
	i32 45, ; 597
	i32 108, ; 598
	i32 48, ; 599
	i32 96, ; 600
	i32 31, ; 601
	i32 23, ; 602
	i32 166, ; 603
	i32 22, ; 604
	i32 138, ; 605
	i32 78, ; 606
	i32 318, ; 607
	i32 54, ; 608
	i32 251, ; 609
	i32 257, ; 610
	i32 10, ; 611
	i32 214, ; 612
	i32 329, ; 613
	i32 256, ; 614
	i32 242, ; 615
	i32 16, ; 616
	i32 325, ; 617
	i32 139, ; 618
	i32 13, ; 619
	i32 15, ; 620
	i32 122, ; 621
	i32 87, ; 622
	i32 149, ; 623
	i32 22, ; 624
	i32 34, ; 625
	i32 79, ; 626
	i32 303, ; 627
	i32 281, ; 628
	i32 198, ; 629
	i32 318, ; 630
	i32 147, ; 631
	i32 205, ; 632
	i32 80, ; 633
	i32 301, ; 634
	i32 177, ; 635
	i32 207, ; 636
	i32 313, ; 637
	i32 42, ; 638
	i32 26, ; 639
	i32 324, ; 640
	i32 253, ; 641
	i32 250, ; 642
	i32 107, ; 643
	i32 110, ; 644
	i32 7, ; 645
	i32 286, ; 646
	i32 44, ; 647
	i32 161, ; 648
	i32 148, ; 649
	i32 203, ; 650
	i32 312, ; 651
	i32 219, ; 652
	i32 256, ; 653
	i32 38, ; 654
	i32 15, ; 655
	i32 146, ; 656
	i32 8, ; 657
	i32 236, ; 658
	i32 258, ; 659
	i32 130, ; 660
	i32 307, ; 661
	i32 274, ; 662
	i32 94 ; 663
], align 4

@marshal_methods_number_of_classes = dso_local local_unnamed_addr constant i32 0, align 4

@marshal_methods_class_cache = dso_local local_unnamed_addr global [0 x %struct.MarshalMethodsManagedClass] zeroinitializer, align 8

; Names of classes in which marshal methods reside
@mm_class_names = dso_local local_unnamed_addr constant [0 x ptr] zeroinitializer, align 8

@mm_method_names = dso_local local_unnamed_addr constant [1 x %struct.MarshalMethodName] [
	%struct.MarshalMethodName {
		i64 0, ; id 0x0; name: 
		ptr @.MarshalMethodName.0_name; char* name
	} ; 0
], align 8

; get_function_pointer (uint32_t mono_image_index, uint32_t class_index, uint32_t method_token, void*& target_ptr)
@get_function_pointer = internal dso_local unnamed_addr global ptr null, align 8

; Functions

; Function attributes: "min-legal-vector-width"="0" mustprogress nofree norecurse nosync "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8" uwtable willreturn
define void @xamarin_app_init(ptr nocapture noundef readnone %env, ptr noundef %fn) local_unnamed_addr #0
{
	%fnIsNull = icmp eq ptr %fn, null
	br i1 %fnIsNull, label %1, label %2

1: ; preds = %0
	%putsResult = call noundef i32 @puts(ptr @.str.0)
	call void @abort()
	unreachable 

2: ; preds = %1, %0
	store ptr %fn, ptr @get_function_pointer, align 8, !tbaa !3
	ret void
}

; Strings
@.str.0 = private unnamed_addr constant [40 x i8] c"get_function_pointer MUST be specified\0A\00", align 1

;MarshalMethodName
@.MarshalMethodName.0_name = private unnamed_addr constant [1 x i8] c"\00", align 1

; External functions

; Function attributes: noreturn "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8"
declare void @abort() local_unnamed_addr #2

; Function attributes: nofree nounwind
declare noundef i32 @puts(ptr noundef) local_unnamed_addr #1
attributes #0 = { "min-legal-vector-width"="0" mustprogress nofree norecurse nosync "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fix-cortex-a53-835769,+neon,+outline-atomics,+v8a" uwtable willreturn }
attributes #1 = { nofree nounwind }
attributes #2 = { noreturn "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fix-cortex-a53-835769,+neon,+outline-atomics,+v8a" }

; Metadata
!llvm.module.flags = !{!0, !1, !7, !8, !9, !10}
!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!llvm.ident = !{!2}
!2 = !{!"Xamarin.Android remotes/origin/release/8.0.4xx @ 82d8938cf80f6d5fa6c28529ddfbdb753d805ab4"}
!3 = !{!4, !4, i64 0}
!4 = !{!"any pointer", !5, i64 0}
!5 = !{!"omnipotent char", !6, i64 0}
!6 = !{!"Simple C++ TBAA"}
!7 = !{i32 1, !"branch-target-enforcement", i32 0}
!8 = !{i32 1, !"sign-return-address", i32 0}
!9 = !{i32 1, !"sign-return-address-all", i32 0}
!10 = !{i32 1, !"sign-return-address-with-bkey", i32 0}
