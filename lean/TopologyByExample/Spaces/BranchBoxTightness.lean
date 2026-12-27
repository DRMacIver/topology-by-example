/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchBoxOmitted
public import TopologyByExample.Cardinals.Inequalities

/-!
# Tightness and character of the uniform powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.BranchBox

open Cardinal TopologyByExample.Cardinals

variable {A : Set Branch}

/-- Approaching a blank sequence requires a family whose finite lists
of omissions cover all tests. -/
theorem lower (A : Set Branch) : #A ≤ tightness (Space A) := by
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ × Word)
  have hk := aleph0_le_tightness (Space A)
  obtain ⟨B, hb, hc, hx⟩ := (tightness_le_iff hk).mp le_rfl _ _ (vacant_closure he A)
  have hu : Set.univ ⊆ ⋃ y : B, omitted y.val := by
    intro a _
    have ho := (Space.clopen (vacant A e) 0 (finite_singleton a)).isOpen
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hx _ ho (Space.agree.refl _ _ _)
    refine mem_iUnion.mpr ⟨⟨y, hy'⟩, fun n h ↦ ?_⟩
    exact never _ _ (((hy n).2.2 a (mem_singleton a)).mpr h)
  have hfin (y : B) : #(omitted y.val) ≤ tightness (Space A) :=
    (le_aleph0_iff_set_countable.mpr (show (omitted y.val).Finite from
      hb y.property).countable).trans hk
  rw [← mk_univ]
  exact (mk_le_mk_of_subset hu).trans ((mk_iUnion_le _).trans
    ((mul_le_mul' hc (ciSup_le' hfin)).trans_eq (mul_eq_self hk)))

/-- A bound and a finite list of tests already index a local base. -/
theorem upper (A : Set Branch) : character (Space A) ≤ max ℵ₀ #A := by
  have hκ : ℵ₀ ≤ max ℵ₀ #A := le_max_left _ _
  rw [character_le_iff hκ]
  intro x
  let B (p : ℕ × Finset A) := {y | Space.agree p.1 p.2 x y}
  refine ⟨range B, ?_, ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact ⟨(Space.clopen x p.1 p.2.finite_toSet).isOpen, Space.agree.refl _ _ _⟩
  · intro U ho hx
    obtain ⟨N, F, hf, he⟩ := Space.basis.mp (ho.mem_nhds hx)
    refine ⟨_, mem_range_self (f := B) (N, hf.toFinset), ?_⟩
    intro y hy
    exact he y (by simpa [B] using hy)
  have hf : #(Finset A) ≤ max ℵ₀ #A := by
    rcases finite_or_infinite A with h | h
    · exact mk_le_aleph0.trans hκ
    rw [mk_finset_of_infinite]
    exact le_max_right _ _
  rw [mk_prod, mk_nat, lift_id, lift_id]
  exact (mul_le_mul' hκ hf).trans_eq (mul_eq_self hκ)

/-- With the convention that cardinal functions are infinite, both
invariants are exactly the number of tests rounded up to ℵ₀. -/
theorem invariants (A : Set Branch) : tightness (Space A) = max ℵ₀ #A ∧
    character (Space A) = max ℵ₀ #A := by
  have hl := max_le (aleph0_le_tightness _) (lower A)
  have h := tightness_le_character (Space A)
  exact ⟨le_antisymm (h.trans (upper A)) hl, le_antisymm (upper A) (hl.trans h)⟩

theorem not_countably_tight (h : ¬A.Countable) : ¬CountablyTightSpace (Space A) :=
  fun ht ↦ h <| le_aleph0_iff_set_countable.mp
    ((lower A).trans_eq (tightness_eq_aleph0_iff.mpr ht))

end TopologyByExample.BranchBox
