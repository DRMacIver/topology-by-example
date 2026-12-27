/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreFeatures.Rigidity
public import TopologyByExample.Theorems.NetworkExtensions

/-!
# Countable k-networks under finite labels

Each compact set consists, relative to any open neighborhood, of a
compact part over its ground trace and finitely many exceptional tags.
Taking finite additions to the inverse images of network elements is
therefore enough.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreFeatures

namespace Labelled

variable {X : Type*} [TopologicalSpace X] {r : X → ℕ} {K U : Set (Labelled r)}

/-- A compact set consisting of tags is finite. -/
theorem finite_of_tags (hk : IsCompact K) (hs : K ⊆ tags r) : K.Finite := by
  let A (x : X) := {p : Labelled r | 0 < p.level ∧ p.root = x}
  obtain ⟨s, h⟩ := hk.elim_finite_subcover A (open_tags r)
    fun p hp ↦ mem_iUnion.mpr ⟨p.root, hs hp, rfl⟩
  exact (s.finite_toSet.biUnion fun x _ ↦
    (finite_fibre r x).subset (show A x ⊆ _ from fun _ h ↦ h.2)).subset h

/-- Once the inverse image of the ground trace of an open neighborhood
is removed, only finitely many tags are left in the compact set. -/
theorem exceptions (hk : IsCompact K) (hu : IsOpen U) (hs : K ⊆ U) :
    (K \ root ⁻¹' (base r ⁻¹' U)).Finite ∧ K \ root ⁻¹' (base r ⁻¹' U) ⊆ tags r := by
  have h : K \ root ⁻¹' (base r ⁻¹' U) ⊆ tags r := by
    rintro p ⟨hp, hn⟩
    refine Nat.pos_of_ne_zero fun he ↦ hn ?_
    change base r p.root ∈ U
    rw [← show p = base r p.root from Labelled.ext rfl he]
    exact hs hp
  exact ⟨finite_of_tags (hk.diff ((open_iff.mp hu).1.preimage (continuous_root r))) h, h⟩

/-- Those exceptions form a relatively open set of K. The rest is compact,
so a single finite union of network members can be chosen for its projection. -/
theorem compact_part (hk : IsCompact K) (hu : IsOpen U) (hs : K ⊆ U) :
    IsCompact (K ∩ root ⁻¹' (base r ⁻¹' U)) := by
  let D := {p : Labelled r | 0 < p.level ∧ base r p.root ∉ U}
  have hd : IsOpen D := by
    refine open_iff.mpr ⟨by simp [D, base], ?_⟩
    intro p hp q he hl
    exact ⟨lt_of_lt_of_le hp.1 hl, by rw [he]; exact hp.2⟩
  have he : K ∩ root ⁻¹' (base r ⁻¹' U) = K \ D := by
    ext p
    refine ⟨fun h ↦ ⟨h.1, fun hp ↦ hp.2 h.2⟩, fun h ↦ ⟨h.1, ?_⟩⟩
    by_contra hn
    exact h.2 ⟨(exceptions hk hu hs).2 ⟨h.1, hn⟩, hn⟩
  exact he.symm ▸ hk.diff hd

/-- Countable k-networks are preserved by distinct labelling. -/
theorem network (h : Distinct r) [CountableKNetwork X] : CountableKNetwork (Labelled r) := by
  obtain ⟨N, hc, hn⟩ := CountableKNetwork.pseudobase (X := X)
  let f (W : Set X) (E : Set (Labelled r)) := root ⁻¹' W ∪ E
  apply CountableKNetwork.of_pseudobase
    (hc.image2 (countable_ofPred_finite_subset (countable_tags h)) f)
  intro K hk U hu hs
  let P := K ∩ root ⁻¹' (base r ⁻¹' U)
  let E := K \ root ⁻¹' (base r ⁻¹' U)
  obtain ⟨W, hw, hp, hw'⟩ := hn (root '' P) ((compact_part hk hu hs).image (continuous_root r))
    _ (open_iff.mp hu).1 (image_subset_iff.mpr inter_subset_right)
  refine ⟨f W E, ⟨W, hw, E, exceptions hk hu hs, rfl⟩, ?_, union_subset ?_
    (sdiff_subset.trans hs)⟩
  · intro p hpk
    by_cases h : base r p.root ∈ U
    · exact .inl (hp (mem_image_of_mem root (show p ∈ P from ⟨hpk, h⟩)))
    · exact .inr ⟨hpk, h⟩
  · intro p h
    exact (open_iff.mp hu).2 _ (hw' h) p rfl (Nat.zero_le _)

end Labelled

end TopologyByExample.CoreFeatures
