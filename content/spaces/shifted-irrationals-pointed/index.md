---
name: Shifted irrationals in the pointed rational extension
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ShiftedIrrationals.Space
  module: TopologyByExample.Spaces.ShiftedIrrationals
forms:
  subject: the shifted irrationals in the pointed rational extension
---
## Definition

Take the subspace
$$
X=\{x\in\mathbb R:\sqrt 2+x\notin\mathbb Q\}
$$
of the [pointed rational extension](../pointed-rational-extension/index.md)
of the real line. All rational points lie in $X$, so a neighbourhood
base at $x$ consists of $\{x\}\cup(\mathbb Q\cap U)$ for Euclidean
open neighbourhoods $U$ of $x$.

## Description

Retaining the rational points makes this subspace
[separable](separable.md). It is also
[σ-closed-discrete](sigma-closed-discrete.md) and
[submetrizable](submetrizable.md). Translation onto the ordinary
irrationals shows that it is [not projectively Menger](projectively-menger.md).
