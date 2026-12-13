/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.DimTools.Basic
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.InvLimitTools

/-!
# Bounding covering dimension by large inductive dimension

In a normal space, a bound on large inductive dimension gives the same bound
on covering dimension. Shrink the members of a finite open cover in turn.
At each step only the frontier of the chosen neighborhood needs a refinement
of lower order.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp1242

namespace TopologyByExample.OpenProblems.DimensionGap

variable {X : Type} [TopologicalSpace X] {n : ℕ}

/-- An open shrinking covering the subset and having multiplicity at most `n`
throughout the ambient space. -/
private def AdmitsShrinking (Z : Set X) (n : ℕ) : Prop :=
  ∀ (m : ℕ) (U : Fin m → Set X), (∀ i, IsOpen (U i)) → Z ⊆ ⋃ i, U i →
    ∃ V : Fin m → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧ Z ⊆ ⋃ i, V i ∧
      ∀ x : X, {i | x ∈ V i}.ncard ≤ n

private theorem admitsShrinking_of_closed [NormalSpace X] {Z : Set X} (hz : IsClosed Z)
    (hd : CoveringDimLe n Z) : AdmitsShrinking Z (n + 1) := by
  let : NormalSpace Z := hz.isClosedEmbedding_subtypeVal.normalSpace
  intro m U ho hc
  let W (i : Fin m) := (Subtype.val : Z → X) ⁻¹' U i
  have hw : ⋃ i, W i = univ := by
    unfold W
    rw [← preimage_iUnion]
    exact eq_univ_of_forall fun z ↦ hc z.property
  obtain ⟨R, hRo, hRW, hRc, hRm⟩ := coveringDimLe_shrink_of_coveringDimLe hd m W
    (fun i ↦ (ho i).preimage continuous_subtypeVal) hw
  obtain ⟨L, hLc, hL, hLR⟩ :=
    exists_iUnion_eq_closed_subset hRo (fun _ ↦ Set.toFinite _) hRc
  let A (i : Fin m) := Subtype.val '' L i
  have hA (i : Fin m) : IsClosed (A i) := hz.isClosedMap_subtypeVal _ (hL i)
  have hAU (i : Fin m) : A i ⊆ U i := image_subset_iff.mpr ((hLR i).trans (hRW i))
  have hAm (x : X) : {i | x ∈ A i}.ncard ≤ n + 1 := by
    by_cases hx : x ∈ Z
    · refine le_trans (ncard_le_ncard ?_) (hRm ⟨x, hx⟩)
      rintro i ⟨z, hz', rfl⟩
      exact hLR i hz'
    · have he : {i | x ∈ A i} = ∅ := by
        refine eq_empty_of_forall_notMem ?_
        rintro i ⟨z, _, rfl⟩
        exact hx z.property
      simp [he]
  obtain ⟨V, hVo, hAV, hVU, hVm⟩ := exists_open_swelling_order A U hA ho hAU hAm
  refine ⟨V, hVo, fun i ↦ subset_closure.trans (hVU i), ?_, fun x ↦ ?_⟩
  · intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hLc.ge (mem_univ (⟨x, hx⟩ : Z)))
    exact mem_iUnion.mpr ⟨i, hAV i ⟨_, hi, rfl⟩⟩
  · exact le_trans (ncard_le_ncard fun i hi ↦ subset_closure (s := V i) hi) (hVm x)

