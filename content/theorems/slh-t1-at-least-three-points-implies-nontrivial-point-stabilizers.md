---
name: Nontrivial point stabilizers in strongly locally homogeneous T₁ spaces
kind: implication
hypotheses: [strongly-locally-homogeneous, t1, at-least-three-points]
conclusion: nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.SlhStabilizers.nontrivial_point_stabilizers
---
## Statement

Every [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
[$T_1$](../properties/t1.md) space with
[at least three points](../properties/at-least-three-points.md) has
[nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

Fix $x \in X$. If some point $y \ne x$ is not isolated, then $X \setminus \{x\}$
is an open neighbourhood of $y$ because $X$ is $T_1$. Strong local homogeneity
provides an open neighbourhood $U \subseteq X \setminus \{x\}$ of $y$ on which
autohomeomorphisms supported in $U$ act transitively. Because $y$ is not
isolated, $U$ contains a point $z \ne y$, and a supported homeomorphism moving
$y$ to $z$ fixes $x$ while differing from the identity.

Otherwise every point other than $x$ is isolated. Since $X$ has at least three
points, we may pick two distinct points $y, z \in X \setminus \{x\}$. Both
$\{y\}$ and $\{z\}$ are clopen, so transposing $y$ and $z$ while fixing all
other points defines a nontrivial autohomeomorphism fixing $x$. $\blacksquare$
