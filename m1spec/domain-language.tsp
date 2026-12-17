namespace M1Spec;

/** What every item of a domain language has. `icon` is an Iconify url (`iconify/mdi/cart`). */
model LanguageItem {
  /** Stable: stories, the event model and the API contracts refer to the item by it. */
  id: string;

  name: string;
  description?: string;
  icon?: string;
}

/** Kept because a story still uses it, though the template it came from dropped it. Not offered for new use. */
model Deprecatable {
  deprecated?: boolean;
}

model LanguageWorkObject extends LanguageItem {
  ...Deprecatable;
}

/** A person (`human`), a system the team builds (`internalSystem`), or one it doesn't (`externalSystem`). */
model LanguageActor extends LanguageItem {
  type: "human" | "internalSystem" | "externalSystem";

  /** For an external system: the catalog technology it is, as "{catalogId}/{technologyId}". */
  technology?: string;

  ...Deprecatable;
}

/** A command; `readModel` marks one that answers a question instead of changing state. */
model LanguageCommand extends LanguageItem {
  /** The work object the command is about. */
  workObject?: string;

  /** Its name, for reading; not read back. */
  workObjectName?: string;

  readModel?: boolean;
  ...Deprecatable;
}

model LanguageEvent extends LanguageItem {
  ...Deprecatable;
}

/** A domain language: the words a domain's stories are told in. */
model DomainLanguage {
  id: string;
  name: string;
  description?: string;
  icon?: string;

  /** Its colour on M1Spec's canvas, `#rrggbb`. */
  color?: string;

  workObjects: LanguageWorkObject[];
  actors: LanguageActor[];
  commands: LanguageCommand[];
  events: LanguageEvent[];
  policies: LanguageItem[];
  triggers: LanguageItem[];
  datastores: LanguageItem[];
  template?: TemplateSource;
}
