---
name: "Compact, CW-complex, Aspherical implies Torsion-free fundamental group"
kind: implication
hypotheses: [compact, cw-complex, aspherical]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.AsphericalCW.torsionFree
---
## Statement

Every [compact](../properties/compact.md) [aspherical](../properties/aspherical.md) [CW-complex](../properties/cw-complex.md) has a [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

Let $X$ be a compact aspherical CW-complex, let $x \in X$, and let $C$ be the path
component of $x$. The space $X$ is
[locally path connected](cw-complex-implies-locally-path-connected.md), so its path
components are open, and $C$ is open and closed. In particular $C$ is compact.

*$C$ is a CW-complex.* It is Hausdorff, as a subspace of $X$. A closed cell $\Phi_\alpha(D^{n_\alpha})$ is path connected, so it
lies in $C$ or is disjoint from $C$. The open cells contained in $C$ partition $C$, and
the boundary of each of them lies in finitely many open cells of lower dimension, which
may be taken to meet that boundary and so to lie in $C$. If $A \subseteq C$ meets every
closed cell contained in $C$ in a closed set, then it meets every closed cell of $X$ in a
closed set, so $A$ is closed.

For $n \ge 1$ the spaces $S^n$ and $S^n \times [0,1]$ are path connected, so every continuous
map from one of them to $X$ that takes a value in $C$ takes all its values in $C$. So $\pi_n(C, y) = \pi_n(X, y)$ for every $y \in C$ and $n \ge 1$. In
particular $C$ is aspherical, and $C$ is connected. Since
[a compact connected aspherical CW-complex has a torsion-free fundamental group](cw-compact-connected-aspherical-implies-torsion-free-pi1.md),
the group $\pi_1(X, x) = \pi_1(C, x)$ is torsion-free. $\blacksquare$
