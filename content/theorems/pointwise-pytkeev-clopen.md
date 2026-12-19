---
name: A clopen cover characterisation of the Pytkeev property of pointwise convergence
kind: general
concerns:
  operators: [pointwise-function-space]
  properties: [pytkeev, zero-dimensional, metrizable, omega-lindelof]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.pytkeev_iff_clopen
---
## Statement

Let $X$ be [zero-dimensional](../properties/zero-dimensional.md)
and let $Y$ be metrizable with at least two points. The
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ has the [Pytkeev property](../properties/pytkeev.md)
if and only if every clopen [$\omega$-cover](gamma-and-omega-covers.md)
of $X$ admits a sequence of infinite subfamilies whose intersections
form an $\omega$-cover.

## Proof

Choose distinct points $a,b\in Y$. For each member $U$ of a clopen
$\omega$-cover take the function equal to $a$ on $U$ and $b$
elsewhere. The constant $a$ lies in the closure of this family,
since every finite set lies in some $U$. No $U$ equals $X$, so
the constant is absent. Apply the Pytkeev property and take the
subfamilies of the cover corresponding to the infinite sets of
functions obtained. For each finite $F\subseteq X$ the requirement
that a function avoid $b$ on $F$ defines a neighbourhood of the
constant $a$. It contains one entire set of functions, so $F$
lies in the intersection of the corresponding subfamily.

Conversely, suppose the condition on clopen covers holds. Each open
$\omega$-cover has a clopen $\omega$-cover refining it. Indeed,
for each finite set choose an original member containing it, then
cover the finite set by finitely many clopen sets inside that member
and take their union. Apply the condition to this refinement. From
each infinite subfamily choose one member and enlarge it to a member
of the original cover. These choices give a countable $\omega$-subcover.

Thus $X$ is [$\omega$-Lindelöf](../properties/omega-lindelof.md),
hence [Lindelöf](omega-lindelof-implies-lindelof.md) and therefore
[ultraparacompact](zero-dimensional-lindelof-implies-ultraparacompact.md).
By [clopen interpolation](ultraparacompact-clopen-interpolation.md),
the [cover criterion](pointwise-pytkeev-cover.md) applies with
$\mathcal Q$ the family of clopen sets. $\blacksquare$
