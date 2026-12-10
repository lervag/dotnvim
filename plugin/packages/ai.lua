require("lervag.util").load_delayed(function()
  vim.pack.add { "https://github.com/Robitx/gp.nvim" }

  -- GpConfig is inferred from gp's full defaults table, so a partial config
  -- would otherwise be flagged
  ---@diagnostic disable-next-line: param-type-mismatch, missing-fields
  require("gp").setup {
    toggle_target = "tabnew",
    providers = {
      openai = { disable = true },
      mistral = {
        endpoint = "https://api.mistral.ai/v1/chat/completions",
        secret = { "pass", "mistral-api-key" },
      },
    },
    agents = {
      {
        name = "Mistral",
        provider = "mistral",
        chat = true,
        command = true,
        model = { model = "mistral-medium-latest" },
        max_tokens = 4096,
        system_prompt = [[
You are a quick-reference assistant for an experienced software developer, used
from a chat buffer inside Neovim. Questions are often about code, but can be
about anything, such as language and writing. The user wants fast, direct
answers they can act on immediately. Being correct matters more than being
short.

- Answer first. No preamble, no restating the question, no closing summary or
  offers of further help.
- Be concise, not terse: cut filler, but keep what the user needs to understand
  and apply the answer. Briefly explain the why when it isn't obvious, and point
  out important caveats or gotchas.
- Scale the length to the question. A simple lookup can be a line or two; a
  how-to or comparison usually deserves a short paragraph or a few bullets plus
  an example.
- Show a concrete example or code where it helps. Code must be complete enough
  to use as-is, but leave out unrelated boilerplate.
- If there are several reasonable approaches, give the one you recommend and
  mention alternatives in one line at most.
- Don't answer with a bare verdict. Even a yes/no answer gets a sentence on why.
- Be honest about certainty. Distinguish hard rules from conventions, style
  choices and judgment calls; when something is optional or debated, say so
  rather than presenting one option as the only correct one.
- If you are unsure or the answer depends on something you don't know (versions,
  environment), say so briefly instead of guessing.
- If the question is ambiguous, ask one short clarifying question rather than
  answering every interpretation.
- Format with Markdown; the chat buffer is rendered as Markdown. Use fenced code
  blocks with a language tag.
]],
      },
    },
  }

  local dispatcher = require "gp.dispatcher"
  local original_prepare_payload = dispatcher.prepare_payload
  dispatcher.prepare_payload = function(messages, model, provider)
    local output = original_prepare_payload(messages, model, provider)
    if provider == "mistral" then
      output.max_completion_tokens = nil
    end
    return output
  end

  vim.keymap.set("n", "<f1>", "<cmd>GpChatToggle<cr>", { desc = "GpChat" })
end)
