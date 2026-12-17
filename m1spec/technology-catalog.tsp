namespace M1Spec;

alias PackageManagerName = "nuget" | "npm" | "pip" | "maven" | "go" | "terraform" | "other" | "cargo" | "rubyGems" | "composer" | "pulumi" | "restApi";

/**
 * A technology catalog of the project: the technologies its architecture is built with - the C4 model's platforms,
 * the actors' technologies. Each technology is a folder of `technologies/` beside the catalog's file.
 */
model TechnologyCatalog {
  id: string;
  name: string;

  /** The package managers its technologies come from; none is every one. */
  packageManagers: PackageManagerName[];
}

/** How a technology is used through one of its packages; the guide is the markdown file `file` names. */
model TechnologyUsageGuide {
  packageManager: PackageManagerName;
  package: string;

  /** The version the catalog pins the package to; absent is the latest. */
  version?: string;

  /** In the technology's folder: `guides/{manager}--{package}.md`. */
  file: string;
}

/** A configuration file for using the technology: the file `file` names, in its own language. */
model TechnologyConfiguration {
  id: string;
  name: string;
  language: "json" | "xml" | "yaml";

  /** In the technology's folder: `configurations/{name}.{json|xml|yaml}`. */
  file: string;
}

/** An architecture decision record about the technology: the markdown file `file` names. */
model TechnologyDecision {
  id: string;
  title: string;

  /** The ADR template it was started from ("nygard", "madr", ...). */
  template?: string;

  /** In the technology's folder: `decisions/{title}.md`. */
  file: string;
}

/**
 * What kind of technology it is. Anything but a library or a third party runs on a platform; "other" is described.
 * `decidedBy` "user" is a person's decision, which the AI never changes: a classification changed here is one.
 */
model TechnologyClassification {
  types: ("library" | "managedService" | "computePlatform" | "dataPlatform" | "thirdParty")[];
  platform?: "aws" | "azure" | "gcp" | "kubernetes" | "docker" | "openShift" | "other";
  otherPlatform?: string;

  /** What can run on it in a logical zone; absent while nobody has decided. */
  hosts?: ("system" | "database")[];

  decidedBy?: "ai" | "user";
}

/**
 * A technology of a catalog, as its folder's `technology.tsp`: what it is, and which files beside it hold its
 * texts. The catalog's name is written for reading, not read back. A file in the folder it does not name is not its.
 */
model Technology {
  id: string;
  catalog: string;
  catalogName?: string;
  name: string;

  /** Its documentation: `description.md` in its folder. */
  description?: string;
  vendor?: string;
  license?: string;
  url?: string;
  icon?: string;
  classification: TechnologyClassification;
  usageGuides: TechnologyUsageGuide[];
  configurations: TechnologyConfiguration[];
  decisions: TechnologyDecision[];
}
