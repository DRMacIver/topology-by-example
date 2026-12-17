---
name: Compact uncountable star
aliases: []
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.CompactUncountableStar.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.CompactUncountableStar.nontrivial
lean:
  type: TopologyByExample.CompactUncountableStar
  module: TopologyByExample.Spaces.CompactUncountableStar
forms:
  subject: the compact uncountable star
---
## Definition

Let $D$ be the set $\mathbb{R}$ with the discrete topology and let $J = [0, 1)$ with the Euclidean subspace topology. Put $Y = D \times J$ with the product topology. The **compact uncountable star** is the Alexandroff one-point compactification $X = Y \cup \{\infty\}$ of $Y$, in which a subset $U \subseteq X$ is open if and only if $U \cap Y$ is open in $Y$ and, whenever $\infty \in U$, the complement $Y \setminus U$ is closed and compact in $Y$.

For each $r \in D$, call $\{r\} \times J$ the *$r$-th spike* of $Y$. Every point $(r, u) \in Y$ has the compact neighbourhood $\{r\} \times [0, (u + 1)/2]$ inside $Y$, so $Y$ is locally compact and Hausdorff.

## Description

The compact uncountable star is [compact](compact.md), [Hausdorff](t2.md), [completely normal](completely-normal.md), [injectively path connected](injectively-path-connected.md), and [locally injectively path connected](locally-injectively-path-connected.md), yet [not perfectly normal](perfectly-normal.md) because the closed singleton $\{\infty\}$ is not a $G_\delta$ set. Since [compact Hausdorff spaces are paracompact](../../theorems/compact-implies-paracompact.md), it is paracompact and countably metacompact.
