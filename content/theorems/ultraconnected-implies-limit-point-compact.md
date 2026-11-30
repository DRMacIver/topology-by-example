---
name: Ultraconnected spaces are limit point compact
kind: implication
hypotheses: [ultraconnected]
conclusion: limit-point-compact
status: lean
lean: TopologyByExample.limitPointCompact_of_ultraconnectedSpace
cross_ids:
  pi-base: [T000002, T000003, T000600, T000632, T000789]
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md) space is
[limit point compact](../properties/limit-point-compact.md).

## Proof

Let $X$ be ultraconnected and let $S \subseteq X$ be infinite. Choose distinct
points $a, b \in S$ and a point $z \in \overline{\{a\}} \cap \overline{\{b\}}$.
Every neighbourhood of $z$ meets $\{a\}$ and $\{b\}$, so it contains both $a$ and
$b$, and at least one of them differs from $z$. So every neighbourhood of $z$
contains a point of $S$ other than $z$, and $z$ is an accumulation point of $S$.
$\blacksquare$
