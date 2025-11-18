import ballerina/io;
import ballerinax/arize as _;
// import ballerina/http;

type Data record {|
    string content;
|};

public function main() returns error? {
    string|error result = aiAgent.run("what is 9 + 8 / 2?");
    io:println(result);

    result =  aiAgent.run("Not add 90 to the previous result. What is the final result?");
    io:println(result);

    result =  aiAgent.run("Now devide the result by 2. What is the final result?");
    io:println(result);
}


// service on new http:Listener(9090) {
//     resource function post chat(string msg) returns json|error {
//         return aiAgent.run(msg);
//     }
// }