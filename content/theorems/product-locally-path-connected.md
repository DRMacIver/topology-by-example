---
name: A product of two nonempty spaces is locally path connected iff both factors are
kind: transfer
operator: product
rule: iff-all
property: locally-path-connected
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.locallyPathConnectedSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is
[locally path connected](../properties/locally-path-connected.md) if and only if
$X$ and $Y$ are both locally path connected.

## Proof

*If $X$ and $Y$ are locally path connected.* Let $N$ be a neighbourhood of
$(x, y)$. It contains an open box $U \times V$ with $x \in U$ and $y \in V$.
Choose path connected neighbourhoods $M \subseteq U$ of $x$ and $M' \subseteq V$
of $y$. Then $M \times M'$ is a neighbourhood of $(x, y)$ lying in $N$, and it is
path connected: paths in $M$ and in $M'$, taken as the two coordinates, give a
path in $M \times M'$ between any two of its points.

*If $X \times Y$ is locally path connected.* Since $Y$ is nonempty, we may choose $y \in Y$. Let $N$ be a neighbourhood of $x \in X$. Then
$N \times Y$ is a neighbourhood of $(x, y)$, so it contains a path connected
neighbourhood $M$ of $(x, y)$, and $M$ contains an open box $U \times V \ni (x, y)$.
The image of $M$ under the continuous projection to $X$ is path connected, since
the projection of a path is a path; it contains $U$, so it is a neighbourhood of
$x$, and it lies in $N$. Exchanging the roles of $X$ and $Y$ gives the same for
$Y$. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction
only: if $Y$ is empty, then $X \times Y$ is empty, and so locally path connected, whatever $X$ is.
