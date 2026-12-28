/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Michael
public import Mathlib.Analysis.Convex.Topology
import Mathlib.Tactic.Linarith

/-!
# Uniform extension estimates from retractions of convex sets

A bound on the displacement of a retraction near the target gives
uniform diameter bounds for extensions. It suffices to extend a
map inside the closed convex hull of its image before retracting.
The same estimate applies separately on the faces of a simplicial
complex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A retraction of a closed convex set with a bound on the square
of the displacement in terms of the distance to the retract. -/
structure ControlledRetraction (S : Set E) where
  /-- Ambient convex set. -/
  carrier : Set E
  /-- Convexity of the ambient set. -/
  convex : Convex ℝ carrier
  /-- Closedness of the ambient set. -/
  closed : IsClosed carrier
  /-- The ambient set contains the target. -/
  subset : S ⊆ carrier
  /-- An ambient function realizing the retraction. -/
  r : E → E
  /-- Continuity of the ambient function. -/
  continuous : Continuous r
  /-- The image of the ambient set lies in the target. -/
  mapsTo : MapsTo r carrier S
  /-- Points in the target are fixed. -/
  fixes : EqOn r id S
  /-- Quadratic displacement estimate. -/
  move : ∀ z ∈ carrier, ∀ y ∈ S, dist (r z) z ^ 2 ≤ 2 * dist z y

namespace ControlledRetraction

variable {S : Set E}

/-- The singleton is a trivial retract of itself. -/
@[simps]
def singleton (y : E) : ControlledRetraction {y} where
  carrier := {y}
  convex := convex_singleton _
  closed := isClosed_singleton
  subset := Subset.rfl
  r := id
  continuous := continuous_id
  mapsTo := mapsTo_id _
  fixes := fun _ _ ↦ rfl
  move := by simp

/-- The same tolerance works for all the retractions. -/
def tolerance (ε : ℝ) := min (ε / 8) ((ε / 8) ^ 2 / 2)

theorem tolerance_pos {ε : ℝ} (h : 0 < ε) : 0 < tolerance ε := by
  unfold tolerance
  positivity

variable (R : ControlledRetraction S)

theorem hull_subset {A : Set E} (h : A ⊆ S) :
    closedConvexHull ℝ A ⊆ R.carrier :=
  closedConvexHull_min (h.trans R.subset) R.convex R.closed

/-- The image after retraction of the closed convex hull of a
small part of the target has the prescribed diameter bound. -/
theorem dist_lt_of_mem_hull {ε : ℝ} (hp : 0 < ε) {A : Set E}
    (ha : A.Nonempty) (hs : A ⊆ S)
    (hd : ∀ x ∈ A, ∀ y ∈ A, dist x y < tolerance ε)
    {x y : E} (hx : x ∈ closedConvexHull ℝ A) (hy : y ∈ closedConvexHull ℝ A) :
    dist (R.r x) (R.r y) < ε := by
  obtain ⟨a, ha⟩ := ha
  have hsub : closedConvexHull ℝ A ⊆ closedBall a (tolerance ε) :=
    closedConvexHull_min (fun z hz ↦ mem_closedBall.mpr (hd z hz a ha).le)
      (convex_closedBall _ _) isClosed_closedBall
  have h (z) (hz : z ∈ closedConvexHull ℝ A) : dist (R.r z) a ≤ ε / 4 := by
    have hza := mem_closedBall.mp (hsub hz)
    have hm := R.move _ (R.hull_subset hs hz) a (hs ha)
    have hl : dist (R.r z) z ≤ ε / 8 := by
      have := hza.trans (min_le_right _ _)
      nlinarith
    exact (dist_triangle _ z _).trans (by linarith [hza.trans (min_le_left _ _)])
  exact (dist_triangle_right _ _ a).trans_lt (by linarith [h x hx, h y hy])

variable {X : Type*} [TopologicalSpace X] [ParacompactSpace X] [T2Space X]
  [CompleteSpace E] {A : Set X} {g : A → E}

include R

/-- Extend into the target by first extending into its convex carrier. -/
theorem exists_extension (hn : S.Nonempty) (ha : IsClosed A)
    (hg : Continuous g) (hs : ∀ a, g a ∈ S) :
    ∃ f : X → E, Continuous f ∧ (∀ x, f x ∈ S) ∧ ∀ a : A, f a.val = g a := by
  obtain ⟨f, hf, hm, he⟩ := exists_selection_extension
    (φ := fun _ ↦ R.carrier) LowerHemicontinuous.const (fun _ ↦ hn.mono R.subset)
    (fun _ ↦ R.convex) (fun _ ↦ R.closed) ha hg (fun a ↦ R.subset (hs a))
  exact ⟨R.r ∘ f, R.continuous.comp hf, fun x ↦ R.mapsTo (hm x),
    fun a ↦ (congrArg R.r (he a)).trans (R.fixes (hs a))⟩

/-- An extension with uniform diameter control, even when the
domain of the original map is empty. -/
theorem exists_small_extension (hn : S.Nonempty) (ha : IsClosed A)
    (hg : Continuous g) (hs : ∀ a, g a ∈ S)
    {ε : ℝ} (hp : 0 < ε) (hd : ∀ x y, dist (g x) (g y) < tolerance ε) :
    ∃ f : X → E, Continuous f ∧ (∀ x, f x ∈ S) ∧
      (∀ x y, dist (f x) (f y) < ε) ∧ ∀ a : A, f a.val = g a := by
  rcases isEmpty_or_nonempty A with he | he
  · obtain ⟨a, ha⟩ := hn
    exact ⟨fun _ ↦ a, continuous_const, fun _ ↦ ha, fun _ _ ↦ by simpa using hp,
      fun b ↦ isEmptyElim b⟩
  have hsub : range g ⊆ S := range_subset_iff.mpr hs
  have hne : (range g).Nonempty := range_nonempty _
  obtain ⟨f, hf, hm, he⟩ := exists_selection_extension
    (φ := fun _ ↦ closedConvexHull ℝ (range g)) LowerHemicontinuous.const
    (fun _ ↦ hne.mono subset_closedConvexHull)
    (fun _ ↦ convex_closedConvexHull) (fun _ ↦ isClosed_closedConvexHull) ha hg
    (fun a ↦ subset_closedConvexHull (mem_range_self a))
  refine ⟨R.r ∘ f, R.continuous.comp hf, fun x ↦ R.mapsTo (R.hull_subset hsub (hm x)),
    fun x y ↦ R.dist_lt_of_mem_hull hp hne hsub ?_ (hm x) (hm y),
    fun a ↦ (congrArg R.r (he a)).trans (R.fixes (hs a))⟩
  rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
  exact hd a b

end ControlledRetraction

end TopologyByExample.Banach
