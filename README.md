# homebrew-lucin

Homebrew tap for [Lucin](https://github.com/Madhav2310/lucinlabs), a static
security scanner for AI agents.

```bash
brew tap Madhav2310/lucin
brew install lucin
lucin scan ./my-agent/
```

The formula installs Lucin into an isolated virtualenv (via `pip`, resolving
the same package published to PyPI) so it doesn't collide with any other
Python environment on your system.
