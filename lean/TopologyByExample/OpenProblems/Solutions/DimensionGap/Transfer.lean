/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.InvLimitTools
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim

import Mathlib.Topology.ShrinkingLemma

/-!
# Lower bounds for covering dimension from sections in neighborhoods

If every open neighborhood of a subspace contains the image of a section
of a fixed projection, the covering dimension of the subspace bounds that
of the base from above. The section need not take values in the subspace.
Shrink a finite refinement on an ambient neighborhood, then remove the
closed set where the closures of the shrinking have too high multiplicity.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.DimensionGap

private theorem multiplicity_open {Y : Type} [TopologicalSpace Y] {m : ℕ}
    (V : Fin m → Set Y) (k : ℕ) :
    IsOpen {y | {i | y ∈ closure (V i)}.ncard ≤ k} := by
  refine isOpen_iff_forall_mem_open.mpr fun y hy ↦ ?_
  let S := {i | y ∉ closure (V i)}
  refine ⟨⋂ i ∈ S, (closure (V i))ᶜ, ?_,
    (Set.toFinite S).isOpen_biInter fun _ _ ↦ isClosed_closure.isOpen_compl,
    mem_iInter₂.mpr fun _ hi ↦ hi⟩
  intro z hz
  refine le_trans (ncard_le_ncard ?_) hy
  intro i hi
  exact by_contra fun h ↦ mem_iInter₂.mp hz i h hi

/-- If every neighborhood of `M` contains a continuous section of `p`,
then any upper bound on the covering dimension of `M` holds on the base. -/
theorem coveringDimLe_of_sections {X E : Type} [TopologicalSpace X] [TopologicalSpace E]
    [MetrizableSpace E] {M : Set E} {p : E → X} (hp : Continuous p)
    (hs : ∀ F : Set E, IsClosed F → Disjoint F M →
      ∃ f : X → E, Continuous f ∧ (∀ x, p (f x) = x) ∧ ∀ x, f x ∉ F)
    {n : ℕ} (hd : CoveringDimLe n M) : CoveringDimLe n X := by
  intro k U ho hc
  let q : M → X := fun a ↦ p a.val
  have hq : Continuous q := hp.comp continuous_subtypeVal
  obtain ⟨m, V, hv, hcov, hmul⟩ := hd k (fun i ↦ q ⁻¹' U i)
    (fun i ↦ (ho i).preimage hq) (by rw [← preimage_iUnion, hc, preimage_univ])
  choose u hu using fun j ↦ (hv j).2
  choose W hw hW using fun j ↦ IsEmbedding.subtypeVal.toIsInducing.isOpen_iff.mp (hv j).1
  let A (j : Fin m) := W j ∩ p ⁻¹' U (u j)
  have hA (j : Fin m) : IsOpen (A j) := (hw j).inter ((ho _).preimage hp)
  let D := ⋃ j, A j
  have hoD : IsOpen D := isOpen_iUnion hA
  have hMD : M ⊆ D := by
    intro a ha
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov.ge (mem_univ (⟨a, ha⟩ : M)))
    exact mem_iUnion.mpr ⟨j, (show (⟨a, ha⟩ : M) ∈ Subtype.val ⁻¹' W j by rwa [hW]), hu j hj⟩
  let A' (j : Fin m) := (Subtype.val : D → E) ⁻¹' A j
  have hAc : ⋃ j, A' j = univ := by
    unfold A'
    rw [← preimage_iUnion]
    exact eq_univ_of_forall fun a ↦ a.property
  obtain ⟨T, hTcov, hTo, hT⟩ := exists_iUnion_eq_closure_subset
    (u := A') (fun j ↦ (hA j).preimage continuous_subtypeVal) (fun _ ↦ Set.toFinite _) hAc
  let G := {y : D | {j | y ∈ closure (T j)}.ncard ≤ n + 1}
  have hGo : IsOpen (Subtype.val '' G : Set E) :=
    hoD.isOpenMap_subtypeVal _ (multiplicity_open T _)
  have hGM : M ⊆ Subtype.val '' G := by
    intro a ha
    refine ⟨⟨a, hMD ha⟩, le_trans (ncard_le_ncard ?_) (hmul ⟨a, ha⟩), rfl⟩
    intro j hj
    rw [mem_ofPred, ← hW j]
    exact (hT j hj).1
  obtain ⟨f, hf, hpf, hfg⟩ := hs _ hGo.isClosed_compl
    (disjoint_left.mpr fun _ h ha ↦ h (hGM ha))
  choose g hg he using fun x ↦ (not_not.mp (hfg x) : f x ∈ Subtype.val '' G)
  have hg' : Continuous g := IsEmbedding.subtypeVal.toIsInducing.continuous_iff.mpr
    (show Continuous (Subtype.val ∘ g) by rw [show Subtype.val ∘ g = f from funext he]; exact hf)
  refine ⟨m, fun j ↦ g ⁻¹' T j, fun j ↦ ⟨(hTo j).preimage hg', u j, ?_⟩, ?_, ?_⟩
  · intro x hx
    have ht : p (g x).val ∈ U (u j) := (hT j (subset_closure hx)).2
    rwa [he x, hpf x] at ht
  · rw [← preimage_iUnion, hTcov, preimage_univ]
  · intro x
    refine le_trans (ncard_le_ncard ?_) (show {j | g x ∈ closure (T j)}.ncard ≤ n + 1 from hg x)
    exact fun j h ↦ subset_closure (s := T j) h

/-- The unit cube of dimension `n + 1` has covering dimension greater than `n`. -/
theorem cube_not_le (n : ℕ) : ¬ CoveringDimLe n (Fin (n + 1) → unitInterval) :=
  fun h ↦ PolishSpaces.not_coveringDimLe_fin_unitInterval n
    (Solutions.TbeOp1242.coveringDimLe_shrink_of_coveringDimLe h)

end TopologyByExample.OpenProblems.DimensionGap
