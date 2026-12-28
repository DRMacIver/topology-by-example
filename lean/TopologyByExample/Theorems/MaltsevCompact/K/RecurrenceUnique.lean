/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-!
# Bounded two-sided solutions of a matrix recurrence

The shift acts on a finite-dimensional vector space of bounded solutions.
A nonzero eigenvector would force the pencil to be singular at a point of
the unit circle. Finite dimensionality follows from injectivity of one
coordinate, even when neither coefficient is invertible.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

namespace Recurrence

variable {V W : Type} [NormedAddCommGroup V] [NormedSpace ℂ V]
  [AddCommGroup W] [Module ℂ W]

/-- A matrix pencil injective everywhere on the unit circle. -/
def Regular (A B : V →ₗ[ℂ] W) : Prop :=
  ∀ z : ℂ, ‖z‖ = 1 → ∀ v, A v + z • B v = 0 → v = 0

/-- The subspace of two-sided bounded homogeneous solutions. -/
def solutions (A B : V →ₗ[ℂ] W) : Submodule ℂ (ℤ → V) where
  carrier := {u | (∃ R : ℝ, ∀ i, ‖u i‖ ≤ R) ∧ ∀ i, A (u i) + B (u (i + 1)) = 0}
  zero_mem' := ⟨⟨0, fun _ ↦ by simp⟩, fun _ ↦ by simp⟩
  add_mem' := by
    rintro u v ⟨⟨R, hR⟩, hu⟩ ⟨⟨S, hS⟩, hv⟩
    refine ⟨⟨R + S, fun i ↦ (norm_add_le _ _).trans (add_le_add (hR i) (hS i))⟩, fun i ↦ ?_⟩
    simp only [Pi.add_apply, map_add]
    rw [add_add_add_comm, hu, hv, add_zero]
  smul_mem' := by
    rintro a u ⟨⟨R, hR⟩, hu⟩
    refine ⟨⟨‖a‖ * R, fun i ↦ ?_⟩, fun i ↦ ?_⟩
    · rw [Pi.smul_apply, norm_smul]
      exact mul_le_mul_of_nonneg_left (hR i) (norm_nonneg _)
    · rw [Pi.smul_apply, Pi.smul_apply, map_smul, map_smul, ← smul_add, hu, smul_zero]

/-- Translation on bounded solutions. -/
def shift (A B : V →ₗ[ℂ] W) : Module.End ℂ (solutions A B) where
  toFun u := ⟨fun i ↦ u.val (i + 1), by
    obtain ⟨⟨R, hR⟩, hu⟩ := u.property
    exact ⟨⟨R, fun i ↦ hR (i + 1)⟩, fun i ↦ hu (i + 1)⟩⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

variable {A B : V →ₗ[ℂ] W}

