/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.Spaces.IrrationalSlope

/-!
# A Hausdorff ccc F-space that is not extremally disconnected

Problem TBE-OP-4854 asks whether every Hausdorff F-space with the countable chain condition is
extremally disconnected, that is, whether complete regularity can be dropped from the classical
theorem that a ccc F-space which is Tychonoff is extremally disconnected. It cannot.

The irrational slope topology on the rational upper half-plane is a countable Hausdorff space in
which the closures of any two nonempty open sets meet. Consequently every continuous real-valued
function on it is constant: two distinct values would have disjoint closed neighbourhoods, whose
preimages contain nonempty open sets with disjoint closures. So the F-space condition holds
trivially (of two disjoint cozero sets one is empty). The space is countable, hence has the
countable chain condition. It is not extremally disconnected: if the closure of an open set `U`
were open, then for an open set `V` disjoint from `U` the closures of `U` and `V` would be
disjoint, and the Hausdorff property provides nonempty such `U` and `V`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4854

open Set Topology

/-- Every continuous real-valued function on the irrational slope space is constant. -/
theorem continuousMap_eq (f : C(IrrationalSlope, ℝ)) (a b : IrrationalSlope) : f a = f b := by
  by_contra hne
  set r := dist (f a) (f b) / 3 with hr
  have hd : 0 < dist (f a) (f b) := dist_pos.2 hne
  have hr0 : 0 < r := by positivity
  have hU : IsOpen (f ⁻¹' Metric.ball (f a) r) := Metric.isOpen_ball.preimage f.continuous
  have hV : IsOpen (f ⁻¹' Metric.ball (f b) r) := Metric.isOpen_ball.preimage f.continuous
  obtain ⟨x, hxU, hxV⟩ := IrrationalSlope.closure_inter_closure_nonempty _ _ hU hV
    ⟨a, Metric.mem_ball_self hr0⟩ ⟨b, Metric.mem_ball_self hr0⟩
  have hcU : closure (f ⁻¹' Metric.ball (f a) r) ⊆ f ⁻¹' Metric.closedBall (f a) r :=
    closure_minimal (preimage_mono Metric.ball_subset_closedBall)
      (Metric.isClosed_closedBall.preimage f.continuous)
  have hcV : closure (f ⁻¹' Metric.ball (f b) r) ⊆ f ⁻¹' Metric.closedBall (f b) r :=
    closure_minimal (preimage_mono Metric.ball_subset_closedBall)
      (Metric.isClosed_closedBall.preimage f.continuous)
  have hdisj : Disjoint (Metric.closedBall (f a) r) (Metric.closedBall (f b) r) :=
    Metric.closedBall_disjoint_closedBall (by rw [hr]; linarith)
  exact hdisj.ne_of_mem (hcU hxU) (hcV hxV) rfl

/-- The irrational slope space is an F-space, since its cozero sets are empty or everything. -/
theorem fSpace : FSpace IrrationalSlope := by
  refine ⟨fun f g hfg ↦ ?_⟩
  by_cases hf : ∃ x, f x ≠ 0
  · obtain ⟨x₀, hx₀⟩ := hf
    have hfu : {x | f x ≠ 0} = univ :=
      eq_univ_of_forall fun x ↦ by simpa [continuousMap_eq f x x₀] using hx₀
    have hge : {x | g x ≠ 0} = ∅ := by
      rw [hfu] at hfg
      exact (univ_disjoint.1 hfg)
    rw [hge, closure_empty]
    exact disjoint_empty _
  · push Not at hf
    have hfe : {x | f x ≠ 0} = ∅ := eq_empty_of_forall_notMem fun x hx ↦ hx (hf x)
    rw [hfe, closure_empty]
    exact empty_disjoint _

/-- The irrational slope space has the countable chain condition, being countable. -/
theorem ccc : ∀ S : Set (Set IrrationalSlope),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  fun _ hS hd ↦ hd.countable_of_isOpen (fun s hs ↦ (hS s hs).1) fun s hs ↦ (hS s hs).2

/-- The irrational slope space is not extremally disconnected. -/
theorem not_extremallyDisconnected : ¬ ExtremallyDisconnected IrrationalSlope := by
  intro hED
  obtain ⟨q, -, hq⟩ := IrrationalSlope.exists_ne_mem_nhd IrrationalSlope.top one_pos
  obtain ⟨U, V, hU, hV, hpU, hqV, hUV⟩ := t2_separation hq
  have hcU : IsOpen (closure U) := hED.open_closure U hU
  have hVc : Disjoint (closure U) V := (hUV.closure_left hV)
  obtain ⟨x, hxU, hxV⟩ := IrrationalSlope.closure_inter_closure_nonempty _ _ hU hV ⟨_, hpU⟩
    ⟨_, hqV⟩
  exact (hVc.closure_right hcU).ne_of_mem hxU hxV rfl

/-- **TBE-OP-4854** is false: complete regularity cannot be dropped from the theorem that a ccc
F-space is extremally disconnected. -/
theorem disproved :
    ¬ TopologyByExample.OpenProblems.FrontierMined.SharpnessFSpaceCccDropCompletelyRegular :=
  fun h ↦ not_extremallyDisconnected (h IrrationalSlope inferInstance fSpace ccc)

end TopologyByExample.OpenProblems.Solutions.TbeOp4854
