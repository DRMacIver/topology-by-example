/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.Theorems.Composants
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesPseudoArc

/-!
# TBE-OP-5105: a homogeneous $T_0$ space with HFPP that is not strongly locally homogeneous

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x092HomogeneousAndHomeomorphismFixedPointProperH24AD42`.
The witness is the pseudo-arc `PseudoArcConstruction.Space`:

* It has the fixed-point property (`PolishSpaces.pseudoArc_fixedPointProperty`), hence the
  homeomorphism fixed-point property (`HomeoGroups.fixedPointProperty_hfpp`).
* It is homogeneous by Bing's theorem (`PolishSpaces.pseudoArc_homogeneous`).
* It is not strongly locally homogeneous: in any nondegenerate indecomposable continuum, every
  composant is dense yet proper, so any proper open neighbourhood `U` of `x` avoiding a point `y`
  outside `composant x` meets `composant y`; a homeomorphism supported in `U` fixes `y` and hence
  preserves `composant y`, so it cannot map a point of `U ∩ composant y` to `x`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5105

open Set Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined

/-- A nondegenerate compact Hausdorff second-countable indecomposable continuum is not strongly
locally homogeneous. -/
theorem not_slh_of_indecomposable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [SecondCountableTopology X] [ConnectedSpace X] [Nontrivial X]
    (hInd : IndecomposableSpace X) : ¬StronglyLocallyHomogeneousSpace X := by
  intro hslh
  let x : X := Classical.choice inferInstance
  obtain ⟨y, hy⟩ : ∃ y : X, y ∉ composant x := by
    by_contra hall
    push Not at hall
    exact hInd.composant_ne_univ x (eq_univ_of_forall hall)
  have hxy : x ≠ y := fun h ↦ hy (h ▸ mem_composant_self x)
  obtain ⟨U, hUo, hxU, hUsub, hU⟩ := hslh.out x ({y}ᶜ) isClosed_singleton.isOpen_compl hxy
  have hyU : y ∉ U := fun hy' ↦ hUsub hy' rfl
  obtain ⟨z, hzU, hzy⟩ := (dense_composant y).inter_open_nonempty U hUo ⟨x, hxU⟩
  obtain ⟨h, hzx, hfix⟩ := hU z hzU x hxU
  have hhy : h y = y := hfix y hyU
  obtain ⟨K, hKc, hKp, hKne, hyK, hzK⟩ := hzy
  have hx_comp_y : x ∈ composant y := by
    refine ⟨h '' K, hKc.image h.continuous, hKp.image h h.continuous.continuousOn, ?_,
      ⟨y, hyK, hhy⟩, ⟨z, hzK, hzx⟩⟩
    intro huniv
    apply hKne
    ext w
    simp only [mem_univ, iff_true]
    have hw : h w ∈ h '' K := huniv ▸ mem_univ (h w)
    obtain ⟨v, hvK, hvw⟩ := hw
    exact h.injective hvw ▸ hvK
  exact hy (mem_composant_symm hx_comp_y)

/-- TBE-OP-5105 holds: the pseudo-arc is a homogeneous $T_0$ space with the homeomorphism
fixed-point property that is not strongly locally homogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x092HomogeneousAndHomeomorphismFixedPointProperH24AD42 := by
  let P := PseudoArcConstruction.Space
  have : FixedPointProperty P := PolishSpaces.pseudoArc_fixedPointProperty
  have : HomogeneousSpace P := PolishSpaces.pseudoArc_homogeneous
  have : IndecomposableSpace P := PolishSpaces.pseudoArc_indecomposable
  exact ⟨P, inferInstance, HomeoGroups.fixedPointProperty_hfpp, inferInstance,
    not_slh_of_indecomposable this, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5105
