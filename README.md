# Structures Markdown Friendly Dart

العربية: [README.ar.md](README.ar.md).

Also available in Python: [structures_markdown_friendly_python](https://github.com/Makintoshz/structures_markdown_friendly_python).

A small Dart script that turns a project's folder structure into a tree with 📂 folder and 📄 file icons.

It walks through a folder and all its subfolders, sorts the names, and writes the tree to `structure.txt`, drawn with `┣`, `┗` and `┃` lines.\
Paste the result into a chat as is, or into a README or an issue inside a code block (```` ``` ````) so Markdown keeps the lines.

The script only reads your folders; the one file it writes is `structure.txt`, which is replaced if it already exists.\
`.DS_Store` files are skipped.

> [!WARNING]
> **Disclaimer:** Structures Markdown Friendly Dart is provided **"as is", without any warranty** of any kind.\
> The authors and contributors are **not liable** for any damage, loss of data, or any other harm or loss arising from using or being unable to use this software.\
> You use it at your own risk.

## Usage

The script maps the `demo` folder next to it.\
To map another folder (for example `lib`), change `Directory('demo')` in `structures_markdown_friendly.dart` to that folder's name.

Copy `structures_markdown_friendly.dart` next to the folder you want to map, then run:

```bash
dart run structures_markdown_friendly.dart
```

The tree is saved to `structure.txt` in the same place.

### Try it

This repository ships a sample Flutter project in the [demo](demo) folder.\
Run the command above in this folder, and `structure.txt` will start like this:

```text
📂 demo
┃
┣ 📄 main.dart
┗ 📂 src
  ┣ 📂 core
  ┃ ┣ 📂 constants
  ┃ ┃ ┗ 📄 colors.dart
  ┃ ┃
  ┃ ┣ 📂 di
  ┃ ┃ ┗ 📄 injection.dart
  ┃ ┃
  ┃ ┗ 📂 error
  ┃   ┣ 📄 exceptions.dart
  ┃   ┗ 📄 failures.dart
  ┃
  ┣ 📂 features
  ┃ ┗ 📂 todos
  ┃   ┣ 📂 data
  ...
```

## License

Copyright (c) 2026 Makintoshz.\
Licensed under the [GNU Affero General Public License v3.0](LICENSE) (AGPL-3.0).\
The software is provided as is, without warranty; see the disclaimer above.

## Support me

If this project helped you, you can support it here:

- **Bitcoin (BTC):** `bc1qzygngwzmvtm8ec3lufxn38p5le37yncst0ptme`
- **Ethereum (ETH):** `0xf657Bc52bb3eFC44276f521aa947229c92A22651`
- **USDT (TRON / TRC20):** `TSnDYLQnwF9uBwj1p9N1chL8EYbwgWjRhS`
- **PayPal:** https://www.paypal.com/ncp/payment/TMERR4EV3MGXG
- **Ko-fi:** https://ko-fi.com/makintoshz
