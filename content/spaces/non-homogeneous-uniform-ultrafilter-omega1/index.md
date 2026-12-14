---
name: "Non-homogeneous uniform ultrafilter topology on ω₁ × ℕ"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: "inferInstance"
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne.nontrivial
    lean_proof: "TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne.nontrivial"
lean:
  type: TopologyByExample.NonHomogeneousUniformUltrafilterOmegaOne
  module: TopologyByExample.Spaces.LiphamLocallyConnectedWitnesses
forms:
  subject: the non-homogeneous uniform ultrafilter topology on $\omega_1 \times \mathbb{N}$
---
## Definition

Let $F$ be the countably incomplete uniform ultrafilter on $\omega_1 \times \mathbb{N}$, and adjoin a point $\infty$ to form $X = (\omega_1 \times \mathbb{N}) \sqcup \{\infty\}$. A subset $U \subseteq X$ is open if and only if $U = \emptyset$, or else $U \cap (\omega_1 \times \mathbb{N}) \in F$ and whenever $\infty \in U$, the set $\{\alpha < \omega_1 : (\alpha, 0) \notin U\}$ is finite.

## Description

This space is [T₁](t1.md), [not Hausdorff](t2.md), [locally connected](locally-connected.md), [biconnected](biconnected.md), [not separable](separable.md), [not Baire](baire.md), and has [no countable dispersion set](has-countable-dispersion-set.md) (hence [no dispersion point](has-dispersion-point.md)). The slice $\omega_1 \times \{1\}$ is an uncountable closed discrete set witnessing that the space is [not Lindelöf](lindelof.md), while every open neighbourhood of $\infty$ contains an uncountable compact subset of $(\omega_1 \times \{0\}) \cup \{\infty\}$ whereas every compact subset of $\omega_1 \times \mathbb{N}$ is finite, making the space [not homogeneous](homogeneous.md).
