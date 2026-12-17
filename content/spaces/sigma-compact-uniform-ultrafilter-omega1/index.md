---
name: "σ-compact uniform ultrafilter topology on ω₁ × ℕ"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: "inferInstance"
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne.nontrivial
    lean_proof: "TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne.nontrivial"
lean:
  type: TopologyByExample.SigmaCompactUniformUltrafilterOmegaOne
  module: TopologyByExample.Spaces.LiphamLocallyConnectedWitnesses
forms:
  subject: the $\sigma$-compact uniform ultrafilter topology on $\omega_1 \times \mathbb{N}$
---
## Definition

Let $F$ be the countably incomplete uniform ultrafilter on $\omega_1 \times \mathbb{N}$, and adjoin a countable set of tips $\mathbb{N}$ to form $X = (\omega_1 \times \mathbb{N}) \sqcup \mathbb{N}$. A subset $U \subseteq X$ is open if and only if $U = \emptyset$, or else $U \cap (\omega_1 \times \mathbb{N}) \in F$ and for every $k \in \mathbb{N}$ with $k \in U$, the set $\{\alpha < \omega_1 : (\alpha, k) \notin U\}$ is finite.

## Description

Each slice $(\omega_1 \times \{k\}) \cup \{k\}$ is compact, so the space is [$\sigma$-compact](sigma-compact.md), yet [not compact](compact.md) because the tips form an infinite closed discrete set. It is [T₁](t1.md), [not Hausdorff](t2.md), [locally connected](locally-connected.md), [biconnected](biconnected.md), [not separable](separable.md), [not Baire](baire.md), and has [no countable dispersion set](has-countable-dispersion-set.md) (hence [no dispersion point](has-dispersion-point.md)). Every compact subset of $\omega_1 \times \mathbb{N}$ is finite, whereas every open neighbourhood of tip $0$ contains an uncountable compact subset, so the space is [not homogeneous](homogeneous.md).
