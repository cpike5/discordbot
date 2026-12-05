using FluentAssertions;

namespace DiscordBot.Tests.Bot.Styles;

/// <summary>
/// UI prototypes (<c>docs/prototypes/</c>) take their tokens from <c>docs/prototypes/css/tokens.css</c>,
/// which carries a verbatim copy of the theme blocks in <c>site.css</c>. A prototype approved against
/// stale tokens is approved in colours the product does not have, so drift fails here.
/// </summary>
public class PrototypeTokensTests
{
    [Theory]
    [InlineData(":root {")]
    [InlineData("[data-theme=\"purple-dusk\"] {")]
    public void PrototypeTokensCopyTheLiveThemeBlock(string opener)
    {
        var root = RepositoryRoot();
        var site = Normalise(File.ReadAllText(Path.Combine(root, "src", "DiscordBot.Bot", "wwwroot", "css", "site.css")));
        var prototype = Normalise(File.ReadAllText(Path.Combine(root, "docs", "prototypes", "css", "tokens.css")));

        prototype.Should().Contain(Block(site, opener),
            $"docs/prototypes/css/tokens.css must carry site.css's `{opener}` block unchanged; copy it across");
    }

    private static string Normalise(string css) => css.Replace("\r\n", "\n");

    private static string Block(string css, string opener)
    {
        var start = css.IndexOf(opener, StringComparison.Ordinal);
        start.Should().BeGreaterThanOrEqualTo(0, $"site.css must contain a `{opener}` block");
        var end = css.IndexOf("\n}", start, StringComparison.Ordinal);
        return css[start..(end + 2)];
    }

    private static string RepositoryRoot()
    {
        var directory = new DirectoryInfo(AppContext.BaseDirectory);

        while (directory is not null && !File.Exists(Path.Combine(directory.FullName, "DiscordBot.sln")))
        {
            directory = directory.Parent;
        }

        directory.Should().NotBeNull("the tests must be able to find the repository they are testing");

        return directory!.FullName;
    }
}
