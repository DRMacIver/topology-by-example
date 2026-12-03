---
name: Every nonempty compact T₀ space has a closed point
kind: implication
hypotheses: [compact, t0]
conditions: [nonempty]
conclusion: has-closed-point
status: lean
lean: TopologyByExample.hasClosedPoint_of_compactSpace_t0Space
---
## Statement

Every nonempty [compact](../properties/compact.md) [T₀](../properties/t0.md)
space [has a closed point](../properties/has-closed-point.md).

## Proof

Order the collection of nonempty closed subsets of $X$ by reverse inclusion.
By compactness, every descending chain of nonempty closed subsets has a
nonempty closed intersection, so Zorn's lemma yields a minimal nonempty closed
subset $M \subseteq X$. For any $x, y \in M$, minimality gives
$\overline{\{x\}} = M = \overline{\{y\}}$, so $x$ and $y$ are topologically
indistinguishable; by T₀, $x = y$, and hence $M = \{x\}$ is a closed singleton.
