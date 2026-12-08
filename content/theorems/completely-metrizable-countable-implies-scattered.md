---
name: Countable completely metrizable spaces are scattered
kind: implication
hypotheses:
- completely-metrizable
- countable
conclusion: scattered
status: lean
lean: TopologyByExample.PolishSpaces.completelyMetrizable_countable_scattered
---
## Statement

Every [countable](../properties/countable.md) [completely metrizable](../properties/completely-metrizable.md) space is [scattered](../properties/scattered.md).

## Proof

If a nonempty subset $S$ had no isolated points, then its closure $\overline{S}$ would be a nonempty countable completely metrizable space (hence a Baire space) in which every singleton is closed with empty interior, contradicting the Baire category theorem. $\blacksquare$
