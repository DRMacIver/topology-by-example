/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StationContacts.Width
import Mathlib.Topology.MetricSpace.Thickening
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Keeping nearby contacts in chosen patches

Control new coincidences by separating compact sets from closed sets.
The estimates allow both sides of a contact to move.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.StationContacts

variable {X : Type*} [TopologicalSpace X] [T2Space X]
  {F G : V → X} {D U : Set V} {R : Set (V × V)}

/-- The set of pairs in a relation, cut down to the given compact panel. -/
def pairs (D : Set V) (F G : V → X) : Set (V × V) :=
  (D ×ˢ D) ∩ {p | F p.1 = G p.2}

theorem compact_pairs (hd : IsCompact D) (hf : Continuous F) (hg : Continuous G) :
    IsCompact (pairs D F G) := by
  exact (hd.prod hd).inter_right (isClosed_eq (hf.comp continuous_fst) (hg.comp continuous_snd))

/-- Put a compact neighbourhood inside the permitted patch, using the
same set for both coordinates of the relation. -/
theorem buffer (hr : IsCompact R) (hu : IsOpen U) (hs : R ⊆ U ×ˢ U) :
    ∃ K, IsCompact K ∧ K ⊆ U ∧ R ⊆ interior K ×ˢ interior K := by
  let T := Prod.fst '' R ∪ Prod.snd '' R
  have ht := (hr.image continuous_fst).union (hr.image continuous_snd)
  have ht' : T ⊆ U := union_subset (image_subset_iff.mpr fun _ h ↦ (hs h).1)
    (image_subset_iff.mpr fun _ h ↦ (hs h).2)
  obtain ⟨δ, hd, hu'⟩ := ht.exists_cthickening_subset_open hu ht'
  have hi := interior_maximal (thickening_subset_cthickening δ T) isOpen_thickening
  have ht₁ := (self_subset_thickening hd T).trans hi
  exact ⟨_, ht.cthickening, hu', fun _ h ↦
    ⟨ht₁ (Or.inl (mem_image_of_mem _ h)), ht₁ (Or.inr (mem_image_of_mem _ h))⟩⟩
/-- Small changes to both inputs cannot produce a new contact outside
an open neighbourhood of all the old ones. -/
theorem control (hr : IsCompact R) (hf : Continuous F) (hg : Continuous G)
    {W : Set (V × V)} (hw : IsOpen W) (hs : ∀ p ∈ R, F p.1 = G p.2 → p ∈ W) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ p ∈ R, ∀ x y, dist x p.1 < ε → dist y p.2 < ε →
      F x = G y → p ∈ W := by
  have hc : IsCompact (R \ W) := hr.inter_right hw.isClosed_compl
  have ho : IsOpen {q : V × V | F q.1 ≠ G q.2} :=
    isOpen_ne_fun (hf.comp continuous_fst) (hg.comp continuous_snd)
  obtain ⟨d, hd, ht⟩ := hc.exists_cthickening_subset_open ho
    (fun p hp h ↦ hp.2 (hs p hp.1 h))
  refine ⟨d, hd, fun p hp x y hx hy he ↦ by_contra fun hn ↦ ?_⟩
  have hh : dist (x, y) p < d := by rw [Prod.dist_eq]; exact max_lt hx hy
  exact ht (mem_cthickening_of_dist_le _ p _ _ ⟨hp, hn⟩ hh.le) he

/-- A condition open on the source and satisfied at contacts over a
finite set of source or target levels holds near all these levels. -/
theorem line_control (hr : IsCompact R) (hu : IsOpen U) {A : Set ℝ}
    (ha : A.Finite) (hs : ∀ p ∈ R, p.1.1 ∈ A ∨ p.2.1 ∈ A → p.1 ∈ U) :
    ∃ d : ℝ, 0 < d ∧ ∀ p ∈ R, ∀ a ∈ A,
      dist p.1.1 a < d ∨ dist p.2.1 a < d → p.1 ∈ U := by
  let T := R ∩ Prod.fst ⁻¹' Uᶜ
  have ht : IsCompact T := hr.inter_right (hu.isClosed_compl.preimage continuous_fst)
  have hk := (ht.image continuous_fst.fst).union (ht.image continuous_snd.fst)
  obtain ⟨d, hd, hb⟩ := hk.exists_cthickening_subset_open ha.isClosed.isOpen_compl
    (by
      rintro _ (⟨p, hp, rfl⟩ | ⟨p, hp, rfl⟩) h
      · exact hp.2 (hs p hp.1 (Or.inl h))
      · exact hp.2 (hs p hp.1 (Or.inr h)))
  refine ⟨d, hd, fun p hp a ha h ↦ by_contra fun hn ↦ ?_⟩
  have hpt : p ∈ T := ⟨hp, hn⟩
  rcases h with h | h
  · exact hb (mem_cthickening_of_dist_le a p.1.1 _ _
      (Or.inl (mem_image_of_mem _ hpt)) (by rw [dist_comm]; exact h.le)) ha
  exact hb (mem_cthickening_of_dist_le a p.2.1 _ _
    (Or.inr (mem_image_of_mem _ hpt)) (by rw [dist_comm]; exact h.le)) ha

assert_standard_axioms line_control

end TopologyByExample.FixedPointIndex.StationContacts
