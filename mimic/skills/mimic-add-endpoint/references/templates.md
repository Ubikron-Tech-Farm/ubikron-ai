# Request templates

`endpoint_url`, `request_config.headers` and `request_config.json_body` are templates.

| Placeholder | Becomes |
|---|---|
| `{{value}}` | The entity's main property. Use it in multi-type endpoints. |
| `{{type}}` | The accepted type's `type_value`: any text, such as `IPv4` or `domain`. Set one on every type when used, none otherwise. |
| `{{property}}` | Another property. Every accepted type must have it. |
| `{{api_key}}` | A secret, by name. |
| `{{limit}}` | A modifier, by key. |

- URL placeholders are percent-encoded; save raw values. Fixed URL text is sent as written, only spaces become `%20`; write `%xx` yourself if needed.
- Headers and body strings are sent as-is. A placeholder that is a body field's whole value keeps its type (number, bool).
- `{{base64(api_key)}}`, `{{base64url(...)}}`, `{{base64url_no_padding(...)}}` encode, e.g. `"Authorization": "Basic {{base64(api_key)}}"`.

## Modifiers

Optional settings with a default: limit, region, sort. One per optional parameter a person might change.

- A `number` or `bool` modifier used as a body field needs a real default.
- Use `options` for a closed list.
- Renaming a key renames it in every endpoint.

`multi: true` modifiers must say how to send the list:

| Transform | Sends | Where |
|---|---|---|
| `{{array(x)}}` | `["us", "eu"]` | whole body field |
| `{{objects(x, 'code')}}` | `[{"code": "us"}, …]` | whole body field |
| `{{join(x)}}`, `{{join(x, '\|')}}` | `us,eu` | anywhere |
| `{{repeat(x)}}` | `x=us&x=eu` | URL query |
| `{{repeat(x, 'brackets')}}` | `x[]=us&x[]=eu` | URL query |
| `{{repeat(x, 'indexed')}}` | `x[0]=us&x[1]=eu` | URL query |

`repeat` writes the name itself: `?{{repeat(x)}}`.

## Example

```json
{
  "display_name": "Lookup",
  "description": "Accounts registered with an email address or username.",
  "method": "GET",
  "endpoint_url": "https://api.example.com/v2/query/{{value}}?type={{type}}&limit={{limit}}",
  "request_config": { "headers": { "Authorization": "Bearer {{api_key}}" } },
  "entity_types": [
    { "entity_type": "ubikron.email-address", "type_value": "email" },
    { "entity_type": "ubikron.alias", "type_value": "username" }
  ]
}
```
