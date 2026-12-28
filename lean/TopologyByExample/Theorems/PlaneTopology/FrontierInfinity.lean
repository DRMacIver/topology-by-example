/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierProper
public import TauCetiPlane.Analysis.Normed.Module.Ball.Exterior
import TauCetiPlane.Topology.Frontier

/-!
# Open injections fixing infinity

Suppose an open continuous injection on the complement of a bounded set
tends to infinity at infinity. If the target is a normed space of dimension
greater than one, the image contains the exterior of a ball, and the map
takes bounded subsets of its domain to bounded sets. This will control a
conformal map of the exterior near its inner boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Filter Metric Set

namespace TopologyByExample

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- In real dimension at least two, a set with bounded frontier is bounded
or has bounded complement. -/
theorem isBounded_or_isBounded_compl_of_isBounded_frontier
    (hr : 1 < Module.rank ℝ E) {A : Set E} (h : IsBounded (frontier A)) :
    IsBounded A ∨ IsBounded Aᶜ := by
  obtain ⟨R, hR⟩ := h.subset_closedBall 0
  have hc := (TauCeti.isPathConnected_compl_closedBall hr 0 R).isConnected.isPreconnected
  rcases hc.subset_interior_or_subset_compl_closure
      (disjoint_left.mpr (fun _ hz hf ↦ hz (hR hf))) with hi | he
  · exact Or.inr (isBounded_closedBall.subset fun _ hz ↦ by
      by_contra hmem
      exact hz (interior_subset (hi hmem)))
  · exact Or.inl (isBounded_closedBall.subset fun _ hz ↦ by
      by_contra hmem
      exact he hmem (subset_closure hz))

variable {X : Type*} [MetricSpace X] [ProperSpace X] {U S : Set X} {f : X → E}

/-- An open image with a continuous extension escaping to infinity has its
frontier covered by the image of the frontier. -/
theorem frontier_image_subset_of_tendsto_cobounded
    {Y : Type*} [MetricSpace Y] {g : X → Y}
    (ho : IsOpen (g '' U)) (hc : ContinuousOn g (closure U))
    (ht : Tendsto g (cobounded X) (cobounded Y)) :
    frontier (g '' U) ⊆ g '' frontier U := by
  rw [ho.frontier_eq, ← image_closure_of_tendsto_cobounded hc ht]
  rintro _ ⟨⟨x, hx, rfl⟩, hno⟩
  exact ⟨x, ⟨hx, fun hi ↦ hno (mem_image_of_mem g (interior_subset hi))⟩, rfl⟩

/-- The open image of a neighbourhood of infinity again contains a
neighbourhood of infinity if the map is continuous on the closure and tends
to infinity. -/
theorem isBounded_compl_image_of_tendsto_cobounded [NeBot (cobounded X)]
    (hr : 1 < Module.rank ℝ E) (hu : IsBounded Uᶜ) (ho : IsOpen (f '' U))
    (hc : ContinuousOn f (closure U)) (ht : Tendsto f (cobounded X) (cobounded E)) :
    IsBounded (f '' U)ᶜ := by
  have hk : IsCompact (frontier U) := by
    rw [← frontier_compl]
    exact hu.isCompact_closure.of_isClosed_subset isClosed_frontier frontier_subset_closure
  have hfr := (hk.image_of_continuousOn (hc.mono frontier_subset_closure)).isBounded.subset
    (frontier_image_subset_of_tendsto_cobounded ho hc ht)
  refine (isBounded_or_isBounded_compl_of_isBounded_frontier hr hfr).resolve_left ?_
  intro hb
  have hU : U ∈ cobounded X := by simpa only [compl_compl] using isBounded_def.mp hu
  obtain ⟨x, hx, hfx⟩ := Filter.nonempty_of_mem (inter_mem hU (ht (isBounded_def.mp hb)))
  exact hfx (mem_image_of_mem f hx)

/-- An open continuous injection from a neighbourhood of infinity into a
normed space of dimension greater than one, tending to infinity at infinity,
takes each bounded subset of its domain to a bounded set. -/
theorem isBounded_image_of_open_injection_of_tendsto_cobounded
    [NeBot (cobounded X)] (hr : 1 < Module.rank ℝ E)
    (hu : IsBounded Uᶜ) (hc : ContinuousOn f U) (hi : InjOn f U)
    (ho : ∀ V ⊆ U, IsOpen V → IsOpen (f '' V))
    (ht : Tendsto f (cobounded X) (cobounded E)) (hs : S ⊆ U) (hb : IsBounded S) :
    IsBounded (f '' S) := by
  obtain ⟨x⟩ := Filter.nonempty_of_neBot (cobounded X)
  obtain ⟨R, hR⟩ := (hb.union hu).subset_ball x
  let V := (closedBall x R)ᶜ
  have hdis : closure V ⊆ (ball x R)ᶜ :=
    closure_minimal (compl_subset_compl.mpr ball_subset_closedBall) isOpen_ball.isClosed_compl
  have hV : closure V ⊆ U := fun _ hy ↦ by
    by_contra h
    exact hdis hy (hR (Or.inr h))
  have hV' : V ⊆ U := subset_closure.trans hV
  have hbound := isBounded_compl_image_of_tendsto_cobounded hr
    (U := V) (by rw [show V = _ from rfl, compl_compl]; exact isBounded_closedBall)
    (ho V hV' isClosed_closedBall.isOpen_compl) (hc.mono hV) ht
  refine hbound.subset ?_
  rintro _ ⟨y, hy, rfl⟩ ⟨z, hz, he⟩
  have heq := hi (hV' hz) (hs hy) he
  exact hdis (subset_closure hz) (heq.symm ▸ hR (Or.inl hy))

end TopologyByExample
