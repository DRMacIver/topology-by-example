---
name: 'A direction beyond any prescribed cutoffs'
order: 16
status: lean
lean: TopologyByExample.SplitSequences.Direction.above
---
## Statement

Given $f:X\to\mathbb N$ and a countable $T\subseteq X$,
some direction uses exactly the rows of $T$, at levels
$n\ge f(x)$ in row $x$.

## Proof

Choose an injection $j:T\to\mathbb N$. In each row $x\in T$
use the level $f(x)+j(x)$. Only the finitely many rows
with $j(x)<k$ can occur below level $k$. $\blacksquare$
