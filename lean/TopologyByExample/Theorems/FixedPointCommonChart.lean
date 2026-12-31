/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointEngulfImage
public import TopologyByExample.Theorems.FixedPointArcBox
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.NormNum

/-!
# Localising the fixed point problem of a homeomorphism in one chart

On a compact connected metric manifold of dimension at least four,
choose an isotopy from the identity whose final fixed set is contained
in the open unit cube of a chart. The final map carries the closed unit
cube into the same chart. In particular its restriction to this closed
cube can be studied in Euclidean coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
local notation "V" => (Fin m → ℝ)

/-- Put all fixed points of the final map of an isotopy on a straight
segment which is mapped into its own chart. -/
theorem isotopy_common_arc (hm : 4 ≤ m)
    (hc : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    {v : V} {i : Fin m} (hv : v ≠ 0) (hi : v i = 0) (hn : ‖v‖ < 1) :
    ∃ (H : Isotopy X) (e : V → X), IsOpenEmbedding e ∧
      (∀ x, H.map 1 x = x → x ∈ range (chartArc e v)) ∧
      ∀ s, H.map 1 (chartArc e v s) ∈ range e := by
  obtain ⟨H, L, e, he, hl, hl₀, hl₁, hf, hs⟩ := stationary_on_arc (by omega) hc hv
  obtain ⟨G, hg, him⟩ := engulf_image hm hc hv hi hn he hl hl₀ hl₁ hf hs
  exact ⟨G, e, he, fun x hx ↦ hf x ((hg x).mp hx), him⟩

/-- Put all final fixed points in the open unit cube of a single
chart, with the closed cube mapped into the same chart. -/
theorem isotopy_common_chart (hm : 4 ≤ m)
    (hc : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x) :
    ∃ (H : Isotopy X) (e : V → X), IsOpenEmbedding e ∧
      (∀ x, H.map 1 x = x → x ∈ e '' ball 0 1) ∧
      MapsTo (H.map 1) (e '' closedBall 0 1) (range e) := by
  let k : Fin m := ⟨0, by omega⟩
  let i : Fin m := ⟨1, by omega⟩
  let v (j : Fin m) : ℝ := if j = k then 1 / 2 else 0
  have hz (j) (hj : j ≠ k) : v j = 0 := by simp [v, hj]
  have hv : v ≠ 0 := by
    intro h
    have h' := congrFun h k
    norm_num [v] at h'
  have hnn (j) : 0 ≤ v j := by unfold v; split <;> norm_num
  have hn : ‖v‖ < 1 := by
    rw [pi_norm_lt_iff one_pos]
    intro j
    rw [Real.norm_of_nonneg (hnn _)]
    unfold v
    split <;> norm_num
  obtain ⟨H, e, he, hf, him⟩ := isotopy_common_arc hm hc hv (hz i (by unfold i k; simp)) hn
  have ho := he.isOpen_range.preimage ((H.map 1).continuous.comp he.continuous)
  obtain ⟨D, hd, hsub⟩ := coordinate_segment_box k hnn hz ho him
  refine ⟨H, e ∘ D, he.comp D.isOpenEmbedding, ?_, ?_⟩
  · intro x hx
    obtain ⟨s, rfl⟩ := hf x hx
    obtain ⟨z, hz, heq⟩ := hd s
    exact ⟨z, hz, congrArg e heq⟩
  · rintro _ ⟨z, hz, rfl⟩
    obtain ⟨w, hw⟩ := hsub hz
    exact ⟨D.symm w, (congrArg e (D.apply_symm_apply w)).trans hw⟩

assert_standard_axioms engulf_arc
assert_standard_axioms small_stationary_tracks
assert_standard_axioms isotopy_common_arc
assert_standard_axioms isotopy_common_chart

end TopologyByExample.FixedPointIndex
