---
name: 'The exact locus of local contractibility in a resolved prism'
kind: general
concerns:
  properties: [locally-contractible, semilocally-contractible, locally-second-countable]
status: lean
lean: TopologyByExample.LuzinResolution.Thin.local_null_iff
---
## Statement

For sites satisfying the [Luzin condition](luzin-resolution-sites.md),
the following conditions on a point $p$ of the
[resolved prism](resolved-prism.md) $X_E$ are equivalent.

1. $p$ has a neighbourhood meeting only countably many exceptional fibres.
2. $p$ has a [second countable](../properties/second-countable.md) neighbourhood.
3. $p$ has a basis of [contractible](../properties/contractible.md) open neighbourhoods.
4. Some neighbourhood of $p$ has nullhomotopic inclusion in $X_E$.

Thus the [condensation points](resolved-prism-condensation.md)
of the exceptional fibres are precisely the points where each
of these conditions fails.

## Proof

The first two conditions are equivalent by the
[subspace criterion](resolved-prism-subspaces.md). Given the first,
take arbitrarily small open neighbourhoods $V$ inside the specified
one with [contractible positive part](resolved-prism-positive-neighbourhoods.md).
Since $V$ meets only countably many exceptional fibres, its identity
map can be [moved into that positive part](resolved-prism-moving-images.md)
by a homotopy in $V$. Following with the contraction gives the third
condition. It implies the fourth by composition with the inclusion.

Finally, if the inclusion of $U$ is nullhomotopic, take a closed
neighbourhood $K$ of $p$ inside $U$. The inclusion of $K$ is
nullhomotopic too. As $K$ is compact, the
[nullhomotopy criterion](resolved-prism-nullhomotopy.md) yields
a metrizable image. This gives the first condition. $\blacksquare$
