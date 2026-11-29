# Reporting problems

Issues are public. Never include your API key, passwords or private data.

## Choosing where to post

- **Feedback**: something broke, behaved unexpectedly or was hard to figure out on the website, map editor, API or MCP server. If you're not sure which form fits, use this one.
- **Data problem**: a value, boundary or variable looks wrong or is missing. [Understanding census data](census-data.md) explains rounding, suppression and boundary changes, which often look like errors.
- **Feature request**: something you'd like CensusMapper to do.
- **[Discussions](https://github.com/mountainMath/censusmapper/discussions)**: questions about how to do something, and early ideas.
- **[cancensus issues](https://github.com/mountainMath/cancensus/issues)**: anything about the cancensus R package.

## What makes a report useful

1. **A link.** The map URL includes the dataset, variable and view, which is often all that's needed to reproduce a problem.
2. **The region and dataset.** Name the census year and region, and the geographic level if you know it.
3. **What you were trying to do, and what you expected.** If you compared against Statistics Canada, link the table you used.
4. **A screenshot.** Drag it straight into the issue form.

## What happens next

New issues get the `triage` label until they've been reviewed. If a problem turns out to come from the source data rather than from CensusMapper, it gets the `upstream` label with an explanation. When a fix is made it is labelled `fixed-pending-release`, and the issue is closed once the fix is live.
