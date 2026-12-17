namespace M1Spec;

/**
 * The domain language item an element is: the language's id and the item's id. The names are
 * written beside them for reading; M1Spec does not read them back - the ids are what count.
 */
model ItemRef {
  language: string;
  languageName?: string;
  item: string;
  itemName?: string;
}

/** What every element of a domain story or event model may carry besides its own fields. */
model Element {
  /** Unique in the story: activities, edges and steps name the elements they join by it. */
  id: string;

  /** A note on the element. */
  note?: string;

  version?: string;

  /** The type the story was drawn with, when it is not the element's own (egon.io). */
  drawnAs?: string;
}

/** Someone who acts in the story: a person, or a system. `icon` is the icon it is drawn with. */
model StoryActor extends Element {
  name: string;
  icon?: string;
  item?: ItemRef;
}

/** What actors work with: a document, an order, a call. */
model StoryWorkObject extends Element {
  name: string;
  icon?: string;
  item?: ItemRef;
}

/**
 * An activity: an actor does something with a work object (`from` the actor, `to` the work object),
 * or the work object goes on to another actor. The numbered activities are the story's sentences,
 * in their order.
 */
model StoryActivity extends Element {
  name?: string;
  from: string;
  to: string;
  number?: int32;

  /** Several activities may share the number: they happen at once. */
  sharedNumber?: boolean;
}

/** Any other element of the story: a group, a text annotation, a connection. `type` is its type as drawn. */
model StoryOther extends Element {
  type: string;
  name?: string;
  from?: string;
  to?: string;
  number?: int32;
}

/**
 * A step of the event model: `kind` is what it is - `command`, `event`, `policy`, `datastore`,
 * `humanActor`, a trigger (`triggerFrontendTrigger` a person's screen, `triggerEventTrigger` another
 * system's event, `triggerTimeTrigger` a schedule). `system` is the id of the system (an actor of a
 * domain language) whose column it is in.
 */
model EventModelStep extends Element {
  kind: string;
  name?: string;
  system?: string;

  /** The system's name, for reading; not read back. */
  systemName?: string;

  item?: ItemRef;
  number?: int32;
}

/** An edge of the event model, from one step to the next. */
model EventModelEdge extends Element {
  from: string;
  to: string;
  name?: string;
}

/** The event model built from the story: its steps and the edges between them. */
model EventModel {
  steps: EventModelStep[];
  edges: EventModelEdge[];
}

/** A domain story: who does what with which work object - and the event model built from it. */
model DomainStory {
  id: string;
  name: string;
  description?: string;
  actors: StoryActor[];
  workObjects: StoryWorkObject[];
  activities: StoryActivity[];
  others?: StoryOther[];
  eventModel: EventModel;
  template?: TemplateSource;
}
