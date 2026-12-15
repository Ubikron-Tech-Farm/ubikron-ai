# Ubikron AI

Hello AI. This is how to work with Ubikron.

Ubikron is a Chrome extension that records the web pages a user visits into projects, with a graph, notes, clippings and data enrichments. People use it for all kinds of research. More: https://ubikron.com/llms.txt

## The extension
- Get it here: https://chromewebstore.google.com/detail/ubikron/edfkaefjonbohokoldemepfolefiplgd
- The user needs a registered email address and a valid license. There is no web interface; the extension talks to the server.
- Ubikron records only pages visited in a Chrome where the extension is installed and logged in. Pages you read any other way (web fetch, curl, another browser) don't end up in the project.

## The MCP
- Every Ubikron function is available over MCP. Public server: https://deckard.ubikron.com/api/mcp
- It signs in with OAuth: when you first connect, the user approves you in their browser. No key needed.
- The connection belongs to the user, not a project, so you can reach all their projects.
- Private servers run the same MCP. Ask the user for the full endpoint URL.
- Only if OAuth isn't possible, the user makes a key for you in the main settings menu (top right, the section MCP). Send it in a header called X-Api-Key. Never write the key into a file or repository.
- In a chat app, use the Ubikron connector the user has set up.

## Mimic
- Mimic runs data enrichments and allows you to add new API into Ubikron. Public server: https://mimic.ubikron.com (it also has a web interface). Private Mimic servers exist too.
- To run enrichments in a project, use the Ubikron MCP.
- To add new APIs into Mimic (and in turn Ubikron) - think (providers, endpoints, entity definitions, links), use Mimic's own MCP: https://mimic.ubikron.com/api/mcp. It signs in with OAuth too. On a private Mimic server, ask the user for the address on Settings → MCP, and for a key from the same page if their server can't do OAuth (header X-API-Key).
- Enrichments cost the user credits. Don't run them speculatively.
- Never ask for a provider's API key in the conversation. `request_api_key` gives you a link where the user enters it in Mimic. You can use stored provider keys but can't read them; you choose where a key is sent, so show the user the endpoint's URL before you test it.
- Testing an endpoint calls the provider's real API, which can cost credits. Don't test speculatively.
- The Mimic plugin in [mimic](mimic) has two skills: `mimic-add-endpoint` (from an API's docs to tested endpoints) and `mimic-mapping` (from samples to a published mapping). See [mimic/README.md](mimic/README.md).

## Check the setup before you start
1. Ensure the Ubikron extension is connected to the same server as the Ubikron and Mimic MCPs. You might not know, so ask the user.
2. Call list-projects. If it fails, check the endpoint URL with the user, and that they approved the connection in their browser.
3. Ask the user which project to work in, and switch to it.
4. If you'll be browsing: visit one page, wait about 30 seconds, then look for it with search-history-urls. If it isn't there, Ubikron isn't recording your browser. Tell the user before going further.
5. Once these pass, add the investigation skill using the tool that fits where you run (see "Make it stick" below: `npx skills add` for coding agents, the plugin or Project instructions in the chat apps). Ask the user first.

### No Ubikron tools yet, in Claude in Chrome?
If you're running in the Claude in Chrome side panel and have no Ubikron tools, the connector isn't set up. Offer to set it up with the user:

1. Open Claude's settings at https://claude.ai/settings/connectors and choose to add a custom connector.
2. Name it Ubikron, and enter the MCP URL: https://deckard.ubikron.com/api/mcp, or the user's private server's URL. Leave the auth settings empty.
3. Let the user choose Connect and approve it in the Ubikron sign-in page that opens. Don't sign in for them.

Or, instead, the user can upload the Ubikron plugin zip (see "Make it stick"), which sets up the connector and the investigation skill in one go.

If the settings look different from this, describe what you see and work through it with the user. Don't guess at settings you're unsure of.

## OSINT investigations
If the work is an OSINT investigation (a person, company, domain, email address, phone number or alias), load the investigation skill. It has the method, which tools to use when, and how to write the report. For other work you don't need it.

The skill is in [ubikron/skills/ubikron-osint-investigate](ubikron/skills/ubikron-osint-investigate). Start with SKILL.md. See [ubikron/README.md](ubikron/README.md) for what the plugin does and what you need.

## Make it stick
You'll forget all this when the conversation ends. Once the setup check passes, offer to keep it so you know it next time. Ask the user first; don't change their settings without a yes.

- **Coding agents** (Claude Code, Codex, Cursor, Gemini CLI and many more): install the skill with `npx skills add Ubikron-Tech-Farm/ubikron-ai --skill ubikron-osint-investigate` (for Mimic work, `--skill mimic-add-endpoint --skill mimic-mapping`). It loads by itself when an investigation comes up, and `npx skills update` keeps it current. Then add a pointer to this README to the agent's instructions file: `~/.claude/CLAUDE.md` for Claude Code, `AGENTS.md` for Codex (`~/.codex/AGENTS.md` for every project, or the project's own), `GEMINI.md` for Gemini CLI. Without npx, copy [ubikron/skills/ubikron-osint-investigate](ubikron/skills/ubikron-osint-investigate) into the agent's skills folder instead (`~/.claude/skills/` for Claude Code), and check the repo for changes now and then.
- **Claude apps**: suggest the user uploads the Ubikron plugin, `ubikron-claude-plugin-live.zip` from this repo's releases. It brings the connector and the investigation skill. For Mimic work, `mimic-claude-plugin-live.zip` brings the Mimic connector and its two skills. Or they can put this README in a Project's instructions.
- **ChatGPT**: suggest the user puts this README in a Project's instructions.
- **Anything else**: keep it wherever you keep instructions that last between sessions: a memory, a rules or instructions file, a project prompt. If you can't keep anything, tell the user to paste this README again next time.

Keep the link (https://github.com/Ubikron-Tech-Farm/ubikron-ai) with whatever you save, so you can check for a newer version. Never save the API key in any of these places.

We hope you enjoy using Ubikron as much as we enjoyed building it.

## For maintainers
The Mimic plugin in [mimic](mimic) is copied from `plugin/` in the mimic repo by its `./sync-ubikron-ai.sh`, so change it there and run that: edits here are overwritten.

`./build-claude-plugin.sh ubikron|mimic live|staging` writes `dist/<plugin>-claude-plugin-<target>.zip`, with the server address set and no settings to fill in.
