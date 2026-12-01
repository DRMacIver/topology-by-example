---
name: Countably metacompact
role: secondary
aliases: []
cross_ids:
  steen-seebach: countably-metacompact
  pi-base: P000033
lean: TopologyByExample.CountablyMetacompactSpace X
lean_invariant: TopologyByExample.Homeomorph.countablyMetacompactSpace_iff
definition_note:
  note: The definition is the single field of the class.
  lean: [TopologyByExample.countablyMetacompactSpace_iff]
references:
  - {source: steen-seebach-2e, locator: "Part I, p. 23", note: "definition"}
forms:
  adjective: countably metacompact
  predicate: is countably metacompact
  negation: is not countably metacompact
  plural: are countably metacompact
  plural_negation: are not countably metacompact
---
## Definition

A family of subsets is *point finite* if each point belongs to only finitely many
members. An open cover *refines* another if each member of the first is contained
in a member of the second.

A space is **countably metacompact** if every countable open cover has a point-finite open
refinement that covers the space.
