/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.SimpleFamily
public import TopologyByExample.Theorems.MaltsevCompact.Lie.CorootPeriod

/-!
# Integral root parameters and central exponentials

The simple roots suffice to test centrality of the exponential.
Indeed integrality propagates by sums and negatives, and on each
weight space conjugation by the exponential acts by the scalar
determined by that weight.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

/-- Real numbers with integral value. -/
def IntegerValue (x : ℝ) := ∃ n : ℤ, x = n

theorem IntegerValue.add {x y : ℝ} (hx : IntegerValue x) (hy : IntegerValue y) :
    IntegerValue (x + y) := by
  obtain ⟨m, rfl⟩ := hx
  obtain ⟨n, rfl⟩ := hy
  exact ⟨m + n, (Int.cast_add m n).symm⟩

theorem IntegerValue.neg {x : ℝ} (hx : IntegerValue x) : IntegerValue (-x) := by
  obtain ⟨n, rfl⟩ := hx
  exact ⟨-n, (Int.cast_neg n).symm⟩

theorem IntegerValue.zero : IntegerValue 0 := ⟨0, Int.cast_zero.symm⟩

theorem IntegerValue.exp {x : ℝ} (hx : IntegerValue x) :
    Complex.exp (period * x) = 1 := by
  obtain ⟨n, rfl⟩ := hx
  rw [Complex.ofReal_intCast, exp_period]

namespace Cartan

variable {S : Closed ι} {T : Cartan S}

theorem central_of_integral (hc : IsPreconnected S.carrier) (Z : T.space)
    (hz : ∀ α : T.Weight, T.IsRoot α → IntegerValue (α Z)) :
    ∀ g ∈ S, Commute (rotation Z.val) g := by
  refine fun _ hg ↦ S.commute_group hc (fun _ hx ↦ ?_) hg
  refine commute_of_weights (T := T) (fun α E he h ↦ ?_) (S.alg_mem hx)
  have hv : IntegerValue (α Z) := by
    by_cases ha : α = 0
    · rw [ha, LinearMap.zero_apply]
      exact .zero
    · exact hz α (h.root ha he)
  have hp := translate_phase (h.bracket Z)
  rw [hv.exp, one_smul] at hp
  exact hp

namespace Family

variable {I : Type} (F : Family T I)

/-- Parameters whose simple root values are integers. -/
def Integral (Z : T.space) := ∀ i, IntegerValue (F.α i Z)

theorem integral_of_central (Z : T.space) (hz : ∀ g ∈ S, Commute (rotation Z.val) g) :
    F.Integral Z := by
  intro i
  have h : T.IsRoot (F.α i) :=
    (F.p i).weight.root (fun e ↦ (F.pos i).ne (by rw [e, LinearMap.zero_apply])) (F.p i).e_ne
  exact h.central hz

theorem central_of_full (hf : F.Full) (hc : IsPreconnected S.carrier) (Z : T.space)
    (hz : F.Integral Z) : ∀ g ∈ S, Commute (rotation Z.val) g :=
  central_of_integral hc Z (F.test hf Z IntegerValue
    (fun _ _ ↦ IntegerValue.add) (fun _ ↦ IntegerValue.neg) hz)

end Family

end Cartan

end TopologyByExample.MaltsevCompact.Lie
