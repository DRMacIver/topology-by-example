/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallPartition
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.DisjointOnCountable

/-!
# Covering dimension of the small envelope

Keep a member of the cover containing the tip. Cover the remaining
original points by pairwise disjoint open sets. A second family of
pairwise disjoint open sets covers the ultrafilters containing a fixed
small set. The resulting shrinking has multiplicity at most three.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.SmallEnvelope

variable {X : Type} [TopologicalSpace X] [T4Space X]

private theorem old_shrinking {m : ℕ} {U : Fin m → Set (SmallEnvelope X)}
    (ho : ∀ i, IsOpen (U i)) (hc : (⋃ i, U i) = univ) {F : Set X} (hf : F.Countable) :
    ∃ V : Fin m → Set (SmallEnvelope X), (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧
      (old '' F ⊆ ⋃ i, V i) ∧ Pairwise (Disjoint on V) := by
  let T (i : Fin m) := old ⁻¹' U i
  have hto (i) : IsOpen (T i) := (ho i).preimage old_embedding.continuous
  have htc : (⋃ i, T i) = univ := by
    unfold T
    rw [← preimage_iUnion, hc, preimage_univ]
  obtain ⟨W, hwo, hsub, hwc, hdis⟩ := CountableTip.disjoint_on_countable T hto htc F hf
  refine ⟨fun i ↦ old '' W i, fun i ↦ old_embedding.isOpenMap _ (hwo i),
    fun i ↦ image_subset_iff.mpr (hsub i), ?_, ?_⟩
  · simpa only [image_iUnion] using image_mono (f := old) hwc
  · intro i j hij
    refine disjoint_left.mpr ?_
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    obtain rfl := old_embedding.injective he
    exact disjoint_left.mp (hdis hij) hx hy

private theorem multiplicity {Y : Type} {m : ℕ} (k : Fin m) (U : Fin m → Set Y)
    {V W : Fin m → Set Y} (hv : Pairwise (Disjoint on V)) (hw : Pairwise (Disjoint on W))
    (p : Y) : {i | p ∈ (if i = k then U i else V i ∪ W i)}.ncard ≤ 2 + 1 := by
  let A := {i | p ∈ V i}
  let B := {i | p ∈ W i}
  have ha : A.Subsingleton :=
    fun _ hi _ hj ↦ by_contra fun h ↦ disjoint_left.mp (hv h) hi hj
  have hb : B.Subsingleton :=
    fun _ hi _ hj ↦ by_contra fun h ↦ disjoint_left.mp (hw h) hi hj
  have hs : {i | p ∈ (if i = k then U i else V i ∪ W i)} ⊆ insert k (A ∪ B) := by
    intro i hi
    by_cases h : i = k
    · exact Or.inl h
    · change p ∈ (if i = k then U i else V i ∪ W i) at hi
      rw [ite_eq_right h] at hi
      exact Or.inr hi
  exact (ncard_le_ncard hs).trans ((ncard_insert_le k _).trans
    (Nat.add_le_add_right ((ncard_union_le A B).trans (Nat.add_le_add
      (ncard_le_one_iff_subsingleton.mpr ha) (ncard_le_one_iff_subsingleton.mpr hb))) 1))

/-- The cover member at the tip and two refinements give covering dimension at most two. -/
theorem dim_two : CoveringDimLe (SmallEnvelope X) 2 := by
  intro m U ho hc
  have cover (x) : ∃ i, x ∈ U i := mem_iUnion.mp (by rw [hc]; trivial)
  obtain ⟨k, hk⟩ := cover tip
  obtain ⟨D, hd, hf, hr⟩ := tip_bounds (ho k) hk
  obtain ⟨V, hvo, hvu, hvc, hvd⟩ := old_shrinking ho hc hf
  obtain ⟨W, hwo, hwu, hwc, hwd⟩ := hat_shrinking ho cover hd
  let R (i : Fin m) := if i = k then U i else V i ∪ W i
  have hsub (i) : V i ∪ W i ⊆ U i := union_subset (hvu i) (hwu i)
  refine ⟨R, fun i ↦ ?_, fun i ↦ ?_, eq_univ_of_forall ?_, multiplicity k U hvd hwd⟩
  · unfold R
    split
    · exact ho i
    · exact (hvo i).union (hwo i)
  · unfold R
    split
    · exact subset_rfl
    · exact hsub i
  intro p
  by_cases hp : p ∈ U k
  · exact mem_iUnion.mpr ⟨k, by simpa only [R, ↓reduceIte] using hp⟩
  obtain ⟨i, hi⟩ : ∃ i, p ∈ V i ∪ W i := by
    by_cases hs : p ∈ range old
    · obtain ⟨x, rfl⟩ := hs
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hvc ⟨x, hp, rfl⟩)
      exact ⟨i, Or.inl hi⟩
    · obtain ⟨i, hi⟩ := hwc p ((hr hs).resolve_left hp)
      exact ⟨i, Or.inr hi⟩
  refine mem_iUnion.mpr ⟨i, ?_⟩
  unfold R
  split
  · exact hsub i hi
  · exact hi

/-- The small envelope of a normal Hausdorff space has finite covering dimension. -/
theorem dimension : FiniteDimensionalSpace (SmallEnvelope X) := ⟨2, dim_two⟩

end TopologyByExample.SmallEnvelope
