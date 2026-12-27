---
name: Functional countability from productive Lindelöfness
kind: implication
hypotheses: [productively-lindelof, projectively-rothberger]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.FunctionallyCountable.of_productive_projectivelyRothberger
---
## Statement

Every [productively Lindelöf](../properties/productively-lindelof.md) [projectively Rothberger](../properties/projectively-rothberger.md)
space is [functionally countable](../properties/functionally-countable.md).

## Proof

Let $f$ be a continuous real function on the space. Its range
is [productively Lindelöf](productively-lindelof-continuous-images.md)
and Rothberger. It has $G_\delta$ points, so has
[only countable compact subsets](rothberger-gdelta-points-compact-sets-countable.md).
Since the range is metrizable, it is
[countable](productively-lindelof-metrizable-countable-compacta.md). $\blacksquare$
