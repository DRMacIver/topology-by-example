---
name: Ψ-spaces with a point below the tips and a focal point
parameters: 'an almost disjoint family $\mathcal B$ of infinite subsets of $\mathbb N$'
conditions: []
lean:
  binders: '(A : TopologyByExample.Alpha.RootedPsi.Family)'
  space: TopologyByExample.Alpha.RootedPsi.Carrier A
  module: TopologyByExample.Spaces.RootedPsi
forms:
  subject: a Ψ-space with a point below the tips and a focal point
---
## Definition

Let $\mathcal B$ be a family of infinite subsets of $\mathbb N$
with pairwise finite intersections. Start with its
[Ψ-space](../psi-spaces/index.md). The natural numbers are isolated.
At the tip $t_b$ for $b\in\mathcal B$, a basic neighbourhood consists
of $t_b$ and all but finitely many members of $b$.

First adjoin a point $p$. Its open neighbourhoods are the sets
$\{p\}\cup U$ with $U$ open in the Ψ-space and containing every tip.
Then adjoin a [focal point](../../properties/has-focal-point.md) $q$
whose only neighbourhood is the whole space. At each step keep all
previous open sets.

## Description

At $p$ a set converges precisely when its natural part belongs to the
[double orthogonal](../../theorems/convergence-below-psi-tips.md)
of $\mathcal B$. This is the only point where an $\alpha$-property can
fail. The other points have countable neighbourhood bases.
By choosing $\mathcal B$ one can [reproduce all five local properties](../../theorems/alpha-weak-psi-model.md)
of any point in a countably infinite space.

All members are [weakly first countable](values/weakly-first-countable.md)
and [Fréchet–Urysohn](values/frechet-urysohn.md). The focal point gives
[compactness](../../theorems/has-focal-point-implies-compact.md), and the
space is [coherent](values/coherent.md). Removing $p$ and $q$ leaves a
[totally disconnected space](values/has-countable-dispersion-set.md).
