/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.LimitUpper
public import TopologyByExample.Theorems.CellLike.ShrinkExtension

/-!
# Detection of dimension by coherent finite covers

If the inverse limit has dimension at most n, a coherent cover
will admit a shrinking of multiplicity at most n+1 at some stage.
This uses all compatible prefixes, including ones which cannot be
extended to full threads.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open Set SequentialInverseLimit Topology TopologicalSpace

namespace Inverse

variable {X : ℕ → Type*} [∀ i, TopologicalSpace (X i)]
  (f : ∀ i, C(X (i + 1), X i))

variable [∀ i, Nonempty (X i)]

theorem extend_cover {ι : Type*} (U : ∀ i, ι → Set (X i))
    (hu : ∀ i j, U (i + 1) j = f i ⁻¹' U i j) (i : ℕ) (j : ι) (x : X i) :
    extend f i x 0 ∈ U 0 j ↔ x ∈ U i j := by
  let y := extend f i x
  have h (l : ℕ) (hl : l ≤ i) : y 0 ∈ U 0 j ↔ y l ∈ U l j := by
    induction l with
    | zero => exact Iff.rfl
    | succ l ih =>
      rw [ih (by omega), hu, mem_preimage, show f l (y (l + 1)) = y l from
        extend_mem f i x l hl]
  have e := h i le_rfl
  unfold y at e
  rwa [extend_last] at e

variable [∀ i, T2Space (X i)] [∀ i, CompactSpace (X i)]

theorem lower {n l : ℕ} (U : ∀ i, Fin l → Set (X i))
    (hu : ∀ i j, U (i + 1) j = f i ⁻¹' U i j)
    (ho : ∀ j, IsOpen (U 0 j)) (hc : ⋃ j, U 0 j = univ)
    (h : CoveringDimLe (Limit f) n) :
    ∃ (i : ℕ) (W : Fin l → Set (X i)), (∀ j, IsOpen (W j)) ∧
      (∀ j, W j ⊆ U i j) ∧ (⋃ j, W j) = univ ∧ ∀ x, {j | x ∈ W j}.ncard ≤ n + 1 := by
  let V := fun j ↦ projection f 0 ⁻¹' U 0 j
  have hv (j) : IsOpen (V j) := (ho j).preimage (projection f 0).continuous
  have he : ⋃ j, V j = univ := by
    unfold V
    rw [← preimage_iUnion, hc, preimage_univ]
  obtain ⟨A, ha, hr, hc', hn⟩ := h l V hv he
  obtain ⟨W, O, hw, hw', hO, hs, hwO, hm⟩ := extend_shrinking (isClosed_carrier f)
    (fun j ↦ (fun x : ∀ i, X i ↦ x 0) ⁻¹' U 0 j)
    (fun j ↦ (ho j).preimage (continuous_apply _)) A ha hr hc' hn
  obtain ⟨i, hi⟩ := through f hO hs
  have e (x) : extend f i x ∈ O := hi (extend_mem f i x)
  refine ⟨i, fun j ↦ extend f i ⁻¹' W j, fun j ↦ (hw j).preimage (continuous_extend f i),
    fun j x hx ↦ (extend_cover f U hu i j x).mp (hw' j hx), ?_, fun x ↦ hm _ (e x)⟩
  rw [← preimage_iUnion]
  exact eq_univ_of_forall fun x ↦ hwO (e x)

end Inverse

end TopologyByExample.CellLike
