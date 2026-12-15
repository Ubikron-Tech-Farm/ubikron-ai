# Sections, blocks and values

## Sections

- `set_section`. `titleExpression` is JSONata: `"'Summary'"`.
- `repeatExpression` repeats it per item; `itemTitleExpression` titles each.
- Refs are short kebab-case names, never data selectors.
- Empty fields, blocks, sections and columns hide themselves.

## Blocks

- **Properties**: fields via `set_field`.
- **Table**: `set_table` with `sourceExpression` returning objects (`lines.{'line': $}` for strings), then columns. Max 1,000 rows.
- **Image**: `urlExpression`, optional `altExpression`, `attachTo`.

Image blocks and `sourceExpression` properties blocks go in the section's `blocks` via `set_section`, which replaces them all.

Column `width` is relative (default 1): set on all or none.

## Values

Fields, columns and `titleValue` are values: a scalar or a list of scalars. No objects. Keep numbers and bools. Max 10,000 characters; skip blobs.

### Entities

`entityType` (exact name from `list_entity_types`) makes a value an entity. `entityTypeExpression` only when the response names the type.

`entityProperties` maps property name to JSONata, run where the value runs. Use only the type's own property names from `get_entity_types` (`tmdbid`, not `id`), or pivots break. Never `value`: the expression already sets it.

```json
{ "ref": "ip", "label": "IP", "entityType": "ubikron.ip-address", "expression": "ipAddress",
  "entityProperties": { "country": "countryCode", "organization": "isp" } }
```

- Expressions, not refs: `"tmdb-id": "tmdb-id"` subtracts. Use declared properties only, not the main one.
- They can carry data the card doesn't show, so other endpoints can look the entity up.

`hrefExpression`: one URL for all values, or one per value.

### Typed titles

`titleValue` makes a heading an entity, typing `itemTitleExpression` (repeating) or `titleExpression`. Only for real things, titled from data. If the title is composed text, suggest reducing it to the entity.

### Pictures

An image with `attachTo` (an entity ref in the same scope, or `$input`) becomes that node's picture.

```json
{ "ref": "poster", "label": "Poster", "expression": "poster_url", "renderAs": "image", "attachTo": "title" },
{ "ref": "title", "label": "Title", "expression": "title", "entityType": "ubikron.film" }
```

- A table inside a section is a different scope.
- `sourceExpression` fields have no refs: use an image block with `attachToType` (first entity of that type in scope).
- Only when the image plainly shows the entity. Prefer ~300px. Image block for a main picture, `renderAs: "image"` for thumbnails.

### Styling

`style`, `styleExpression`, `termStyleExpression` on plain values only. Style for meaning, sparingly. Highlight the searched value: `{'terms': [$input.mainProperty.value], 'style': {'bold': true}}`.

## Unknown keys

Prefer static fields. Only when keys can't be known: a properties block `sourceExpression` (up to 100 descriptors) or a table `columnsExpression` (up to 10; `$rows` holds the rows).

```json
{ "kind": "properties", "sourceExpression": "$each(account, function($value, $key) { ($value != null and $type($value) != 'object' and $type($value) != 'array') ? {'ref': $lowercase($replace($key, /[^a-z0-9]+/, '-')), 'label': $titlecase($replace($key, /_/, ' ')), 'value': $value, 'entityType': $keys($labelEntityTypes)[$lowercase($key) in $lookup($labelEntityTypes, $)][0]} : [] })" }
```

- Property descriptors: `ref, label, value, entityType, property, entityProperties, href, renderAs, style, termStyles`. Column descriptors: `key, label, entityType, property, entityProperties, hrefKey, renderAs, style, styleKey, termStyleKey`.
- Make `ref` from the source key.
- Type keys with a constant built from every key seen across samples, one type per key:

```json
{ "labelEntityTypes": {
    "ubikron.email-address": ["email", "email_address"],
    "ubikron.alias": ["username", "handle"] } }
```

- In a column expression, bind the key first (`$k := $`).
