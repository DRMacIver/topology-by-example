---
name: Open orbits on a tree with marker coordinates make closed invariant sets of colours open
kind: general
concerns: {properties: [open-orbits, connected, second-countable, t0]}
status: lean
lean: TopologyByExample.ProjectiveTree.Data.open_invariant
---
## Statement

Let $T$ be a [normal binary Souslin tree](../axioms/binary-souslin-tree.md),
let $h(x)<\omega_1$ be the length of the sequence $x\in T$, and let $Y$ be
a topological space. Take maps $m:\omega_1\to T$ and $c:\omega_1\to Y$ all
of whose fibres are unbounded. Extend each $x\in T$ to
$b_x\in 2^{\omega_1}$ by setting, for $\xi\ge h(x)$, $b_x(\xi)=1$ exactly
when $m(\xi)=x$. Let $X$ be the set $T$ with the topology induced by
$x\mapsto(b_x,c(h(x)))\in 2^{\omega_1}\times Y$, as in the [realization
theorem](souslin-colours-realization.md), and call $q(x)=c(h(x))$ the
*colour* of $x$.

Suppose $Y$ is a [connected](../properties/connected.md)
[second-countable](../properties/second-countable.md)
[$T_0$](../properties/t0.md) space and $X$ has [open homeomorphism
orbits](../properties/open-orbits.md). Then every closed subset of $Y$
which every homeomorphism of $Y$ maps into itself is open.

## Proof

Let $A$ be such a closed set and $e$ a homeomorphism of $X$ onto itself.
By [recovery of the colours](souslin-marker-recover-colours.md), $e$
sends all points of $q^{-1}(A)$ of sufficiently great length into
$q^{-1}(A)$.

Every neighbourhood of a point $x$ contains points of arbitrarily great
length with the same colour as $x$. Indeed, take a basic neighbourhood
given by finitely many bits and an open set of colours. As in the
[realization theorem](souslin-colours-realization.md), the bits are
constant on the cone of all extensions of some node above $x$, and the
colour of $x$ occurs at arbitrarily great lengths in this cone. Since
$q^{-1}(A)$ is closed and $e$ is continuous, $e$ maps all of
$q^{-1}(A)$ into itself.

Thus $q^{-1}(A)$ is a union of orbits, hence open. The map $q$ is open
and onto, so $A$ is open. $\blacksquare$

As $Y$ is connected, such a set $A$ is then empty or all of $Y$.
