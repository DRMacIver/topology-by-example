---
name: "Fundamental groups in dimension at most one have no torsion"
kind: implication
hypotheses: [weak-hausdorff, dim-at-most-one]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.MonotoneLight.torsionFree
---
## Statement

Every [weak Hausdorff](../properties/weak-hausdorff.md) space of
[covering dimension at most one](../properties/dim-at-most-one.md) has
[torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

Suppose $a\in\pi_1(X,x)$ satisfies $a^n=1$ for a positive integer $n$.
A loop representing $a$ descends under $t\mapsto e^{2\pi it}$ to a map
$f:S^1\to X$. Traversing $z\mapsto f(z^n)$ once represents $a^n$, since
the power map traverses the circle $n$ times. A based nullhomotopy of
this loop gives a free nullhomotopy of the circle map by identifying
the endpoints throughout.

By [detection under finite coverings](nullhomotopic-circle-power.md),
$f$ is freely nullhomotopic. Transporting the constant loop back along
the track of the basepoint gives the identity at $x$, so $a=1$. $\blacksquare$
