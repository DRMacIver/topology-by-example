---
name: 'Open orbits give a Gδ subspace'
status: lean
lean: TopologyByExample.OrbitRepetition.isGdelta
order: 17
when: [open-orbits]
---
## Statement

If every orbit in $X$ is open, $R(X)$ is a $G_\delta$ subset of
$X^{\mathbb N}$.

## Proof

For every orbit $Q$ and natural number $n$ the condition
$x_i\in Q$ for some $i>n$ specifies an open set in the product.
There are at most countably many pairs $(Q,n)$, and intersecting
these open sets gives $R(X)$. $\blacksquare$
