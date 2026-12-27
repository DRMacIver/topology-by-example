/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.Schedule

/-!
# Stabilized values on the free group

Every word belongs to some finite stage. From that stage onwards
its assigned target and its coefficient remain unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter
open scoped ComplexConjugate InnerProductSpace

namespace TopologyByExample.Banach.FreeStage

open FreeGroup hiding map_inv map_mul map_one

universe u v w z

open TopologyByExample.Banach.Unitary TopologicalSpace

variable {G : Type w} [Group G] [MetricSpace G] {n k : ℕ}

private theorem stable {α : Type*} (f : ℕ → α) (h : ∀ i ≥ k, f (i + 1) = f i)
    (hn : k ≤ n) : f n = f k := by
  induction n, hn using Nat.le_induction with
  | base => rfl
  | succ i hi ih => exact (h i hi).trans ih

/-- Choose a stage containing the word. -/
def stageOf (w : Γ) : ℕ := (exists_level w).choose

theorem mem_stageOf (w : Γ) : w ∈ level (stageOf w) := (exists_level w).choose_spec

theorem stable_word {α : Type*} (f : ℕ → Γ → α)
    (hs : ∀ i x, x ∈ level i → f (i + 1) x = f i x) {w : Γ} (hw : w ∈ level n) :
    f (stageOf w) w = f n w := by
  let m := max n (stageOf w)
  apply Eq.trans _ (stable (fun i ↦ f i w)
    (fun i hi ↦ hs i w (level_mono hi hw)) (show n ≤ m from le_max_left ..))
  exact (stable (fun i ↦ f i w) (fun i hi ↦ hs i w (level_mono hi (mem_stageOf w)))
    (show stageOf w ≤ m from le_max_right ..)).symm

variable [SeparableSpace G] [IsTopologicalGroup G] [IsIsometricSMul G G]

theorem target_stable {w : Γ} (hw : w ∈ level n) :
    (run G (stageOf w)).τ w = (run G n).τ w :=
  stable_word (fun i ↦ (run G i).τ) (fun i _ h ↦ (run G i).step_target h) hw

/-- The target homomorphism on the whole free group. -/
def target (G : Type w) [Group G] [MetricSpace G] [SeparableSpace G] [IsTopologicalGroup G]
    [IsIsometricSMul G G] : Γ →* G where
  toFun x := (run G (stageOf x)).τ x
  map_one' := map_one _
  map_mul' x y := by
    obtain ⟨i, hx, hy⟩ := ((eventually_level x).and (eventually_level y)).exists
    rw [target_stable ((level i).mul_mem hx hy), target_stable hx, target_stable hy, map_mul]

variable (G)

theorem target_eq {w : Γ} (hw : w ∈ level n) : target G w = (run G n).τ w :=
  target_stable hw

/-- The stabilized cyclic coefficient. -/
def coeff (w : Γ) : ℂ := (run G (stageOf w)).coeff w

theorem coeff_eq {w : Γ} (hw : w ∈ level n) : coeff G w = (run G n).coeff w :=
  stable_word (fun i ↦ (run G i).coeff) (fun i _ h ↦ (run G i).step_coeff h) hw

theorem coeff_one : coeff G 1 = 1 := by
  rw [coeff_eq G (level 0).one_mem, Stage.coeff, map_one]
  simp [inner_self_eq_norm_sq_to_K, (run G 0).hv]

theorem controls (w : Γ) : Approximates (target G w) (coeff G w) 1 (1 : ℂ) := by
  obtain ⟨i, hi⟩ := exists_level w
  rw [target_eq G hi, coeff_eq G hi]
  exact (run G i).controls w hi

/-- The fixed open neighborhood associated to a test. -/
def region (k : ℕ) : Set G := ((run G k).test k le_rfl).U

theorem region_open (k : ℕ) : IsOpen (region G k) := ((run G k).test k le_rfl).open_U

theorem region_one (k : ℕ) : 1 ∈ region G k := ((run G k).test k le_rfl).one

theorem region_zero : region G 0 = univ := ((run G 0).test 0 le_rfl).full rfl

theorem region_eq (hk : k ≤ n) : ((run G n).test k hk).U = region G k := by
  induction n, hk using Nat.le_induction with
  | base => rfl
  | succ i hi ih => exact ((run G i).step_test hi).trans ih

end TopologyByExample.Banach.FreeStage
