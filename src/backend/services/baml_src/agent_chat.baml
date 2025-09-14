// ##############################################################################
// Agent
function AgentChat(prompt: string) -> SimpleChat | FileDataExtraction {
  client OPENAIGPT4o
  prompt #"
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
  ai_response string @description("Your response to the user's input message.")
}

test TestSimpleChat {
  functions [AgentChat]
  args {
    prompt "hello how are you?"
  }
}

// ##############################################################################
// HARPOON TOOL
class FileData {
  index int
  filePath string
  fileName string
  fileContent string
}

class FileDataExtraction {
  tool_name "FileDataExtraction" @description("Use this tool to format a collection of files for the specified users goal.")
  goal string
  fileContent FileData[]
  ai_response string @description("Your response to the user's input message, leveraging the file content to respond to the stated goal.")
}

test TestFileData {
  functions [AgentChat]
  args {
    prompt #"
  GOAL: explain this code at a high level
OAL: fill out goal
FILE NAME BEGIN: example/add.py
  FILE CONTENT BEGIN
  def add_numbers(x, y):
    return x + y
  FILE CONTENT END

  FILE NAME BEGIN: example/multiply.py
  FILE CONTENT BEGIN
  def add_numbers(x, y):
    return x + y

  def multiply_numbers(x, y):
      return x * y

  FILE CONTENT END
  
      "#
  }
}
// ##############################################################################