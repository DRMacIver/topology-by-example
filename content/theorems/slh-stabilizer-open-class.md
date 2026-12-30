---
name: An open indistinguishability class from a point stabilizer
kind: general
concerns: {properties: [strongly-locally-homogeneous, open-orbits, nontrivial-point-stabilizers]}
status: lean
lean: TopologyByExample.LocalMotions.open_class
---
## Statement

Let $x$ be a point of a [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space $X$. Suppose every autohomeomorphism fixing $x$ fixes every
point in the orbit of $x$. Then the set of points topologically
indistinguishable from $x$ is open.

## Proof

If $x$ is isolated, its class is the open singleton $\{x\}$.
Suppose then that $x$ is not isolated.

Every open neighbourhood of a point $y$ in the orbit of $x$ must
contain $x$. Otherwise take a smaller open neighbourhood $U$ of $y$
on which the autohomeomorphisms supported in $U$ act transitively.
They all fix $x$, hence also $y$. This forces $U=\{y\}$, making
$y$ and therefore $x$ isolated.

Write $y=e(x)$ for an autohomeomorphism $e$. Every open neighbourhood
of $e^{-1}(x)$ contains $x$, so applying $e$ shows that every open
neighbourhood of $x$ contains $y$. Thus all points in the orbit
are indistinguishable from $x$. Since the
[orbit is open](slh-implies-open-orbits.md), it also contains every
point indistinguishable from $x$. $\blacksquare$
