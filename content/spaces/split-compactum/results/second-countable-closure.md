---
name: Second-countable closures in the remainder
status: lean
lean: TopologyByExample.SplitCompactum.secondCountable
---
## Statement

For every countable $D\subseteq R$, the closure of $D$ in $K$ is second
countable.

## Proof

For each index $A$ put $U_A=\{x\in R:x_A=1\}$. If $A$ precedes $B$,
either $C_B\cap C_A$ or $C_B\setminus C_A$ is finite. Otherwise $C_A$
would already have split $B$, forcing $C_B=\varnothing$.
Free ultrafilters contain no finite sets, so in the first case
$U_A\cap U_B=\varnothing$, and in the second $U_B\subseteq U_A$.

Fix $d\in D$. The traces $D\cap U_A$ containing $d$ thus form a
well-ordered decreasing chain when listed in order of first occurrence.
There are only countably many distinct traces in this chain. For each
trace except a possible last one, choose a point lost at the next
distinct trace. The chosen points of $D$ are all different.

Taking the union over $d\in D$ and including the empty trace gives only
countably many traces in total. Choose one coordinate representing each
trace that occurs. Coordinates agreeing on $D$ agree on $\overline D$
by continuity. Thus projection onto the chosen coordinates is injective
on $\overline D$. This closed subspace of the [compact](../compact.md)
space $K$ therefore embeds in a countable product of discrete two-point
spaces, which has a countable base. $\blacksquare$
