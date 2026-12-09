/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.Algebra.Order.Floor
public import Mathlib.Topology.Order.AtTopBotIxx
public import Mathlib.Order.Filter.AtTopBot.Archimedean

/-!
# Interpolating a sequence in a path-connected space

Joining consecutive terms by paths on consecutive closed unit intervals gives a continuous
map from the real line that visits the prescribed sequence at the natural numbers.

This formalization was developed with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.ContinuousVisit

/-- Every sequence in a path-connected space is the restriction of a continuous map on ℝ
to the natural numbers. -/
theorem exists_continuous_interpolant {X : Type*} [TopologicalSpace X] [PathConnectedSpace X]
    (s : ℕ → X) : ∃ h : ℝ → X, Continuous h ∧ ∀ n : ℕ, h n = s n := by
  let a (k : ℤ) := s k.toNat
  let p (k : ℤ) : Path (a k) (a (k + 1)) := PathConnectedSpace.somePath _ _
  let h (x : ℝ) := (p ⌊x⌋).extend (x - (⌊x⌋ : ℝ))
  have h_int (k : ℤ) : h k = a k := by simp [h]
  refine ⟨h, ?_, fun n => by simpa [a] using h_int (n : ℤ)⟩
  let C (k : ℤ) := Icc (k : ℝ) (k + 1)
  have hfin : LocallyFinite C := locallyFinite_Icc_of_tendsto tendsto_intCast_atTop_atTop
    (tendsto_atBot_add_const_right _ 1 (tendsto_intCast_atBot_iff.mpr tendsto_id))
  apply hfin.continuous _ (fun _ => isClosed_Icc)
  · intro k
    have hc := (p k).continuous_extend.comp (continuous_id.sub (continuous_const (y := (k : ℝ))))
    apply hc.continuousOn.congr
    intro x hx
    rcases lt_or_eq_of_le hx.2 with hx' | rfl
    · have hk : ⌊x⌋ = k := Int.floor_eq_iff.mpr ⟨hx.1, hx'⟩
      exact congrArg (fun k : ℤ => (p k).extend (x - k)) hk
    · change h ((k : ℝ) + 1) = (p k).extend ((k + 1 : ℝ) - k)
      rw [show ((k : ℝ) + 1) = (↑(k + 1 : ℤ) : ℝ) by push_cast; rfl, h_int]
      simp
  · exact eq_univ_of_forall fun x =>
      mem_iUnion.mpr ⟨⌊x⌋, Int.floor_le x, (Int.lt_floor_add_one x).le⟩

end TopologyByExample.OpenProblems.Solutions.ContinuousVisit
