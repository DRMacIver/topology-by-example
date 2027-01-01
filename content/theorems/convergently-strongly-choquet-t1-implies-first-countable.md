---
name: Every convergently strongly Choquet T₁ space is first countable
kind: implication
hypotheses: [convergently-strongly-choquet, t1]
conclusion: first-countable
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.firstCountable
---
## Statement

Every [convergently strongly Choquet](../properties/convergently-strongly-choquet.md) [T₁](../properties/t1.md) space is [first countable](../properties/first-countable.md).

## Proof

Mark the same point $x$ throughout a play against a convergent strategy, taking each reply as the next open set. The resulting sets form a neighbourhood base at some $y$. Every neighbourhood of $y$ then contains $x$, so $T_1$ separation gives $y=x$. $\blacksquare$
