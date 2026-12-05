---
name: Hereditarily separable spaces have countable tightness
kind: implication
hypotheses:
- hereditarily-separable
conclusion: countable-tightness
status: lean
lean: TopologyByExample.CompactHausdorff.hereditarilySeparable_countablyTight
---
## Statement

Every [hereditarily separable](../properties/hereditarily-separable.md) space has [countable tightness](../properties/countable-tightness.md).

## Proof

Given $A \subseteq X$ and $x \in \overline{A}$, the subspace $A$ has a countable dense subset $C \subseteq A$. Then $A \subseteq \overline{C}$, so $x \in \overline{A} \subseteq \overline{C}$. $\blacksquare$
