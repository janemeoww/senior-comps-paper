# Date Night ♡

For all the cute date spots that end up in your camera roll and never see the light of day again.

Date Night is my CS senior comps project at Occidental College. It's a website for finding date ideas, saving places, and actually turning those ideas into a plan.

## Getting it running

The whole app is in `datenight.html`. No npm install or build step! You do need internet access, a modern browser, Supabase, and a Google Places API key.

1. Create a Supabase project and open the SQL Editor.
2. Run `date-night-supabase.sql` in a fresh project to create the tables and security policies.
3. Enable email/password login in Supabase Authentication. Add your local website URL under URL Configuration so email confirmation and password resets can redirect back to the app.
4. In Google Cloud, enable Places API (New) and set up billing.
5. Open `datenight.html` in VS Code and fill in these three values near the beginning of the JavaScript:

   ```js
   const SUPABASE_URL = 'YOUR_SUPABASE_PROJECT_URL';
   const SUPABASE_KEY = 'YOUR_SUPABASE_PUBLISHABLE_KEY';
   const API_KEY = 'YOUR_GOOGLE_PLACES_API_KEY';
   ```

   Use the public Supabase client key, NOT the service-role key. Don't commit your real Google key. The browser can see any key configured here, so use restricted test credentials. A future version should send Google Places requests through a backend.

6. Open the page with Live Server in VS Code, or run this in the project folder if you have Python 3:

   ```sh
   python -m http.server 8000
   ```

7. If you use Python, go to http://localhost:8000/datenight.html. Otherwise use the URL Live Server gives you. Make sure it matches your Supabase redirect settings.

The page uses Google Fonts and loads Supabase JS v2 from a CDN (the minor version isn't pinned).

## Where everything is

The CSS is at the top, the HTML is in the middle, and the JavaScript is at the bottom. Since it's all in one file, searching for a function name in VS Code is probably the easiest way to find what you're looking for.

| Function(s) | What they do |
| --- | --- |
| `buildSearchIntent` | Looks for keywords in the search and adds related search terms. |
| `fetchPlaces`, `doSearch`, `loadMore` | Get search results from Google Places and load more places. |
| `renderResults`, `toggleMood` | Display the results and handle the mood buttons. |
| `toggleFavorite`, `loadUserData` | Save places and load the user's saved information. |
| `openBuilder`, `saveCard`, `renderSavedCards` | Create, edit, and display date cards. |
| `dateCardText`, `openCardShare`, `buildCalendarUrl` | Turn a date card into shareable text or a Google Calendar link. |
| `applySession` and the auth form | Handle login, signup, password resets, and logout. |

### How the pieces fit together

Someone searches for an activity and a location. The app looks for keywords, puts together a query, and sends it to Google Places. The results come back as place cards. If the user saves a place or makes a date card while logged in, that information goes into Supabase. The saved card can then be copied, shared by text, or opened in Google Calendar.

There are two tables in Supabase:

- `favorites`: user ID, place ID, name, address, and creation time.
- `date_plans`: plan ID, user ID, details (JSON), completion status, and creation time.

Both use row-level security so users can only access their own saved information.

## Try it out

A good first search is "cat cafe" in Los Angeles (naturally).

1. Sign up or log in with a test account.
2. Search for a place and try changing the mood or budget.
3. Favorite a place and refresh to see if it's still there.
4. Put together a date card with made-up names and details.
5. Open Google Calendar from the card and check the event information.
6. Try sending the plan by SMS or copying the text.

### Testing

During development, I manually tested signup and login, activity search, mood and activity filters, location and budget-related searches, saving favorites across a page refresh, creating a date plan, and opening a prefilled Google Calendar event. These are the development checks described in the paper. The budget control influences the search query rather than enforcing an exact spending limit. Email sharing was tested in an earlier version; SMS delivery in the current version has not been confirmed.

Separately, JavaScript syntax and browser checks passed with sample API responses, covering startup without credentials, search and budget keywords, result cards, a mock signed-in session, favorites, date cards, and calendar links. These checks did not use live Supabase or Google Places services. A fresh installation should still be tested with working credentials to verify live login, database persistence, and place results. The development and mock checks are not a measure of participant task completion or a controlled comparison with other planning tools.

## Things I'd like to add

The budget filter is more of a suggestion than an actual spending limit right now. I'd also like to add a map with pins and estimated travel times between places so users don't accidentally plan a date on opposite sides of LA.

Sharing currently works through SMS or copying the date text. There isn't a separate email button in this version.

## The paper

The LaTeX source is `document.tex`, the references are in `references.bib`, and all the figures are in `screenshots/`. The paper uses the Oxy comps style file, `oxycomps.sty`.

To compile it, open the paper files in Overleaf or run `make` with LaTeX, latexmk and Biber installed.

## References

- [Google Places API](https://developers.google.com/maps/documentation/places/web-service)
- [Supabase JavaScript](https://supabase.com/docs/reference/javascript/introduction)
- [Supabase row-level security](https://supabase.com/docs/guides/database/postgres/row-level-security)
- [MDN JavaScript](https://developer.mozilla.org/en-US/docs/Web/JavaScript)

### Additional code examples

These are related examples found during the final documentation review, rather than a list of tutorials originally followed.

- [Supabase upsert with multiple conflict columns](https://stackoverflow.com/questions/75247517/supabase-upsert-multiple-onconflict-constraints)
- [Google Places Text Search using fetch](https://stackoverflow.com/questions/77387561/google-places-api-from-nodejs-set-language)
- [Google Calendar event links](https://stackoverflow.com/questions/22757908/what-parameters-are-required-to-create-an-add-to-google-calendar-link)

### Acknowledgments

I used ChatGPT to help revise my paper and figures, review and edit the application code, troubleshoot issues, and prepare the README and test checks. The technical links above are references; I have not reconstructed a complete list of the tutorials I used during development.
