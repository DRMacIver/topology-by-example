---
name: Empty
aliases: ['Cardinality zero']
role: secondary
cross_ids:
  pi-base: P000137
lean: IsEmpty X
lean_invariant: TopologyByExample.Homeomorph.isEmpty_iff
forms:
  adjective: empty
  predicate: is empty
  negation: is nonempty
  plural: are empty
  plural_negation: are nonempty
---
## Definition

A space $X$ is **empty** if it has no points.

## Motivation

The empty space is a recurring edge case in general topology where quantifiers over points become vacuous, separating conventions across the literature. Tracking emptiness explicitly clarifies hypotheses in theorems that exclude degenerate spaces, such as whether the empty space counts as [connected](connected.md) or satisfies various separation and covering axioms. It sits at the bottom of the cardinality hierarchy below [subsingleton](subsingleton.md) and [finite](finite.md) spaces.
