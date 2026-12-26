/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Homotopy.Path

/-!
# Homotopies on domains with at most one nonisolated point

A contraction of a neighbourhood of the image of the exceptional point
extends along the entire map when the target is path connected. All points
outside that neighbourhood can be moved independently.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology ContinuousMap
open scoped unitInterval

namespace TopologyByExample

/-- A map to a path-connected space from a domain whose points other
than a specified one are isolated is null-homotopic if a neighbourhood
of the image of that point contracts in the target. -/
theorem nullhomotopic_of_isolated_elsewhere {D X : Type*} [TopologicalSpace D]
    [TopologicalSpace X] [PathConnectedSpace X] (f : C(D, X)) (p : D)
    (hp : ∀ d, d ≠ p → IsOpen ({d} : Set D)) {V : Set X} (hv : V ∈ 𝓝 (f p))
    (hc : (subtypeVal V).Nullhomotopic) : f.Nullhomotopic := by
  classical
  obtain ⟨a, ⟨H⟩⟩ := hc
  let P (d : D) : Path (f d) a :=
    if hd : f d ∈ V then H.evalAt ⟨f d, hd⟩ else PathConnectedSpace.somePath (f d) a
  let F (q : I × D) := P q.2 q.1
  refine ⟨a, ⟨{
    toFun := F
    continuous_toFun := ?_
    map_zero_left := fun x ↦ (P x).source
    map_one_left := fun x ↦ (P x).target }⟩⟩
  let W := {q : I × D | f q.2 ∈ V}
  have hw : ContinuousOn F W := by
    let g (q : W) : I × V := (q.val.1, ⟨f q.val.2, q.property⟩)
    have hg : Continuous g := (continuous_fst.comp continuous_subtypeVal).prodMk
      ((f.continuous.comp (continuous_snd.comp continuous_subtypeVal)).subtype_mk _)
    have he : W.domRestrict F = H ∘ g := by
      funext q
      change P q.val.2 q.val.1 = _
      unfold P
      erw [dite_eq_left (show f q.val.2 ∈ V from q.property)]
      rfl
    rw [continuousOn_iff_continuous_domRestrict, he]
    exact H.continuous.comp hg
  rw [continuous_iff_continuousAt]
  rintro ⟨t, d⟩
  by_cases hd : d = p
  · subst d
    exact hw.continuousAt ((f.continuous.comp continuous_snd).continuousAt.preimage_mem_nhds hv)
  apply ((P d).continuous.comp (continuous_fst (Y := D))).continuousAt.congr_of_eventuallyEq
  filter_upwards [continuousAt_snd.preimage_mem_nhds ((hp d hd).mem_nhds rfl)] with q hq
  change q.2 = d at hq
  change P q.2 q.1 = P d q.1
  rw [hq]

end TopologyByExample
