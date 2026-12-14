# Ubikron

Teaches an AI agent to run an OSINT investigation in Ubikron the way an experienced investigator would: confirm a value is unique before spending credits on it, search exhaustively rather than cherry-picking, work in rounds, and document every step in the Ubikron project so you can check its work.

## Use it

Ask the agent to investigate a person, company, domain, email address, phone number or alias, or to continue a Ubikron project. It works out whether it's running in a terminal (Claude Code, Codex), in the Claude in Chrome side panel, or in chat without a browser, and adjusts. Before browsing, it checks that Ubikron is recording.

## What you need

You need a Ubikron license and the Ubikron MCP server connected. Setup: https://ubikron.com/ai

## Connect

The first time the agent connects, your browser asks you to sign in to Ubikron and approve it. No key needed.

Installed from the zip, the plugin connects to the Ubikron server. Installed in Claude Code, it asks for two things:

- **Ubikron MCP address.** Keep the default for the Ubikron server. For a private server, enter its address, ending in /api/mcp.
- **MCP key.** Leave it empty. Only if your server can't do the browser sign-in, paste a key from MCP in the extension's main settings menu.

## Data

The skill itself sends nothing anywhere. The agent uses your Ubikron server through its MCP tools, and the Ubikron extension records the pages it visits, as it does yours. Mimic enrichments go to the providers configured on your server. Privacy policy: https://ubikron.com/legal/privacy
