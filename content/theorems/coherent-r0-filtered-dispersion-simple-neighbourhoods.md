---
name: 'Simply connected neighbourhoods in coherent well-filtered $R_0$ spaces with a countable dispersion set'
kind: implication
hypotheses: [r0, coherent, well-filtered, has-countable-dispersion-set, locally-path-connected, semilocally-simply-connected]
conclusion: locally-simply-connected
status: lean
lean: TopologyByExample.KolmogorovQuotient.simple_of_filtered
---
## Statement

Let $X$ be [coherent](../properties/coherent.md),
[well-filtered](../properties/well-filtered.md) and [$R_0$](../properties/r0.md)
with a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ is [locally path connected](../properties/locally-path-connected.md)
and [semilocally simply connected](../properties/semilocally-simply-connected.md),
then it is [locally simply connected](../properties/locally-simply-connected.md).

## Proof

The Kolmogorov quotient is [$T_1$](kolmogorov-quotient-r0.md),
[coherent](kolmogorov-quotient-coherent.md) and
[well-filtered](kolmogorov-quotient-well-filtered.md). Hence it is
[$k_2$-Hausdorff](t1-coherent-well-filtered-implies-k2-hausdorff.md)
and has [unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md).
It retains a [countable dispersion set](kolmogorov-quotient-has-countable-dispersion-set.md),
[local path connectedness](kolmogorov-quotient-locally-path-connected.md)
and [semilocal simple connectivity](kolmogorov-quotient-semilocally-simply-connected.md).
The [unique-limits criterion](unique-sequential-limits-dispersion-lpc-semi-simple-implies-locally-simply-connected.md)
gives local simple connectivity on the quotient, which
[lifts to $X$](kolmogorov-quotient-locally-simply-connected.md). $\blacksquare$
