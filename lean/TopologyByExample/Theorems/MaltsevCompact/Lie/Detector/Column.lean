/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Detector.ShortWeight

/-!
# The two-dimensional string

A vector of weight one and its first lowering give a copy of the
defining action on complex columns.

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

variable {R} {I : Submodule ℂ (Mat ι)} {v : Mat ι}

/-- Relations at a highest vector of weight one. -/
structure OneString (R : Action S 1) (v : Mat ι) : Prop where
  nonzero : v ≠ 0
  weight : ⁅R.hh, v⁆ = v
  high : ⁅R.ee, v⁆ = 0
  low : ⁅R.ff, ⁅R.ff, v⁆⁆ = 0

theorem oneString (hs : R.Stable I) (ht : R.Short I) (hi : v ∈ I) (hn : v ≠ 0)
    (hv : ⁅R.hh, v⁆ = (1 : ℂ) • v) : R.OneString v := by
  refine ⟨hn, hv.trans (one_smul _ _), kill_high hs ht hi (Or.inl rfl) hv, ?_⟩
  exact kill_low hs ht (hs (mu 1 1 0) hi) (Or.inl (by norm_num : (-2 + 1 : ℂ) = -1))
    (shift_down hv)

/-- Coordinates on the column string. -/
def column (R : Action S 1) (v : Mat ι) : Col →ₗ[ℂ] Mat ι where
  toFun w := w 0 • v + w 1 • ⁅R.ff, v⁆
  map_add' w u := by simp only [Pi.add_apply]; module
  map_smul' z w := by simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; module

theorem column_apply (w : Col) : R.column v w = w 0 • v + w 1 • ⁅R.ff, v⁆ := rfl

theorem column_le (hs : R.Stable I) (hv : v ∈ I) : LinearMap.range (R.column v) ≤ I := by
  rintro _ ⟨w, rfl⟩
  exact I.add_mem (I.smul_mem _ hv) (I.smul_mem _ (hs (mu 1 1 0) hv))

namespace OneString

variable (s : R.OneString v)

include s

theorem up : ⁅R.ee, ⁅R.ff, v⁆⁆ = v := by
  rw [leibniz_lie, R.ee_ff, s.weight, s.high, lie_zero, add_zero]

theorem down : ⁅R.hh, ⁅R.ff, v⁆⁆ = -⁅R.ff, v⁆ := by
  rw [leibniz_lie, R.hh_ff, smul_lie, s.weight]
  module

theorem injective : Function.Injective (R.column v) := by
  apply (injective_iff_map_eq_zero _).mpr
  intro w hw
  rw [column_apply] at hw
  have he := congrArg (fun Y ↦ ⁅R.ee, Y⁆) hw
  simp only [lie_add, lie_smul, s.high, s.up, lie_zero, smul_zero, zero_add] at he
  have h₁ := (smul_eq_zero.mp he).resolve_right s.nonzero
  rw [h₁, zero_smul, add_zero] at hw
  have h₀ := (smul_eq_zero.mp hw).resolve_right s.nonzero
  exact funext (Fin.forall_fin_two.mpr ⟨h₀, h₁⟩)

theorem intertwine (ho : R.ρ 1 = 0) (X : Mat₂) (ht : X.trace = 0) (w : Col) :
    ⁅R.ρ X, R.column v w⁆ = R.column v (X *ᵥ w) := by
  rw [trace_fin_two] at ht
  rw [R.expand ho, column_apply, column_apply]
  simp only [add_lie, smul_lie, lie_add, lie_smul, s.weight, s.high, s.low, s.up,
    s.down, mulVec, dotProduct, Fin.sum_univ_two, eq_neg_of_add_eq_zero_left ht]
  module

theorem stable (ho : R.ρ 1 = 0) : R.Stable (LinearMap.range (R.column v)) := by
  rintro X _ ⟨w, rfl⟩
  let Y := X - (X.trace / 2) • (1 : Mat₂)
  have ht : Y.trace = 0 := by
    unfold Y
    rw [trace_sub, trace_smul, trace_one, Fintype.card_fin,
      smul_eq_mul, Nat.cast_add, Nat.cast_one]
    ring
  have he : R.ρ Y = R.ρ X := by
    unfold Y
    rw [map_sub, map_smul, ho, smul_zero, sub_zero]
  rw [← he, s.intertwine ho _ ht]
  exact LinearMap.mem_range_self _ _

end OneString

end Action

end TopologyByExample.MaltsevCompact.Lie
