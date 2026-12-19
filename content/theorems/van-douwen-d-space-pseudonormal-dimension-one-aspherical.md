---
name: Asphericity for pseudonormal D-spaces of dimension at most one
kind: implication
hypotheses: [van-douwen-d-space, pseudonormal, dim-at-most-one]
conclusion: aspherical
status: lean
lean: TopologyByExample.ClosedPointRetraction.dSpace_aspherical
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
of [dimension at most one](../properties/dim-at-most-one.md)
is [aspherical](../properties/aspherical.md).

## Proof

The neighbourhood assignment property gives
[a closed specialisation](paracompact-collectionwise-hausdorff-van-douwen-d-space-implies-normal.md)
of each point.

Let $Y$ be the subspace of closed points and choose $r(x)\in Y$
in the closure of each singleton $\{x\}$. This choice fixes $Y$.
For any closed point $p$ in an open set $U$, pseudonormality gives an
open neighbourhood $V$ of $p$ with $\overline V\subseteq U$. This
separates distinct closed points, making $Y$ Hausdorff. Also, if
$r(x)=p$ then $x\in V$ and $r(V)\subseteq\overline V\subseteq U$,
so $r$ is continuous.

The [retract](retract-covering-dimension.md) $Y$ has dimension at most
one. Its inclusion is a homotopy inverse to $r$. Indeed, keep each $x$
fixed until the final instant, then send it to $r(x)$. Continuity at
that instant follows because $r$ is continuous and every open set
containing $r(z)$ contains $z$.

All [higher homotopy groups of $Y$](weak-hausdorff-dimension-one-aspherical.md)
vanish. The homotopy equivalence induces isomorphisms on these groups
at each basepoint. $\blacksquare$
