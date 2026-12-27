/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Pencil
import Mathlib.Data.ZMod.Basic

/-!
# Solving a family of impulse equations

Solve the recurrence first on finite cycles. The estimates on cycles are
uniform, so compactness gives a solution of the full two-sided problem
by imposing finitely many equations at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X : Base G} {E F : Bundle X} {χ : G →* Circle}

namespace Pencil

variable (L : Pencil χ E F)

/-- A two-sided bounded solution with an impulse at time zero. -/
structure Impulse (x : X) (y : F.V) (u : ℤ → E.V) : Prop where
  fixed : ∀ i, E.p x (u i) = u i
  bounded : ∃ R : ℝ, ∀ i, ‖u i‖ ≤ R
  equation : ∀ i : ℤ, L.A.a x (u i) + L.B.a x (u (i + 1)) = if i = 0 then y else 0

variable {L} {x : X} {y z : F.V} {u v : ℤ → E.V}

theorem Impulse.unique (hu : L.Impulse x y u) (hv : L.Impulse x y v) : u = v := by
  obtain ⟨R, hR⟩ := hu.bounded
  obtain ⟨S, hS⟩ := hv.bounded
  have h := L.zero x (fun i ↦ u i - v i) (fun i ↦ by rw [map_sub, hu.fixed, hv.fixed])
    ⟨R + S, fun i ↦ (norm_sub_le _ _).trans (add_le_add (hR i) (hS i))⟩ (fun i ↦ by
      rw [map_sub, map_sub, sub_add_sub_comm, hu.equation, hv.equation, sub_self])
  exact funext fun i ↦ sub_eq_zero.mp (h i)

theorem Impulse.add (hu : L.Impulse x y u) (hv : L.Impulse x z v) :
    L.Impulse x (y + z) (fun i ↦ u i + v i) := by
  obtain ⟨R, hR⟩ := hu.bounded
  obtain ⟨S, hS⟩ := hv.bounded
  refine ⟨fun i ↦ by rw [map_add, hu.fixed, hv.fixed],
    ⟨R + S, fun i ↦ (norm_add_le _ _).trans (add_le_add (hR i) (hS i))⟩, fun i ↦ ?_⟩
  rw [map_add, map_add, add_add_add_comm, hu.equation, hv.equation]
  split <;> simp

theorem Impulse.smul (hu : L.Impulse x y u) (c : ℂ) :
    L.Impulse x (c • y) (fun i ↦ c • u i) := by
  obtain ⟨R, hR⟩ := hu.bounded
  refine ⟨fun i ↦ by rw [map_smul, hu.fixed], ⟨‖c‖ * R, fun i ↦ ?_⟩, fun i ↦ ?_⟩
  · rw [norm_smul]
    exact mul_le_mul_of_nonneg_left (hR i) (norm_nonneg _)
  · rw [map_smul, map_smul, ← smul_add, hu.equation]
    split <;> simp

variable (L)

private def weight (x : X) : E.fibre x →ₗ[ℂ] F.fibre x := L.B.onFibre x

private def cycle (x : X) (n : ℕ) : (ZMod n → E.fibre x) →ₗ[ℂ] (ZMod n → F.fibre x) where
  toFun v i := L.A.onFibre x (v i) + L.weight x (v (i + 1))
  map_add' v w := funext fun i ↦ by
    simp only [Pi.add_apply, map_add]
    rw [add_add_add_comm]
  map_smul' c v := funext fun i ↦ by simp only [Pi.smul_apply, map_smul, smul_add, RingHom.id_apply]

private theorem cycle_surjective (x : X) (n : ℕ) [NeZero n] : Surjective (L.cycle x n) := by
  have hd : Module.finrank ℂ (ZMod n → E.fibre x) = Module.finrank ℂ (ZMod n → F.fibre x) := by
    rw [Module.finrank_pi_fintype, Module.finrank_pi_fintype]
    exact Finset.sum_congr rfl fun _ _ ↦ L.rank x
  apply (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hd).mp
  apply LinearMap.ker_eq_bot.mp
  refine LinearMap.ker_eq_bot'.mpr fun v hv ↦ ?_
  obtain ⟨j, -, hj⟩ := Finset.univ.exists_max_image (fun i ↦ ‖v i‖) Finset.univ_nonempty
  have h := L.zero x (fun i ↦ v i) (fun _ ↦ Bundle.fixed _)
    ⟨‖v j‖, fun _ ↦ hj _ (Finset.mem_univ _)⟩ (fun i ↦ by
      rw [Int.cast_add, Int.cast_one]
      exact congrArg Subtype.val (congrFun hv (i : ZMod n)))
  funext i
  obtain ⟨k, rfl⟩ := ZMod.intCast_surjective i
  exact Subtype.ext (h k)