private theorem unit_weight {u : ℤ → V} {a : ℂ} (hu : ∃ R : ℝ, ∀ i, ‖u i‖ ≤ R)
    (he : ∀ i, u (i + 1) = a • u i) (hne : u 0 ≠ 0) : ‖a‖ = 1 := by
  obtain ⟨R, hR⟩ := hu
  have hp := norm_pos_iff.mpr hne
  have hr : 0 < R := hp.trans_le (hR _)
  have h (i : ℤ) (n : ℕ) : ‖u (i + n)‖ = ‖a‖ ^ n * ‖u i‖ := by
    induction n with
    | zero => simp
    | succ n ih => rw [Nat.cast_succ, ← add_assoc, he, norm_smul, ih, pow_succ', mul_assoc]
  apply le_antisymm
  · by_contra! ha
    obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (R / ‖u 0‖) ha
    exact (not_lt_of_ge (hR _)) ((div_lt_iff₀ hp).mp hn |>.trans_eq (h 0 n).symm)
  · by_contra! ha
    obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (div_pos hp hr) ha
    have h₀ := h (-(n : ℤ)) n
    rw [neg_add_cancel] at h₀
    exact (not_lt_of_ge (h₀.le.trans
      (mul_le_mul_of_nonneg_left (hR _) (by positivity)))) ((lt_div_iff₀ hr).mp hn)

variable [FiniteDimensional ℂ V]

private theorem zero_next (h : Regular A B) {u : ℤ → V}
    (he : ∀ i, A (u i) + B (u (i + 1)) = 0) (i : ℤ) (hi : u i = 0) : u (i + 1) = 0 := by
  have hk : LinearMap.ker (A + B) = ⊥ := by
    apply LinearMap.ker_eq_bot'.mpr
    exact fun v hv ↦ h 1 norm_one v (by rw [one_smul]; exact hv)
  obtain ⟨S, hs⟩ := (A + B).exists_leftInverse_of_injective hk
  let C : Module.End ℂ V := S.comp B
  have rel (j : ℤ) : u j = C (u j - u (j + 1)) := by
    have e : A (u j) = -B (u (j + 1)) := eq_neg_of_add_eq_zero_left (he j)
    have q : u j = S ((A + B) (u j)) := (DFunLike.congr_fun hs (u j)).symm
    refine q.trans (congrArg S ?_)
    rw [LinearMap.add_apply, e, map_sub, sub_eq_add_neg, add_comm]
  have hm (k : ℕ) (j : ℤ) : u j ∈ LinearMap.range (C ^ k) := by
    induction k generalizing j with
    | zero => exact ⟨u j, by simp⟩
    | succ k ih =>
      obtain ⟨v, hv⟩ := (LinearMap.range (C ^ k)).sub_mem (ih j) (ih (j + 1))
      exact ⟨v, by rw [pow_succ', mul_apply_eq_comp, hv, ← rel]⟩
  obtain ⟨k, -, hker⟩ := C.exists_ker_pow_eq_ker_pow_succ
  obtain ⟨v, hv⟩ := hm k (i + 1)
  have hc : C (u (i + 1)) = 0 := by
    have e := he i
    rw [hi, map_zero, zero_add] at e
    exact (congrArg S e).trans (map_zero _)
  have hvk : v ∈ LinearMap.ker (C ^ k) := by
    rw [hker, LinearMap.mem_ker, pow_succ', mul_apply_eq_comp, hv]
    exact hc
  exact hv.symm.trans hvk

omit [FiniteDimensional ℂ V] in
theorem Regular.swap (h : Regular A B) : Regular B A := by
  intro z hz v hv
  have hn : z ≠ 0 := by intro e; simp [e] at hz
  apply h z⁻¹ (by rw [norm_inv, hz, inv_one])
  have e := congrArg (z⁻¹ • ·) hv
  rwa [smul_add, inv_smul_smul₀ hn, add_comm, smul_zero] at e

private theorem zero_all (h : Regular A B) {u : ℤ → V}
    (he : ∀ i, A (u i) + B (u (i + 1)) = 0) (hz : u 0 = 0) : ∀ i, u i = 0 := by
  have neg (j : ℤ) : B (u (-j)) + A (u (-(j + 1))) = 0 := by
    rw [add_comm, ← show -(j + 1) + 1 = -j from by omega]
    exact he _
  intro i
  refine Int.inductionOn' i 0 hz (fun n _ ih ↦ zero_next h he _ ih) ?_
  intro n _ ih
  have e := zero_next h.swap (u := fun j ↦ u (-j)) neg (-n) (by simpa using ih)
  simpa only [neg_add, neg_neg, sub_eq_add_neg] using e

/-- Bounded two-sided homogeneous solutions vanish. -/
theorem homogeneous (h : Regular A B) {u : ℤ → V}
    (hb : ∃ R : ℝ, ∀ i, ‖u i‖ ≤ R) (he : ∀ i, A (u i) + B (u (i + 1)) = 0) :
    ∀ i, u i = 0 := by
  let ev : solutions A B →ₗ[ℂ] V := (LinearMap.proj 0).comp (solutions A B).subtype
  have hk : LinearMap.ker ev = ⊥ := by
    apply LinearMap.ker_eq_bot'.mpr
    exact fun v hv ↦ Subtype.ext (funext (zero_all h v.property.2 hv))
  have hi : Injective ev := LinearMap.ker_eq_bot.mp hk
  have := FiniteDimensional.of_injective ev hi
  have hall : Subsingleton (solutions A B) := by
    by_contra! hn
    obtain ⟨a, ha⟩ := (shift A B).exists_eigenvalue
    obtain ⟨v, hv⟩ := ha.exists_hasEigenvector
    have h₀ : v.val 0 ≠ 0 := fun e ↦ hv.2 (hi ((show ev v = 0 from e).trans (map_zero ev).symm))
    have hv' (i : ℤ) : v.val (i + 1) = a • v.val i :=
      congrFun (congrArg Subtype.val hv.apply_eq_smul) i
    exact h₀ (h a (unit_weight v.property.1 hv' h₀) _ (by
      have e := v.property.2 0
      rwa [hv', map_smul] at e))
  exact fun i ↦ congrFun (congrArg Subtype.val
    (hall.elim (⟨u, hb, he⟩ : solutions A B) 0)) i

end Recurrence

end TopologyByExample.MaltsevCompact.K
