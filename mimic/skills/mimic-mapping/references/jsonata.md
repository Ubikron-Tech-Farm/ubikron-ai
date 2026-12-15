# Expressions

All expressions are JSONata. Test with `evaluate_expression`; for a column, `results[0].(expression)`.

**`.` is**: the whole response for mapping, section and block expressions; one item in a repeated section; one row in a table column. Use the sample's real paths.

## Bindings

- `$input`: the searched entity. Prefer `$input.mainProperty.value`.
- `$modifiers.limit`, ``$modifiers.`max-results` ``. Blank means missing, so give a fallback: `$filter(xs, function($v, $i) { $i < ($modifiers.limit ? $modifiers.limit : 10) })`. Name modifiers literally; `$lookup($modifiers, …)` hides them.
- `$type()` is JSONata's; the entity type is `$input.entityType`.
- Mimic adds `$titlecase`, `$date` (to YYYY-MM-DD) and `$yesNo`.

Text in single quotes; `"it's"` when it has an apostrophe.

## Pitfalls

- **One result is not a list.** `$filter`, `$map`, `$distinct` and paths return a lone item, or nothing. Wrap in `[ ]` before counting or using as rows.
- **String functions fail on lists.** Map: `email.$lowercase($)`. Map `$titlecase`, `$date`, `$yesNo` too.
- **Drop items** by returning nothing (`$v ? {...}`), not `[]`.
- **Build objects from named values** (`$map` params or variables). `{...}` against `$` in a grouping or a path over a list merges values across items.
- **Case**: lowercase domains, emails, hashes, IPv6. Keep the rest.

## Header-row tables

For a list of lists with column names first:

```
[$map($, function($r, $i) { $i > 0 ? {'host': $r[0], 'timestamp': $r[1]} })]
```

Empty when only the header came back, so `set_empty` can test `$count($) <= 1`.

## Constants and variables

- Lookup lists or maps of 3+ entries: `set_constant`.
- `set_variable` for an expression used in several places. Runs once per mapping, item or row, and sees only variables declared before it.
- `repeatExpression` and `sourceExpression` run before their scope's variables exist.
- Regexes can't be stored in variables.

## Time limit

One second per expression. Avoid filters inside per-item maps and `$sort` with a function; use `$min`/`$max` or `xs^(key)`. Group in one pass:

```
[$each($rows{host: [$]}, function($g, $host) {
  {'host': $host, 'first': $min($g.$number(timestamp)), 'captures': $count($g)}
})]
```
