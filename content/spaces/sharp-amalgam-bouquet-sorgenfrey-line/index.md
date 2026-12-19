---
name: "Sharp amalgam bouquet over the Sorgenfrey line"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamAmalgam.AmalgamSorgenfrey.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamAmalgam.AmalgamSorgenfrey.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamAmalgam.AmalgamSorgenfrey.nontrivial}
lean:
  type: TopologyByExample.LiphamAmalgam.AmalgamSorgenfrey
  module: TopologyByExample.Spaces.LiphamAmalgamWitnesses
forms:
  subject: "the sharp amalgam bouquet over the Sorgenfrey line"
---
## Definition

Let $Y$ be the [Cantor tree metric amalgam](../cantor-tree-metric-amalgam/index.md) and let $D\subseteq Y$ be its common core, a countable set whose distinct points are at distance $1$. Fix a point $p_0\in Y\setminus D$ and put $P=D\cup\{p_0\}$. Every subset of $P$ is closed in $Y$. Let $B$ be [the Sorgenfrey line](../sorgenfrey-line/index.md).

The points of $X$ are the points of $B$, the points $d\in D$, and the pairs $(b,y)$ with $b\in B$ and $y\in Y\setminus P$. For $b\in B$ let $c_b:Y\to X$ send $p_0$ to $b$, send each $d\in D$ to $d$, and send $y\in Y\setminus P$ to $(b,y)$. A set $W\subseteq X$ is open if

- $c_b^{-1}(W)$ is open in $Y$ for every $b\in B$;
- for every $b\in W\cap B$ there are open sets $U\ni p_0$ of $Y$ and $V\ni b$ of $B$ with $c_e(y)\in W$ for all $e\in V$ and $y\in U$;
- for every $d\in W\cap D$ there is an open set $U\ni d$ of $Y$ with $c_e(y)\in W$ for all $e\in B$ and $y\in U$.

These sets are closed under unions and finite intersections. Thus one copy of $Y$ is attached at $p_0$ to each point of $B$, and all the copies share the core $D$. Setting $\pi(c_b(y))=y$ defines a continuous surjection $\pi:X\to Y$, which is open because $\pi(W)=\bigcup_{b\in B}c_b^{-1}(W)$. Each $c_b$ is an embedding, with $\pi\circ c_b$ the identity, and $c_b(G)$ is open in $X$ for every open set $G\subseteq Y\setminus P$. The set $B$ is a closed subspace of $X$.

## Description

The space is [biconnected](biconnected.md) with [no dispersion point](has-dispersion-point.md), and it [has a countable dispersion set](has-countable-dispersion-set.md). It is a [Baire space](baire.md) but is [not separable](separable.md), [not Lindelöf](lindelof.md) and [not locally connected](locally-connected.md). The fibre governs much of the rest: the space is [Hausdorff](t2.md), [first countable](first-countable.md), [paracompact](paracompact.md) and [perfectly normal](perfectly-normal.md) but [not metrizable](metrizable.md). So a paracompact, perfectly normal biconnected Baire space need not be metrizable. It is also [not homogeneous](homogeneous.md).
