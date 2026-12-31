---
name: 'A Baire hyperconnected extension preserving all five α-properties'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, coherent, hyperconnected, baire, sequential, t1, compact, k2-space, countable-network]
status: lean
lean: TopologyByExample.OrdinalJoin.extension
---
## Statement

Every nonempty space $Y$ is a closed subspace of a
[Baire](../properties/baire.md), [hyperconnected](../properties/hyperconnected.md),
nonsequential space $X$ which fails [coherence](../properties/coherent.md)
and has exactly the same properties among
$\alpha_1,\alpha_{1.5},\alpha_2,\alpha_3,\alpha_4$.
The extension preserves [$T_1$](../properties/t1.md),
[compactness](../properties/compact.md),
[compact generation](../properties/k2-space.md) and
[having a countable network](../properties/countable-network.md)
whenever they hold in $Y$.

## Proof

Write $O=\Omega\cup\{\infty\}$ for the
[ordinal pair space](../spaces/ordinal-pair/index.md), where
$\Omega=[0,\omega_1)$. On the disjoint union $X=\Omega\sqcup Y$ take
the final topology for the inclusion of $Y$ and all the maps
$s_y:O\to X$ fixing $\Omega$ and taking $\infty$ to $y\in Y$.

Each closed subset of $Y$ is closed in $X$, since its preimage under
$s_y$ is empty or $\{\infty\}$. Thus $Y$ embeds as a closed subspace.
Collapsing $Y$ to $\infty$ gives a continuous map to $O$ with every
$s_y$ a section. Consequently each $s_y$ embeds $O$, and $X$ cannot
be sequential since its quotient $O$ is
[nonsequential](../spaces/ordinal-pair/sequential.md).

Since $O$ is also [noncoherent](../spaces/ordinal-pair/coherent.md)
and [retracts preserve coherence](coherent-retract.md), $X$ fails
coherence.

Every nonempty open subset of $X$ has nonempty preimage under some
$s_y$. It therefore misses only countably many ordinals, as in the
[Baire proof for $O$](../spaces/ordinal-pair/baire.md).
Countably many nonempty opens meet, giving hyperconnectedness and
the Baire property.

Singleton preimages under the defining maps are empty or singletons,
so $T_1$ passes to $X$. One copy $s_y[O]$ together with $Y$ covers
$X$, giving compactness when $Y$ is compact. Their countable networks
likewise combine into one for $X$ when $Y$ has a countable network.
If $Y$ is compactly generated, both sorts of source spaces are
[compactly generated](../spaces/ordinal-pair/k2-space.md). Any subset
of $X$ passing the compact Hausdorff tests has closed preimage in
each source by composition, so is closed by the final topology.

The five properties pass from $X$ to $Y$ by
[heredity](alpha-properties-hereditary.md).
Conversely fix a property held by $Y$. At a point of $Y$, a converging
set has finite trace on $\Omega$. Its image under collapse converges
to $\infty$ in $O$, where there is
[no infinite converging set](../spaces/ordinal-pair/sequential.md).
Thus the [subspace test](alpha-local-on-converging-sets.md) applies
with $Y$. At an ordinal, a converging set has only finitely many
points in the closed set $Y$. Use the same test with any copy
$s_y[O]$, since $O$ has
[$\alpha_1$](../spaces/ordinal-pair/alpha-1.md) and hence all five
properties.
$\blacksquare$
