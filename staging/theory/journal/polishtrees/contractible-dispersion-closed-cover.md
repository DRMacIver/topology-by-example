---
name: Countable dispersion and closed covers of contractible Polish spaces
kind: general
concerns: {properties: [completely-metrizable, separable, contractible, has-countable-dispersion-set, compact, connected, locally-connected, dim-at-most-one]}
status: lean
lean: TopologyByExample.DendriteTheory.dimAtMostOne_of_contractible_cds_closed_cover
---
## Statement

Let $X$ be a [contractible](../properties/contractible.md)
[Polish space](../properties/polish.md) with a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
Suppose $X$ is covered by countably many closed subspaces, each compact
or connected and locally connected. Then $X$ has
[covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

A circle in $X$ would be nullhomotopic by contractibility, which is
[impossible under countable dispersion](dispersion-circle-essential.md).
Thus the [closed cover theorem for spaces without circles](no-circle-dispersion-closed-cover.md)
applies. $\blacksquare$
