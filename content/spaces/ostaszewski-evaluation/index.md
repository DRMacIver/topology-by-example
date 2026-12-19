---
name: Double of a split Ostaszewski compactification
construction: base
requires: [diamond]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.OstaszewskiEvaluation.Space required_pos_diamond
  module: TopologyByExample.Spaces.OstaszewskiEvaluation
forms:
  subject: the double of a split Ostaszewski compactification
---
## Definition

Assume [diamond](../../axioms/diamond.md). Let $O$ be Ostaszewski's
space and $K=O\cup\{\infty\}$ its
[one-point compactification](../ostaszewski-compactification/index.md).
For $\alpha<\omega_1$, let $T_\alpha$ be the tail of $O$ comprising
the points at levels $\alpha$ and above in its construction. The tails
are closed in $O$ and have countable complements. Let $V$ be the
[one-point compactification of the rationals](../opc-rationals/index.md).

Choose distinct $z_\alpha\in O$ and functions $h_\alpha:K\to V$ for
$\alpha<\omega_1$ with the following properties.

* Each $h_\alpha$ is locally constant away from $z_\alpha$.
* Only finitely many values of $h_\alpha$ occur outside any given
  neighbourhood of $z_\alpha$.
* The restriction of $h_\alpha$ to $T_\alpha\setminus\{z_\alpha\}$
  takes every value of $V$.

[Such a choice is possible](results/columns.md). Form the subspace
$$
B=\{(x,t)\in K\times V^{\omega_1}:
  t_\alpha=h_\alpha(x)\text{ whenever }x\ne z_\alpha\}.
$$
For the projection $\pi:B\to K$, the fibre at $z_\alpha$ is a copy
of $V$, with just coordinate $\alpha$ free. Every other fibre is a
singleton.

The space $X$ is the quotient of two copies of $B$ obtained by
identifying corresponding points of the open set $S=\pi^{-1}(O)$.
Thus only the point over $\infty$ has two copies in $X$.

## Description

The space is [compact](compact.md), [pseudoradial](pseudoradial.md)
and [countably tight](countable-tightness.md). Each continuous image
of a compact Hausdorff space in $B$ has
[closed intersection with $S$](results/traces.md). This ensures that
$X$ is [weak Hausdorff](weak-hausdorff.md), hence
[$k_2$-Hausdorff](../../theorems/weak-hausdorff-implies-k2-hausdorff.md).
The two compact copies of $B$ intersect in a noncompact set, so
$X$ [fails coherence](coherent.md).
