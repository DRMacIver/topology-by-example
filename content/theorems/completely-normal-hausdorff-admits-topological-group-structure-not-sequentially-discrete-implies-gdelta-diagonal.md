---
name: 'A convergent sequence in a hereditarily normal group'
kind: implication
hypotheses: [completely-normal-hausdorff, admits-topological-group-structure, ~sequentially-discrete]
conclusion: gdelta-diagonal
status: lean
lean: TopologyByExample.GroupDiagonal.diagonal
cross_ids:
  pi-base: [T000737]
---
## Statement

A completely normal Hausdorff space admitting a topological group structure has a $G_\delta$-diagonal if it is not sequentially discrete.

## Proof

Take a sequence $u_n\to x$ with $u_n\ne x$ for all $n$. Choose disjoint
open neighbourhoods $A_n$ of $u_n$ and $B_n$ of $x$. Put
$C=X\setminus\bigcup_n A_n$. The sequence’s range misses $C$, and the only
possible additional point of its closure is $x$. By complete normality
there are disjoint open neighbourhoods $P$ of the range and $Q$ of
$C\setminus\{x\}$.

The open sets $B_n\cap\{y:u_n x^{-1}y\in P\}$ have intersection $\{x\}$.
Indeed a common point $y$ belongs to $C$, and $u_n x^{-1}y\to y$ rules out
$y\in Q$. The diagonal is the inverse image of $\{x\}$ under the continuous
map $(a,b)\mapsto a^{-1}bx$.
$\blacksquare$
