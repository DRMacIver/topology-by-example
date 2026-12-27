/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InitialRowsExtremes
public import TopologyByExample.Theorems.ArcConnectedness
import Mathlib.Analysis.Real.Cardinality

/-!
# Continuous images with countably many lengths

Assign a different basic open set of the source to each attained
length having an attained successor. This bounds the cardinality of
images when the space of full rows is countable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.InitialRows

variable {L : Type} [LinearOrder L] [WellFoundedLT L] {D : Set (L → Bool)}
  {Y : Type} [TopologicalSpace Y] [SecondCountableTopology Y]

/-- Only countably many heights occur on a second countable source. -/
theorem lengths_countable {f : Y → Point D} (hf : Continuous f) :
    (range (Point.ht ∘ f)).Countable := by
  let H := range (Point.ht ∘ f)
  let T (i : L) := {j ∈ H | i < j}
  let S := {i ∈ H | (T i).Nonempty}
  let b (i : S) := wellFounded_lt.min (T i.val) i.property.2
  have hb (i : S) : b i ∈ T i.val := wellFounded_lt.min_mem _ _
  choose y hy using fun i : S ↦ (hb i).1
  obtain ⟨B, hc, _, hB⟩ := TopologicalSpace.exists_countable_basis Y
  have choose_basic (i : S) : ∃ V ∈ B, y i ∈ V ∧ ∀ z ∈ V, i.val < (f z).ht := by
    have hl : i.val < (f (y i)).ht := (hb i).2.trans_eq (hy i).symm
    let U := window D {i.val} (f (y i)).bit
    have hu : IsOpen (f ⁻¹' U) := (window_open _ _).preimage hf
    have hm : y i ∈ f ⁻¹' U := self_mem (by simpa [Below])
    obtain ⟨V, hv, hp, hs⟩ := hB.exists_subset_of_mem_open hm hu
    exact ⟨V, hv, hp, fun z hz ↦ (hs hz _ (Finset.mem_singleton_self _)).1⟩
  choose V hv hp hs using choose_basic
  have hm (i j : S) (hlt : i.val < j.val) : V i ≠ V j := by
    intro he
    have hn := hs j (y i) (he ▸ hp i)
    exact wellFounded_lt.not_lt_min (T i.val) (show j.val ∈ T i.val from
      ⟨j.property.1, hlt⟩) (hn.trans_eq (hy i))
  have hi : Injective V := by
    intro i j he
    exact Subtype.ext (le_antisymm (le_of_not_gt fun h ↦ hm _ _ h he.symm)
      (le_of_not_gt fun h ↦ hm _ _ h he))
  have hS : S.Countable := countable_coe_iff.mp
    (Set.countable_univ_iff.mp ((hc.preimage hi).mono fun i _ ↦ hv i))
  have ht : (H \ S).Subsingleton := by
    intro i h j k
    exact le_antisymm (le_of_not_gt fun he ↦ k.2 ⟨k.1, i, h.1, he⟩)
      (le_of_not_gt fun he ↦ h.2 ⟨h.1, j, k.1, he⟩)
  exact (hS.union ht.countable).mono fun i hi ↦ or_iff_not_imp_left.mpr fun h ↦ ⟨hi, h⟩

/-- Countably many full rows ensure all second countable images are countable. -/
theorem image_countable (hc : D.Countable) {f : Y → Point D} (hf : Continuous f) :
    (range f).Countable := by
  have := hc.to_subtype
  refine ((lengths_countable hf).biUnion fun i _ ↦
    countable_range (truncate (D := D) i)).mono ?_
  rintro _ ⟨y, rfl⟩
  let p := f y
  refine mem_iUnion₂.mpr ⟨p.ht, mem_range_self y, full p, Point.ext rfl (funext fun i ↦ ?_)⟩
  rcases lt_or_ge i p.ht with hi | hi
  · exact (ite_eq_left hi).trans (full_bit p hi).symm
  exact (ite_eq_right (not_lt.mpr hi)).trans (p.pad i hi).symm

theorem no_injective_paths [Nonempty L] [NoMaxOrder L] (hd : Dense D) (hc : D.Countable) :
    ¬ InjectivelyPathConnectedSpace (Point D) := by
  intro h
  obtain ⟨p, q, hpq⟩ := (nontrivial hd).exists_pair_ne
  obtain ⟨f, hf⟩ := h.exists_injective_path p q hpq
  have ht := (image_countable hc f.continuous).to_subtype
  have hu : Uncountable unitInterval := Cardinal.aleph0_lt_mk_iff.mp
    (Cardinal.aleph0_lt_continuum.trans_eq Cardinal.mk_unitInterval.symm)
  exact not_countable (α := unitInterval) (Equiv.ofInjective f hf).injective.countable

end TopologyByExample.InitialRows
