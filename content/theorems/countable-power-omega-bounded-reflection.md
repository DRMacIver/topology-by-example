---
name: ω-boundedness reflected by countable powers
kind: transfer
operator: countable-power
clauses:
- - ~result.omega-bounded
  - arg1.omega-bounded
status: lean
lean: TopologyByExample.Factors.Power.omegaBounded
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is [ω-bounded](../properties/omega-bounded.md), then $X$ is ω-bounded.

## Proof

Use the constant-sequence embedding $i$ and evaluation $r$ at zero. Let $i$ be an embedding and $r$ a continuous retraction, so $r\circ i$ is the identity. For any countable $A$ in the domain of $i$ we have $$r[\overline{i[A]}]=\overline A.$$ Indeed continuity of $r$ gives inclusion from left to right, and $i[\overline A]\subseteq\overline{i[A]}$ by continuity of $i$. Compactness of the closure upstairs therefore gives compactness of $\overline A$. $\blacksquare$
