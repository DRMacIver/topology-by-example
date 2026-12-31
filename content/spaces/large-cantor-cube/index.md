---
name: Cantor cube indexed by the double power set of the reals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LargeCantorCube.Space
  module: TopologyByExample.Spaces.LeafBundle013
forms:
  subject: the Cantor cube indexed by the double power set of the reals
---
## Definition

Let $I=\mathcal P(\mathcal P(\mathbb R))$. Take the product $\{0,1\}^I$
of copies of the discrete two-point space indexed by $I$.

## Description

This [dyadic](dyadic.md) space is large enough that [every dense subset
has cardinality greater than the continuum](density-at-most-c.md). It is
[zero-dimensional](zero-dimensional.md) and
[admits a topological group structure](admits-topological-group-structure.md), and
[its cardinality exceeds $2^{\mathfrak c}$](cardinality-at-most-2-to-c.md).
