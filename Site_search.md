---
---
<!-- This is a special page that shows search results if you type a search
     term in the search box and hit enter. -->

{% search_form %}

## Google search

If you didn't find what you were looking for, you can also search on Google:

<form action="https://www.google.com/search" method="GET">
    <input type="search" name="as_q" placeholder="Search">
    <input type="hidden" name="as_sitesearch" value="{{ site.url }}">
    <input type="submit" name="go" value="Search">
</form>
