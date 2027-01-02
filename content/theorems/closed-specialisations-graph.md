---
name: 'A homotopy equivalence after refining the topology along closed specialisations'
kind: general
concerns:
  properties: [collectionwise-hausdorff, pseudonormal, dim-at-most-one, has-countable-dispersion-set, sequential]
status: lean
lean: TopologyByExample.CurveTests.Separates.reduction
---
## Statement

Suppose each $x\in X$ specialises to a closed point, and disjoint
open sets separate any closed point from any countable closed discrete
set missing it. Assume $X$ has [dimension at most one](../properties/dim-at-most-one.md)
or a [countable dispersion set](../properties/has-countable-dispersion-set.md).

There is a finer topology on $X$, possibly the same topology, with the
same convergent sequences and limits, and a homotopy equivalence from
this space to a space $Y$ satisfying one of the following conditions.
Its fibres are closed in the original topology.

* $Y$ is [weak Hausdorff](../properties/weak-hausdorff.md) of [dimension at most one](../properties/dim-at-most-one.md).
* $Y$ has [unique sequential limits](../properties/unique-sequential-limits.md)
  and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Let $Y$ be the subspace of closed points. Distinct points of $Y$
have disjoint open neighbourhoods in $X$. Hence $Y$ is Hausdorff
and the closed specialisation $r(x)$ of $x$ is unique. Indeed, every
open set containing $r(x)$ contains $x$. This also shows that each
fibre is closed. For $r(x)\ne y$, separate $r(x)$ and $y$ by disjoint
open sets. The first contains $x$ and the second contains the entire
fibre over $y$.

For a finite open cover of $Y$, extend each member to an open set
of $X$. The extensions cover $X$ by specialisation, so any shrinking
of multiplicity at most two restricts to one on $Y$. Thus $Y$
inherits the dimension bound when it holds. It also inherits a
countable dispersion set by intersection, since total disconnectedness
passes to subspaces.

Give $X$ the topology of the graph $Z$ of $r$ in $X\times Y$.
The first projection is continuous. Conversely $r$ preserves
convergent sequences and their limits by
[continuous variation on sequential domains](closed-specialisations-countable-discrete.md),
applied to the map from the standard convergent sequence
$\mathbb N\cup\{\infty\}$ into $X$ taking $\infty$ to the given limit.
Thus $x\mapsto(x,r(x))$ preserves those sequences and limits too.

The second projection has the continuous section $y\mapsto(y,y)$.
As $(x,r(x))$ specialises to $(r(x),r(x))$, the section followed
after the projection is [homotopic to the identity](pointwise-specialisation-homotopy.md). $\blacksquare$
