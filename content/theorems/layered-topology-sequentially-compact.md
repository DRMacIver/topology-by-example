---
name: Sequentially compact layered topologies
kind: general
concerns:
  properties: [sequentially-compact]
status: lean
lean: TopologyByExample.DenseLayers.seqCompactSpace
---
## Statement

Let $X$ be a space, let $P$ be a set with a reflexive and transitive relation $\le$, and let $\ell:X\to P$ be a function. Suppose that every sequence $(x_n)$ in $X$ has a subsequence $(x_{n_k})$ that converges in $X$ to a point $y$ such that $\ell(y)\le\ell(x_{n_k})$ for all but finitely many $k$. Then the [layered topology](../glossary/layered-topology.md) is [sequentially compact](../properties/sequentially-compact.md).

## Proof

Such a subsequence converges to $y$ in the layered topology. For a basic neighbourhood of $y$ is the set of all points of $U$ with labels $\ge\ell(y)$, where $U\ni y$ is open in $X$. Almost all terms of the subsequence belong to $U$ and have such labels. $\blacksquare$
