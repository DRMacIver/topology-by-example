/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChartDiagonal.Consequences

/-!
# The chart and projection statements

These formulations keep the two uses of the continuum hypothesis
separate from the closure tests. A single enumeration plan suffices
for both levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

open NormalSurface SpecialAronszajn Cardinal

/-- The surface coordinates and the late closure test can be chosen
for any given enumeration of the reals by countable ordinals. -/
theorem surface (h : (𝔠 : Cardinal.{0}) = ℵ₁) (a : Stage ≃ ℝ) :
    ∃ e : Plan, e.rank = a.symm ∧
      letI := e.space
      Continuous collapse ∧ (∀ i, Continuous (e.row i).z ∧
        (e.row i).domain = e.seen i ∧
        IsEmbedding ((e.row i).coord ∘ (Subtype.val : (e.row i).domain → Point))) ∧
        ∀ D : Set Point, D.Countable → ∃ i, ∀ p ∉ (e.row i).domain,
          collapse p ∈ closure (collapse '' D) → p ∈ closure D := by
  let e : Plan := ⟨a.symm, (seed h).seq⟩
  let _ := e.space
  exact ⟨e, rfl, e.continuous_collapse rfl, fun i ↦
    ⟨e.continuous_height rfl i, (e.entry i).domain, e.coord_embedding rfl i⟩, e.late rfl⟩

/-- For any such surface plan there are compatible translations
satisfying both the local estimates and the lifted closure test. -/
theorem translations (e : Plan) :
    letI := e.space
    ∃ A : Atlas e, (∀ i, ∀ p ∈ (e.row i).domain, SteepAt (A.g i) p) ∧
      letI := (A.bundle rfl).space
      ∀ D : Set (Total Point), D.Countable → ∃ i, ∀ p : Total Point,
        p.base ∉ (e.row i).domain → forget p ∈ closure (forget '' D) → p ∈ closure D := by
  let _ := e.space
  obtain ⟨A⟩ := atlas (e := e) rfl
  let _ := (A.bundle rfl).space
  exact ⟨A, fun i ↦ (A.ready i).steep, A.late rfl rfl⟩

/-- The four coordinates associated with a chart. -/
def observe (h : (𝔠 : Cardinal.{0}) = ℵ₁) (i : Stage) (p : Space h) :=
  letI := (seed h).space
  projection ((seed h).row i) ((family h).g i) p

/-- All projections are continuous, and every subset has its closure
computed by every sufficiently late projection. -/
theorem closure_test (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    (∀ i, Continuous (observe h i)) ∧
      ∀ B : Set (Space h), ∃ i, ∀ j ≥ i, closure B =
        observe h j ⁻¹' closure (observe h j '' B) := by
  have hc : ∀ i, Continuous (observe h i) :=
    @Atlas.continuous_projection (seed h).space (seed h) rfl (family h) (topology h) rfl
  have hd : Detects (observe h) :=
    @Atlas.detects (seed h).space (seed h) rfl (family h) (topology h) rfl
  refine ⟨hc, fun B ↦ ?_⟩
  obtain ⟨i, hi⟩ := hd B
  refine ⟨i, fun j hj ↦ Subset.antisymm ?_ (fun p hp ↦ hi j hj p hp)⟩
  exact (mapsTo_image (observe h j) B).closure (hc j)

end TopologyByExample.ChartDiagonal
