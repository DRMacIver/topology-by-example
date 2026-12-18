---
name: Vanishing homology on two open sets meeting in one point
kind: general
concerns:
  properties: [acyclic, rationally-acyclic]
status: lean
lean: TopologyByExample.PointStar.union_vanish
---
## Statement

Suppose $X=U\cup V$, where $U$ and $V$ are open and $U\cap V$ is a
singleton. Let $R$ be a commutative ring and $n>0$. If $H_n(U;R)$
and $H_n(V;R)$ vanish then so does $H_n(X;R)$.

## Proof

The Mayer–Vietoris boundary from $H_n(X;R)$ to $H_{n-1}(U\cap V;R)$
is injective by vanishing of the two preceding summands. But the next
map is also injective. Its first component comes from the inclusion of a
point in $U$, which has a left inverse. Thus the boundary has zero
image and $H_n(X;R)=0$. $\blacksquare$
