/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MixedGroups.Orders
public import Mathlib.Topology.Instances.AddCircle.Real
import TopologyByExample.Spaces.SparseTwin014
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Int.Interval

/-!
# Approximating characters along regular sequences

Combining a fixed finite tuple with each term of a regular sequence gives
a uniform bound on the relations that have to be checked for simultaneous
approximation. A coefficient on the moving term either kills both it and
the target or makes the relation fail eventually.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.FinalRows

open Wallace

variable {G : Type} [AddCommGroup G] {m k : ℕ} {s : ℕ → G}

private theorem kill_multiple {x : G} (hx : m • x = 0) {q : ℤ} (hq : (m : ℤ) ∣ q) :
    q • x = 0 := by
  obtain ⟨a, rfl⟩ := hq
  rw [mul_comm, mul_smul, natCast_zsmul, hx, smul_zero]

private theorem eventually_relation (hs : MixedGroups.Regular m s) {t : UnitAddCircle}
    (ht : m • t = 0) (χ : G →+ UnitAddCircle) (b : Fin k → G) (a : Fin (k + 1) → ℤ) :
    ∀ᶠ n in atTop, relationMap (Fin.cons (s n) b) a = 0 →
      torusRelationMap (Fin.cons t (χ ∘ b)) a = 0 := by
  change ∀ᶠ n in atTop, (∑ i, a i • (Fin.cons (s n) b : Fin (k + 1) → G) i) = 0 →
    (∑ i, a i • (Fin.cons t (χ ∘ b) : Fin (k + 1) → UnitAddCircle) i) = 0
  simp only [Fin.sum_univ_succ, Fin.cons_zero, Fin.cons_succ, comp_apply]
  by_cases hq : (m : ℤ) ∣ a 0
  · filter_upwards with n h
    rw [kill_multiple (hs.kill n) hq, zero_add] at h
    rw [kill_multiple ht hq, zero_add]
    simpa only [map_sum, map_zsmul, map_zero] using congrArg χ h
  · have hf := hs.finite (a 0) hq (-(∑ i : Fin k, a i.succ • b i))
    filter_upwards [Nat.cofinite_eq_atTop ▸ hf.compl_mem_cofinite] with n hn h
    exact (hn (eq_neg_of_add_eq_zero_left h)).elim

private theorem finite_coefficients (k q : ℕ) :
    {a : Fin k → ℤ | intVectorHeight a ≤ q}.Finite := by
  refine (Set.Finite.pi' (fun _ : Fin k ↦ finite_Icc (-(q : ℤ)) q)).subset ?_
  intro a ha i
  have hb := (natAbs_le_intVectorHeight a i).trans ha
  rw [mem_Icc]
  omega

/-- A regular sequence can eventually be sent arbitrarily close to a prescribed point
of the appropriate exponent, preserving finitely many old values approximately. -/
public theorem eventually_approximate (hs : MixedGroups.Regular m s) {t : UnitAddCircle}
    (ht : m • t = 0) (χ : G →+ UnitAddCircle) (F : Finset G) {ε : ℝ} (he : 0 < ε) :
    ∀ᶠ n in atTop, ∃ ψ : G →+ UnitAddCircle,
      (∀ x ∈ F, ‖ψ x - χ x‖ < ε) ∧ ‖ψ (s n) - t‖ < ε := by
  let b (i : Fin F.card) := (F.equivFin.symm i).val
  obtain ⟨q, hq⟩ := exists_uniformKroneckerBound.{0} (F.card + 1) he
  have hr : ∀ᶠ n in atTop, RespectsRelationsUpTo q (Fin.cons (s n) b)
      (Fin.cons t (χ ∘ b)) :=
    (eventually_all_finite (finite_coefficients (F.card + 1) q)).mpr
      fun a _ ↦ eventually_relation hs ht χ b a
  filter_upwards [hr] with n hn
  obtain ⟨ψ, hψ⟩ := hq _ _ hn
  refine ⟨ψ, fun x hx ↦ ?_, by simpa only [Fin.cons_zero] using hψ 0⟩
  simpa only [Fin.cons_succ, comp_apply, b, Equiv.symm_apply_apply] using
    hψ (F.equivFin ⟨x, hx⟩).succ

end TopologyByExample.OpenProblems.Resolved.FinalRows
