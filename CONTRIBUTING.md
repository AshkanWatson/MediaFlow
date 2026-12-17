# Contributing to MediaFlow

Thank you for your interest in contributing to **MediaFlow**! 🎉  
This project is **open for contributions** but is **non-commercial**.  
We welcome pull requests, feature ideas, and bug fixes.

---

## 📌 Code of Conduct

By contributing, you agree to:

- Be respectful and professional to all contributors.
- Keep discussions constructive and focused on the project.
- Avoid submitting or suggesting commercial forks.

---

## 🛠 How to Contribute

### 1. Fork the Repository

1. Click the **Fork** button on GitHub.
2. Clone your fork to your local machine:

   ```bash
   git clone https://github.com/AshkanWatson/MediaFlow.git
   cd MediaFlow```

### 2. Create a Feature Branch

Create a new branch for your changes:
```git checkout -b feature/your-feature-name```

### 3. Make Your Changes

- Add your feature or bug fix.
- Follow Flutter & Python best practices (backend: `cd backend && python -m pytest -q`; see docs/BACKEND.md for adding an extractor).
- Make sure the project still builds and runs.

### 4. Commit Your Changes

Use clear and descriptive commit messages:
```git commit -m "Add: TikTok downloader integration"```

### 5. Push to Your Fork & Open a PR

Push your branch to your forked repo:
```git push origin feature/your-feature-name```
Then open a Pull Request to the main MediaFlow repo.

## ✅ Contribution Guidelines

- Keep PRs focused and small – 1 feature/fix per PR is preferred.
- Update the README.md if your contribution adds new features.
- Ensure your code follows Flutter & Python formatting standards.
- Test your changes before submitting.

## 🤖 Continuous Integration

Every push to `main` and every pull request runs the **CI** workflow:

| Job | What it checks |
|-----|----------------|
| Release check | `version:` in `pubspec.yaml` is valid semver, and whether it is already tagged |
| Flutter | `flutter pub get --enforce-lockfile`, `flutter analyze` (warnings fail), `flutter test` |
| Backend | `pytest` on Python 3.11 and 3.13, with ffmpeg installed |
| Docker | backend image builds and answers `/healthz` |
| Build | Android APK, Windows installer, macOS DMG, Linux AppImage all build |

Run the same checks locally before opening a PR:

```bash
flutter analyze --no-fatal-infos && flutter test
cd backend && python -m pytest -q
```

CI pins Flutter **3.50.0**. If you use another Flutter version, don't commit the `pubspec.lock` changes it makes.

## 🚀 Releasing (maintainers)

1. Bump `version:` in `pubspec.yaml` (e.g. `1.4.0+5` → the release is `v1.4.0`) and merge to `main`.
2. Tag the merge commit and push the tag:

   ```bash
   git checkout main && git pull
   git tag v1.4.0
   git push origin v1.4.0
   ```

3. The **Release** workflow checks that the tag matches `pubspec.yaml` and is on `main`, runs all tests,
   builds every platform, and publishes a GitHub Release with generated notes, `SHA256SUMS.txt`, and the
   backend image at `ghcr.io/ashkanwatson/mediaflow-backend`.
   Tags like `v1.4.0-beta.1` are published as **pre-releases**.

To test the whole pipeline without publishing, run **Actions → Release → Run workflow** (dry run).

### Android signing secrets

Required before the first release: a tag push fails early without them, because debug-signed APKs can't be
updated from one release to the next. CI and dry-run builds work without them.
Add them under **Settings → Secrets and variables → Actions**:

| Secret | Value |
|--------|-------|
| `ANDROID_KEYSTORE_BASE64` | `base64 -w0 upload-keystore.jks` |
| `ANDROID_KEYSTORE_PASSWORD` | keystore password |
| `ANDROID_KEY_ALIAS` | key alias, e.g. `upload` |
| `ANDROID_KEY_PASSWORD` | key password |

Create a keystore once with
`keytool -genkey -v -keystore upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload`,
and keep it safe. Losing it means users must uninstall to update.

## ⚖ License & Non-Commercial Rule

By contributing to MediaFlow, you agree that:

- Your contributions will be licensed under CC BY-NC 4.0 (Non-Commercial).
- Commercial use of MediaFlow is not allowed.
-Forking for personal or educational purposes is welcome.

## 💡 Ideas for Contributions

- Add support for new media platforms (TikTok, Pinterest, etc.)
- Improve UI/UX in the Flutter front-end
- Add media conversion or optimization features
- Fix bugs or improve performance

Once merged, your name will appear in the Contributors list. Thank you for helping MediaFlow grow! 🚀
