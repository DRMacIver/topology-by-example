/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.LieRelations

/-!
# The Lie homomorphism carried by a unit chain

The standard chain and the given operators have the same raising and
lowering formulas. This proves compatibility with every bracket against
a simple generator. Such generators and the identity generate the full
matrix algebra as a Lie algebra.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

namespace AChain

variable {m : ℕ} (R : AChain m ι)

variable {i j k : ℕ}

open Standard

theorem respects_raise (hi : i < m) (hj : j < k) (hk : k ≤ m) :
    R.Respects ((Standard.chain m).e i) ((Standard.chain m).up j k) := by
  unfold Respects
  rw [R.assign_e hi, R.assign_up hj hk, raise_interval _ hi hj hk, R.raise_interval hi hj hk]
  split
  · next h => exact R.assign_up (by omega) hk
  · split
    · next h => rw [map_neg, R.assign_up (by omega) (by omega)]
    · exact map_zero _

theorem respects_lower (hi : i < m) (hj : j < k) (hk : k ≤ m) :
    R.Respects ((Standard.chain m).e i)ᴴ ((Standard.chain m).up j k) := by
  unfold Respects
  rw [R.assign_adj, R.assign_e hi, R.assign_up hj hk]
  cases k with
  | zero => omega
  | succ k =>
    rcases (Nat.le_of_lt_succ hj).eq_or_lt with rfl | h
    · rw [up_short, R.up_short]
      by_cases he : i = j
      · subst j
        rw [lower_same _ hi, R.lower_same hi, map_neg, R.assign_h hi]
      · rw [lower _ i hi _ hk he, R.lower i hi j hk he, map_zero]
    · rw [lower_long _ hi h hk, R.lower_long hi h hk]
      split
      · exact R.assign_up (by omega) hk
      · split
        · rw [map_neg, R.assign_up h (by omega)]
        · exact map_zero _

theorem respects_weight (hi : i < m) (hj : j < m) :
    R.Respects ((Standard.chain m).h j) ((Standard.chain m).e i) := by
  unfold Respects
  rw [R.assign_h hj, R.assign_e hi, weight _ j hj i hi, R.weight j hj i hi, map_smul, R.assign_e hi]

theorem good_e (hi : i < m) : (Standard.chain m).e i ∈ R.good := by
  apply Standard.span (R.partners _)
  · exact (show R.Respects 1 ((Standard.chain m).e i) from R.good_one _).symm
  · exact fun j hj ↦ (R.respects_weight hi hj).symm
  · exact fun _ _ hj hk ↦ R.respects_raise hi hj hk
  · intro j k hj hk
    have e := (R.respects_lower hi hj hk).adj.symm
    rw [conjTranspose_conjTranspose] at e
    exact e

theorem good_h (hi : i < m) : (Standard.chain m).h i ∈ R.good := by
  rw [← ((Standard.chain m).sl i hi).lie_e_f]
  exact good_bracket (R.good_e hi) (good_adj (R.good_e hi))

theorem good_up (hj : j < k) (hk : k ≤ m) : (Standard.chain m).up j k ∈ R.good := by
  induction k with
  | zero => omega
  | succ k ih =>
    rcases (Nat.le_of_lt_succ hj).eq_or_lt with rfl | h
    · rw [up_short]; exact R.good_e hk
    rw [up_succ _ h]
    exact good_bracket (ih h (by omega)) (R.good_e hk)

theorem assign_lie (X Y : Mat (Fin (m + 1))) :
    R.assign ⁅X, Y⁆ = ⁅R.assign X, R.assign Y⁆ := by
  have hx : X ∈ R.good := Standard.span R.good R.good_one (fun _ ↦ R.good_h)
    (fun _ _ ↦ R.good_up) (fun _ _ hj hk ↦ good_adj (R.good_up hj hk)) X
  exact hx Y

end AChain

end TopologyByExample.MaltsevCompact.Lie
