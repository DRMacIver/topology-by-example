---
name: 'Convergent sequence with a Sierpiński limit'
aliases: []
construction: base
lean:
  type: "TopologyByExample.SequenceSierpinskiLimit"
  module: TopologyByExample.Spaces.SierpinskiLimits
forms:
  subject: 'the convergent sequence with a Sierpiński limit'
---
## Definition

The space is $\mathbb N \cup \{\infty, q\}$. The open sets are the sets that do not contain $\infty$, and the sets that contain $\infty$, $q$ and all but finitely many natural numbers. The subspace $S = \mathbb N \cup \{\infty\}$ is the [one-point compactification of the discrete natural numbers](../opc-discrete-naturals/index.md).

Equivalently, the space is the subspace $(S \times \{0\}) \cup \{(\infty, 1)\}$ of the product of $S$ with the [Sierpiński space](../sierpinski-space/index.md) $\{0, 1\}$, whose open point is $1$. Here $q$ is $(\infty, 1)$ and every other
point $x$ is $(x, 0)$. The sets $U \times \{0, 1\}$ and $U \times \{1\}$ with $U$ open in $S$ form a base of the product. The first meets the subspace in $U$, together with $q$ if $\infty \in U$. The second meets it in $\{q\}$ or in the empty set. These traces
form a base of the topology above.

## Description

The sequence $0, 1, 2, \dots$ converges to $\infty$, and the constant sequence $q$ converges to $\infty$ as well. The space is [compact](compact.md), [second countable](second-countable.md) and [not T₁](t1.md), and $\infty$ is [the only point that is not isolated](almost-discrete.md). The point $\infty$ has no least neighbourhood, so the space is [not Alexandrov](alexandrov.md).
