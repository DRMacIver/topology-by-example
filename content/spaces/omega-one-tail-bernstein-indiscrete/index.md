---
name: '$\omega_1$ tail extension of the Bernstein connected set times an indiscrete pair plus a point'
aliases: []
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.OmegaOneTailBernsteinIndiscrete.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.OmegaOneTailBernsteinIndiscrete.nontrivial
lean:
  type: TopologyByExample.OmegaOneTailBernsteinIndiscrete
  module: TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
forms:
  subject: 'the $\omega_1$ tail extension of the Bernstein connected set times an indiscrete pair plus a point'
---
## Definition

Let $X$ be the disjoint sum $X = (B \times \{0, 1\}) \sqcup \{p\}$ where $B$ is the [Bernstein connected set](../bernstein-connected-set/index.md) and $\{0, 1\}$ is the [indiscrete two-point space](../indiscrete-pair/index.md), and let $\omega_1$ be the set of countable ordinals. The underlying set of $Y$ is the disjoint union $Y = X \sqcup \omega_1$, with canonical inclusions $\iota_1 : X \to Y$ and $\iota_2 : \omega_1 \to Y$. For each $\alpha \in \omega_1$, write
$$
R_\alpha = \iota_1(X) \cup \iota_2(\{\beta \in \omega_1 : \beta \le \alpha\}).
$$

A subset $W \subseteq Y$ is open if and only if $\iota_1^{-1}(W)$ is open in $X$, $\iota_2^{-1}(W)$ is downward closed in $\omega_1$ (whenever $\alpha \in \iota_2^{-1}(W)$ and $\beta \le \alpha$, we have $\beta \in \iota_2^{-1}(W)$), and whenever $\iota_2^{-1}(W)$ is nonempty we have $\iota_1(X) \subseteq W$. These sets form a topology: $\emptyset$ and $Y$ satisfy all three conditions, and all three conditions are preserved by finite intersections and arbitrary unions. The map $\iota_1 : X \to Y$ is an open embedding, and $R_\alpha$ is the smallest open neighbourhood of $\iota_2(\alpha)$.

## Description

This space is [not T₀](t0.md), [ultraconnected](ultraconnected.md), [countably compact](countably-compact.md), [completely normal](completely-normal.md), [not injectively path connected](injectively-path-connected.md), [locally connected](locally-connected.md), [not locally path connected](locally-path-connected.md), [not compact](compact.md), [not biconnected](biconnected.md), and [not regular](regular.md). Because it is ultraconnected, it is normal (since [ultraconnected spaces are normal](../../theorems/ultraconnected-implies-normal.md)), strongly connected (since [ultraconnected spaces are strongly connected](../../theorems/ultraconnected-implies-strongly-connected.md)), and path connected (since [ultraconnected spaces are path connected](../../theorems/ultraconnected-implies-path-connected.md)). Being countably compact, it is countably metacompact (via [countably compact spaces are countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md) and [countably paracompact spaces are countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md)). Being ultraconnected and not compact, it is not paracompact (since [ultraconnected metacompact spaces are compact](../../theorems/ultraconnected-metacompact-implies-compact.md) and [paracompact spaces are metacompact](../../theorems/paracompact-implies-metacompact.md)).
