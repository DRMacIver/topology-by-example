---
name: "Compactified uniform ultrafilter topology on ω₁ × ℕ"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: "inferInstance"
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.CompactUniformUltrafilterOmegaOne.nontrivial
    lean_proof: "TopologyByExample.CompactUniformUltrafilterOmegaOne.nontrivial"
lean:
  type: TopologyByExample.CompactUniformUltrafilterOmegaOne
  module: TopologyByExample.Spaces.LiphamLocallyConnectedWitnesses
forms:
  subject: the compactified uniform ultrafilter topology on $\omega_1 \times \mathbb{N}$
---
## Definition

Let $F$ be the countably incomplete uniform ultrafilter on $\omega_1 \times \mathbb{N}$ extending the cocountable filter and the cofinal tails $\omega_1 \times [n, \infty)$, and adjoin a point $\infty$ to form $X = (\omega_1 \times \mathbb{N}) \sqcup \{\infty\}$. A subset $U \subseteq X$ is open if and only if $U = \emptyset$, or else $U \cap (\omega_1 \times \mathbb{N}) \in F$ and whenever $\infty \in U$, the complement $(\omega_1 \times \mathbb{N}) \setminus U$ is finite.

## Description

Every nonempty open set meets $\omega_1 \times \mathbb{N}$ in a member of $F$, so the space is hyperconnected (hence [not Hausdorff](t2.md)), [locally connected](locally-connected.md), [biconnected](biconnected.md), [not separable](separable.md), and has [no countable dispersion set](has-countable-dispersion-set.md) (in particular, [no dispersion point](has-dispersion-point.md)). It is [T₁](t1.md) and [compact](compact.md) (since any open neighbourhood of $\infty$ omits only finitely many points), yet [not Baire](baire.md) (witnessed by the cofinal tails $\omega_1 \times [n, \infty)$) and [not homogeneous](homogeneous.md) (every open neighbourhood of $\infty$ is cofinite, whereas points of $\omega_1 \times \mathbb{N}$ have open neighbourhoods with uncountable complement).
