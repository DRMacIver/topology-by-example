---
name: Countable CW wedge of real projective planes
aliases: ['$\bigvee_{n \in \mathbb{N}} \mathbb{R}P^2$']
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.CountableWedgeRP2.nonempty}
lean:
  type: TopologyByExample.CountableWedgeRP2
  module: TopologyByExample.Spaces.CountableWedgeRealProjectivePlanes
forms:
  subject: the countable CW wedge of real projective planes
---
## Definition

Let $P$ be the [real projective plane](../real-projective-plane/index.md) with basepoint $x_0 = [1 : 0 : 0]$. The **countable CW wedge of real projective planes**, written $W_\infty = \bigvee_{n \in \mathbb{N}} \mathbb{R}P^2$, is the quotient of $\mathbb{N} \times P$ obtained by identifying all points $(n, x_0)$ to a single point $q$, equipped with the weak topology induced by the summand inclusions $\iota_n : P \hookrightarrow W_\infty$ (so $U \subseteq W_\infty$ is open if and only if $\iota_n^{-1}(U)$ is open in $P$ for every $n \in \mathbb{N}$). Write $W_N = \bigcup_{n < N} \iota_n(P)$ for the $N$-th finite stage and $r_n : W_\infty \to P$ for the continuous retraction collapsing every summand $\iota_m(P)$ ($m \ne n$) to $x_0$.

## Description

The space $W_\infty$ is [Hausdorff](t2.md), a [$k_2$-space](k2-space.md), [rationally acyclic](rationally-acyclic.md), and of [cardinality $\mathfrak{c}$](cardinality-c.md). Since [rationally acyclic spaces are path connected](../../theorems/rationally-acyclic-implies-path-connected.md) and [Hausdorff path-connected spaces are injectively path connected](../../theorems/hausdorff-path-connected-implies-injectively-path-connected.md), it is path connected and injectively path connected. On the other hand, it is [not aspherical](aspherical.md), [does not have finitely generated total homology](finitely-generated-homology.md), [does not have a finite fundamental group](finite-fundamental-group.md), [does not have torsion-free homology](torsion-free-homology.md), and [does not have trivial first homology](trivial-first-homology.md). Since [acyclic spaces have trivial first homology](../../theorems/acyclic-implies-trivial-first-homology.md) and [simply connected spaces have trivial first homology](../../theorems/simply-connected-implies-trivial-first-homology.md), it is neither acyclic nor simply connected.
