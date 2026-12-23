---
name: Connected layered topologies
kind: general
concerns:
  properties: [connected]
status: lean
lean: TopologyByExample.DenseLayers.preconnectedSpace
---
## Statement

Let $X$ be a space, let $P$ be a set with a reflexive and transitive relation $\le$, and let $\ell:X\to P$ be a function with [dense layers](../glossary/layered-topology.md). Suppose that $P$ has a least element and that $X$ is [connected](../properties/connected.md). Then the layered topology is connected.

## Proof

Let $o$ be the least element of $P$, and let $D$ be a set that is open and closed in the layered topology. We show that $D$ is open in $X$.

Let $x\in D$. There is an open set $U\ni x$ of $X$ such that $D$ contains all points of $U$ with labels $\ge\ell(x)$. Let $y\in U$ be a point with label $o$. Its basic neighbourhoods are the open sets $V\ni y$ of $X$. The set $U\cap V$ contains a point with label $\ell(x)$, and this point belongs to $D$. So $y$ belongs to the closure of $D$, that is, to $D$. Hence $D$ contains all points of $U$ with label $o$.

Suppose that some point $z\in U$ is not in $D$. The same argument for the complement of $D$ gives an open set $W\ni z$ of $X$ such that no point of $W$ with label $o$ belongs to $D$. But the nonempty open set $U\cap W$ contains a point with label $o$, a contradiction. So $U\subseteq D$.

Thus $D$ is open in $X$, and so is its complement. As $X$ is connected, $D$ is empty or equal to $X$. $\blacksquare$
