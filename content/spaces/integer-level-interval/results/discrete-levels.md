---
name: Discrete levels
order: 2
status: lean
lean: TopologyByExample.IntegerLevelInterval.discreteLevels
---
## Statement

There is a map $c:X\to\mathbb N$ whose fibres are discrete subspaces.

## Proof

Choose an injection $e:\mathbb Z\to\mathbb N$ and put $c(x,k)=e(k)$.
The open set
$$
\{(x,k)\}\cup\bigl(I\times\{j\in\mathbb Z:j>k\}\bigr)
$$
meets the fibre of $c(x,k)$ only at $(x,k)$. $\blacksquare$
