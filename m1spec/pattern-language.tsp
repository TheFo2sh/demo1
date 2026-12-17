namespace M1Spec;

/** A catalog technology a pattern uses. Its name and icon are written for reading; the ids are what count. */
model PatternTechnology {
  catalog: string;
  technology: string;
  name: string;
  icon?: string;
}

/** The catalog technologies one pattern of the language uses: by its folder in the language's repository. */
model PatternTechnologies {
  pattern: string;
  title?: string;
  technologies: PatternTechnology[];
}

/**
 * An enterprise pattern language the project uses: where its patterns are - they live in that repository, not in
 * this one - and which catalog technologies each pattern is linked to.
 */
model PatternLanguageLink {
  id: string;
  name?: string;
  repository: string;
  patterns?: PatternTechnologies[];
}
