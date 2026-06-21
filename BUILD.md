# Yogaline Local Build Notes

## Project Type

This folder is a static mirror/export of a WordPress + WooCommerce site for `yogaline.shop`.

It is not a complete runnable WordPress install:

- No `wp-config.php`
- No PHP runtime/database connection
- Pages are mostly saved `index.htm` / `index.html` files plus copied WordPress assets

Use a static HTTP server for local preview. Real WooCommerce behavior such as cart mutation, checkout submission, payment, login, and admin AJAX cannot fully work without a live WordPress/PHP/database backend.

## Current Local Server

The site has been served successfully on:

```powershell
http://127.0.0.1:5500/
http://localhost:5500/
```

To start it manually from this project root:

```powershell
powershell -ExecutionPolicy Bypass -File .\start-localhost.ps1
```

Or run Python directly:

```powershell
C:\Users\Admin\AppData\Local\Programs\Python\Python311\python.exe -m http.server 5500 --bind 0.0.0.0
```

Then open:

```text
http://127.0.0.1:5500/
```

If a background server started by Codex disappears after a tool call, start it outside the sandbox or run `start-localhost.ps1` in a normal PowerShell window.

## Important Files Added/Changed

- `start-localhost.ps1`
  - Starts a local Python static server from this project folder on port `5500`.

- `index.html` files
  - Generated copies of mirrored `index.htm` files so clean directory URLs work better with static hosting/serving.

- `cart/index.htm` and `cart/index.html`
  - Replaced with the user-provided reference cart HTML:
  - `C:\Users\Admin\Downloads\Cart - Yogaline (...).html`

- `checkout/index.htm` and `checkout/index.html`
  - Replaced with the user-provided reference checkout HTML:
  - `C:\Users\Admin\Downloads\Checkout - Yogaline (...).html`

Hard-coded `https://yogaline.shop/` links were normalized to local absolute paths in the copied cart and checkout pages so navigation stays on localhost.

## Verified Local URLs

These were verified with `Invoke-WebRequest`:

```text
http://127.0.0.1:5500/          -> <title>Home - Yogaline</title>
http://127.0.0.1:5500/cart/     -> <title>Cart - Yogaline</title>
http://127.0.0.1:5500/checkout/ -> <title>Checkout - Yogaline</title>
```

## Known Limitation

The cart and checkout pages can be made to look like the reference flow, but static HTML cannot provide real WooCommerce state. Buttons that require WordPress endpoints like `/wp-admin/admin-ajax.php`, `/?wc-ajax=...`, or checkout submission will not behave like a live store unless a real WordPress backend is restored.

If future work needs a functional checkout, the next step is to locate/import the original WordPress database and run the site in a WordPress-capable stack such as LocalWP, XAMPP, Docker, or hosting with PHP + MySQL.
