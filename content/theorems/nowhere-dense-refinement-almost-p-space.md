---
name: 'Almost P-spaces and the α-topology'
kind: transfer
operator: nowhere-dense-refinement
clauses:
  - [~result.almost-p-space, arg1.almost-p-space]
  - [~result.almost-p-space, arg1.baire]
  - [~arg1.almost-p-space, ~arg1.baire, result.almost-p-space]
status: lean
lean: TopologyByExample.NowhereDenseRefinement.almostP_iff
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.NowhereDenseRefinement.almostP_iff.mp h).1,
  fun h ↦ (TopologyByExample.NowhereDenseRefinement.almostP_iff.mp h).2,
  fun h k ↦ TopologyByExample.NowhereDenseRefinement.almostP_iff.mpr ⟨h, k⟩⟩
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$ is an [almost P-space](../properties/almost-p-space.md) if and only if
$X$ is both Baire and almost P.

## Proof

If $X^\alpha$ is almost P, then it is
[nodec](nowhere-dense-refinement-nodec.md) and hence
[Baire](nodec-almost-p-space-imply-baire.md).
This gives the [Baire property of $X$](nowhere-dense-refinement-baire.md).
Each nonempty original $G_\delta$ set is a refined $G_\delta$ set,
so has nonempty refined interior and therefore nonempty original interior.

Conversely suppose $X$ is Baire and almost P. Write a nonempty
$G_\delta$ set of the refinement as
$\bigcap_n(U_n\setminus E_n)$ using
[open sets and nowhere dense sets in $X$](nowhere-dense-refinement-difference.md).
The set $G=\bigcap_n U_n$ is nonempty, so has nonempty interior in $X$.
By the Baire property,
$D=\bigcap_n(X\setminus\overline{E_n})$ is a dense $G_\delta$ set in $X$.
Every nonempty original open set meets $D$ in a nonempty $G_\delta$
set, so this intersection has nonempty interior.
Apply this to $\operatorname{int}_X G$. The resulting nonempty open set
lies in the given intersection. $\blacksquare$
