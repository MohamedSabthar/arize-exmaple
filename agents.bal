import ballerina/ai;

final ai:Agent aiAgent = check new (
    systemPrompt = {role: "Math tutor", instructions: string `Answer the questions using the provided tool. You must only use tools to derive the answers and use format tool to format the answer`}, model = aiWso2modelprovider, tools = [sumTool, divTool, formatTool]
);

# Provides sum of two integers.
@ai:AgentTool
@display {label: "", iconPath: ""}
isolated function sumTool(int first, int second) returns int {
    int result = sum(first, second);
    return result;
}

# Devides first number by the second number
@ai:AgentTool
@display {label: "", iconPath: ""}
isolated function divTool(int first, int second) returns int|error {
    int result = div(first, second);
    return result;
}

# fomats the result in a presentable way to the student
@ai:AgentTool
@display {label: "", iconPath: ""}
isolated function formatTool(string result) returns string|error {
    string resp = check aiWso2modelprovider->generate(`format the answer ${result} with emoji`);
    return resp;
}


// import ballerina/ai;

// final ai:Agent aiAgent = check new (
//     systemPrompt = {role: "Math tutor", instructions: string `Answer the questions using the provided tool`}, model = aiWso2modelprovider, tools = [sumTool, divTool]
// );

// # Provides sum of two integers.
// @ai:AgentTool
// @display {label: "", iconPath: ""}
// isolated function sumTool(int first, int second) returns int {
//     int result = sum(first, second);
//     return result;
// }

// # Devides first number by the second number
// @ai:AgentTool
// @display {label: "", iconPath: ""}
// isolated function divTool(int first, int second) returns int|error {
//     int result = div(first, second);
//     return result;
// }
