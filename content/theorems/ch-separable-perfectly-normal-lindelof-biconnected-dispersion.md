---
name: Under CH, separable perfectly normal Lindelöf biconnected spaces have countable dispersion sets
kind: implication
hypotheses: [biconnected, perfectly-normal, lindelof, separable]
conclusion: has-countable-dispersion-set
axioms: [ch]
status: lean
lean: TopologyByExample.hasCountableDispersionSet_of_separable_perfectlyNormal_lindelof_biconnected_ch
---
## Statement

Under the [continuum hypothesis](../axioms/ch.md), every
[separable](../properties/separable.md), [perfectly normal](../properties/perfectly-normal.md),
[Lindelöf](../properties/lindelof.md), [biconnected](../properties/biconnected.md) space
has a [countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Let $X$ be such a space. Perfect normality makes $X$
[R₀](perfectly-normal-implies-r0.md), so normality makes it
[completely regular](normal-r0-implies-completely-regular.md). Thus $X$ is
[regular](completely-regular-implies-regular.md), and separability gives it
[weight at most $\mathfrak{c}$](separable-regular-implies-weight-at-most-c.md).
It is also [hereditarily Lindelöf](lindelof-perfectly-normal-implies-hereditarily-lindelof.md).
The [dispersion theorem for hereditarily Lindelöf biconnected spaces of this weight](ch-biconnected-hereditarily-lindelof-weight-at-most-c-implies-countable-dispersion-set.md)
now supplies a countable dispersion set. $\blacksquare$
