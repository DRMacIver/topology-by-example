---
name: Arrow-point real line
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ArrowPointRealLine.Space
  module: TopologyByExample.Spaces.RealAndMetric.Bundle01
forms:
  subject: the arrow-point real line
---
## Definition

The underlying set $\mathbb{R}^{\pm}$ consists of the real numbers together with two extra points $c^{+}$ and $c^{-}$ for each $c \in \mathbb{R}$. Let $\rho : \mathbb{R}^{\pm} \to \mathbb{R}$ be the projection sending $x$, $x^{+}$ and $x^{-}$ to $x$, and write $E(S) = \rho^{-1}(S)$ for $S \subseteq \mathbb{R}$. For $a < b$ in $\mathbb{R}$, set

$$K_{a,b} = \{a^{+}\} \cup E((a, b)) \cup \{b^{-}\}.$$

For any $a, b, c, d \in \mathbb{R}$, the intersection $K_{a,b} \cap K_{c,d}$ is $K_{\max(a,c), \min(b,d)}$ when $\max(a, c) < \min(b, d)$ and empty otherwise, and the sets $K_{a,b}$ cover $\mathbb{R}^{\pm}$. The topology on $\mathbb{R}^{\pm}$ is the topology with basis $\{K_{a,b} : a < b\}$.

## Description

The arrow-point real line has a [compact open basis](compact-open-basis.md) and is [contractible](contractible.md) — hence [simply connected](../../theorems/contractible-implies-simply-connected.md) and [path connected](../../theorems/contractible-implies-path-connected.md) — while being [not pseudocompact](pseudocompact.md) (and hence [not strongly connected](../../theorems/strongly-connected-implies-pseudocompact.md)). It is [T₀](t0.md) and has [no isolated points](has-isolated-point.md), but is [not T₁](t1.md).