/-- Shrink an open cover so that the multiplicity bound holds on a designated member.
Use the smaller cover of its frontier to bridge the gap to the exterior. -/
private theorem shrink_one
    (hfront : ∀ F U : Set X, IsClosed F → IsOpen U → F ⊆ U →
      ∃ V : Set X, IsOpen V ∧ F ⊆ V ∧ V ⊆ U ∧ AdmitsShrinking (frontier V) n)
    {m : ℕ} (U : Fin m → Set X) (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ)
    (a : Fin m) :
    ∃ W : Fin m → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, W i ⊆ U i) ∧ (⋃ i, W i = univ) ∧
      ∀ x ∈ W a, {i | x ∈ W i}.ncard ≤ n + 1 := by
  let R (i : Fin m) := if i = a then (∅ : Set X) else U i
  have hR (i : Fin m) : IsOpen (R i) := by
    by_cases hi : i = a <;> simp [R, hi, ho i]
  have hRa : R a = ∅ := ite_eq_left rfl
  have hF : (⋃ i, R i)ᶜ ⊆ U a := by
    intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.ge (mem_univ x))
    by_cases hia : i = a
    · exact hia ▸ hi
    · exact absurd (mem_iUnion.mpr ⟨i, by simpa [R, hia] using hi⟩) hx
  obtain ⟨V, hVo, hFV, hVU, hv⟩ := hfront _ _ (isOpen_iUnion hR).isClosed_compl (ho a) hF
  have hVR : Vᶜ ⊆ ⋃ i, R i := fun _ hx ↦ by_contra fun h ↦ hx (hFV h)
  obtain ⟨T, hTo, hTR, hTc, hTm⟩ :=
    hv m R hR (by rw [hVo.frontier_eq]; exact fun _ hx ↦ hVR hx.2)
  let W (i : Fin m) := if i = a then V else (U i \ closure V) ∪ T i
  have hWa : W a = V := ite_eq_left rfl
  refine ⟨W, fun i ↦ ?_, fun i ↦ ?_, eq_univ_of_forall fun x ↦ ?_, fun x hx ↦ ?_⟩
  · by_cases hi : i = a
    · rwa [hi, hWa]
    · simp only [W, ite_eq_right hi]
      exact ((ho i).sdiff isClosed_closure).union (hTo i)
  · by_cases hi : i = a
    · rwa [hi, hWa]
    · simp only [W, ite_eq_right hi]
      exact union_subset sdiff_subset (by simpa [R, hi] using hTR i)
  · by_cases hx : x ∈ V
    · exact mem_iUnion.mpr ⟨a, hWa.symm ▸ hx⟩
    by_cases hxc : x ∈ closure V
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hTc (by rw [hVo.frontier_eq]; exact ⟨hxc, hx⟩))
      have hia : i ≠ a := fun he ↦ (hRa ▸ (he ▸ hTR i hi) : x ∈ (∅ : Set X))
      exact mem_iUnion.mpr ⟨i, by simp only [W, ite_eq_right hia]; exact Or.inr hi⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hVR hx)
      have hia : i ≠ a := fun he ↦ (hRa ▸ (he ▸ hi) : x ∈ (∅ : Set X))
      refine mem_iUnion.mpr ⟨i, ?_⟩
      simp only [W, ite_eq_right hia]
      exact Or.inl ⟨by simpa [R, hia] using hi, hxc⟩
  · rw [hWa] at hx
    refine le_trans (ncard_le_ncard ?_)
      ((ncard_insert_le a _).trans (Nat.succ_le_succ (hTm x)))
    intro i hi
    by_cases hia : i = a
    · exact Or.inl hia
    · simp only [mem_ofPred_eq, W, ite_eq_right hia] at hi
      exact Or.inr (hi.resolve_left fun h ↦ h.2 (subset_closure hx))

private theorem coveringDimLe_of_shrinkable_frontiers
    (hfront : ∀ F U : Set X, IsClosed F → IsOpen U → F ⊆ U →
      ∃ V : Set X, IsOpen V ∧ F ⊆ V ∧ V ⊆ U ∧ AdmitsShrinking (frontier V) n) :
    CoveringDimLe n X := by
  intro m U ho hc
  have hstep (s : Finset (Fin m)) :
      ∃ W : Fin m → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, W i ⊆ U i) ∧ (⋃ i, W i = univ) ∧
        ∀ i ∈ s, ∀ x ∈ W i, {j | x ∈ W j}.ncard ≤ n + 1 := by
    induction s using Finset.induction_on with
    | empty => exact ⟨U, ho, fun _ ↦ Subset.rfl, hc, by simp⟩
    | insert a s _ ih =>
      obtain ⟨V, hv, hVU, hVc, hVm⟩ := ih
      obtain ⟨W, hw, hWV, hWc, hWa⟩ := shrink_one hfront V hv hVc a
      refine ⟨W, hw, fun i ↦ (hWV i).trans (hVU i), hWc, ?_⟩
      intro i hi x hx
      rcases Finset.mem_insert.mp hi with rfl | his
      · exact hWa x hx
      · exact le_trans (ncard_le_ncard fun j hj ↦ hWV j hj) (hVm i his x (hWV i hx))
  obtain ⟨W, hw, hWU, hWc, hWm⟩ := hstep Finset.univ
  refine ⟨m, W, fun i ↦ ⟨hw i, i, hWU i⟩, hWc, fun x ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hWc.ge (mem_univ x))
  exact hWm i (Finset.mem_univ i) x hi

/-- In normal spaces, covering dimension is bounded by large inductive dimension. -/
theorem coveringDimLe_of_largeInductiveDimLe [NormalSpace X]
    (hd : LargeInductiveDimLe n X) : CoveringDimLe n X := by
  induction n generalizing X with
  | zero =>
    apply coveringDimLe_of_shrinkable_frontiers
    intro F U hF hU hFU
    obtain ⟨V, hVo, hFV, hVU, hfr⟩ := hd F U hF hU hFU
    refine ⟨V, hVo, hFV, hVU, ?_⟩
    rw [hfr]
    intro m W _ _
    exact ⟨fun _ ↦ ∅, fun _ ↦ isOpen_empty, fun _ ↦ empty_subset _, empty_subset _,
      fun _ ↦ by simp⟩
  | succ n ih =>
    apply coveringDimLe_of_shrinkable_frontiers
    intro F U hF hU hFU
    obtain ⟨V, hVo, hFV, hVU, hfr⟩ := hd F U hF hU hFU
    let : NormalSpace (frontier V) := isClosed_frontier.isClosedEmbedding_subtypeVal.normalSpace
    exact ⟨V, hVo, hFV, hVU, admitsShrinking_of_closed isClosed_frontier (ih hfr)⟩

end TopologyByExample.OpenProblems.DimensionGap
