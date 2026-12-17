namespace M1Spec;

/** Who decided a command's REST exposure: a person, or the AI's API review. The AI never overrides a person's decision. */
alias DecidedBy = "user" | "ai";

/** How a command is reached over HTTP. */
model RestExposure {
  enabled: boolean;
  method: "GET" | "POST" | "PUT" | "PATCH" | "DELETE";

  /** Starts with `/`; `{name}` is a path parameter. */
  url: string;
}

/** The HTTP response an event is proposed as, when a command's call ends with it. */
model RestResponse {
  enabled: boolean;
  statusCode: int32;

  /** A JSON example of the body. */
  body: string;
}

/** Which domain language item a contract is: the names are for reading, not read back. */
model ContractOf {
  id: string;
  name?: string;
  language: string;
  languageName?: string;
}

/**
 * A command's contract: its payload is the models after this const in the file - `input`,
 * `computed`, `output` and `context` - and how it is exposed over REST.
 */
model CommandContract extends ContractOf {
  rest?: RestExposure;
  restDecidedBy?: DecidedBy;
}

/** An event's contract: its payload is the models after this const; `response` how it answers a call. */
model EventContract extends ContractOf {
  response?: RestResponse;
}

/** A datastore's model: the models after this const. */
model DatastoreContract extends ContractOf {}

/** A domain language's work objects: the models after this const, each marked `@workObject(id)`. */
model WorkObjectSchema {
  language: string;
  languageName?: string;
}
