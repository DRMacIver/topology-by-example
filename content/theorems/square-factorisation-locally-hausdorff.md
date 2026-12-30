---
name: Hausdorff neighbourhoods from factorisations of the square
kind: general
concerns: {properties: [t1, locally-injectively-path-connected, semilocally-simply-connected, locally-hausdorff, totally-disconnected]}
status: lean
lean: TopologyByExample.MonotoneLight.SquareTest.locallyHausdorff
---
## Statement

Let $X$ be a [$T_1$](../properties/t1.md) space that is
[locally injectively path connected](../properties/locally-injectively-path-connected.md)
and [semilocally simply connected](../properties/semilocally-simply-connected.md).
Suppose every continuous map $I^2\to X$ factors through a Hausdorff
space $Y$ containing no simple closed curve by continuous maps
$g:I^2\to Y$ and $q:Y\to X$, with every fibre of $q$ totally disconnected.
Then $X$ is [locally Hausdorff](../properties/locally-hausdorff.md).

## Proof

Let $p$ be an injective path and let $r$ be homotopic to $p$ relative
to their endpoints. Factor the homotopy as $q\circ g$. On each side
of the square corresponding to a fixed endpoint, $g$ has connected
image in a single fibre of $q$, so is constant. The other two sides
therefore give paths $P,R$ in $Y$ with common endpoints, mapping by
$q$ to $p,r$ respectively. Since $p$ is injective, $P$ is an arc.
The image of $R$ [contains an arc](hausdorff-path-contains-arc.md)
between the same endpoints. By [uniqueness](no-circle-unique-arcs.md),
this arc has image $P(I)$. Hence $p(I)\subseteq r(I)$.

For each $x\in X$, choose an open injectively path connected
neighbourhood $V$ such that every loop in $V$ based at $x$ contracts
in $X$. By change of basepoint the same holds at every point of $V$.
Thus any two paths in $V$ with the same endpoints are homotopic
relative to those endpoints in $X$.

For distinct $a,b\in V$, choose an injective path $p$ in $V$ joining
them and set $c=p(1/2)$. Every path from $a$ to $b$ in $V$ passes
through $c$ by the first paragraph. Hence $a$ and $b$ belong to
different path components of $V\setminus\{c\}$. This set is open
by the $T_1$ axiom and its path components are open by
[local path connectivity](locally-injectively-path-connected-implies-locally-path-connected.md).
Thus $V$ is Hausdorff. $\blacksquare$
