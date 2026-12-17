---
name: "Ultrafilter discrete extension by ω₁"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.UltrafilterDiscreteExtension.instNonempty
    lean_proof: "inferInstance"
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.UltrafilterDiscreteExtension.instNontrivial
    lean_proof: "inferInstance"
lean:
  type: TopologyByExample.UltrafilterDiscreteExtension
  module: TopologyByExample.Spaces.UltrafilterDiscreteExtension
forms:
  subject: the ultrafilter discrete extension by $\omega_1$
---
## Definition

Let $F$ be a free ultrafilter on $\mathbb{N}$, and let $X = \mathbb{N} \sqcup \omega_1$. Equip $X$ with the topology in which a subset $U \subseteq X$ is open if and only if $U = \emptyset$ or $U \cap \mathbb{N} \in F$.

## Description

Every nonempty open set contains a member of $F$ inside $\mathbb{N}$, so the space is hyperconnected (hence [not Hausdorff](t2.md)), [locally connected](locally-connected.md), [separable](separable.md) (with $\mathbb{N}$ as a countable dense subset), and [biconnected](biconnected.md). Every cofinite subset of $\mathbb{N}$ lies in $F$, making the space [T₁](t1.md) and giving it [no dispersion point](has-dispersion-point.md). Removing $\mathbb{N}$ leaves $\omega_1$ as an uncountable closed discrete subspace, so the space has a [countable dispersion set](has-countable-dispersion-set.md) while failing to be [Lindelöf](lindelof.md). Any bijection of $X$ fixing a member of $F$ pointwise is a homeomorphism; from this it follows that the space is both [homogeneous](homogeneous.md) and [countable dense homogeneous](countable-dense-homogeneous.md), since any two countable dense subsets both intersect $\mathbb{N}$ in members of $F$, allowing their common trace to be split into a fixed $F$-large subset and an infinite remainder.
