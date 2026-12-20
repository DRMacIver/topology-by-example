/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.ParacompactRealcompactness
import Mathlib.Tactic.TypeStar

/-!
# Cardinality of hereditarily realcompact spaces

A countably complete ultrafilter would have to converge even after removing its limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Cardinal Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem countablyComplete_limit {A : Type*} (u : Ultrafilter A)
    (hu : CountableInterFilter (u : Filter A)) [RealcompactSpace X] (f : A → X) :
    ∃ x, Tendsto f (u : Filter A) (𝓝 x) := by
  have hR : BelowMeasurable ℝ := BelowMeasurable.two_continuum (mk_real.le.trans (cantor _).le)
  have hr : RealConvergent (map f (u : Filter A)) := by
    intro g
    obtain ⟨r, hr⟩ := BelowMeasurable.fiber u hu hR (fun a ↦ g (f a))
    exact ⟨r, tendsto_nhds_of_eventually_eq (show {x | g x = r} ∈ map f (u : Filter A) from hr)⟩
  obtain ⟨x, hx⟩ := hr.exists_tendsto_of_realcompactSpace continuous_id
  exact ⟨x, hx.comp (tendsto_map : Tendsto f (u : Filter A) (map f (u : Filter A)))⟩

/-- Hereditary realcompactness rules out a free countably complete ultrafilter. -/
theorem belowMeasurable_of_hereditarilyRealcompact [h : HereditarilyRealcompactSpace X] :
    BelowMeasurable X := by
  classical
  have : RealcompactSpace X := realcompact_of_hereditary
  have : T2Space X := RealcompactSpace.isClosedEmbedding_realEvaluation.isEmbedding.t2Space
  constructor
  intro u hu
  obtain ⟨x, hx⟩ := countablyComplete_limit u hu (id : X → X)
  refine ⟨x, ?_⟩
  by_contra hnot
  let s := ({x} : Set X)ᶜ
  have hs : s ∈ (u : Filter X) := Ultrafilter.compl_mem_iff_notMem.mpr hnot
  obtain ⟨z, hz⟩ := Filter.nonempty_of_mem hs
  let f : X → s := fun y ↦ if hy : y ∈ s then ⟨y, hy⟩ else ⟨z, hz⟩
  have : RealcompactSpace s := h.out s
  obtain ⟨y, hy⟩ := countablyComplete_limit u hu f
  have ht : Tendsto id (u : Filter X) (𝓝 (y : X)) := by
    apply ((continuous_subtypeVal.tendsto y).comp hy).congr'
    filter_upwards [hs] with w hw
    simp only [Function.comp_apply, f, dite_eq_left hw, id_eq]
  exact y.property (tendsto_nhds_unique ht hx)

end TopologyByExample
