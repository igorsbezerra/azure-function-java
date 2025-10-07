package dev.igor.function;

import java.util.*;
import java.util.logging.Logger;

import com.microsoft.azure.functions.annotation.*;
import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.JsonMappingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.microsoft.azure.functions.*;

public class HelloWorld {
    @FunctionName("Hello")
    public HttpResponseMessage run(
            @HttpTrigger(name = "req", methods = {HttpMethod.GET, HttpMethod.POST}, authLevel = AuthorizationLevel.ANONYMOUS) HttpRequestMessage<Optional<String>> request,
            final ExecutionContext context) throws JsonMappingException, JsonProcessingException {
        
        ObjectMapper mapper = new ObjectMapper();
        Logger log = context.getLogger();

        Hello bodyRequest = mapper.readValue(request.getBody().get(), Hello.class);
        log.info("Java HTTP trigger processed a request body " + bodyRequest);
        
        return request.createResponseBuilder(HttpStatus.OK).body("Hello, " + bodyRequest.getName()).build();
    }
}
