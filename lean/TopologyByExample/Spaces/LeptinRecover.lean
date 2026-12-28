/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinApproximation

/-!
# Reconstructing an array from its bidual values

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open RankedP

variable {I J : Type}

theorem sign_support_finite (Φ : Bidual I J) (j : J) :
    {i | Φ (sign j i) = -1}.Finite := by
  have ht := (Φ.continuous.tendsto 1).comp (sign_tendsto j)
  have hm : ({-1} : Set Circle)ᶜ ∈ 𝓝 (Φ 1) :=
    isClosed_singleton.isOpen_compl.mem_nhds (by rw [map_one]; exact (Circle.neg_ne_self 1).symm)
  simpa using! (Filter.mem_cofinite.mp (ht hm))

/-- Read the array one row at a time from its bidual values. -/
def recover (Φ : Bidual I J) : Power I J :=
  fun j ↦ ⟨{i | Φ (sign j i) = -1}, sign_support_finite Φ j⟩

theorem recover_evaluation (x : Power I J) : recover (evaluation x) = x :=
  funext fun j ↦ Row.ext (Set.ext fun i ↦ sign_test j i x)

theorem evaluation_recover (Φ : Bidual I J) : evaluation (recover Φ) = Φ := by
  refine bidual_ext fun j i ↦ ?_
  change sign j i (recover Φ) = Φ (sign j i)
  have h : sign j i (recover Φ) = -1 ↔ Φ (sign j i) = -1 := sign_test j i _
  by_cases he : Φ (sign j i) = -1
  · exact (h.mpr he).trans he.symm
  have hm := sign_value (Φ (sign j i)) (by rw [← map_mul, dual_square, map_one])
  exact ((value _ _).resolve_right (mt h.mp he)).trans (hm.resolve_right he).symm

theorem evaluation_bijective : Function.Bijective (evaluation (I := I) (J := J)) :=
  ⟨Function.LeftInverse.injective recover_evaluation, Function.RightInverse.surjective
    evaluation_recover⟩

theorem row_neighbourhood (Φ : Bidual I J) (j : J) :
    {Ψ : Bidual I J | recover Ψ j = recover Φ j} ∈ 𝓝 Φ := by
  refine mem_of_superset (agreement dual_square (rowSigns_compact j) Φ) (fun Ψ h ↦ ?_)
  exact Row.ext (Set.ext fun i ↦ iff_of_eq (congrArg (· = (-1 : Circle))
    (h (sign j i) (Or.inr (mem_range_self i)))))

end TopologyByExample.Leptin
