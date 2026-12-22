---
name: Local injective path connectedness in Artinian spaces
kind: general
concerns: {properties: [artinian, locally-injectively-path-connected, indiscrete, cardinality-less-than-c]}
status: lean
lean: TopologyByExample.ArtinianSpace.locallyInjectivelyPathConnected_iff
---
## Statement

An [Artinian](../properties/artinian.md) space $X$ is
[locally injectively path connected](../properties/locally-injectively-path-connected.md)
if and only if every minimal nonempty open set of
[cardinality less than $\mathfrak c$](../properties/cardinality-less-than-c.md)
is a clopen singleton.

The minimal nonempty open sets are precisely the nonempty open
[indiscrete](../properties/indiscrete.md) subspaces. Indeed, an open set
meeting a minimal one must contain it, and an indiscrete subspace has no
proper nonempty relatively open subset.

## Proof

Suppose first that $X$ is locally injectively path connected. Each point of
an open set of size less than $\mathfrak c$ has an open injectively path
connected neighbourhood inside that set. Such a neighbourhood is a
[singleton](injectively-path-connected-less-than-continuum-implies-subsingleton.md).
Each of these singletons is
[closed as well as open](locally-injectively-path-connected-isolated-implies-closed-point.md).
Thus a minimal nonempty open set of this size is a clopen singleton.

Conversely, assume the condition on minimal open sets. Since $X$ is
[Alexandrov](artinian-implies-alexandrov.md), every point $x$ has a least
open neighbourhood $K(x)$. We show that each $K(x)$ is injectively path
connected.

Take $y\in K(x)$ distinct from $x$. Then $K(y)\subseteq K(x)$, and by
the Artinian condition there is a minimal nonempty open set $V$ inside
$K(y)$. Every neighbourhood of $x$ or of $y$ contains $V$. If $V$ were a
closed singleton, its closure could not contain both points. Consequently
$|V|\geq\mathfrak c$.

Choose an injection $p\colon[0,1]\to V$. It is continuous because $V$ is
indiscrete. In $K(x)$ both $x$ and $y$ belong to the closure of its image.
The subspace $K(x)$ is Alexandrov, hence a [P-space](alexandrov-implies-p-space.md).
By the [argument for joining injective paths in P-spaces](joining-injective-paths-in-p-spaces.md),
the initial point of $p$ can be joined by an injective path to each other
point of this closure. The same result gives transitivity of the relation
of being equal or joined by an injective path. Thus $y$ can be joined to
$x$, and any two distinct points of $K(x)$ can be joined to one another.
The sets $K(x)$ form the required base. $\blacksquare$
