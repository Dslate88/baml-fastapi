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
  requestedFiles string[] @description("List of files you think would be helpful to see based on the imports in other files.")
  content string @description("Your response content to the user's input message.")
}

function HarpoonList(prompt: string) -> FileDataExtraction {
  // client OPENAIGPT4o
  client OPENAIGPT5_NANO
  prompt #"
    You are an expert code reviewer. Think step by step. Use the GOAL and the FILES below to help.",
    {{ ctx.output_format }}
    {{ _.role('user') }}
    {{ prompt }}
    "#
}
test TestFileData {
  functions [HarpoonList]
  args {
    prompt #"
  You are an expert code reviewer. Think step by step. Use the GOAL and the FILES below to help.",

  GOAL: create test case code for me to try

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