private theorem cycle_solution (x : X) (y : F.V) (hy : F.p x y = y)
    (n : ℕ) [NeZero n] : ∃ u : ℤ → E.V,
    (∀ i, E.p x (u i) = u i) ∧ (∃ j, ∀ i, ‖u i‖ ≤ ‖u j‖) ∧
    ∀ i, L.A.a x (u i) + L.B.a x (u (i + 1)) = if (i : ZMod n) = 0 then y else 0 := by
  obtain ⟨v, hv⟩ := L.cycle_surjective x n (fun i ↦ if i = 0 then ⟨y, hy⟩ else 0)
  obtain ⟨j, -, hj⟩ := Finset.univ.exists_max_image (fun i ↦ ‖v i‖) Finset.univ_nonempty
  obtain ⟨k, rfl⟩ := ZMod.intCast_surjective j
  refine ⟨fun i ↦ v i, fun _ ↦ Bundle.fixed _, ⟨k, fun _ ↦ hj _ (Finset.mem_univ _)⟩, fun i ↦ ?_⟩
  simp only [Int.cast_add, Int.cast_one]
  have e := congrArg Subtype.val (congrFun hv (i : ZMod n))
  rw [apply_ite Subtype.val] at e
  exact e

/-- Uniformly solve the impulse equation on the base. -/
theorem solve_uniform : ∃ ε : ℝ, 0 < ε ∧ ∀ (x : X) (y : F.V), F.p x y = y →
    ∃ u, L.Impulse x y u ∧ ∀ i, ‖u i‖ ≤ ‖y‖ / ε := by
  obtain ⟨ε, hε, hb⟩ := L.periodic_bound
  refine ⟨ε, hε, fun x y hy ↦ ?_⟩
  let S := {u : ℤ → E.V | ∀ i, u i ∈ Metric.closedBall 0 (‖y‖ / ε)}
  have hs : IsCompact S := isCompact_pi_infinite fun _ ↦ isCompact_closedBall _ _
  let T := fun i ↦ {u : ℤ → E.V | E.p x (u i) = u i ∧
    L.A.a x (u i) + L.B.a x (u (i + 1)) = if i = 0 then y else 0}
  have ht (i) : IsClosed (T i) :=
    (isClosed_eq ((E.p x).continuous.comp (continuous_apply i)) (continuous_apply i)).inter
      (isClosed_eq (((L.A.a x).continuous.comp (continuous_apply i)).add
        ((L.B.a x).continuous.comp (continuous_apply (i + 1)))) continuous_const)
  have hf (s : Finset ℤ) : (S ∩ ⋂ i ∈ s, T i).Nonempty := by
    let n := s.sup Int.natAbs + 1
    have : NeZero n := ⟨Nat.succ_ne_zero _⟩
    obtain ⟨u, hu, hm, he⟩ := L.cycle_solution x y hy n
    have h := hb x u ‖y‖ (norm_nonneg _) hu hm (fun i ↦ by
      rw [he]
      split <;> simp)
    refine ⟨u, fun i ↦ by simpa [Metric.mem_closedBall] using h i, mem_iInter₂.mpr
      (fun i hi ↦ ⟨hu i, (he i).trans ?_⟩)⟩
    have hi' : i.natAbs < n := Nat.lt_succ_of_le (Finset.le_sup (f := Int.natAbs) hi)
    by_cases e : i = 0
    · simp [e]
    · have hne : (i : ZMod n) ≠ 0 := fun k ↦ hi'.not_ge (by
        simpa using Int.natAbs_le_of_dvd_ne_zero ((ZMod.intCast_zmod_eq_zero_iff_dvd i n).mp k) e)
      simp [hne, e]
  obtain ⟨u, hu, ht'⟩ := hs.inter_iInter_nonempty T ht hf
  have h (i) : ‖u i‖ ≤ ‖y‖ / ε := by simpa [Metric.mem_closedBall] using hu i
  exact ⟨u, ⟨fun i ↦ (mem_iInter.mp ht' i).1, ⟨_, h⟩, fun i ↦ (mem_iInter.mp ht' i).2⟩, h⟩

end Pencil

end TopologyByExample.MaltsevCompact.K
