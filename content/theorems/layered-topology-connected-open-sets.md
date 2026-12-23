---
name: Connected open sets in layered topologies
kind: general
concerns:
  properties: [connected]
status: lean
lean: TopologyByExample.DenseLayers.isPreconnected_above
---
## Statement

Let $X$ be a space, let $P$ be a set with a reflexive and transitive relation $\le$, and let $\ell:X\to P$ be a function with [dense layers](../glossary/layered-topology.md). Let $U\subseteq X$ be open. Suppose that for every $q\in P$ the set $U_q=\{x\in U:\ell(x)=q\}$ is a connected or empty subset of $X$. Then for every $p\in P$ the set $U_{\ge p}=\{x\in U:\ell(x)\ge p\}$ is connected or empty in the layered topology.

## Proof

We may assume that $U$ is not empty. Then no set $U_q$ is empty. The layered topology and the topology of $X$ induce the same topology on $U_q$, so $U_q$ is connected in the layered topology.

Let $q\ge p$, and let $x\in U_p$. Every basic neighbourhood of $x$ contains all points of an open set $V\ni x$ with labels $\ge p$. The set $U\cap V$ contains a point with label $q$. So $U_p$ is contained in the closure of $U_q$, and $U_p\cup U_q$ is connected. The set $U_{\ge p}$ is the union of these connected sets for all $q\ge p$, and they have the nonempty set $U_p$ in common. $\blacksquare$
