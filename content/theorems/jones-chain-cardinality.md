---
name: Cardinality of a Jones chain
kind: general
status: lean
lean: TopologyByExample.DoubleJones.Data.mk_space_and_half
concerns:
  properties: [cardinality-at-most-c]
---
## Statement

Let $H$ and $K$ be disjoint closed subsets of an infinite space $Y$. The [Jones chain](../glossary/jones-chain.md) $J(Y,H,K)$ and its upper half $J_+(Y,H,K)$ have the same cardinality as $Y$.

## Proof

The map $y\mapsto[0,y]$ is an injection of $Y$ into the upper half. The chain consists of two ends and of classes of points of $\mathbb Z\times Y$. So it has at most $\aleph_0\cdot|Y|+2=|Y|$ points. $\blacksquare$
