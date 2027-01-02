---
name: 'Every convergently strongly Choquet $T_D$ space is first countable'
kind: implication
hypotheses: [convergently-strongly-choquet, t-d]
conclusion: first-countable
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.firstCountable_of_tD
---
## Statement

Every [convergently strongly Choquet](../properties/convergently-strongly-choquet.md)
[$T_D$ space](../properties/t-d.md) is [first countable](../properties/first-countable.md).

## Proof

Fix $x$ and write $\{x\}=U\cap F$ with $U$ open and $F$ closed.
Play against a convergent strategy, marking $x$ first in $U$ and then
in each successive reply. The marked open sets form a neighbourhood
base at some $y\in U$. Every neighbourhood of $y$ thus contains $x$,
so $y\in\overline{\{x\}}\subseteq F$. Hence $y=x$, giving a countable
base at $x$. $\blacksquare$
