---
name: Well-based T₁ spaces of countable π-character are first countable
kind: implication
hypotheses: [countable-pi-character, well-based, t1]
conclusion: first-countable
status: lean
lean: TopologyByExample.CountablePiCharacter.first_of_wellBased
---
## Statement

A [well-based](../properties/well-based.md) [$T_1$](../properties/t1.md)
space with [countable $\pi$-character](../properties/countable-pi-character.md) is [first countable](../properties/first-countable.md).

## Proof

Suppose $x$ is nonisolated and take a countable local $\pi$-base at $x$.
From each member choose a point different from $x$, possible since
$\{x\}$ is not open. The set $A$ of chosen points is countable, misses
$x$ and meets every neighbourhood of $x$.

Fix a decreasing neighbourhood base at $x$. For each $a\in A$ choose
a member $U_a$ of the base missing $a$, using $T_1$. Given any basic
neighbourhood $V$, take $a\in V\cap A$. Since $V$ and $U_a$ are comparable
by inclusion and $a\notin U_a$, we have $U_a\subseteq V$. Thus the sets
$U_a$ form a countable neighbourhood base at $x$. At an isolated point
its singleton suffices. $\blacksquare$
