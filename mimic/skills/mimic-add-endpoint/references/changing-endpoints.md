# Changing an endpoint that works

Every accepted type sends the same method, URL, headers and body. Changing them for one type changes them for all.

1. Note the current types and request from `get_endpoint`.
2. Read the docs for how the API wants the new type.
3. Add only the type, leaving the request as it is. Test it with `test_endpoint`.
4. If it needs a different request, put the types back. Check the provider's other endpoints with `get_provider`: one may already send that request, so add the type there. Otherwise propose a new endpoint.
5. Tell the person why, quoting the docs, which types a change would affect, and what you recommend. Wait.
6. If they still want the shared request changed, test every accepted type afterwards and report each one.

Mapping changes don't touch the request.
