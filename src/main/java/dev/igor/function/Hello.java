package dev.igor.function;

import com.fasterxml.jackson.annotation.JsonProperty;

public class Hello {
    @JsonProperty("name")
    private String name;

    public Hello() {
    }

    public Hello(String name) {
        this.name = name;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }
}
