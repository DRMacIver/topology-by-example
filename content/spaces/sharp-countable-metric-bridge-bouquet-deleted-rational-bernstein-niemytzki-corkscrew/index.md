---
name: "Sharp countable metric bridge bouquet over the deleted rational Bernstein–Niemytzki corkscrew"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamSharp.CountableRatCorkscrew.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamSharp.CountableRatCorkscrew.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamSharp.CountableRatCorkscrew.nontrivial}
lean:
  type: TopologyByExample.LiphamSharp.CountableRatCorkscrew
  module: TopologyByExample.Spaces.LiphamSeparationWitnesses
forms:
  subject: "the sharp countable metric bridge bouquet over the deleted rational Bernstein–Niemytzki corkscrew"
---
## Definition

Let $Y$ be the [countable metric bridge tree](../countable-metric-bridge-tree/index.md), let $P=\{a_i : i\in\mathbb N\}$ be its set of apexes, and fix an apex $p_0\in P$. Every subset of $P$ is closed in $Y$. Let $B$ be [the deleted rational Bernstein–Niemytzki corkscrew](../deleted-rational-bernstein-niemytzki-corkscrew/index.md).

The space $X$ is the [sharp countable metric bridge bouquet](../../operators/sharp-countable-metric-bridge-bouquet.md) over $B$. Its points are the points of $B$, the apexes $q\in P\setminus\{p_0\}$, and the pairs $(b,y)$ with $b\in B$ and $y\in Y\setminus P$. For $b\in B$ let $c_b:Y\to X$ send $p_0$ to $b$, send every other apex to itself, and send $y\in Y\setminus P$ to $(b,y)$. A set $W\subseteq X$ is open if

- $c_b^{-1}(W)$ is open in $Y$ for every $b\in B$;
- for every $b\in W\cap B$ there are open sets $U\ni p_0$ of $Y$ and $V\ni b$ of $B$ with $c_d(y)\in W$ for all $d\in V$ and $y\in U$;
- for every apex $q\ne p_0$ in $W$ there is an open set $U\ni q$ of $Y$ with $c_d(y)\in W$ for all $d\in B$ and $y\in U$.

These sets are closed under unions and finite intersections. Setting $\pi(c_b(y))=y$ defines a continuous surjection $\pi:X\to Y$, which is open because $\pi(W)=\bigcup_{b\in B}c_b^{-1}(W)$. Each $c_b$ is an embedding, with $\pi\circ c_b$ the identity, and $c_b(G)$ is open in $X$ for every open set $G\subseteq Y\setminus P$. The set $B$ is a closed subspace of $X$: by the second condition an open set of $X$ traces an open set on $B$, and if $F$ is closed in $B$ then $X\setminus F$ is open.

## Description

The space is [biconnected](biconnected.md) with [no dispersion point](has-dispersion-point.md), and it [has a countable dispersion set](has-countable-dispersion-set.md). It is [not separable](separable.md), [not Lindelöf](lindelof.md), [not a Baire space](baire.md) and [not locally connected](locally-connected.md). The fibre governs the separation properties: it is [regular](regular.md), [Hausdorff](t2.md) and [first countable](first-countable.md) but [not completely regular](completely-regular.md). So a first countable regular biconnected space need not be completely regular. It is also [not homogeneous](homogeneous.md).
