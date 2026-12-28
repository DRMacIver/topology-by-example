/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapSquare
import Mathlib.Tactic

/-!
# Nonvanishing of the square on small tuples

Pull back a putative primitive to the 36 staircase simplices. Uniformly short
tuples in the parameter simplex admit a common neighborhood in which the
mixed differences are computed with the fixed sheet. This contradicts the
relative subdivision test.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Gap

open Convexity Set Filter Topology

/-- An exact cup square near the diagonal. -/
def NullSquare {X : Type} [TopologicalSpace X] (h : Two X) : Prop :=
  ∃ b : X → X → X → X → Bit, ∀ p : X, ∀ᶠ U in (𝓝 p).smallSets,
    ∀ x ∈ U, ∀ y ∈ U, ∀ z ∈ U, ∀ u ∈ U, ∀ v ∈ U,
      b y z u v + b x z u v + b x y u v + b x y z v + b x y z u =
        h x y z * h z u v

private def onCell (b : Z → Z → Z → Z → Bit) (a : Index) (w : Plot 3) : Bit :=
  b (cell a (w 0)) (cell a (w 1)) (cell a (w 2)) (cell a (w 3))

private def trace (b : Z → Z → Z → Z → Bit) (w : Plot 3) : Bit :=
  ∑ a : Index, onCell b a w

private theorem relative_trace (b : Z → Z → Z → Z → Bit) : Relative (trace b) := by
  intro i w
  apply paired_zero i
  intro a
  exact congrArg₂ (fun f g ↦ f (g 2) (g 3))
    (congrArg₂ b (cell_mate a i (w 0)) (cell_mate a i (w 1)))
    (show (fun j : Fin 4 ↦ cell a (facet i (w j))) =
      (fun j ↦ cell (mate i a) (facet i (w j))) from funext fun j ↦ cell_mate a i (w j))

private theorem small_plot {P : Plot 4 → Prop}
    (h : ∀ t : Domain, ∀ᶠ U in (𝓝 t).smallSets, ∀ w : Plot 4, (∀ i, w i ∈ U) → P w) :
    ∃ ε > (0 : ℝ), ∀ w : Plot 4, HasMesh w ε → P w := by
  let e : Domain → Fin 5 → ℝ := fun t i ↦ t.weights i
  have he : IsEmbedding e := StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin 5)
  have ht : ∀ t : Domain, ∃ V : Set (Fin 5 → ℝ), IsOpen V ∧ e t ∈ V ∧
      ∀ w : Plot 4, (∀ i, e (w i) ∈ V) → P w := by
    intro t
    obtain ⟨U, hu, hp⟩ := (h t).exists_mem_of_smallSets
    obtain ⟨O, hO, ho, hto⟩ := mem_nhds_iff.mp hu
    obtain ⟨V, hv, rfl⟩ := he.isOpen_iff.mp ho
    exact ⟨V, hv, hto, fun w hw ↦ hp w (fun i ↦ hO (hw i))⟩
  choose V ho hv hp using ht
  have hc : range e ⊆ ⋃ t, V t := by
    rintro _ ⟨t, rfl⟩
    exact mem_iUnion.mpr ⟨t, hv t⟩
  obtain ⟨δ, hd, hball⟩ := lebesgue_number_lemma_of_metric
    (isCompact_range he.continuous) ho hc
  refine ⟨δ / 2, by positivity, fun w hw ↦ ?_⟩
  obtain ⟨t, ht⟩ := hball (e (w 0)) (mem_range_self _)
  exact hp t w fun i ↦ ht (Metric.mem_ball.mpr ((hw i 0).trans_lt (half_lt_self hd)))

/-- The mixed-difference class has nonzero cup square, even allowing
an arbitrary primitive defined only near the diagonal. -/
theorem not_nullSquare : ¬ NullSquare obstruction := by
  rintro ⟨b, hb⟩
  have ht : ∀ t : Domain, ∀ᶠ U in (𝓝 t).smallSets, ∀ a : Index, ∀ w : Plot 4,
      (∀ i, w i ∈ U) → diff (onCell b a) w = sheetSquare a w := by
    intro t
    refine eventually_all.mpr fun a ↦ ?_
    let p := cell a t
    obtain ⟨V, hv, hV⟩ := (hb p).exists_mem_of_smallSets
    have h : ∀ᶠ s in 𝓝 t, cell a s ∈ V ∧ Fits p (cell a s) :=
      (continuous_cell a).continuousAt.eventually
        ((show ∀ᶠ y in 𝓝 p, y ∈ V from hv).and (near_fits p))
    filter_upwards [h.smallSets] with U hu w hw
    have hm (i : Fin 5) := hu (w i) (hw i)
    have he := hV _ (hm 0).1 _ (hm 1).1 _ (hm 2).1 _ (hm 3).1 _ (hm 4).1
    have hp : p ∈ range (cell a) := mem_range_self t
    rw [obstruction_eq (hm 0).2 (hm 1).2 (hm 2).2 hp,
      obstruction_eq (hm 2).2 (hm 3).2 (hm 4).2 hp] at he
    rw [diff, Fin.sum_univ_five]
    exact he
  have hs : ∀ t : Domain, ∀ᶠ U in (𝓝 t).smallSets, ∀ w : Plot 4, (∀ i, w i ∈ U) →
      diff (trace b) w = total w := by
    intro t
    filter_upwards [ht t] with U hu w hw
    unfold diff trace total
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun a _ ↦ hu a w hw
  obtain ⟨ε, hε, he⟩ := small_plot hs
  exact one_ne_zero (total_corners.symm.trans
    (vanish_of_small relative_total diff_total (relative_trace b) hε he))

end TopologyByExample.OpenProblems.Resolved.Gap
