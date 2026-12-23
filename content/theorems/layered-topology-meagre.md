---
name: Meagre layered topologies
kind: general
concerns:
  properties: [second-category]
status: lean
lean: TopologyByExample.DenseLayers.isMeagre_univ
---
## Statement

Let $X$ be a space, let $P$ be a countable partially ordered set without maximal elements, and let $\ell:X\to P$ be a function with [dense layers](../glossary/layered-topology.md). Then $X$ with the layered topology is a union of countably many nowhere dense subsets.

## Proof

It is enough to show that the set $\ell^{-1}(p)$ is nowhere dense in the layered topology for every $p\in P$. Let a nonempty open set be given. It contains $\{y\in U:\ell(y)\ge q\}$ for some nonempty open set $U\subseteq X$ and some $q\in P$. There is an element $r\ge q$ with $r\not\le p$: if $q\le p$, then we take some $r>p$, and otherwise we take $r=q$. The set $\{y\in U:\ell(y)\ge r\}$ is open, is contained in the given set and is not empty. It is disjoint from $\ell^{-1}(p)$. $\blacksquare$
