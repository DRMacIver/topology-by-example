/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SequenceApex.Wings
import TopologyByExample.Theorems.SparseTwin022

/-!
# Continuum many nonconstant partial collapses

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SequenceApex

open Cardinal hiding univ
open Space

/-- Keep the first wing in every retraction, making even the retraction
indexed by the empty set nonconstant. -/
def retain (S : Set ℕ) := insert 0 (Nat.succ '' S)

/-- The family of partial collapses for these unions of wings. -/
def proj (S : Set ℕ) := collapse apex (part (retain S))

theorem proj_continuous (S) : Continuous (proj S) := (part_sector _).continuous

theorem proj_nonconstant (S) : ∃ x y, proj S x ≠ proj S y := by
  obtain ⟨x, hx, hm⟩ := part_detect 0
  have hy := (hm (retain S)).mpr (Or.inl rfl)
  exact ⟨x, apex, by simpa [proj, collapse, hy] using hx⟩

theorem proj_injective : Injective proj := by
  intro S T he
  ext n
  obtain ⟨x, hx, hm⟩ := part_detect (n + 1)
  have test (U) : proj U x = x ↔ n ∈ U := by
    by_cases hu : n ∈ U <;> simp [proj, collapse, hm, retain, hu, Ne.symm hx]
  rw [← test S, ← test T, he]

theorem proj_comp (S T : Set ℕ) : proj S ∘ proj T = proj (S ∩ T) := by
  classical
  funext x
  cases x with
  | apex => simp [proj, collapse, apex_not]
  | node i =>
    obtain ⟨n, hn⟩ := wing_covers i
    have test (U) : node i ∈ part (retain U) ↔ n ∈ retain U := by
      rw [node_mem]
      exact ⟨fun ⟨m, hm, hm'⟩ ↦ wing_unique hm' hn ▸ hm, fun h ↦ ⟨_, h, hn⟩⟩
    have he : n ∈ retain (S ∩ T) ↔ n ∈ retain S ∧ n ∈ retain T := by
      cases n <;> simp [retain]
    have keep (U) : proj U (node i) = if n ∈ retain U then node i else apex := by
      simp [proj, collapse, test]
    rw [Function.comp_apply, keep, keep]
    by_cases ht : n ∈ retain T
    · rw [ite_eq_left ht, keep]
      simp [he, ht]
    rw [ite_eq_right ht]
    simp [proj, collapse, he, ht]

/-- The exact size of the nonconstant part of the continuous self-map monoid. -/
theorem endomorphisms :
    #{f : Space → Space // Continuous f ∧ ∃ x y, f x ≠ f y} = 𝔠 := by
  let D := {f : Space → Space // Continuous f ∧ ∃ x y, f x ≠ f y}
  have := separable
  have := second_countable
  apply le_antisymm
  · let eval (f : D) (n : ℕ) := f.val (denseSeq Space n)
    have hi : Injective eval := by
      intro f g he
      exact Subtype.ext (Continuous.ext_on (denseRange_denseSeq Space) f.property.1 g.property.1
        (by rintro _ ⟨n, rfl⟩; exact congrFun he n))
    have hS := (mk_le_of_injective j_injective).trans
      cardinal_mk_le_continuum_of_secondCountable_t0
    refine (mk_le_of_injective hi).trans ?_
    rw [mk_arrow, lift_uzero, lift_uzero, mk_nat]
    exact (power_le_power_right hS).trans_eq continuum_power_aleph0
  let f (S : Set ℕ) : D := ⟨proj S, proj_continuous S, proj_nonconstant S⟩
  have hi : Injective f := fun _ _ he ↦ proj_injective (congrArg Subtype.val he)
  simpa only [mk_set, mk_nat, two_power_aleph0] using mk_le_of_injective hi

end TopologyByExample.SequenceApex
