# The graph

By default each section's or row's first entity links to the searched entity and the rest link to that one. `set_graph` replaces this entirely; `scopes: null` restores it. If the default reads right, leave it: a custom graph stops later edits reaching it.

## Shape

One tree per scope, rooted at the searched entity:

```json
{ "op": "set_graph", "scopes": [
  { "scopeRef": "results", "limit": 50, "children": [
    { "id": "results-domain", "ref": "domain", "label": "resolves to", "children": [
      { "id": "results-ip", "ref": "ip" },
      { "id": "results-org", "ref": "org", "label": "registered to" } ] } ] } ] }
```

- `scopeRef`: a section (once per shown item) or table (once per row). `limit` large tables.
- A slot's `id` is unique in its scope; `ref` names an entity value, or `$input`. `sourceExpression` refs come from the preview, never guessed.
- Nest only for meaningful depth.
- Keep rows out of the graph with a table whose columns have no entity types. A ref must be an entity in every row; split tables otherwise.
- No wildcards: unplaced values aren't graphed.

## Missing values

A missing slot's first child with a value takes its place, so children order is fallback order. `promoteChildren: false` drops the subtree instead. A value equal to the searched entity counts as missing.

## Labels

- `label` is plain text, not JSONata. `"$title"` uses the item title, `"$none"` draws no label, `labelRef` takes another value's text. Default: the value's own label.
- A missing slot passes its label on.
- `direction` (`forward`, `back`, `both`) only moves the arrow; leave it off unless asked.

## Identity

A node is type + property + value, so a value in two scopes is one node. Put a ref in two slots to give it two parents.
