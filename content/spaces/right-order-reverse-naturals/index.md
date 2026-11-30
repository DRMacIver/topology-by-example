---
name: Right order topology on a countable conversely well-ordered set with no least element
aliases: [left ray topology on $\omega$]
family: right-order-topologies
hypothesis: [countable, no-bot, reverse-well-ordered, nontrivial]
hypothesis_phrase: "$X$ is nonempty and countable, has no least element, and every nonempty subset of $X$ has a greatest element"
order: 3
witness: {X: "ℕᵒᵈ"}
witness_proofs:
  countable: "inferInstanceAs (Countable ℕ)"
  nontrivial: "inferInstanceAs (Nontrivial ℕ)"
example: "the natural numbers in reverse order"
cross_ids:
  steen-seebach: [49]
  pi-base: S000199
construction: base
lean:
  module: TopologyByExample.Theorems.RightOrderTopologies
references:
  - {source: steen-seebach-2e, locator: "Example 49, p. 74", note: "the right order topology on a linearly ordered set"}
forms:
  subject: the right order topology on a countable conversely well-ordered set with no least element
---
## Definition

A nonempty countable linearly ordered set $X$ with no least element, in which every nonempty
subset has a greatest element, with its right order topology, whose open sets are
$\emptyset$, $X$ and the unions of open rays $(a, \to) = \{x : x > a\}$. The example is the
natural numbers in reverse order, $\cdots < 2 < 1 < 0$; its right order topology is the left
order topology of $\mathbb{N}$, whose nonempty open sets are $\mathbb{N}$ and the sets
$\{0, 1, \dots, n\}$.

## Description

The space is [scattered](../../families/right-order-topologies/values/scattered.md), since every nonempty subset has a greatest element,
and [first countable](../../families/right-order-topologies/values/first-countable.md); being countable, it is second countable and so
Lindelöf. But it is [not countably compact](../../families/right-order-topologies/values/not-countably-compact.md): the open rays from the
points of $X$ cover it, and no finitely many of them do, since $X$ has no least element. So it
is a Lindelöf, scattered, hyperconnected space that is not compact.
