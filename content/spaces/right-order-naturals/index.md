---
name: Right order topology on a countable set with a least element and no greatest element
aliases: [right ray topology on $\omega$, right order topology on the natural numbers]
family: right-order-topologies
hypothesis: [countable, has-bot, no-top, nontrivial]
hypothesis_phrase: "$X$ is countable and has a least element but no greatest element"
order: 2
witness: {X: "ℕ"}
witness_proofs:
  has-bot: "⟨⊥, isBot_bot⟩"
example: 'the natural numbers $\mathbb{N}$'
cross_ids:
  steen-seebach: [49]
  pi-base: S000200
construction: base
lean:
  module: TopologyByExample.Theorems.RightOrderTopologies
references:
  - {source: steen-seebach-2e, locator: "Example 49, p. 74", note: "the right order topology on a linearly ordered set"}
forms:
  subject: the right order topology on a countable set with a least element and no greatest element
---
## Definition

A countable linearly ordered set $X$ with a least element and no greatest element, with its
right order topology, whose open sets are $\emptyset$, $X$ and the unions of open rays
$(a, \to) = \{x : x > a\}$. The example is the natural numbers $\mathbb{N}$, whose nonempty
open sets are the rays $\{n, n + 1, \dots\}$.

## Description

The space is [compact](../../families/right-order-topologies/values/compact.md), since $X$ has a least element, and
[first countable](../../families/right-order-topologies/values/first-countable.md), being countable. Yet it is
[meagre in itself](../../families/right-order-topologies/values/not-second-category.md): it is the union of the countably many closed
rays $(\leftarrow, x]$, $x \in X$, each nowhere dense since some point lies above it. So it is
a compact space that is not of second category.
