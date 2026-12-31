/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Detector.ShortWeight

/-!
# The three-dimensional string

Successive lowerings of a vector of weight two realise the adjoint
representation on traceless matrices. Sending traceless matrices into
the string and recording the trace separately gives an isomorphism.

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

/-- Relations at a highest vector of weight two. -/
structure TwoString (R : Action S 1) (v : Mat ι) : Prop where
  nonzero : v ≠ 0
  weight : ⁅R.hh, v⁆ = (2 : ℂ) • v
  high : ⁅R.ee, v⁆ = 0
  low : ⁅R.ff, ⁅R.ff, ⁅R.ff, v⁆⁆⁆ = 0

theorem twoString (hs : R.Stable I) (ht : R.Short I) (hi : v ∈ I) (hn : v ≠ 0)
    (hv : ⁅R.hh, v⁆ = (2 : ℂ) • v) : R.TwoString v := by
  refine ⟨hn, hv, kill_high hs ht hi (Or.inr rfl) hv, ?_⟩
  exact kill_low hs ht (hs (mu 1 1 0) (hs (mu 1 1 0) hi))
    (Or.inr (by norm_num : (-2 + (-2 + 2) : ℂ) = -2)) (shift_down (shift_down hv))

/-- The string map taking the upper-right matrix unit to the highest vector. -/
def adjointBlock (R : Action S 1) (v : Mat ι) : Mat₂ →ₗ[ℂ] Mat ι where
  toFun X := X 0 1 • v + ((X 1 1 - X 0 0) / 2) • ⁅R.ff, v⁆ -
    (X 1 0 / 2) • ⁅R.ff, ⁅R.ff, v⁆⁆
  map_add' X Y := by simp only [Matrix.add_apply]; module
  map_smul' z X := by simp only [Matrix.smul_apply, smul_eq_mul, RingHom.id_apply]; module

theorem adjointBlock_apply (X : Mat₂) :
    R.adjointBlock v X = X 0 1 • v + ((X 1 1 - X 0 0) / 2) • ⁅R.ff, v⁆ -
      (X 1 0 / 2) • ⁅R.ff, ⁅R.ff, v⁆⁆ := rfl

theorem adjointBlock_one : R.adjointBlock v 1 = 0 := by
  simp [adjointBlock_apply]

theorem adjointBlock_upper : R.adjointBlock v (mu 1 0 1) = v := by
  change R.adjointBlock v (single 0 1 1) = v
  simp [adjointBlock_apply]

theorem adjointBlock_le (hs : R.Stable I) (hv : v ∈ I) :
    LinearMap.range (R.adjointBlock v) ≤ I := by
  rintro _ ⟨w, rfl⟩
  have h := hs (mu 1 1 0) hv
  exact I.sub_mem (I.add_mem (I.smul_mem _ hv) (I.smul_mem _ h))
    (I.smul_mem _ (hs (mu 1 1 0) h))

namespace TwoString

variable (s : R.TwoString v)

include s

theorem up : ⁅R.ee, ⁅R.ff, v⁆⁆ = (2 : ℂ) • v := by
  rw [leibniz_lie, R.ee_ff, s.weight, s.high, lie_zero, add_zero]

theorem middle : ⁅R.hh, ⁅R.ff, v⁆⁆ = 0 := by
  rw [shift_down s.weight, neg_add_cancel, zero_smul]

theorem up₂ : ⁅R.ee, ⁅R.ff, ⁅R.ff, v⁆⁆⁆ = (2 : ℂ) • ⁅R.ff, v⁆ := by
  rw [leibniz_lie, R.ee_ff, s.middle, s.up, lie_smul, zero_add]

theorem down : ⁅R.hh, ⁅R.ff, ⁅R.ff, v⁆⁆⁆ = (-2 : ℂ) • ⁅R.ff, ⁅R.ff, v⁆⁆ := by
  rw [leibniz_lie, R.hh_ff, smul_lie, s.middle, lie_zero, add_zero]

