/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableTip
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.DisjointOnCountable

/-!
# Covering dimension after adjoining a point with countable complements

Keep one member of a finite open cover containing the new point. Its
complement in the original space is countable, so disjoint open sets
refining the cover suffice there. Each point then lies in at most two
members of the resulting cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CountableTip

/-- One point whose neighbourhoods have countable complement suffices if the
remaining open subspace is normal. -/
theorem dimension_of_openEmbedding {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [NormalSpace X] {old : X → Y} (emb : Topology.IsOpenEmbedding old) (p₀ : Y)
    (hr : (range old)ᶜ = {p₀}) (small : ∀ U : Set Y, IsOpen U → p₀ ∈ U → (old ⁻¹' U)ᶜ.Countable) :
    DimAtMostOneSpace Y := by
  refine ⟨fun m U ho hc ↦ ?_⟩
  obtain ⟨k, hk⟩ := mem_iUnion.mp (show p₀ ∈ ⋃ i, U i by rw [hc]; trivial)
  let T (i : Fin m) := old ⁻¹' U i
  have hto (i) : IsOpen (T i) := (ho i).preimage emb.continuous
  have htc : (⋃ i, T i) = univ := by
    unfold T
    rw [← preimage_iUnion, hc, preimage_univ]
  have hf : (T k)ᶜ.Countable := small _ (ho k) hk
  obtain ⟨W, hwo, hsub, hwc, hdis⟩ := disjoint_on_countable T hto htc _ hf
  let V (i : Fin m) := if i = k then U i else old '' W i
  have hW (i) : old '' W i ⊆ U i := image_subset_iff.mpr (hsub i)
  refine ⟨V, fun i ↦ ?_, fun i ↦ ?_, eq_univ_of_forall ?_, fun p ↦ ?_⟩
  · unfold V
    split
    · exact ho i
    · exact emb.isOpenMap _ (hwo i)
  · unfold V
    split
    · exact subset_rfl
    · exact hW i
  · intro p
    by_cases hp : p ∈ U k
    · exact mem_iUnion.mpr ⟨k, by simpa only [V, ↓reduceIte] using hp⟩
    obtain ⟨x, rfl⟩ : ∃ x, old x = p := by
      by_contra hn
      have h : p ∈ (range old)ᶜ := hn
      rw [hr, mem_singleton_iff] at h
      exact hp (h.symm ▸ hk)
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hwc (show x ∈ (T k)ᶜ from hp))
    refine mem_iUnion.mpr ⟨i, ?_⟩
    unfold V
    split
    · exact hsub i hi
    · exact mem_image_of_mem _ hi
  let A := {i | p ∈ old '' W i}
  have ha : A.Subsingleton := by
    rintro i ⟨x, hx, rfl⟩ j ⟨y, hy, he⟩
    obtain rfl := emb.injective he
    by_contra hij
    exact disjoint_left.mp (hdis hij) hx hy
  have hle : {i | p ∈ V i} ⊆ insert k A := by
    intro i hi
    by_cases h : i = k
    · exact Or.inl h
    change p ∈ V i at hi
    unfold V at hi
    rw [ite_eq_right h] at hi
    exact Or.inr hi
  exact (ncard_le_ncard hle).trans ((ncard_insert_le k A).trans
    (Nat.add_le_add_right (ncard_le_one_iff_subsingleton.mpr ha) 1))

/-- Adjoining the tip to a normal space gives covering dimension at most one. -/
theorem dimension {X : Type} [TopologicalSpace X] [NormalSpace X] :
    DimAtMostOneSpace (Space X) :=
  dimension_of_openEmbedding old_embedding tip compl_range_old fun _ ho ↦ (isOpen_iff.mp ho).2

end TopologyByExample.CountableTip
