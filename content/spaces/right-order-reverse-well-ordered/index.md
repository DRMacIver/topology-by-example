---
name: Right order topology on a countable conversely well-ordered set with a least element
aliases: [right ray topology on a three-point set, left ray topology on $\omega + 1$]
family: right-order-topologies
hypothesis: [countable, has-bot, reverse-well-ordered, nontrivial]
hypothesis_phrase: "$X$ is countable, has a least element and at least two points, and every nonempty subset of $X$ has a greatest element"
order: 1
witness: {X: "Fin 3"}
witness_proofs:
  has-bot: "⟨⊥, isBot_bot⟩"
example: "the three-point chain $0 < 1 < 2$"
cross_ids:
  steen-seebach: [49]
  pi-base: [S000187, S000166]
construction: base
lean:
  module: TopologyByExample.Theorems.RightOrderTopologies
references:
  - {source: steen-seebach-2e, locator: "Example 49, p. 74", note: "the right order topology on a linearly ordered set"}
forms:
  subject: the right order topology on a countable conversely well-ordered set with a least element
---
## Definition

The [right order topology](../../families/right-order-topologies/index.md) on a countable linearly
ordered set $X$ with at least two points, a least element, and a greatest element in every nonempty
subset. The example is the three-point chain $0 < 1 < 2$, whose open sets are $\emptyset$, $\{2\}$,
$\{1, 2\}$ and $\{0, 1, 2\}$. Every finite chain with at least two points is such a set, and so is
the ordinal $\omega + 1$ with its order reversed, whose right order topology is the left order
topology of $\omega + 1$. The two-point chain gives the
[Sierpiński space](../sierpinski-space/index.md).

## Description

The space is [compact](../../families/right-order-topologies/values/compact.md), since $X$ has a
least element, and [scattered](../../families/right-order-topologies/values/scattered.md), since
every nonempty subset has a greatest element. For each point $x$ the set of points below $x$ is
empty or has a greatest element, so the space is
[first countable](../../families/right-order-topologies/values/first-countable.md). Being also
countable, it is second countable, since
[countable first countable spaces are second countable](../../theorems/countable-first-countable-implies-second-countable.md). It is
[T₀](../../families/right-order-topologies/values/t0.md) but not T₁, since
[the closure of a point $x$ is $\{y : y \le x\}$](../../families/right-order-topologies/results/closure-of-point.md).
