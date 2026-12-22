---
name: The constant step functions form a copy of the space
kind: general
status: lean
lean: TopologyByExample.DyadicSteps.isEmbedding_const
concerns:
  operators: [dyadic-step-functions]
---
## Statement

The map that sends a point $x$ of $X$ to the constant function with value $x$ is an embedding of $X$ in the [space of dyadic step functions](../operators/dyadic-step-functions.md) $S(X)$.

## Proof

The map $c\colon X\to S(X)$ is injective. The set $c^{-1}(M(C,U,r))$ consists of the points of $U$ if $0\le r<\lambda(C)$, of all points of $X$ if $r<0$, and it is empty if $r\ge\lambda(C)$. So $c$ is continuous. For $U$ open in $X$ we have $c^{-1}(M([0,1),U,0))=U$, so $X$ has the topology induced by $c$. $\blacksquare$
