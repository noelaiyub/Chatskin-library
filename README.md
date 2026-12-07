# ChatSkin Live Library: hosting kit

This folder is the **online library** of HD live wallpapers.
It is **not** part of the extension zip. Host it for free on GitHub Pages.
The extension only downloads the list and small previews. A loop is downloaded
once, when a user picks it.

## 1. Put it online (GitHub Pages)

1. Create a new **public** GitHub repo, e.g. `chatskin-library`.
2. Upload everything in this folder (`library.json`, `media/`, `thumbs/`).
3. Repo → **Settings → Pages** → Source: *Deploy from a branch* → `main` / root → Save.
4. After about a minute your list is at
   `https://<your-username>.github.io/chatskin-library/library.json`
   (GitHub Pages already allows other sites to read it, so nothing else to set up).

## 2. Connect the extension

In `themes.js` of the extension, set:

```js
const CS_LIBRARY_URL = "https://<your-username>.github.io/chatskin-library/library.json";
```

Reload the extension. A **Live library** section appears in the popup.
While `CS_LIBRARY_URL` is empty the section stays hidden.

## 3. Add a loop

```bash
./make-loop.sh rain.mp4 rain-glass 15
```

This makes `media/rain-glass.webm` (1080p, no sound, ~15 s) and `thumbs/rain-glass.webp`,
then prints the line to paste into `library.json`:

```json
{
  "version": 1,
  "items": [
    { "id": "rain-glass", "name": "Rain on Glass", "category": "Calm", "type": "video",
      "src": "media/rain-glass.webm", "thumb": "thumbs/rain-glass.webp",
      "credit": "Your Name · own footage" }
  ]
}
```

Push to GitHub. Users get the new loop the next time they open the popup (the list refreshes every 6 hours).

### Rules the extension checks
- `id`: letters, numbers and `-` only (max 48)
- `type`: `"video"` (WebM / MP4) or `"gif"`
- `src` / `thumb`: relative to `library.json`, or full `https://` links
- Each loop must be **under 40 MB**. Aim for 3–8 MB, so it's quick to download.
- `category` is optional. With 2 or more categories, filter chips appear.

## 4. Only use loops you're allowed to share

- **Your own** clips, or free-licence stock (Pexels, Pixabay, Mixkit): keep the source link and licence in `credit`.
- **No** game, film, anime or brand footage, characters or logos (e.g. Marvel, GTA, Minecraft). The Chrome Web Store removes extensions for copyright complaints, and repeat cases can close the developer account.
