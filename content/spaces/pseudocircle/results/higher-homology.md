---
name: Homology vanishes above degree one
status: lean
lean: TopologyByExample.Pseudocircle.higher
order: 3
---
## Statement

For every commutative ring $R$ and $n\ge2$, the
[pseudocircle](../index.md) has $H_n(X;R)=0$.

## Proof

Use the [cover by two contractible open sets](first-homology.md).
Mayer–Vietoris identifies $H_n(X;R)$ with $H_{n-1}(U\cap V;R)$
for $n\ge2$. The latter vanishes since the intersection is discrete
and $n-1$ is positive. $\blacksquare$
