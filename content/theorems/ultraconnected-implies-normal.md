---
name: Ultraconnected spaces are normal
kind: implication
hypotheses: [ultraconnected]
conclusion: normal
status: lean
lean: TopologyByExample.UltraconnectedSpace.normalSpace
cross_ids:
  pi-base: [T000072, T000213]
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md) space is
[normal](../properties/normal.md).

## Proof

Let $X$ be ultraconnected and let $A, B \subseteq X$ be disjoint closed sets. If
both were nonempty, with $x \in A$ and $y \in B$, then
$\overline{\{x\}} \subseteq A$ and $\overline{\{y\}} \subseteq B$ would be disjoint,
contradicting ultraconnectedness. So one of them is empty. If $A = \emptyset$, the
open sets $\emptyset \supseteq A$ and $X \supseteq B$ are disjoint; if
$B = \emptyset$, so are $X \supseteq A$ and $\emptyset \supseteq B$.
$\blacksquare$
