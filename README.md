# Moyo

An Arabic-first, bilingual Flutter prototype for interest-based social audio rooms. Its visual identity uses midnight navy, warm terracotta, muted gold, and mint accents.

## Run

Install Flutter 3.27 or newer. This workspace contains the Dart app source but does not yet have generated Android/iOS platform folders. From the project root, run:

```sh
flutter create --platforms=android,ios --project-name moyo .
flutter pub get
flutter run
```

Select an available simulator or connected device when prompted.

## Included prototype flows

- Demo sign-in/create-account screen and Arabic RTL / English LTR switching.
- Arabic-first discovery with topic tribe filters.
- Join or leave tribes locally; joined tribes appear on the profile with a demo member rank.
- Create a local demo room and enter a room from its listing.
- Room controls for mute, raise hand, local text chat, and animated wave moods.
- Select an ambience label for the room preview.
- Demo room-report flow with confirmation; reports are not transmitted or reviewed.
- Browse sample voice-wall cards and toggle preview state.
- Profile page showing planned AI noise suppression status.

## Not connected yet

Room listings, listener counts, tribe counts, and voice-wall entries are sample data. Mute, chat, ambience, reactions, reports, tribe memberships, and member rank only change local UI state; they do not access a microphone, play audio, or communicate with other users. Sign-in does not authenticate or store credentials. Persistent tribe ranks, AI noise suppression, moderation, and notifications are not implemented.

## Suggested implementation roadmap

1. Choose LiveKit or Agora and integrate authenticated room tokens through a NestJS API.
2. Add PostgreSQL persistence for accounts, rooms, tribes, memberships, and moderation reports; use Redis for ephemeral room presence.
3. Add real room chat, audio snippets, and Firebase Cloud Messaging notifications.
4. Evaluate provider noise suppression, then add moderation/reporting workflows before any automated content review.
5. Run a closed beta, measure audio quality and room retention, and only then scope monetization and interactive games.

Deploy the API and voice infrastructure to AWS or Google Cloud only after provider, region, privacy, and operational requirements are decided. Do not present roadmap items or prototype controls as production services.

## Codemagic iOS unsigned build

The repository includes `codemagic.yaml` with a local-configured workflow named `Moyo iOS Unsigned IPA`.

### Prepare the project

1. Create or open a GitHub/GitLab repository.
2. Commit and push the project, including `codemagic.yaml`.
3. In Codemagic, add the repository and open **Workflows**.
4. Select `Moyo iOS Unsigned IPA` and start a build.
5. Download `build/Moyo_unsigned.ipa` from the build artifacts.

The workflow installs Flutter and Xcode on a macOS runner, runs analysis/tests, builds Release for iOS without codesigning, and packages `Runner.app` into an unsigned IPA.

No Apple signing certificates or provisioning profiles are required for this unsigned workflow. The resulting IPA cannot be installed on a normal iPhone without later signing.
