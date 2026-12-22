---
name: Invariant classes in completely normal ultraconnected Artinian spaces
kind: general
concerns:
  properties: [artinian, completely-normal, ultraconnected, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.ArtinianSpace.invariant_closure
---
## Statement

Let $X$ be [Artinian](../properties/artinian.md),
[completely normal](../properties/completely-normal.md) and
[ultraconnected](../properties/ultraconnected.md). For each $x \in X$
there is a $y \in \overline{\{x\}}$ such that for every
$z \in \overline{\{y\}}$ and every homeomorphism $h$ of $X$ onto itself,
$h(z)$ is topologically indistinguishable from $z$.

## Proof

The orbit of $x$ meets
[only finitely many indistinguishability classes](artinian-orbit-indistinguishability-classes.md).
Points in the same class have the same closure. Thus the singleton
closures of the points in this orbit form a finite family of nonempty
closed sets. Ultraconnectedness makes their intersection nonempty, by
induction on the size of the family. Choose $y$ in that intersection.

For any homeomorphism $h$ and any $z \in \overline{\{y\}}$, we have
$z \in \overline{\{x\}}$ and $z \in \overline{\{h^{-1}(x)\}}$.
Thus $z$ and $h(z)$ both lie in $\overline{\{x\}}$, so they are
[comparable by complete normality](completely-normal-comparable-specialisations.md).
They are in the same orbit and hence
[indistinguishable](artinian-comparable-orbit-points.md).
$\blacksquare$
