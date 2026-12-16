---
name: Squares of fibres in neighbourhoods of the diagonal
order: 1
status: lean
lean: TopologyByExample.FibreLine.almost_all_squares
---
## Statement

For the [line with uncountable fibres](../index.md), any open
neighbourhood $U$ of the diagonal contains $F_x\times F_x$
for all but countably many $x$.

## Proof

At each $(x,0)$ choose a basic neighbourhood $P((x,0),V)$ whose
square lies in $U$. Then $F_y\times F_y\subseteq U$ for every
$y\in V\setminus\{x\}$. Thus the set of exceptional coordinates
is discrete in the usual real line and hence countable. $\blacksquare$
