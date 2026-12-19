---
name: Asphericity for submetacompact pseudonormal T₀ spaces of dimension at most one
kind: implication
hypotheses: [t0, submetacompact, pseudonormal, dim-at-most-one]
conclusion: aspherical
status: lean
lean: TopologyByExample.ClosedPointRetraction.submeta_aspherical
---
## Statement

Every [submetacompact](../properties/submetacompact.md)
[pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md) space
of [dimension at most one](../properties/dim-at-most-one.md)
is [aspherical](../properties/aspherical.md).

## Proof

Each point [specialises to a closed point](t0-submetacompact-nonempty-implies-has-closed-point.md)
because the closure of a singleton is compact.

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
