---
name: Regular spaces are R₀
kind: implication
hypotheses: [regular]
conclusion: r0
status: lean
lean: TopologyByExample.r0Space_of_regularSpace
cross_ids:
  pi-base: [T000282, T000286]
---
## Statement

Every [regular](../properties/regular.md) space is [R₀](../properties/r0.md).

## Proof

Let $x \in \overline{\{y\}}$ and suppose that $y \notin \overline{\{x\}}$. By
regularity there are disjoint open sets $U \ni y$ and
$V \supseteq \overline{\{x\}}$. Then $V$ is an open set containing $x$, and
$x \in \overline{\{y\}}$, so $y \in V$. Hence $y \in U \cap V$, a contradiction.
$\blacksquare$
