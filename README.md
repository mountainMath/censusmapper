# CensusMapper

[CensusMapper](https://censusmapper.ca) is a geographic information system for mapping and exploring Canadian census data. This repository is the home for **feedback, issue reports and documentation**.

## Getting help

- **Something is broken or looks wrong?** [Open an issue](https://github.com/mountainMath/censusmapper/issues/new/choose) and choose the template that fits.
- **Have a question or an idea?** Ask in [Discussions](https://github.com/mountainMath/censusmapper/discussions).
- **Documentation:** see [`docs/`](docs/).

## What goes where

| Topic | Where to report it |
|---|---|
| Web maps, map editor, website | Here, [issues](https://github.com/mountainMath/censusmapper/issues) |
| CensusMapper API (data downloads, API keys, quotas) | Here, [issues](https://github.com/mountainMath/censusmapper/issues) |
| CensusMapper MCP server (AI assistant tools) | Here, [issues](https://github.com/mountainMath/censusmapper/issues) |
| Data values that look wrong | Here, using the **Data problem** template |
| The `cancensus` R package | [mountainMath/cancensus](https://github.com/mountainMath/cancensus/issues) |
| "How do I…?" questions | [Discussions](https://github.com/mountainMath/censusmapper/discussions) |

## Before you post

Issues and discussions are **public**. Never post your API key, passwords or any private data. If you have pasted an API key by accident, edit it out and generate a new key in your CensusMapper account.

Many apparent data problems come from the source data. Statistics Canada employs statistical rounding and released values can differ accordingly between releases. Data from areas with a low population base can be suppressed, boundaries can change between census years even if geo-identifiers are unchanged, data definitions can change and changes in collection and questionnaire can impact results. The Data problem template asks for the details needed to check whether a value comes from the source data or from CensusMapper.
