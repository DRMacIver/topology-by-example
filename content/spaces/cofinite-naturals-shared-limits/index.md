---
name: Cofinite natural numbers with many limits
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RowLimits.Single
  module: TopologyByExample.Spaces.CofiniteRowExamples
forms:
  subject: the cofinite natural numbers with many limits
---
## Definition

To the [cofinite natural numbers](../cofinite-naturals/index.md)
adjoin a point $p_j$ for each $j\in\mathcal P(\mathcal P(\mathbb R))$.
A basic neighbourhood of $p_j$ consists of $p_j$ together with
$\{n\in\mathbb N:n\ge k\}$ for some $k\in\mathbb N$. The natural
numbers form an open subspace. The tails are cofinite and any two
have a common tail, so these sets give a base.

## Description

Every nonempty open set contains a tail. Thus the space is
[hyperconnected](hyperconnected.md) and has
[countable $\pi$-weight](countable-pi-weight.md). The added points
form a closed discrete subspace of
[cardinality greater than $2^{\mathfrak c}$](cardinality-at-most-2-to-c.md).
Together with the natural numbers they give a
[$\sigma$-closed-discrete cover](sigma-closed-discrete.md).