theorem intertwine (ho : R.ρ 1 = 0) (X Y : Mat₂) :
    ⁅R.ρ X, R.adjointBlock v Y⁆ = R.adjointBlock v ⁅X, Y⁆ := by
  rw [R.expand ho, adjointBlock_apply, adjointBlock_apply]
  simp only [add_lie, smul_lie, lie_add, lie_sub, lie_smul, s.weight, s.high, s.low,
    s.up, s.up₂, s.middle, s.down]
  simp only [Ring.lie_def, Matrix.sub_apply, Matrix.mul_apply, Fin.sum_univ_two]
  module

theorem stable (ho : R.ρ 1 = 0) : R.Stable (LinearMap.range (R.adjointBlock v)) := by
  rintro X _ ⟨Y, rfl⟩
  rw [s.intertwine ho]
  exact LinearMap.mem_range_self _ _

theorem independent (a b c : ℂ)
    (h : a • v + b • ⁅R.ff, v⁆ - c • ⁅R.ff, ⁅R.ff, v⁆⁆ = 0) :
    a = 0 ∧ b = 0 ∧ c = 0 := by
  have he := congrArg (fun Y ↦ ⁅R.ee, Y⁆) h
  simp only [lie_add, lie_sub, lie_smul, s.high, s.up, s.up₂, lie_zero, smul_zero,
    zero_add] at he
  have he' := congrArg (fun Y ↦ ⁅R.ee, Y⁆) he
  simp only [lie_sub, lie_smul, s.high, s.up, lie_zero, smul_zero, zero_sub, neg_eq_zero] at he'
  have hm := smul_ne_zero (by norm_num : (2 : ℂ) ≠ 0) s.nonzero
  have hc := (smul_eq_zero.mp he').resolve_right (smul_ne_zero (by norm_num) hm)
  rw [hc, zero_smul, sub_zero] at he
  have hb := (smul_eq_zero.mp he).resolve_right hm
  rw [hc, hb, zero_smul, zero_smul, add_zero, sub_zero] at h
  exact ⟨(smul_eq_zero.mp h).resolve_right s.nonzero, hb, hc⟩

theorem kernel {X : Mat₂} (hx : R.adjointBlock v X = 0) (ht : X.trace = 0) : X = 0 := by
  rw [trace_fin_two] at ht
  obtain ⟨h₁, h₂, h₃⟩ := s.independent _ _ _ hx
  have h₄ : X 1 0 = 0 := (div_eq_zero_iff.mp h₃).resolve_right two_ne_zero
  have h₅ := sub_eq_zero.mp ((div_eq_zero_iff.mp h₂).resolve_right two_ne_zero)
  rw [h₅, ← two_mul] at ht
  have h₆ := (mul_eq_zero.mp ht).resolve_left two_ne_zero
  ext i j
  fin_cases i <;> fin_cases j <;> simp [h₁, h₄, h₅, h₆]

/-- The trace supplements the intertwiner onto the three-dimensional string. -/
def equiv : Mat₂ ≃ₗ[ℂ] (LinearMap.range (R.adjointBlock v) × ℂ) := by
  let f := (R.adjointBlock v).rangeRestrict.prod (Matrix.traceLinearMap (Fin 2) ℂ ℂ)
  refine LinearEquiv.ofBijective f ⟨?_, ?_⟩
  · apply (injective_iff_map_eq_zero f).mpr
    intro X h
    exact s.kernel (congrArg (fun p ↦ p.1.val) h) (congrArg Prod.snd h)
  · rintro ⟨⟨_, X, rfl⟩, z⟩
    refine ⟨X + ((z - X.trace) / 2) • 1, Prod.ext (Subtype.ext ?_) ?_⟩
    · change R.adjointBlock v _ = R.adjointBlock v X
      rw [map_add, map_smul, adjointBlock_one, smul_zero, add_zero]
    · change (X + _).trace = z
      rw [trace_add, trace_smul, trace_one, Fintype.card_fin, smul_eq_mul, Nat.cast_ofNat]
      ring

theorem equiv_fst (X : Mat₂) : (s.equiv X).1.val = R.adjointBlock v X := rfl

theorem equiv_snd (X : Mat₂) : (s.equiv X).2 = X.trace := rfl

end TwoString

end Action

end TopologyByExample.MaltsevCompact.Lie
