---
name: Instantaneous avoidance from a punctured neighbourhood
kind: general
concerns:
  properties: [metrizable, perfectly-normal, paracompact]
status: lean
lean: TopologyByExample.UnstablePoint.smallPushes_iff_instantPush_of_locally_compatible_punctured_nhds
---
## Statement

Let $a\in X$ where $X$ is a metric space. Suppose that
$S\cup\{a\}$ is a neighbourhood of $a$ and that every point of
$S$ has a neighbourhood in $S$ [admitting compatible indices](weak-dimension-compatible-indices.md).
Then $a$ is [homotopically unstable](unstable-point-localization.md)
if and only if some homotopy of $X$ starting at the identity misses
$a$ at every positive time.

## Proof

As a metric space $S$ is perfectly normal and paracompact. Thus it
[admits compatible indices](compatible-indices-local.md). So does
$K=S\cup\{a\}$ by [adding one point](compatible-indices-fsigma.md).

If $a$ is unstable in $X$, it is [unstable in $K$](unstable-point-local-invariance.md).
Apply [instantaneous avoidance](compatible-instantaneous-avoidance.md)
to the identity of $K$. The conclusion
[passes back to $X$](instantaneous-avoidance-local-invariance.md).
Conversely, an instantaneous deformation can be supported in balls
of arbitrarily small radius, giving the required small deformations.
$\blacksquare$

## Consequences

Under the stated hypothesis, deleting an unstable point gives an
inclusion which is a [homotopy equivalence](instantaneous-avoidance-homotopy-equivalence.md).
The local hypothesis allows different neighbourhoods to satisfy
different sufficient conditions, for example the
[Menger property](compatible-indices-menger.md) or
[weak infinite dimension](weak-dimension-compatible-indices.md).
