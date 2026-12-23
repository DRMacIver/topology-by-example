---
name: Semiregular layered topologies
kind: general
concerns:
  properties: [semiregular]
status: lean
lean: TopologyByExample.DenseLayers.semiregularSpace
---
## Statement

Let $X$ be a space, let $P$ be a set with a reflexive and transitive relation $\le$, and let $\ell:X\to P$ be a function with [dense layers](../glossary/layered-topology.md). Suppose that $X$ is [regular](../properties/regular.md), and that for all $p,q\in P$ with $p\not\le q$ there is some $r\ge q$ such that no element of $P$ is greater than or equal to both $p$ and $r$. Then the layered topology is [semiregular](../properties/semiregular.md).

## Proof

Closures and interiors refer to the layered topology, except where the topology of $X$ is mentioned. Let $x\in X$ with label $p$. Since $X$ is regular, every neighbourhood of $x$ in the layered topology contains a set $G=\{y\in U:\ell(y)\ge p\}$ with $x\in U$, where $U$ is open and equal to the interior of its closure in the topology of $X$. We show that $G$ is the interior of its closure.

Let $y$ be in the interior of $\overline G$, and let $q=\ell(y)$. There is an open set $W\ni y$ of $X$ such that $\overline G$ contains all points of $W$ with labels $\ge q$. These points are dense in $W$ in the topology of $X$. So $W$ is contained in the closure of $U$ in the topology of $X$, and hence $y\in U$. Suppose that $p\not\le q$. Let $r\ge q$ be an element as in the assumption. The set $W$ contains a point $w$ with label $r$. The points with labels $\ge r$ form a neighbourhood of $w$ that is disjoint from $G$, although $w\in\overline G$. This is a contradiction. So $q\ge p$ and $y\in G$. $\blacksquare$
