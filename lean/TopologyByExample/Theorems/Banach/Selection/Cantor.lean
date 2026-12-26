/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import Mathlib.Analysis.Convex.Combination
public import Mathlib.Analysis.Normed.Group.FunctionSeries
public import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.Constructions
import Mathlib.Tactic.Module

/-!
# Convex Gδ sets and sums over subsets of a series

If each finite partial sum along an arbitrary subset lands in a Gδ,
a Baire argument partitions the series into two subseries whose sums
both land there. Convexity then places the midpoint in the same set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- In a convex Gδ, finite subset tests suffice to put the midpoint
between the initial and final points of an absolutely convergent
series in the set. -/
theorem half_tsum_mem_of_finset {Y : Set E} (hY : Convex ℝ Y) (hG : IsGδ Y)
    {w : ℕ → E} (hw : Summable fun n ↦ ‖w n‖) {p : E}
    (hf : ∀ s : Finset ℕ, p + ∑ i ∈ s, w i ∈ Y) :
    p + (1 / 2 : ℝ) • (∑' i, w i) ∈ Y := by
  let t (b : Bool) (i : ℕ) (q : ℕ → Bool) := if q i = b then w i else 0
  let T (b : Bool) (q : ℕ → Bool) := p + ∑' i, t b i q
  have hb (b : Bool) (i : ℕ) (q : ℕ → Bool) : ‖t b i q‖ ≤ ‖w i‖ := by
    unfold t
    split <;> simp
  have hc (b : Bool) : Continuous (T b) := by
    apply continuous_const.add
    refine continuous_tsum (f := t b) (fun i ↦ ?_) hw (hb b)
    exact (continuous_of_discreteTopology
      (f := fun c : Bool ↦ if c = b then w i else 0)).comp (continuous_apply i)
  have hd (b : Bool) : Dense ((T b) ⁻¹' Y) := by
    intro q
    let u (n i : ℕ) := if i < n then q i else !b
    have hu : Tendsto u atTop (𝓝 q) := by
      refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
      filter_upwards [eventually_gt_atTop i] with n hn
      simp [u, hn]
    apply mem_closure_of_tendsto hu
    refine Eventually.of_forall fun n ↦ ?_
    have he : ∑' i, t b i (u n) = ∑ i ∈ (Finset.range n).filter (fun i ↦ q i = b), w i := by
      rw [tsum_eq_sum (s := Finset.range n), Finset.sum_filter]
      · refine Finset.sum_congr rfl fun i hi ↦ ?_
        simp [t, u, Finset.mem_range.mp hi]
      · intro i hi
        simp [t, u, show ¬i < n from fun h ↦ hi (Finset.mem_range.mpr h)]
    change p + ∑' i, t b i (u n) ∈ Y
    rw [he]
    exact hf _
  obtain ⟨q, h₀, h₁⟩ := (Dense.inter_of_Gδ (hG.preimage (hc false))
    (hG.preimage (hc true)) (hd false) (hd true)).nonempty
  have hs (b : Bool) : Summable fun i ↦ t b i q :=
    Summable.of_norm_bounded hw (fun i ↦ hb b i q)
  have he : (∑' i, t false i q) + ∑' i, t true i q = ∑' i, w i := by
    rw [← (hs false).tsum_add (hs true)]
    exact tsum_congr fun i ↦ by cases heq : q i <;> simp [t, heq]
  have hm := hY (show T false q ∈ Y from h₀) (show T true q ∈ Y from h₁)
    (show (0 : ℝ) ≤ 1 / 2 by norm_num) (show (0 : ℝ) ≤ 1 / 2 by norm_num) (by norm_num)
  convert hm using 1
  rw [← he]
  unfold T
  module

end TopologyByExample.Banach
