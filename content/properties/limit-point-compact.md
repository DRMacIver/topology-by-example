---
name: Limit point compact
aliases: [weakly countably compact]
role: secondary
cross_ids:
  steen-seebach: weakly-countably-compact
  pi-base: P000021
lean: "∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)"
lean_invariant: TopologyByExample.Homeomorph.limitPointCompact_iff
references:
  - {source: steen-seebach-2e, locator: "p. 19", note: "calls this property \"weakly countably compact\""}
forms:
  adjective: limit point compact
  predicate: is limit point compact
  negation: is not limit point compact
  plural: are limit point compact
  plural_negation: are not limit point compact
---
## Definition

A space $X$ is **limit point compact** if every infinite subset of $X$ has an
accumulation point: a point $x$ every neighbourhood of which contains a point
of the subset other than $x$.

Equivalently, every closed discrete subset of $X$ is finite, since a subset has
no accumulation point exactly when it is closed and discrete (this is shown on
the page for [countable extent](countable-extent.md)).

## Conventions

- Some authors call this property "weakly countably compact".
