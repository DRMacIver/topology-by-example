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

Limit point compactness is the conclusion of the Bolzano–Weierstrass theorem: every infinite set has an accumulation point. It is implied by [countable compactness](../theorems/countably-compact-implies-limit-point-compact.md), and for [T₁](../theorems/t1-limit-point-compact-implies-countably-compact.md) spaces the two are equivalent. Without T₁ they differ: the [right order topology on the reals](../spaces/right-order-reals/index.md) is limit point compact but not countably compact. The property implies [countable extent](../theorems/limit-point-compact-implies-countable-extent.md).

## Conventions

- Some authors call this property "weakly countably compact".
