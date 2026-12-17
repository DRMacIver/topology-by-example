/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.TinyBundle045
public import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# Indecomposable continua and strong local homogeneity

Every composant of a nondegenerate indecomposable continuum is dense and proper.
If a homeomorphism fixes a point outside its support, it preserves that point's
composant. This obstructs strong local homogeneity.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5105

open Set Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems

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

end TopologyByExample.OpenProblems.Solutions.TbeOp5105
