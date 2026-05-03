using Microsoft.Owin;
using Owin;

[assembly: OwinStartupAttribute(typeof(MyQuizPlatform.Startup))]
namespace MyQuizPlatform
{
    public partial class Startup {
        public void Configuration(IAppBuilder app) {
            ConfigureAuth(app);
        }
    }
}
