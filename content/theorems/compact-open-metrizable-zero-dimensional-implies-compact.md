---
name: Compact-open inversion on locally compact zero-dimensional metric spaces
kind: implication
hypotheses: [metrizable, locally-compact, zero-dimensional, compact-open-homeo-group, ~has-isolated-point]
conclusion: compact
status: lean
lean: TopologyByExample.HomeoGroups.compact_of_metrizable_zeroDimensional_compactOpenHomeoGroup
---
## Statement

Let $X$ be [metrizable](../properties/metrizable.md),
[locally compact](../properties/locally-compact.md) and
[zero-dimensional](../properties/zero-dimensional.md), with no
[isolated points](../properties/has-isolated-point.md).
If the [compact-open topology makes its homeomorphism group a topological group](../properties/compact-open-homeo-group.md),
then $X$ is [compact](../properties/compact.md).

## Proof

Suppose $X$ is noncompact. There is a base of compact clopen sets, since
we may shrink any open neighbourhood first to a compact neighbourhood and
then to a clopen one. Each nonempty compact clopen subspace is homeomorphic
to the Cantor set by [Brouwer’s characterisation](brouwer-cantor-characterisation.md). Indeed, each is compact
metrizable, hence second countable, and inherits zero-dimensionality and
the absence of isolated points.

Fix a compact clopen neighbourhood $W$ of $x$. If inversion were continuous,
finitely many conditions $h[K_i]\subseteq U_i$, with $K_i$ compact and $U_i$
an open neighbourhood of $K_i$, would suffice to force $h^{-1}(x)\in W$.

Choose a compact clopen neighbourhood $A$ of $x$ in $W$, contained in $U_i$
whenever $x\in K_i$ and disjoint from $K_i$ otherwise. Choose a nonempty
clopen set $D\subseteq A$ missing $x$, using that $x$ is not isolated.
Take a nonempty compact clopen set $B$ outside $W\cup\bigcup_i K_i$.

Map $A$ homeomorphically onto $D$, map $B$ homeomorphically onto
$B\cup(A\setminus D)$ and fix every other point. The resulting
homeomorphism meets all the conditions, but its inverse sends $x$
into $B$, a contradiction. $\blacksquare$
