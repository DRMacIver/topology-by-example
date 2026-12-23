---
name: Size of a Jones chain
kind: general
status: lean
lean: TopologyByExample.DoubleJones.Data.mk_space
concerns:
  properties: [cardinality-c]
---
## Statement

If $Y$ has [cardinality $\mathfrak c$](../properties/cardinality-c.md) and $H,K\subseteq Y$ are disjoint closed sets, then the [Jones chain](../glossary/jones-chain.md) $J(Y,H,K)$ has cardinality $\mathfrak c$.

## Proof

The map $y\mapsto[0,y]$ is injective, so the chain has at least $\mathfrak c$ points. It consists of two ends and of classes of points of $\mathbb Z\times Y$, so it has at most $\aleph_0\cdot\mathfrak c+2=\mathfrak c$ points. $\blacksquare$
