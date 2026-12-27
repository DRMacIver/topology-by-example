/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinRepresentatives
public import TopologyByExample.Cardinals.Basic

/-!
# Exact tightness for every countable power

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open RankedP Cardinals

variable {I J : Type} [Countable J]

/-- Columns that occur somewhere in the array. -/
def used (x : Power I J) : Set I := ⋃ j, (x j).val

theorem used_countable (x : Power I J) : (used x).Countable :=
  countable_iUnion fun j ↦ (finite (x j)).countable

theorem tightness_upper : tightness (Power I J) ≤ ℵ₁ := by
  apply (tightness_le_iff aleph0_lt_aleph_one.le).mpr
  intro D x hx
  obtain ⟨M, E, he, hs, hr⟩ := representatives (Subtype.val : D → Power I J)
    (fun d ↦ used d.val ∪ used x) (fun d ↦ (used_countable _).union (used_countable _))
  refine ⟨Subtype.val '' E, fun _ ⟨d, _, h⟩ ↦ h ▸ d.property, mk_image_le.trans he,
    mem_closure_iff.mpr fun U ho hu ↦ ?_⟩
  obtain ⟨R, A, ha, h⟩ := small (ho.mem_nhds hu)
  obtain ⟨y, hy, hd⟩ := mem_closure_iff.mp hx _ (window_open x R ha) mem_window
  obtain ⟨e, he', hv⟩ := hr (A ∩ M) inter_subset_right (ha.mono inter_subset_left) ⟨y, hd⟩ R
  refine ⟨e.val, h (fun j hj i hi ↦ ?_), mem_image_of_mem _ he'⟩
  exact ⟨fun hi' ↦ (hy j hj i hi).mp ((hv j hj i
      ⟨hi, hs _ he' (Or.inl (mem_iUnion.mpr ⟨j, hi'⟩))⟩).mp hi'),
    fun hi' ↦ (hv j hj i ⟨hi, hs _ he' (Or.inr (mem_iUnion.mpr ⟨j, hi'⟩))⟩).mpr
      ((hy j hj i hi).mpr hi')⟩

/-- The array having the same singleton in every row. -/
def singletonRows (J : Type) (i : I) : Power I J := fun _ ↦ ⟨{i}, finite_singleton i⟩

variable [Nonempty J] [Uncountable I]

omit [Countable J] in
theorem non_tight : ¬CountablyTightSpace (Power I J) := by
  intro h
  let z : Power I J := fun _ ↦ ⟨∅, finite_empty⟩
  let D : Set (Power I J) := range (singletonRows J)
  have hz : z ∈ closure D := by
    refine mem_closure_iff.mpr fun U ho hu ↦ ?_
    obtain ⟨R, A, ha, hs⟩ := small (ho.mem_nhds hu)
    obtain ⟨i, hi⟩ : ∃ i, i ∉ A := by
      by_contra! hm
      have h' := ha.le_aleph0
      rw [eq_univ_of_forall hm, mk_univ] at h'
      exact aleph0_lt_mk.not_ge h'
    refine ⟨singletonRows J i, hs ?_, mem_range_self i⟩
    intro j _ a ha'
    exact ⟨fun he ↦ (hi ((show a = i from he) ▸ ha')).elim, fun he ↦ he.elim⟩
  have ht := (tightness_eq_aleph0_iff.mpr h).le
  obtain ⟨B, hb, hc, hm⟩ := (tightness_le_iff le_rfl).mp ht D z hz
  let j := Classical.arbitrary J
  let A := ⋃ x ∈ B, (x j).val
  have ha : A.Countable :=
    (le_aleph0_iff_set_countable.mp hc).biUnion fun x _ ↦ (finite (x j)).countable
  obtain ⟨x, hx, hB⟩ := mem_closure_iff.mp hm _ (window_open z {j} ha) mem_window
  obtain ⟨i, rfl⟩ := hb hB
  exact (hx j (Finset.mem_singleton_self _) i (mem_biUnion hB rfl)).mp rfl

theorem tightness_value : tightness (Power I J) = ℵ₁ := by
  refine le_antisymm tightness_upper (aleph_one_le_iff.mpr ?_)
  exact (aleph0_le_tightness _).lt_of_ne fun he ↦ non_tight (tightness_eq_aleph0_iff.mp he.symm)

end TopologyByExample.Leptin
