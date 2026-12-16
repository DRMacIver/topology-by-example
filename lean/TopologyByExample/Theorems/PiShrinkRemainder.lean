/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiShrinkRanks
import Mathlib.Topology.ShrinkingLemma
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Shrinking the closed remainder

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.MonotoneCover

universe u

variable {X ι : Type u} [TopologicalSpace X] [MonotonicallyNormalSpace X]
  [LinearOrder ι] [WellFoundedLT ι] [Infinite ι]

/-- The closed part on which all rank cuts are bounded admits a shrinking
if the same holds for closed sets covered by fewer original members. -/
theorem shrink_remainder (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (he : Cardinal.ord #ι = Ordinal.type ((· < ·) : ι → ι → Prop))
    (ih : ∀ J : Set ι, #J < #ι → ∀ C : Set X, IsClosed C →
      (∀ x ∈ C, ∃ j ∈ J, x ∈ U j) → ∃ F : ι → Set X,
        (∀ k, IsClosed (F k) ∧ F k ⊆ U k) ∧ ∀ x ∈ C, ∃ k, x ∈ F k)
    (W : X → ℕ → Set X) (r : X → ι) (ha : ∀ x, Antitone (W x))
    (cross : ∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n)
    (hr : ∀ x y, y ∈ W x 0 → r y ≤ r x)
    (hw : ∀ x n, IsOpen (W x n) ∧ x ∈ W x n) (hm : ∀ x, x ∈ U (r x))
    (R : Set X) (hR : IsClosed R)
    (hb : ∀ j (x : R), BddAbove (D (fun y : R ↦ r y) (fun y n ↦ Subtype.val ⁻¹' W y.val n) j x)) :
    ∃ G : Pieces U, ∀ x ∈ R, ∃ i, x ∈ G.val i := by
  classical
  have : MonotonicallyNormalSpace R := monotoneNormal_of_embedding IsEmbedding.subtypeVal
  have : CollectionwiseNormalSpace R := collectionwise_of_monotoneNormal
  let A (i : ι) := ⋃ j ≤ i, (Subtype.val : R → X) ⁻¹' U j
  have hA : Monotone A := fun _ _ hij ↦ iUnion₂_subset fun j hj ↦
    subset_iUnion₂ (s := fun j (_ : j ≤ _) ↦ (Subtype.val : R → X) ⁻¹' U j) j (hj.trans hij)
  have hAo (i) : IsOpen (A i) := isOpen_iUnion fun j ↦
    isOpen_iUnion fun _ ↦ (ho j).preimage continuous_subtypeVal
  let Y (x : R) (n : ℕ) := (Subtype.val : R → X) ⁻¹' W x.val n
  obtain ⟨V, hv, hvc, hvf, hva⟩ := refine_cuts A hA hAo Y (fun y ↦ r y.val)
    (fun x _ _ h _ h' ↦ ha x h h') (fun _ _ _ _ _ h g ↦ cross _ _ _ _ _ h g)
    (fun x y h ↦ hr x y h) (fun x n ↦ ⟨(hw x n).1.preimage continuous_subtypeVal, (hw x n).2⟩)
    (fun x ↦ mem_iUnion₂.mpr ⟨r x, le_rfl, hm x⟩) hb
  obtain ⟨T, ht, _, htv⟩ := exists_iUnion_eq_closure_subset hv hvf.point_finite
    (iUnion_eq_univ_iff.mpr hvc)
  let C (i : ι) := (Subtype.val : R → X) '' closure (T i)
  have hc (i) : IsClosed (C i) := hR.isClosedEmbedding_subtypeVal.isClosedMap _ isClosed_closure
  have hcU (i) (x) (hx : x ∈ C i) : ∃ j ∈ Iic i, x ∈ U j := by
    obtain ⟨y, hy, rfl⟩ := hx
    obtain ⟨j, hj, hx⟩ := mem_iUnion₂.mp (hva i (htv i hy))
    exact ⟨j, hj, hx⟩
  choose F hf hcov using fun i ↦ ih (Iic i) (mk_Iic_lt i he (aleph0_le_mk ι)) (C i) (hc i) (hcU i)
  let G (k : ι) := ⋃ i, V i ∩ (Subtype.val : R → X) ⁻¹' (C i ∩ F i k)
  have hg (k : ι) : IsClosed (G k) := by
    have heq : G k = ⋃ i, (Subtype.val : R → X) ⁻¹' (C i ∩ F i k) := by
      apply iUnion_congr
      intro i
      apply inter_eq_self_of_subset_right
      rintro y ⟨⟨z, hz, heq⟩, _⟩
      exact (Subtype.ext heq : z = y) ▸ htv i hz
    rw [heq]
    refine (hvf.subset ?_).isClosed_iUnion (fun i ↦ ((hc i).inter (hf i k).1).preimage
      continuous_subtypeVal)
    rintro i y ⟨⟨z, hz, heq⟩, _⟩
    exact (Subtype.ext heq : z = y) ▸ htv i hz
  refine ⟨⟨fun k ↦ Subtype.val '' G k, fun k ↦
    ⟨hR.isClosedEmbedding_subtypeVal.isClosedMap _ (hg k), ?_⟩⟩, ?_⟩
  · rintro x ⟨y, hy, rfl⟩
    obtain ⟨i, _, _, h⟩ := mem_iUnion.mp hy
    exact (hf i k).2 h
  intro x hx
  let y : R := ⟨x, hx⟩
  obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp ht y
  have hy : x ∈ C i := ⟨y, subset_closure hi, rfl⟩
  obtain ⟨k, hk⟩ := hcov i x hy
  exact ⟨k, y, mem_iUnion.mpr ⟨i, htv i (subset_closure hi), hy, hk⟩, rfl⟩

end TopologyByExample.MonotoneCover
