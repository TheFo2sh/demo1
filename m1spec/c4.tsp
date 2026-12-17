namespace M1Spec;

/** A database schema's design: its ERD, and the domain languages it was generated from. */
model SchemaItemState {
  schemaName?: string;

  /** Mermaid `erDiagram` source. */
  erd?: string;

  domainLanguageIds?: string[];
  designNotes?: string;

  /** The languages' work object schemas when the ERD was generated from them: what tells it fell behind. */
  domainLanguageFingerprint?: string;
}

/**
 * A C4 element's own state, beside the C4 model: what its item type marks architecture, under the type's name.
 * Never a secret - a database's connection string stays in M1Spec.
 */
model C4Item {
  element: string;
  name?: string;
  type: string;
  schema?: SchemaItemState;
}
