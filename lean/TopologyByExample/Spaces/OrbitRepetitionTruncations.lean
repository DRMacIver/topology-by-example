/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetitionProjections
public import Mathlib.Topology.Bases

/-!
# Finite initial segments in the orbit repetition space

Fill the remaining coordinates with a fixed repeating sequence. After
inclusion the resulting maps converge pointwise to the identity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

variable {X : Type*} [TopologicalSpace X]

/-- Take the first n terms of y, followed by the corresponding tail of x. -/
def truncate (x : Space X) (n : ℕ) (y : ℕ → X) : Space X :=
  ⟨fun i ↦ if i < n then y i else x.val i, x.property.modify (finite_Iio n)
    fun _ hi ↦ ite_eq_right hi⟩

theorem truncate_self (x : Space X) (n : ℕ) : truncate x n x.val = x :=
  Subtype.ext (funext fun _ ↦ ite_self _)

theorem continuous_truncate (x : Space X) (n : ℕ) : Continuous (truncate x n) := by
  apply Continuous.subtype_mk
  refine continuous_pi fun i ↦ ?_
  by_cases hi : i < n
  · simp only [ite_eq_left hi]
    exact continuous_apply i
  simp only [ite_eq_right hi]
  exact continuous_const

/-- After inclusion these approximations converge to every tuple. -/
theorem tendsto_truncate_val (x : Space X) (y : ℕ → X) :
    Tendsto (fun n ↦ (truncate x n y).val) atTop (𝓝 y) :=
  tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' <|
    (eventually_gt_atTop i).mono fun _ hn ↦ (ite_eq_left hn).symm

theorem tendsto_truncate (x y : Space X) :
    Tendsto (fun n ↦ truncate x n y.val) atTop (𝓝 y) :=
  IsEmbedding.subtypeVal.tendsto_nhds_iff.mpr (tendsto_truncate_val x y.val)

variable [Nonempty (Space X)]

/-- The orbit repetition space is dense in the full countable power. -/
theorem denseRange : DenseRange (Subtype.val : Space X → ℕ → X) := by
  obtain ⟨x⟩ := ‹Nonempty (Space X)›
  exact fun y ↦ mem_closure_of_tendsto (tendsto_truncate_val x y)
    (.of_forall fun _ ↦ mem_range_self _)

/-- The subspace is separable if and only if the original space is separable. -/
theorem separable_iff : SeparableSpace (Space X) ↔ SeparableSpace X := by
  constructor
  · intro h
    exact (quotient_project 0).separableSpace
  intro h
  obtain ⟨x⟩ := ‹Nonempty (Space X)›
  obtain ⟨D, hc, hd⟩ := exists_countable_dense (ℕ → X)
  let E := ⋃ n, truncate x n '' D
  refine ⟨⟨E, countable_iUnion fun _ ↦ hc.image _, fun y ↦ ?_⟩⟩
  rw [← isClosed_closure.closure_eq]
  refine mem_closure_of_tendsto (tendsto_truncate x y) (.of_forall fun n ↦ ?_)
  exact closure_mono (subset_iUnion (fun n ↦ truncate x n '' D) n)
    (mem_closure_image (continuous_truncate x n).continuousAt (hd y.val))

end TopologyByExample.OrbitRepetition
