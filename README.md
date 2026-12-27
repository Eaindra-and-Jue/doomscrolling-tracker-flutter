# Stillwater Flutter app

## Project structure

The app is organized by feature. Shared app setup lives in `app/`; each feature
owns its own screens and, when needed, its state and backend code.

```text
lib/
  main.dart                         Starts Riverpod's ProviderScope
  app/
    app.dart                        Creates MaterialApp.router
    router.dart                     Defines routes with go_router
    theme.dart                      Defines colors and typography
    theme_mode_controller.dart      App-wide appearance state
    shell/app_shell.dart            Mobile bottom bar / wider-screen rail
  features/
    home/presentation/              Today screen
    applications/presentation/      Apps screen
    profile/presentation/            Profile screen and appearance control
```

Only create a layer when a feature has code for it. Theme mode lives in `app/`
because it changes the whole application; Profile only provides the control.
The current Today and Apps screens do not need repositories or API clients yet.

### Where future code goes

When login and forgot-password are implemented, keep them together under
`features/auth/`. A feature that talks to the backend may use these layers:

```text
lib/
  core/
    network/                        HTTP configuration shared by features
    storage/                        Secure storage shared by features
    errors/                         Shared error types, if needed
  features/
    auth/
      presentation/                  Login and forgot-password screens/widgets
      application/                   Riverpod auth state and actions
      domain/                        User model and repository contract
      data/                          API calls, JSON models, repository implementation
```

`presentation/` displays UI and reads state. `application/` coordinates what
the feature does. `domain/` describes the app's own concepts and contracts.
`data/` handles external data such as backend responses. `core/` is for code
actually shared by multiple features, not a place for feature-specific code.

The future folders above are a guide, not files already implemented. Add them
as the login and recovery features need them; avoid empty placeholder layers.
