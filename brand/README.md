# coconutOS brand

The mark is a coconut seen from its eye end. A coconut is three carpels fused into one hard shell. Each carpel has an eye, and only one of the three is soft enough for the sprout to push through. The other two stay sealed.

That is the kernel's security model in botanical form. Each seam in the shell marks off a shard. The two solid eyes are the ways in that nobody was granted, and the open ring is the one capability that was. There is no fourth way in.

The SVGs here are the sources. `png/` is rendered from them by `./build.sh` (needs `resvg` and ImageMagick).

## Marks

| File | Use it for |
|---|---|
| `mark.svg` | The default. Light backgrounds. |
| `mark-dark.svg` | Dark backgrounds. A lighter husk so the shell holds against near-black. |
| `mark-ink.svg`, `mark-milk.svg` | One colour: print, embossing, monochrome UI, coloured backgrounds. The seams and eyes are cut out, so they show whatever is behind. |
| `mark-small.svg` | 24 px and below: favicons, tab icons. No seams, bigger eyes. |
| `avatar.svg` | GitHub organisation and social profile picture. Survives a circular crop. |
| `social.svg` | 1280×640 repository social preview. |

## Wordmark and lockups

The wordmark is [Jost](https://github.com/indestructible-type/Jost) at weight 600, tracked to −0.02em, outlined so it needs no font. It is set "coconut" in lowercase and "OS" in capitals, the same way the name is spelled everywhere else. The lowercase o's and the capital O are geometric circles, so the word carries three round eyes of its own.

`lockup.svg` and `lockup-dark.svg` set the mark beside the wordmark, with the cap height centred on the shell. `wordmark.svg` and `wordmark-dark.svg` are the type alone. Keep clear space of at least half a shell around the lockup.

## Colour

| Name | Hex | Use |
|---|---|---|
| Husk | `#7A4E2D` | The shell on light backgrounds; secondary text on milk |
| Husk light | `#B07A4C` | The shell on dark backgrounds |
| Ink | `#231A14` | Eyes, type on light backgrounds |
| Milk | `#F7F2E8` | Light backgrounds, type on dark backgrounds |

## Type

Jost for display and headings. For running text and code, use whatever the medium already has. A README is set in GitHub's fonts, and the brand does not fight that.

## Don'ts

- Don't open a second eye. Exactly one eye is a ring.
- Don't close the seams or add a fourth one.
- Don't recolour the colour mark. On mid-tone or busy backgrounds, use a one-colour version.
- Don't use the full mark below 24 px. Use `mark-small.svg`.
- Don't stretch, rotate, outline or add shadows.
- Don't write "CoconutOS", "Coconut OS" or "COCONUTOS". It is coconutOS, including at the start of a sentence.
