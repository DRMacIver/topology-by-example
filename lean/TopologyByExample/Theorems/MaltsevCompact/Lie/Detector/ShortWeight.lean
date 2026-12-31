/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.MatrixAction
public import TopologyByExample.Theorems.SpecialTwo.Shape

/-!
# Short strings for a two-dimensional matrix action

The commutator action on a stable space with weights between minus two
and two has strings of length at most three. Raising twice detects a
vector of weight two from one of weight minus two.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

namespace TopologyByExample.MaltsevCompact.Lie

attribute [local instance 100] LieRing.ofAssociativeRing

variable {ι : Type} [Fintype ι] [DecidableEq ι] {S : Closed ι}

namespace Action

variable (R : Action S 1)

open SpecialTwo Standard

/-- Diagonal generator. -/
def hh := R.ρ (coroot 1 0)

/-- Raising generator. -/
def ee := R.ρ (mu 1 0 1)

/-- Lowering generator. -/
def ff := R.ρ (mu 1 1 0)

theorem hh_adj : R.hhᴴ = R.hh := by
  rw [hh, ← R.adj, coroot, conjTranspose_sub, mu_adj, mu_adj]

theorem ee_ff : ⁅R.ee, R.ff⁆ = R.hh := by
  rw [ee, ff, hh, ← R.comm, ← mu_adj 1 0 1]
  exact congrArg R.ρ (simple_sl (show 0 < 1 by decide)).lie_e_f

theorem hh_ee : ⁅R.hh, R.ee⁆ = (2 : ℂ) • R.ee := by
  rw [hh, ee, ← R.comm, ← map_smul]
  exact congrArg R.ρ (IsSl2Triple.lie_h_e_smul ℂ (simple_sl (show 0 < 1 by decide)))

theorem hh_ff : ⁅R.hh, R.ff⁆ = (-2 : ℂ) • R.ff := by
  rw [hh, ff, ← R.comm, ← map_smul, ← mu_adj 1 0 1, neg_smul]
  exact congrArg R.ρ (IsSl2Triple.lie_lie_smul_f ℂ (simple_sl (show 0 < 1 by decide)))

theorem expand (h : R.ρ 1 = 0) (X : Mat₂) :
    R.ρ X = ((X 0 0 - X 1 1) / 2) • R.hh + X 0 1 • R.ee + X 1 0 • R.ff := by
  have t : mu 1 0 0 + mu 1 1 1 = 1 := by
    simpa [Fin.sum_univ_succ] using sum_mu 1
  have s : R.ρ (mu 1 0 0) + R.ρ (mu 1 1 1) = 0 := by
    rw [← map_add, t, h]
  rw [show R.hh = R.ρ (mu 1 0 0) - R.ρ (mu 1 1 1) from map_sub R.ρ _ _,
    ee, ff]
  conv_lhs => rw [expansion (m := 1) X]
  simp [Fin.sum_univ_succ, eq_neg_of_add_eq_zero_left s]
  module

/-- Stability under commutators with the image of the action. -/
def Stable (I : Submodule ℂ (Mat ι)) : Prop :=
  ∀ X, ∀ ⦃v⦄, v ∈ I → ⁅R.ρ X, v⁆ ∈ I

/-- The coroot acts with no weights outside the five central integers. -/
def Short (I : Submodule ℂ (Mat ι)) : Prop :=
  ∀ ⦃v⦄, v ∈ I → v ≠ 0 → ∀ z : ℂ, ⁅R.hh, v⁆ = z • v →
    z = -2 ∨ z = -1 ∨ z = 0 ∨ z = 1 ∨ z = 2

variable {R} {I : Submodule ℂ (Mat ι)} {v : Mat ι} {z : ℂ}

theorem shift_up (hv : ⁅R.hh, v⁆ = z • v) : ⁅R.hh, ⁅R.ee, v⁆⁆ = (2 + z) • ⁅R.ee, v⁆ := by
  rw [leibniz_lie, R.hh_ee, smul_lie, hv, lie_smul, add_smul]

theorem shift_down (hv : ⁅R.hh, v⁆ = z • v) : ⁅R.hh, ⁅R.ff, v⁆⁆ = (-2 + z) • ⁅R.ff, v⁆ := by
  rw [leibniz_lie, R.hh_ff, smul_lie, hv, lie_smul, add_smul]

theorem kill_high (hs : R.Stable I) (ht : R.Short I) (hi : v ∈ I)
    (hz : z = 1 ∨ z = 2) (hv : ⁅R.hh, v⁆ = z • v) : ⁅R.ee, v⁆ = 0 := by
  by_contra hn
  have e := ht (hs (mu 1 0 1) hi) hn _ (shift_up hv)
  rcases hz with rfl | rfl <;> norm_num at e

theorem kill_low (hs : R.Stable I) (ht : R.Short I) (hi : v ∈ I)
    (hz : z = -1 ∨ z = -2) (hv : ⁅R.hh, v⁆ = z • v) : ⁅R.ff, v⁆ = 0 := by
  by_contra hn
  have e := ht (hs (mu 1 1 0) hi) hn _ (shift_down hv)
  rcases hz with rfl | rfl <;> norm_num at e

theorem raise_low (hs : R.Stable I) (ht : R.Short I) (hi : v ∈ I) (hn : v ≠ 0)
    (hz : z = -1 ∨ z = -2) (hv : ⁅R.hh, v⁆ = z • v) :
    ⁅R.ee, v⁆ ≠ 0 ∧ ⁅R.ff, ⁅R.ee, v⁆⁆ = -z • v := by
  have e : ⁅R.ff, ⁅R.ee, v⁆⁆ = -z • v := by
    rw [leibniz_lie, ← lie_skew R.ff R.ee, R.ee_ff, neg_lie, hv,
      kill_low hs ht hi hz hv, lie_zero, add_zero, neg_smul]
  refine ⟨fun h ↦ ?_, e⟩
  rw [h, lie_zero] at e
  exact smul_ne_zero (neg_ne_zero.mpr (by rcases hz with rfl | rfl <;> norm_num)) hn e.symm

theorem raise_twice (hs : R.Stable I) (ht : R.Short I) (hi : v ∈ I) (hn : v ≠ 0)
    (hv : ⁅R.hh, v⁆ = (-2 : ℂ) • v) : ⁅R.ee, ⁅R.ee, v⁆⁆ ≠ 0 := by
  obtain ⟨hp, e⟩ := raise_low hs ht hi hn (Or.inr rfl) hv
  intro h
  have t : ⁅R.ff, ⁅R.ee, ⁅R.ee, v⁆⁆⁆ = (2 : ℂ) • ⁅R.ee, v⁆ := by
    rw [leibniz_lie, ← lie_skew R.ff R.ee, R.ee_ff, neg_lie, shift_up hv, e, lie_smul]
    module
  rw [h, lie_zero] at t
  exact smul_ne_zero (by norm_num : (2 : ℂ) ≠ 0) hp t.symm

end Action

end TopologyByExample.MaltsevCompact.Lie
