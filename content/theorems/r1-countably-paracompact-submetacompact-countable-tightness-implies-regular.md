---
name: 'Regularity of countably paracompact submetacompact $R_1$ spaces with countable tightness'
kind: implication
hypotheses: [r1, countably-paracompact, submetacompact, countable-tightness]
conclusion: regular
status: lean
lean: TopologyByExample.MetacompactRegularity.of_tight
---
## Statement

Every [$R_1$](../properties/r1.md), [countably paracompact](../properties/countably-paracompact.md),
[submetacompact](../properties/submetacompact.md) space $X$ of
[countable tightness](../properties/countable-tightness.md) is [regular](../properties/regular.md).

## Proof

The Kolmogorov quotient of $X$ is [Hausdorff](kolmogorov-quotient-r1.md),
[countably paracompact](kolmogorov-quotient-countably-paracompact.md) and
[submetacompact](kolmogorov-quotient-submetacompact.md).
The quotient also has [countable tightness](kolmogorov-quotient-countable-tightness.md).

Apply the [regularity criterion](submetacompact-regularity-criterion.md)
to the quotient. [Regularity lifts](kolmogorov-quotient-regular.md)
to $X$. $\blacksquare$
