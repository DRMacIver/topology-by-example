/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailControl

/-!
# Countable pattern groups on countable tests

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

variable {I : Type} [LinearOrder I] {K : Set (WithTop I)}

/-- The supports visible in a test. -/
def traces (K : Set (WithTop I)) := range (fun x : Space I ↦ x.val ∩ K)

/-- The countable-test space on the restricted supports. -/
abbrev Pattern (K : Set (WithTop I)) := Row (traces K)

theorem mul_trace (K : Set (WithTop I)) (x y : Space I) :
    (x * y).val ∩ K = (x.val ∩ K) ∆ (y.val ∩ K) := by
  ext i
  change i ∈ (x.val ∆ y.val) ∩ K ↔ _
  simp only [mem_inter_iff, mem_symmDiff]
  tauto

instance : Group (Pattern K) := differenceGroup
  ⟨1, empty_inter _⟩ (by
    rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩
    exact ⟨x * y, mul_trace K x y⟩)

/-- The homomorphism giving all the answers on one test. -/
def pattern (K : Set (WithTop I)) : Space I →* Pattern K where
  toFun x := ⟨x.val ∩ K, mem_range_self x⟩
  map_one' := Row.ext (empty_inter _)
  map_mul' x y := Row.ext (mul_trace K x y)

theorem onto (K : Set (WithTop I)) : Function.Surjective (pattern K) := by
  intro y
  obtain ⟨x, hx⟩ := y.mem
  exact ⟨x, Row.ext hx⟩

theorem pattern_eq {x y : Space I} :
    pattern K x = pattern K y ↔ Agree x.val y.val K := by
  constructor
  · intro h i hi
    have he : x.val ∩ K = y.val ∩ K := congrArg Row.val h
    simpa only [mem_inter_iff, hi, and_true] using Set.ext_iff.mp he i
  intro h
  apply Row.ext
  ext i
  change i ∈ x.val ∩ K ↔ i ∈ y.val ∩ K
  exact ⟨fun hx ↦ ⟨(h i hx.2).mp hx.1, hx.2⟩,
    fun hy ↦ ⟨(h i hy.2).mpr hy.1, hy.2⟩⟩

theorem continuous_pattern (hk : K.Countable) : Continuous (pattern K) := by
  apply continuous_def.mpr
  intro U _
  refine RankedP.isOpen_iff.mpr fun x hx ↦ ⟨K, hk, fun y hy ↦ ?_⟩
  change pattern K y ∈ U
  rw [pattern_eq.mpr hy]
  exact hx

variable [Nonempty I] [WellFoundedLT I]

theorem countable_pattern (hk : K.Countable) : Countable (Pattern K) := by
  obtain ⟨D, hd, he⟩ := representatives hk
  apply countable_univ_iff.mp
  apply (hd.image (pattern K)).mono
  intro z _
  obtain ⟨x, rfl⟩ := onto K z
  obtain ⟨y, hy, hxy⟩ := he x
  exact ⟨y, hy, pattern_eq.mpr hxy.symm⟩

end TopologyByExample.OrdinalTail
