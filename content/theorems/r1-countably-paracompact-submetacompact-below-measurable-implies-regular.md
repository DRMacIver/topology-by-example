---
name: 'Regularity of countably paracompact submetacompact $R_1$ spaces of small cardinality'
kind: implication
hypotheses: [r1, countably-paracompact, submetacompact, below-measurable]
conclusion: regular
status: lean
lean: TopologyByExample.MetacompactRegularity.of_small
---
## Statement

Every [$R_1$](../properties/r1.md), [countably paracompact](../properties/countably-paracompact.md),
[submetacompact](../properties/submetacompact.md) space $X$ of
cardinality [below every measurable cardinal](../properties/below-measurable.md) is [regular](../properties/regular.md).

## Proof

The Kolmogorov quotient of $X$ is [Hausdorff](kolmogorov-quotient-r1.md),
[countably paracompact](kolmogorov-quotient-countably-paracompact.md) and
[submetacompact](kolmogorov-quotient-submetacompact.md).
Choosing a representative from each class embeds the underlying set of the
quotient in $X$ as a set. Thus each closed discrete subspace of the quotient
has size below every measurable cardinal.

Apply the [regularity criterion](submetacompact-regularity-criterion.md)
to the quotient. [Regularity lifts](kolmogorov-quotient-regular.md)
to $X$. $\blacksquare$
