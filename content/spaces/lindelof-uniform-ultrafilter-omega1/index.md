---
name: "Lindelöf uniform ultrafilter topology on ω₁ × ℕ"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: "inferInstance"
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.LindelofUniformUltrafilterOmegaOne.nontrivial
    lean_proof: "TopologyByExample.LindelofUniformUltrafilterOmegaOne.nontrivial"
lean:
  type: TopologyByExample.LindelofUniformUltrafilterOmegaOne
  module: TopologyByExample.Spaces.LiphamLocallyConnectedWitnesses
forms:
  subject: the Lindelöf uniform ultrafilter topology on $\omega_1 \times \mathbb{N}$
---
## Definition

Let $F$ be the countably incomplete uniform ultrafilter on $\omega_1 \times \mathbb{N}$, and adjoin a point $\infty$ to form $X = (\omega_1 \times \mathbb{N}) \sqcup \{\infty\}$. A subset $U \subseteq X$ is open if and only if $U = \emptyset$, or else $U \cap (\omega_1 \times \mathbb{N}) \in F$ and whenever $\infty \in U$, the complement $(\omega_1 \times \mathbb{N}) \setminus U$ is countable.

## Description

The space is [T₁](t1.md), [not Hausdorff](t2.md), [locally connected](locally-connected.md), [biconnected](biconnected.md), [not separable](separable.md), [not Baire](baire.md), and has [no countable dispersion set](has-countable-dispersion-set.md) (hence [no dispersion point](has-dispersion-point.md)). Any open neighbourhood of $\infty$ omits only countably many points, making the space [Lindelöf](lindelof.md) and [not homogeneous](homogeneous.md). Because every countably infinite subset of $\omega_1 \times \mathbb{N}$ is closed discrete, every compact subset is finite, so the uncountable space is [not $\sigma$-compact](sigma-compact.md).
