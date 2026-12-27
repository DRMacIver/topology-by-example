---
name: 'Closed second countable kernels'
order: 4
status: lean
lean: TopologyByExample.RankedSupports.Mixed.kernel
---
## Statement

Given a neighbourhood $U_y$ of each $y\in Y_k$, there is a closed
second countable subspace $K$ with $\bigcup_{y\in K} U_y=Y_k$.

## Proof

The interiors cover $Y_k$. By [Lindelöfness](../values/lindelof.md)
countably many suffice. Take the closure of their centres. It is
[second countable](separable.md) by separability and still indexes
a cover. $\blacksquare$
