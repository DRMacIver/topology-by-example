/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniformConeHeights
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Tactic.TypeStar

/-!
# Homeomorphism groups of uniform cones

Moving heights below a threshold gives many noncommuting homeomorphisms
of infinite order. Every point is fixed by one of them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Cardinal

namespace TopologyByExample.UniformCone

variable {X : Type*} [TopologicalSpace X] [Nonempty X]

private def full : ConeHeight := ⟨1, zero_lt_one, le_rfl⟩

private def half (r : ConeHeight) : ConeHeight :=
  ⟨r.val / 2, half_pos r.property.1, (half_lt_self r.property.1).le.trans r.property.2⟩

private theorem half_lt (r : ConeHeight) : half r < r := half_lt_self r.property.1

private theorem change_ne (r : ConeHeight) :
    changeHeight (X := X) (lowering r) ≠ Homeomorph.refl _ := by
  intro h
  let x := Classical.arbitrary X
  have he := DFunLike.congr_fun h (of (x, half r))
  rw [changeHeight_of] at he
  exact (lowering_lt (half_lt r)).ne (Prod.mk.inj (of_injective he)).2

/-- Every point is fixed by some nonidentity height change. -/
theorem nontrivial_stabilizers (p : UniformCone X) :
    ∃ e : UniformCone X ≃ₜ UniformCone X, e p = p ∧ e ≠ Homeomorph.refl _ := by
  cases p with
  | none => exact ⟨_, changeHeight_apex _, change_ne full⟩
  | some p =>
    refine ⟨_, ?_, change_ne p.2⟩
    change changeHeight _ (of (p.1, p.2)) = of (p.1, p.2)
    rw [changeHeight_of, lowering_eq le_rfl]

private theorem distinguish {r s : ConeHeight} (h : r < s) :
    changeHeight (X := X) (lowering r) ≠ changeHeight (lowering s) := by
  intro he
  have ha := DFunLike.congr_fun he (of (Classical.arbitrary X, r))
  rw [changeHeight_of, changeHeight_of, lowering_eq le_rfl] at ha
  exact (lowering_lt h).ne (Prod.mk.inj (of_injective ha)).2.symm

/-- The continuum of thresholds gives an uncountable group. -/
theorem uncountable_group : ¬CountableHomeomorphismGroup (UniformCone X) := by
  intro h
  have : Countable (UniformCone X ≃ₜ UniformCone X) := h.out
  have hi : Function.Injective (fun r ↦ changeHeight (X := X) (lowering r)) := by
    intro r s he
    exact le_antisymm (not_lt.mp fun hr ↦ distinguish hr he.symm)
      (not_lt.mp fun hs ↦ distinguish hs he)
  have hc : Countable ConeHeight := hi.countable
  exact aleph0_lt_continuum.not_ge ((mk_Ioc_real zero_lt_one).symm.trans_le mk_le_aleph0)

/-- Two different thresholds give noncommuting homeomorphisms. -/
theorem not_abelian : ¬AbelianHomeomorphismGroup (UniformCone X) := by
  intro h
  let r := half full
  have he := DFunLike.congr_fun
    (h.out (changeHeight (lowering r)) (changeHeight (lowering full)))
    (of (Classical.arbitrary X, r))
  simp only [Homeomorph.trans_apply, changeHeight_of, lowering_eq (le_refl r)] at he
  exact (lowering_lt (lowering_lt (half_lt full))).ne (Prod.mk.inj (of_injective he)).2.symm

omit [Nonempty X] in
private theorem iterates (x : X) (r : ConeHeight) (n : ℕ) :
    (changeHeight (lowering full) : UniformCone X → UniformCone X)^[n] (of (x, r)) =
      of (x, (lowering full : ConeHeight → ConeHeight)^[n] r) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply', ih, changeHeight_of,
      Function.iterate_succ_apply']

/-- Any ray witnesses the infinite order of a simultaneous lowering. -/
theorem not_torsion : ¬TorsionHomeomorphismGroup (UniformCone X) := by
  intro h
  obtain ⟨n, hn, he⟩ := h.out (changeHeight (lowering full))
  let f : ConeHeight → ConeHeight := lowering full
  let r := half full
  have hle (k : ℕ) : f^[k] r ≤ r := by
    induction k with
    | zero => exact le_rfl
    | succ k ih =>
      rw [Function.iterate_succ_apply']
      exact (lowering_lt (ih.trans_lt (half_lt full))).le.trans ih
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
  have hp := iterates (Classical.arbitrary X) r (k + 1)
  rw [he, id, Function.iterate_succ_apply'] at hp
  exact ((lowering_lt ((hle k).trans_lt (half_lt full))).trans_le (hle k)).ne
    (Prod.mk.inj (of_injective hp)).2.symm

end TopologyByExample.UniformCone
