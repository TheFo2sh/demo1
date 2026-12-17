namespace M1Spec;

/** The template package an artifact was created from: where it is, and the version read. */
model TemplateSource {
  repository: string;
  path: string;
  templateId: string;
  packageId?: string;
  version: string;
  commitSha: string;
  importedAt: string;
}
