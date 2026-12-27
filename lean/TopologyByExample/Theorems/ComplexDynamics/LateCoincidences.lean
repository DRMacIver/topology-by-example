/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.HolomorphicCoincidences

/-!
# Late coincidences with holomorphic targets

Given a sequence of holomorphic functions and two moving targets,
a boundary point of the boundedness locus where both targets are
missed forces coincidences arbitrarily late, off the point itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample

/-- A boundary coincidence can be required to avoid any fixed
finite list of indices. -/
theorem exists_coincidence_outside_of_frontier_boundedLocus (hS : MLC.Near.Schottky)
    {ι : Type*} {F : ι → ℂ → ℂ} {a b : ℂ → ℂ} {x : ℂ}
    {U : Set ℂ} (hu : U ∈ 𝓝 x) (hd : ∀ i, DifferentiableOn ℂ (F i) U)
    (ha : DifferentiableOn ℂ a U) (hb : DifferentiableOn ℂ b U)
    (hsep : ∀ y ∈ U, b y ≠ a y)
    (hmiss : ∀ i, F i x ≠ a x ∧ F i x ≠ b x)
    (hx : x ∈ boundedLocus F) (hf : x ∈ frontier (boundedLocus F))
    {S : Set ι} (hs : S.Finite) :
    ∃ y ∈ U, y ≠ x ∧ ∃ i ∉ S, F i y = a y ∨ F i y = b y := by
  have hav : ∀ᶠ y in 𝓝 x, ∀ i ∈ S, F i y ≠ a y ∧ F i y ≠ b y := by
    refine (eventually_all_finite hs).mpr fun i _ ↦ ?_
    have h := (hd i).continuousOn.continuousAt hu
    exact ((h.ne_iff_eventually_ne (ha.continuousOn.continuousAt hu)).mp (hmiss i).1).and
      ((h.ne_iff_eventually_ne (hb.continuousOn.continuousAt hu)).mp (hmiss i).2)
  have h := mem_closure_of_frontier_boundedLocus (D := {y | ∃ i, F i y = a y ∨ F i y = b y})
    hS hu hd ha hb hsep (fun _ _ i he ↦ ⟨i, he⟩) hx hf
  obtain ⟨y, ⟨hy, hy'⟩, i, hi⟩ := mem_closure_iff_nhds.mp h _ (inter_mem hu hav)
  refine ⟨y, hy, ?_, i, fun h' ↦ not_or.mpr (hy' i h') hi, hi⟩
  rintro rfl
  exact not_or.mpr (hmiss i) hi

end TopologyByExample
