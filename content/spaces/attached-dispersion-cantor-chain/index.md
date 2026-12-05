---
name: Dispersion Cantor chain with an attached open point
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.AttachedDispersionCantorChain
  module: TopologyByExample.Spaces.ParacompactCantorChains
forms:
  subject: the dispersion Cantor chain with an attached open point
---
## Definition

Let $X$ be the [dispersion Cantor chain](../dispersion-cantor-chain/index.md) with dispersion point $p$, and let $S = \{0, 1\}$ be the [Sierpiński space](../sierpinski-space/index.md) with open sets $\emptyset$, $\{1\}$, and $\{0, 1\}$. The **dispersion Cantor chain with an attached open point** is the subspace
$$A = (X \times \{0\}) \cup \{(p, 1)\} \subseteq X \times S,$$
with the subspace topology inherited from the product $X \times S$.

Write $\iota : X \to A$ for the closed embedding $\iota(x) = (x, 0)$, $r : A \to X$ for the continuous retraction $r(x, i) = x$, $p_0 = (p, 0)$ for the copy of $p$ in $X \times \{0\}$, and $p_1 = (p, 1)$ for the attached point. Because $\{1\}$ is open in $S$, the singleton $\{p_1\}$ is open in $A$. Because $\{0, 1\}$ is the only open neighbourhood of $0$ in $S$, every open neighbourhood of $p_0$ in $A$ contains $p_1$.

## Description

The dispersion Cantor chain with an attached open point is [T₀](t0.md), [not T₁](t1.md), [not compact](compact.md), [paracompact](paracompact.md), [strongly connected](strongly-connected.md), [not path connected](path-connected.md), [not locally connected](locally-connected.md), and has $p_0$ as a [dispersion point](has-dispersion-point.md).

Because it is not T₁, it is not totally path disconnected (since [totally path disconnected spaces are T₁](../../theorems/totally-path-disconnected-implies-t1.md)). Because it is paracompact and not compact, it is not scattered (since a [paracompact scattered space with a dispersion point is compact](../../theorems/paracompact-scattered-dispersion-point-implies-compact.md)) and not normal (since [normal strongly connected spaces are ultraconnected](../../theorems/normal-strongly-connected-implies-ultraconnected.md) and every paracompact ultraconnected space is compact).
