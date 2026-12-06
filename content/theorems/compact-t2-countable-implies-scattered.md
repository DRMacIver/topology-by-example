---
name: Countable compact Hausdorff spaces are scattered
kind: implication
hypotheses:
- compact
- t2
- countable
conclusion: scattered
status: lean
lean: TopologyByExample.CompactHausdorff.compact_t2_countable_scattered
---
## Statement

Every [countable](../properties/countable.md) [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space is [scattered](../properties/scattered.md).

## Proof

If $A \subseteq X$ were a nonempty dense-in-itself subset, then its closure $K = \overline{A}$ would be a nonempty compact Hausdorff space with no isolated points. Every singleton complement $K \setminus \{y\}$ would be open and dense in $K$, contradicting the Baire category theorem since $K$ is countable. $\blacksquare$
