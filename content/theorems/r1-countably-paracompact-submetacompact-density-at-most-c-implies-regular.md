---
name: 'Regularity of countably paracompact submetacompact $R_1$ spaces of density at most the continuum'
kind: implication
hypotheses: [r1, countably-paracompact, submetacompact, density-at-most-c]
conclusion: regular
status: lean
lean: TopologyByExample.MetacompactRegularity.of_density
---
## Statement

Every [$R_1$](../properties/r1.md), [countably paracompact](../properties/countably-paracompact.md),
[submetacompact](../properties/submetacompact.md) space $X$ of
[density at most the continuum](../properties/density-at-most-c.md) is [regular](../properties/regular.md).

## Proof

The Kolmogorov quotient of $X$ is [Hausdorff](kolmogorov-quotient-r1.md),
[countably paracompact](kolmogorov-quotient-countably-paracompact.md) and
[submetacompact](kolmogorov-quotient-submetacompact.md).
It retains the [density bound](kolmogorov-quotient-density-at-most-c.md).
As a Hausdorff space it is semi-Hausdorff, so its cardinality, and hence
that of each closed discrete subspace, is
[below every measurable cardinal](semi-hausdorff-density-at-most-c-implies-below-measurable.md).

Apply the [regularity criterion](submetacompact-regularity-criterion.md)
to the quotient. [Regularity lifts](kolmogorov-quotient-regular.md)
to $X$. $\blacksquare$
