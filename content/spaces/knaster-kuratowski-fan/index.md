---
name: "Knaster–Kuratowski fan"
aliases: ["Cantor's leaky tent"]
cross_ids:
  steen-seebach: [128]
  pi-base: S000125
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.KnasterKuratowskiFan"
  module: TopologyByExample.Spaces.KnasterKuratowskiFan
forms:
  subject: the Knaster–Kuratowski fan
---
## Definition

Let $C \subseteq [0, 1]$ be the middle-thirds Cantor set. A point $c \in C$ is an *endpoint of a
deleted interval* if there is $d \in [0, 1]$, $d \ne c$, such that no point strictly between $c$
and $d$ lies in $C$. Let $E$ be the set of these points and $F = C \setminus E$.

Let $p = (\tfrac12, \tfrac12)$, the *apex*. For $c \in C$ let $L(c)$ be the segment from $(c, 0)$
to $p$; its point at height $y \in [0, \tfrac12]$ is
$$\ell(c, y) = (c(1 - 2y) + y,\ y).$$
The **Knaster–Kuratowski fan** is the subspace
$$K = \{p\} \cup \{\ell(c, y) : c \in E,\ 0 \le y < \tfrac12,\ y \in \mathbb{Q}\}
\cup \{\ell(c, y) : c \in F,\ 0 \le y < \tfrac12,\ y \notin \mathbb{Q}\}$$
of the plane: on the segments over endpoints of deleted intervals the points at rational heights,
on the other segments the points at irrational heights, and the apex. Removing the apex gives the
[punctured Knaster–Kuratowski fan](../punctured-knaster-kuratowski-fan/index.md) $K^* = K \setminus \{p\}$.

## Description

The fan is [connected](connected.md), but
[removing the apex leaves a totally disconnected space](results/dispersion-point.md): $p$ is a
*dispersion point*. No path in $K$ joins two distinct points: the space is
[totally path disconnected](totally-path-disconnected.md). It is
[not locally connected](locally-connected.md), [not σ-compact](sigma-compact.md) and
[not completely metrizable](completely-metrizable.md), though it is a
[Baire space](baire.md). As a subspace of the plane it is [metrizable](metrizable.md) and
[second countable](second-countable.md).
