# Mimic

Teaches an AI agent to add a data provider to Mimic. It reads the API's docs, builds the fewest endpoints that cover them, tests each with every entity type it accepts, and maps the responses into the sections, entities and graph people see.

## Use it

Ask the agent to add an API to Mimic, or to build or fix an endpoint's mapping. Give it a link to the API's docs.

Two skills do the work:

- `mimic-add-endpoint`: from the API docs to tested endpoints.
- `mimic-mapping`: from samples to a published mapping.

## Connect

Hosted Mimic signs you in through the browser (OAuth): the first time the agent connects, your browser asks you to approve it. No key needed.

Installed from the zip, the plugin connects to hosted Mimic. Installed in Claude Code, it asks for two things:

- **Mimic MCP address.** Keep the default for hosted Mimic. For a private server, copy the address from Settings → MCP.
- **MCP key.** Leave it empty for hosted Mimic. For a private server, create a key on Settings → MCP and paste it here.

## Your provider keys

AI agents connected to Mimic can use your stored provider keys. They can't read them, but they can choose which address a key is sent to. Check the endpoint's URL before you approve a test.

The agent never asks for a provider key in the conversation. It gives you a link to Mimic, where you enter the key yourself.

## When the plugin and your server differ

The skills say how to do the job. The Mimic server's tools say what is allowed, and they always match your server's version. When the two disagree, the agent follows the server.
