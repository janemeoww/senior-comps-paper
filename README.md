# Date Night

Date Night is my Occidental College computer science senior project. It is a web app for finding date ideas, saving places, and putting together a date plan.

## How to run it

The app is in `datenight.html`. You need a modern browser, internet access, a Supabase project, and access to Google Places API (New).

1. Create a Supabase project and open the SQL Editor.
2. Run `date-night-supabase.sql` in a new query in a fresh project. This creates the `favorites` and `date_plans` tables and their row-level security policies.
3. In Supabase Authentication, enable email/password sign-in. Add the local website URL under URL Configuration for email confirmation and password reset.
4. In Google Cloud, enable Places API (New) and configure billing.
5. Open `datenight.html` and replace the three placeholder values near the beginning of the JavaScript:

   ```js
   const SUPABASE_URL = 'YOUR_SUPABASE_PROJECT_URL';
   const SUPABASE_KEY = 'YOUR_SUPABASE_PUBLISHABLE_KEY';
   const API_KEY = 'YOUR_GOOGLE_PLACES_API_KEY';
   ```

   Use the public Supabase client key, not the service-role key. Keep your real Google key out of GitHub. Because this prototype makes requests from the browser, any configured key can be seen by someone using the page. Use suitably restricted test credentials; a production version should move Places requests behind a backend that protects its credentials and limits usage.

6. Open the folder in VS Code. Use Live Server, or run the following command in the folder if Python 3 is installed:

   ```sh
   python -m http.server 8000
   ```

7. For the Python option, open `http://localhost:8000/datenight.html`. For Live Server, use the address opened by the extension. The address in Supabase's redirect settings must match the one being used.

There is no npm install or build step. The page loads Supabase JavaScript v2 from a CDN (the exact minor version is not pinned) and uses Google Fonts.

## Code overview

Most of the code is in one HTML file. The CSS is near the top, the HTML is in the middle, and the JavaScript is at the bottom.

| Part | What it does |
| --- | --- |
| `buildSearchIntent` | Matches the search text against activity keywords and expands common requests. |
| `fetchPlaces`, `doSearch`, `loadMore` | Send search requests to Google Places and get more results. |
| `renderResults`, `toggleMood` | Show the place cards and handle the mood options. |
| `toggleFavorite`, `loadUserData` | Save and retrieve favorites and date plans for the signed-in user. |
| `openBuilder`, `saveCard`, `renderSavedCards` | Let users create, edit, and view date plans. |
| `dateCardText`, `openCardShare`, `buildCalendarUrl` | Format a plan for SMS, copying text, or opening a prefilled Google Calendar event. |
| `applySession` and the auth form | Handle login state, sign-up, password recovery, and logout. |

### Data flow

The user enters an activity and location. The app converts the search into a text query, sends it to Google Places, and displays the returned places. When a signed-in user saves a favorite or creates a plan, the app writes the data to Supabase. Saved plans can then be formatted for sharing or opening Google Calendar.

The `favorites` table stores a user ID, place ID, name, address, and creation time. The `date_plans` table stores a plan ID, user ID, details as JSON, completion status, and creation time. The SQL setup restricts table access to the owner of each row.

## Testing

To try the main workflow:

1. Create a test account or log in to one.
2. Search for `cat cafe` in Los Angeles.
3. Try a mood option or a budget-related query.
4. Save a place, refresh the page, and check the saved list.
5. Create a date plan with made-up names and details.
6. Open Google Calendar from the saved card and check that the event is filled in.
7. Try the SMS or copy-text feature on a compatible device.

The JavaScript syntax and isolated search-intent and calendar-URL checks passed during preparation of this copy. The live Google Places and Supabase connections still need to be tested after configuring credentials.

## Limitations and future work

Budget keywords help guide the search, but they do not enforce an exact dollar limit. The app does not calculate travel times between stops yet. A map with estimated travel times from a starting address and between selected places is one possible improvement. The current sharing feature uses SMS and copyable text, not a separate email button.

## Documentation and sources

- Google Places API: https://developers.google.com/maps/documentation/places/web-service
- Supabase JavaScript: https://supabase.com/docs/reference/javascript/introduction
- Supabase row-level security: https://supabase.com/docs/guides/database/postgres/row-level-security
- MDN JavaScript documentation: https://developer.mozilla.org/en-US/docs/Web/JavaScript

### Related code examples (additional reference material)

These examples were identified during the final documentation review. They illustrate techniques used in the application; they are not a record of which tutorials were followed during development.

- Supabase upsert with multiple conflict columns: https://stackoverflow.com/questions/75247517/supabase-upsert-multiple-onconflict-constraints
- Google Places Text Search using fetch: https://stackoverflow.com/questions/77387561/google-places-api-from-nodejs-set-language
- Prefilled Google Calendar event links: https://stackoverflow.com/questions/22757908/what-parameters-are-required-to-create-an-add-to-google-calendar-link

Add the specific tutorials or other code sources you actually used, and describe AI assistance as required by the course's policy before submitting.
