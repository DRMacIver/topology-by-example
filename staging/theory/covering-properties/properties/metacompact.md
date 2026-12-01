---
name: Metacompact
role: secondary
aliases: []
cross_ids:
  steen-seebach: metacompact
  pi-base: P000031
lean: TopologyByExample.MetacompactSpace X
lean_invariant: TopologyByExample.Homeomorph.metacompactSpace_iff
definition_note:
  note: The definition is the single field of the class.
  lean: [TopologyByExample.metacompactSpace_iff]
references:
  - {source: steen-seebach-2e, locator: "Part I, p. 23", note: "definition"}
forms:
  adjective: metacompact
  predicate: is metacompact
  negation: is not metacompact
  plural: are metacompact
  plural_negation: are not metacompact
---
## Definition

A family of subsets is *point finite* if each point belongs to only finitely many
members. An open cover *refines* another if each member of the first is contained
in a member of the second.

A space is **metacompact** if every open cover has a point-finite open
refinement that covers the space.
