# @cleanuidev/watermelondb

> **This is an unofficial fork of [WatermelonDB](https://github.com/Nozbe/WatermelonDB) by
> [Nozbe](https://github.com/Nozbe). We are not the authors of WatermelonDB.**
> All credit goes to the original authors and contributors.
> This package is not affiliated with, endorsed by, or supported by Nozbe.

This fork only contains fixes so WatermelonDB works with the latest React Native and Expo
(React Native 0.88 / New Architecture, Expo SDK 58). We made it for our own projects.
The fixes have also been submitted to the original project.

**We do not commit to maintaining this fork.** For documentation, issues, and the full source,
see the original project:

- Repository: https://github.com/Nozbe/WatermelonDB
- Documentation: https://watermelondb.dev

Once the official `@nozbe/watermelondb` package includes these fixes, switch back to it.

## What's changed

- **iOS:** JSI works in React Native's bridgeless mode (`RCTCxxBridge` is gone in RN 0.88)
- **Android:** builds with Android Gradle Plugin 8+. The JSI module links against React Native's
  JSI through Prefab.
- **Expo:** built-in config plugin, so no manual native setup is needed

## Installation

Install it under the original package name, so your imports (and the original docs) work unchanged:

```sh
npm install @nozbe/watermelondb@npm:@cleanuidev/watermelondb
```

Then follow the [original installation guide](https://watermelondb.dev/docs/Installation).

### Expo

Add the config plugin to `app.json` (Expo Go is not supported; use a development build):

```json
{
  "expo": {
    "plugins": ["@nozbe/watermelondb"]
  }
}
```

To skip the Android JSI setup, use `["@nozbe/watermelondb", { "jsi": false }]`.

## License

MIT. Original work © Nozbe. See [LICENSE](./LICENSE).
