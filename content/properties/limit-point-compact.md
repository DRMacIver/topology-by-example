---
name: Limit point compact
aliases: [weakly countably compact]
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
no accumulation point exactly when it is closed and discrete (see
[countable extent](countable-extent.md)).

## Motivation

Limit point compactness is the Bolzano–Weierstrass property: every infinite subset has an accumulation point. It is implied by [countable compactness](countably-compact.md), and in [$T_1$](t1.md) spaces the two properties coincide; in general spaces, however, limit point compactness is strictly weaker. It is also a natural finiteness strengthening of [countable extent](countable-extent.md), requiring every closed discrete subset to be finite rather than merely countable.

## Conventions

- Some authors call this property "weakly countably compact".
