---
name: T₁ spaces are R₀
kind: implication
hypotheses: [t1]
conclusion: r0
status: lean
lean: TopologyByExample.r0Space_of_t1Space
cross_ids:
  pi-base: [T000287]
---
## Statement

Every [T₁](../properties/t1.md) space is [R₀](../properties/r0.md).

## Proof

In a T₁ space $\overline{\{y\}} = \{y\}$ for every point $y$. So
$x \in \overline{\{y\}}$ means $x = y$, and then $y \in \overline{\{x\}}$.
$\blacksquare$
