/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointStar
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.LocalProperties
public import Mathlib.Topology.AlexandrovDiscrete

/-!
# Separation and scatteredness of a star of pointed copies

An open set in one branch becomes open in the star upon adjoining the hub.
This both distinguishes branches and lifts relatively isolated points of
sets missing the hub.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.PointStar

variable {X : Type*}

/-- A star of a countable space is countable. -/
theorem countable [Countable X] : Countable (PointStar X) := by
  let f : Option ((ℕ × X) × X) → PointStar X
    | none => hub
    | some (i, x) => branch i x
  apply Function.Surjective.countable (f := f)
  rintro (_ | ⟨i, x⟩)
  · exact ⟨none, rfl⟩
  · exact ⟨some (i, x), rfl⟩

variable [TopologicalSpace X]

private theorem open_hub : IsOpen ({hub} : Set (PointStar X)) := by
  refine ⟨fun i ↦ ?_, fun _ _ ↦ rfl⟩
  simp [preimage]

/-- The hub is isolated independently of the original topology. -/
theorem isolated : HasIsolatedPoint (PointStar X) := ⟨hub, open_hub⟩

private theorem open_branch (i : ℕ × X) {U : Set X} (hu : IsOpen U) :
    IsOpen (insert hub (branch i '' U)) := by
  refine ⟨fun j ↦ ?_, fun _ _ ↦ mem_insert _ _⟩
  by_cases h : i = j
  · subst j
    simpa [preimage] using hu
  · simp [preimage, h]

/-- The hub and the branches are distinguished by open sets. -/
theorem t0 [T0Space X] : T0Space (PointStar X) := by
  apply (t0Space_iff_inseparable _).mpr
  rintro (_ | ⟨i, x⟩) (_ | ⟨j, y⟩) h
  · rfl
  · exact ((inseparable_iff_forall_isOpen.mp h _ open_hub).mp rfl).symm
  · exact (inseparable_iff_forall_isOpen.mp h _ open_hub).mpr rfl
  · have he : i = j := by
      have h' := (inseparable_iff_forall_isOpen.mp h _ (open_branch i isOpen_univ)).mp
        (Or.inr (mem_image_of_mem _ (mem_univ x)))
      simpa using h'
    subst j
    apply congrArg (branch i)
    apply (t0Space_iff_inseparable _).mp inferInstance
    refine inseparable_iff_forall_isOpen.mpr fun U hu ↦ ?_
    simpa using inseparable_iff_forall_isOpen.mp h _ (open_branch i hu)

/-- The trace conditions and the condition at each marked point are
preserved by arbitrary intersections of open sets. -/
theorem alexandrov [AlexandrovDiscrete X] : AlexandrovDiscrete (PointStar X) := by
  constructor
  intro S hs
  refine ⟨fun i ↦ ?_, fun i h U hu ↦ (hs U hu).2 i (h U hu)⟩
  rw [preimage_sInter]
  exact isOpen_iInter₂ fun U hu ↦ (hs U hu).1 i

/-- In a subset missing the hub, isolate a point on a single branch. -/
theorem scattered [ScatteredSpace X] : ScatteredSpace (PointStar X) := by
  apply scatteredSpace_iff_exists_isolated.mpr
  intro S hs
  by_cases hh : hub ∈ S
  · exact ⟨hub, hh, _, open_hub.mem_nhds rfl, inter_subset_left⟩
  obtain ⟨(_ | ⟨i, x⟩), hx⟩ := hs
  · exact (hh hx).elim
  obtain ⟨y, hy, U, hu, hU⟩ :=
    ScatteredSpace.exists_isolated (s := branch i ⁻¹' S) ⟨x, hx⟩
  obtain ⟨V, hv, ho, hy'⟩ := mem_nhds_iff.mp hu
  refine ⟨branch i y, hy, _, (open_branch i ho).mem_nhds
    (Or.inr (mem_image_of_mem _ hy')), ?_⟩
  rintro _ ⟨rfl | ⟨z, hz, rfl⟩, hs⟩
  · exact (hh hs).elim
  · exact congrArg (branch i) (show z = y from hU ⟨hv hz, hs⟩)

/-- At a branch point use the whole branch together with the hub. -/
theorem locallyFinite [Finite X] : LocallyFiniteSpace (PointStar X) := by
  constructor
  rintro (_ | ⟨i, x⟩)
  · exact ⟨_, open_hub.mem_nhds rfl, finite_singleton _⟩
  · exact ⟨_, (open_branch i isOpen_univ).mem_nhds
      (mem_insert_of_mem _ (mem_image_of_mem _ (mem_univ x))),
      (finite_univ.image (branch i)).insert hub⟩

end TopologyByExample.PointStar
