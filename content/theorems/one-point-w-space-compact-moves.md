---
name: 'The compact sets excluded by a winning strategy at infinity'
kind: general
concerns:
  properties: [locally-relatively-compact, w-space, compact]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.WSpace.compact_moves
---
## Statement

Suppose $X$ is [locally relatively compact](../properties/locally-relatively-compact.md)
and its [one-point compactification](../operators/one-point-compactification.md)
is a [$W$-space](../properties/w-space.md). There are closed
[compact](../properties/compact.md) sets $K(t)\subseteq X$ indexed
by finite sequences in $X$ with the following property. For every
$A\subseteq X$ and every compact $L\subseteq X$, some finite sequence
$t$ in $A$ satisfies $\overline A\cap L\subseteq K(t)$.

## Proof

For each finite history $t$ of replies in $X$, choose a closed
compact set $K(t)$ whose complement in the compactification lies
in the next move of a winning strategy at infinity.

Choose an open set $V$ containing $L$ with compact closure by
covering $L$ with finitely many open sets with compact closure.
If no $K(t)$ for a history in $A$ contains $A\cap V$, we can
always reply in $(A\cap V)\setminus K(t)$. The replies remain
in the closed compact set $\overline V$ and cannot converge to
infinity. Hence some $K(t)$ contains $A\cap V$, so it contains
$\overline{A\cap V}\supseteq\overline A\cap L$. $\blacksquare$
