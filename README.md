# Elevator.js Extension for Quarto

`elevator` is an extension for Quarto that provides a shortcode wrapping [Elevator.js](https://github.com/tholman/elevator.js): a back-to-top button that rides the page up slowly, with elevator music, and dings on arrival.

Animation is only available for HTML-based documents.

## Installation

```sh
quarto add mcanouil/quarto-elevator@1.6.3
```

This will install the extension under the `_extensions` subdirectory.

If you're using version control, you will want to check in this directory.

## Turning it off

Set `enabled: false` under `extensions.elevator` to switch the extension off.
Do this in the front matter of one page, or in `_quarto.yml` for a whole project.

```yaml
extensions:
  elevator:
    enabled: false
```

A page with the switch off renders without the button and without the script.
The default is `true`.

## Documentation

The full documentation lives at <https://m.canouil.dev/quarto-elevator/>: every option, the audio and keyboard attributes, and a button you can ride.

[`example.qmd`](example.qmd) is a short, standalone starting point you can copy.

## Licence

[MIT](https://github.com/mcanouil/quarto-elevator?tab=MIT-1-ov-file#readme).

[BossaBossa](BossaBossa.mp3) by Kevin MacLeod | <https://incompetech.com/>.
Music promoted by <https://www.chosic.com/free-music/all/>.
Creative Commons Creative Commons: By Attribution 3.0 License (<http://creativecommons.org/licenses/by/3.0/>).

[Elevator.js](https://github.com/tholman/elevator.js) by Tim Holman under MIT License.
