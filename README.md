# PinDialog

Cordova plugin that asks for a number in a native dialog and hides the digits. For Android and iOS.

```sh
cordova plugin add cordova-plugin-pin-dialog
```

Tested with cordova-android 15.1 and cordova-ios 8.2.

## Usage

Call it after `deviceready`:

```js
window.plugins.pinDialog.prompt('Enter your PIN', onAnswer, 'Unlock', ['OK', 'Cancel']);

function onAnswer(result) {
    if (result.buttonIndex !== 1) return; // Cancel, or closed without a button on Android
    if (!isCorrect(result.input1)) { // your own check
        window.plugins.pinDialog.prompt('Wrong PIN, try again', onAnswer, 'Unlock', ['OK', 'Cancel']);
    }
}
```

### `prompt(message, callback, title, buttonLabels)`

| Parameter | Description |
| --- | --- |
| `message` | Text in the dialog. An empty value shows "Message". |
| `callback` | Called with the result when the dialog closes. |
| `title` | Title of the dialog. An empty value shows "Title". |
| `buttonLabels` | Array of labels, `['OK', 'Cancel']` by default. Android shows three at most. |

### Result

| Property | Description |
| --- | --- |
| `buttonIndex` | Number of the button, starting at 1. `0` if the user closed the dialog without a button, which is possible on Android only. |
| `input1` | The entered text, or `''`. On iOS it can contain other characters than digits, for example when the user pastes. |

`input1` holds the PIN in clear text, also when the user cancels. Do not log it or show it.

## Changes in 0.1.4

- iOS: `prompt` no longer crashes apps on cordova-ios 8.
- iOS: the callback runs after the dialog has closed, so it can open the next one.
- Android: the keyboard opens with the dialog.

Thanks to [avargaskun](https://github.com/avargaskun), who fixed all three in [pull request 8](https://github.com/Paldom/PinDialog/pull/8).

## License

MIT. The plugin was forked from Apache [cordova-plugin-dialogs](https://github.com/apache/cordova-plugin-dialogs), whose code is under the Apache License 2.0. See [NOTICE](NOTICE).
