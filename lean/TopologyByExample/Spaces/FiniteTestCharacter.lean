/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestInvariants

/-!
# Local size of a finite test space

Finitely many tests and a height bound suffice at a tip. Conversely,
every set of rows accumulating there must use all the tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Cardinal Cardinals

variable (D : Data)

open Space

/-- The number of tests rounded up to infinity. -/
def length := max ℵ₀ #D.I

theorem character_upper : character D.Space ≤ D.length := by
  have ha : ℵ₀ ≤ D.length := le_max_left _ _
  refine (character_le_iff ha).mpr ?_
  rintro (y | r)
  · let f (p : Finset D.I × ℕ) := D.patch y p.1 p.2
    refine ⟨range f, forall_mem_range.mpr (fun _ ↦ ⟨D.patch_open _ _ _, D.mem_patch _ _ _⟩),
      fun U ho hy ↦ ?_, mk_range_le.trans ?_⟩
    · obtain ⟨J, n, hj⟩ := D.open_iff.mp ho y hy
      exact ⟨_, mem_range_self (J, n), hj⟩
    have hf : #(Finset D.I) ≤ D.length := by
      rcases finite_or_infinite D.I with h | h
      · exact mk_lt_aleph0.le.trans ha
      rw [mk_finset_of_infinite]
      exact le_max_right _ _
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact (mul_le_mul' hf ha).trans_eq (mul_eq_self ha)
  refine ⟨{{row r}}, ?_, fun _ _ hu ↦ ⟨_, rfl, singleton_subset_iff.mpr hu⟩, ?_⟩
  · rintro _ rfl
    exact ⟨D.row_open r, rfl⟩
  exact (finite_singleton _).lt_aleph0.le.trans ha

/-- The domain of a row, extended to the empty set on the tips. -/
def domain : D.Space → Set D.I
  | tip _ => ∅
  | row r => Prod.fst '' (r.graph : Set (D.I × D.K))

theorem finite_domain (x : D.Space) : (D.domain x).Finite := by
  cases x with
  | tip _ => exact finite_empty
  | row r => exact r.graph.finite_toSet.image _

theorem tightness_lower [Nonempty D.Y] : D.length ≤ tightness D.Space := by
  have ha := aleph0_le_tightness D.Space
  obtain ⟨y⟩ := ‹Nonempty D.Y›
  obtain ⟨B, hb, hc, he⟩ := (tightness_le_iff ha).mp le_rfl _ _ (D.dense (tip y))
  have hs : Set.univ ⊆ ⋃ x ∈ B, D.domain x := by
    intro i _
    obtain ⟨x, hx, hx'⟩ := mem_closure_iff.mp he _ (D.patch_open y {i} 0) (D.mem_patch _ _ _)
    obtain ⟨r, rfl⟩ := hb hx'
    exact mem_iUnion₂.mpr ⟨_, hx', _, hx.2 i (Finset.mem_singleton_self _), rfl⟩
  refine max_le ha ?_
  rw [← mk_univ]
  refine (mk_le_mk_of_subset hs).trans ((mk_biUnion_le _ _).trans ?_)
  exact mul_le_of_le ha hc (ciSup_le' fun x : B ↦
    (D.finite_domain x.val).lt_aleph0.le.trans ha)

end TopologyByExample.FiniteTests.Data
