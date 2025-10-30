using Microsoft.AspNetCore.Components.Web;
using Microsoft.AspNetCore.Components.WebAssembly.Hosting;

namespace BlazorApp1
{
	public class Program
	{
		public static async Task Main (string[] args)
		{
			var builder = WebAssemblyHostBuilder.CreateDefault(args);
			builder.RootComponents.Add<App>("#app");
			builder.RootComponents.Add<HeadOutlet>("head::after");

			builder.Services.AddScoped(sp => new HttpClient { BaseAddress = new Uri(builder.HostEnvironment.BaseAddress) });

			var build = builder.Build();
			Renderer = new(build.Services, new LoggerFactory());
			await build.RunAsync();
		}

		public static HtmlRenderer? Renderer
		{
			get;
			private set;
		}
	}
}
