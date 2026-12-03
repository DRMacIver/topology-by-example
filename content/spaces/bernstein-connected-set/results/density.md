---
name: The space and its complement are dense
status: lean
lean: TopologyByExample.BernsteinPlane.dense_both
---
## Statement

Both $A$ and $\mathbb{R}^2 \setminus A$ are dense in $\mathbb{R}^2$.

## Proof

Every nonempty open subset of $\mathbb{R}^2$ contains a closed Euclidean ball of positive radius. Such a ball is nondegenerate, closed and connected in $\mathbb{R}^2$, so it [meets $A$](meets-continua.md) and [meets $\mathbb{R}^2 \setminus A$](complement-meets-continua.md). Hence both $A$ and $\mathbb{R}^2 \setminus A$ are dense in $\mathbb{R}^2$. $\blacksquare$
