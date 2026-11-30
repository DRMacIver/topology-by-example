---
name: "Punctured Knaster–Kuratowski fan"
aliases: ["Cantor's teepee"]
cross_ids:
  steen-seebach: [129]
  pi-base: S000126
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PuncturedKnasterKuratowskiFan"
  module: TopologyByExample.Spaces.KnasterKuratowskiFan
forms:
  subject: the punctured Knaster–Kuratowski fan
---
## Definition

Let $C \subseteq [0, 1]$ be the middle-thirds Cantor set. A point $c \in C$ is an *endpoint of a
deleted interval* if there is $d \in [0, 1]$, $d \ne c$, such that no point strictly between $c$
and $d$ lies in $C$. Let $E$ be the set of these points and $F = C \setminus E$.

Let $p = (\tfrac12, \tfrac12)$. For $c \in C$ let $L(c)$ be the segment from $(c, 0)$ to $p$; its
point at height $y \in [0, \tfrac12]$ is $\ell(c, y) = (c(1 - 2y) + y,\ y)$. The **punctured
Knaster–Kuratowski fan** is the subspace
$$K^* = \{\ell(c, y) : c \in E,\ 0 \le y < \tfrac12,\ y \in \mathbb{Q}\}
\cup \{\ell(c, y) : c \in F,\ 0 \le y < \tfrac12,\ y \notin \mathbb{Q}\}$$
of the plane. It is the [Knaster–Kuratowski fan](../knaster-kuratowski-fan/index.md) without its
apex $p$.

Write $P$ for the set of pairs $(c, y)$ with $c \in C$, $0 \le y < \tfrac12$, and $y$ rational
exactly when $c \in E$. The map $\ell$ is a homeomorphism from $P$ onto $K^*$: it is continuous,
and its inverse $(u, v) \mapsto ((u - v)/(1 - 2v),\ v)$ is continuous on the half-plane
$v < \tfrac12$, which contains $K^*$. So $K^*$ may be studied through $P$, where the segments
$L(c)$ become the vertical segments $\{c\} \times [0, \tfrac12)$.

## Description

The space is [totally disconnected](totally-disconnected.md) but
[not totally separated](totally-separated.md):
[a set that is open and closed in $K^*$ and contains one point of a segment $L(c)$ contains all the points of $K^*$ on it](results/quasi-components.md).
It is [not σ-compact](sigma-compact.md) and [not completely metrizable](completely-metrizable.md),
though it is a [Baire space](baire.md). As a subspace of the plane it is
[metrizable](metrizable.md) and [second countable](second-countable.md).
