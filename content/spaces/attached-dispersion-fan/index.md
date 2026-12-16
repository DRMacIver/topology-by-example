---
name: Knaster–Kuratowski fan with an attached open point
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨TopologyByExample.PointAttachment.point TopologyByExample.KnasterKuratowski.apexPt⟩"}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "by nontrivial_of_literal TopologyByExample.AttachedDispersionFan.not_t1Space"}
lean:
  type: TopologyByExample.AttachedDispersionFan
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle06
forms:
  subject: the Knaster–Kuratowski fan with an attached open point
---
## Definition

Let $K$ be the [Knaster–Kuratowski fan](../knaster-kuratowski-fan/index.md) with apex $p$, and let $S = \{0, 1\}$ be the [Sierpiński space](../sierpinski-space/index.md) with open sets $\emptyset$, $\{1\}$ and $\{0, 1\}$. The **Knaster–Kuratowski fan with an attached open point** is the subspace
$$A = (K \times \{0\}) \cup \{(p, 1)\} \subseteq K \times S,$$
with the subspace topology inherited from the product $K \times S$.

Call $K_0 = K \times \{0\}$ the *base copy* of $K$, $p_0 = (p, 0)$ the *base apex*, and $p_1 = (p, 1)$ the *attached point*. Because $\{1\}$ is open in $S$, the singleton $\{p_1\} = A \cap (K \times \{1\})$ is open in $A$, and its complement $K_0$ is closed in $A$ and homeomorphic to $K$ via the embedding $\iota : K \to A$, $\iota(x) = (x, 0)$. Every open neighbourhood of $p_0$ in $A$ meets $K \times S$ in a neighbourhood of $(p, 0)$, which must contain $U \times \{0, 1\}$ for some open neighbourhood $U$ of $p$ in $K$ (as $\{0, 1\}$ is the only open set in $S$ containing $0$); hence every neighbourhood of $p_0$ in $A$ contains $p_1$. The first-coordinate projection $r : A \to K$, $r(x, i) = x$, is a continuous retraction satisfying $r \circ \iota = \operatorname{id}_K$.

## Description

The base apex $p_0$ is a [dispersion point](has-dispersion-point.md) of $A$, and the attached point $p_1$ is an [isolated point](has-isolated-point.md). The space is [T₀](t0.md), [second countable](second-countable.md), [semiregular](semiregular.md), [completely normal](completely-normal.md) and [paracompact](paracompact.md), but it is [not T₁](t1.md), [not path connected](path-connected.md), [not locally connected](locally-connected.md), [not strongly connected](strongly-connected.md), [not scattered](scattered.md), [not σ-compact](sigma-compact.md), [not weakly locally compact](weakly-locally-compact.md) and [not limit point compact](limit-point-compact.md).
