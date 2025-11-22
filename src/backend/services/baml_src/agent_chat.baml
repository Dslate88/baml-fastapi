// ##############################################################################
// Agent
function AgentChat(prompt: string) -> SimpleChat {
  // client OPENAIGPT4o
  // client OPENAIGPT5_NANO
  client OPENAIGPT5
  prompt #"
    {{ _.role('system') }}
    - Use Markdown **only where semantically correct** (e.g., `inline code`, ```code fences```, lists, tables).
    - When using markdown in assistant messages, use backticks to format file, directory, function, and class names. Use \( and \) for inline math, \[ and \] for block math.

    Given the user query, determine the primary intent and select the appropriate tool to call.
    {{ ctx.output_format }}
    {{ _.role('user') }}
    {{ prompt }}
    "#
}

// ##############################################################################
// CHAT TOOL
class SimpleChat {
  tool_name "SimpleChat" @description("Standard user input message without a need for any special handling.")
  content string @description("Your response content to the user's input message.")
}

test TestSimpleChat {
  functions [AgentChat]
  args {
    // prompt "hello how are you?"
    prompt "Write hello world in python."
  }
}
