---
name: "Countably incomplete uniform ultrafilter topology on ω₁ × ℕ"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.UniformUltrafilterOmegaOne.connectedSpace
    lean_proof: "(TopologyByExample.UniformUltrafilterOmegaOne.connectedSpace).toNonempty"
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.UniformUltrafilterOmegaOne.nontrivial
    lean_proof: "TopologyByExample.UniformUltrafilterOmegaOne.nontrivial"
lean:
  type: TopologyByExample.UniformUltrafilterOmegaOne
  module: TopologyByExample.Spaces.UniformUltrafilterOmegaOne
forms:
  subject: the countably incomplete uniform ultrafilter topology on $\omega_1 \times \mathbb{N}$
---
## Definition

Let $X = \omega_1 \times \mathbb{N}$. The family of sets of the form $C^c \cap (\omega_1 \times [N, \infty))$, where $C \subseteq X$ is countable and $N \in \mathbb{N}$, has the finite intersection property: for any countable $C$ and any $N$, the projection of $C$ onto $\omega_1$ is countable, so there exists $\alpha < \omega_1$ with $(\alpha, N) \notin C$. Extending this filter to an ultrafilter $F$ on $X$ yields a countably incomplete uniform ultrafilter containing every cocountable subset of $X$ as well as every cofinal tail $\omega_1 \times [n, \infty)$.

The *countably incomplete uniform ultrafilter topology* on $X = \omega_1 \times \mathbb{N}$ has as its open sets the members of $F$ together with $\emptyset$.

## Description

Because every nonempty open set belongs to $F$, the space is hyperconnected (hence [not Hausdorff](t2.md)), [locally connected](locally-connected.md), and [biconnected](biconnected.md). Every cocountable set belongs to $F$, so the space is [T₁](t1.md), [not first countable](first-countable.md), [not separable](separable.md), and has [no countable dispersion set](has-countable-dispersion-set.md) (in particular, [no dispersion point](has-dispersion-point.md)). Every compact subset is finite, so the space is [not $\sigma$-compact](sigma-compact.md); the slice $\omega_1 \times \{0\}$ is an uncountable closed discrete set witnessing that the space is [not Lindelöf](lindelof.md) and [not paracompact](paracompact.md). The cofinal tails $\omega_1 \times [n, \infty)$ form a countable family of dense open sets with empty intersection, so the space is [not Baire](baire.md). Finally, swapping any two points preserves membership in $F$, making the space [homogeneous](homogeneous.md).
