---
name: Splitting homology by a left inverse continuous on singular simplices
kind: general
concerns:
  properties: [torsion-free-homology, trivial-first-homology]
status: lean
lean: TopologyByExample.ComponentInclusion.split_of_simplexwise
---
## Statement

Let $i:X\to Y$ be continuous. Suppose a function $r:Y\to X$ satisfies
$r\circ i=1_X$ and $r\circ\sigma$ is continuous for every singular
simplex $\sigma$ in $Y$. Then for every $n\ge 0$ and every commutative
ring $R$ the induced map
$$
i_*:H_n(X;R)\to H_n(Y;R)
$$
has an $R$-linear left inverse.

## Proof

Send a singular simplex $\sigma$ to $r\circ\sigma$ and extend linearly
on chains. This operation commutes with restriction to each face, hence
with the boundary. The resulting chain map is a left inverse to the chain
map induced by $i$. Passing to homology gives the required left inverse.
$\blacksquare$
