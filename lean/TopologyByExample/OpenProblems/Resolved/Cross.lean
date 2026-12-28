/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FrBCurveSpace
public import TopologyByExample.OpenProblems.Resolved.Halves
import TopologyByExample.OpenProblems.Resolved.CurveMoves
import TopologyByExample.Theorems.HahnMazurkiewicz
import TopologyByExample.OpenProblems.Resolved.CurveFacts
import Mathlib.Tactic

/-!
# Two crossing loops

On the homogeneous curve of finite graphs there are two maps to the circle with disjoint supports
and two loops at a common base point. The first map is trivial on the first loop and has a turn on
the second one, and the second map has a turn on the first loop.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved

namespace EvenCovers

/-- The turn of a map along a path depends only on the composition. -/
theorem turn_congr {Z Z' : Type*} [TopologicalSpace Z] [TopologicalSpace Z'] {x y : Z} {x' y' : Z'}
    (f : C(Z, T)) (f' : C(Z', T)) (p : Path x y) (p' : Path x' y')
    (h : ∀ t, f (p t) = f' (p' t)) : turn f p = turn f' p' := by
  obtain ⟨a, ha⟩ := exists_two (f x)
  have h1 (t : I) := two_add_half f p ha t
  rw [turn_eq f p (s := fun t ↦ a + half f p t) (by fun_prop) h1,
    turn_eq f' p' (s := fun t ↦ a + half f p t) (by fun_prop) fun t ↦ (h1 t).trans (h t)]

/-- If a map has no half on an open path connected set, then it has a turn along a loop there. -/
theorem exists_loop {Y : Type*} [TopologicalSpace Y] [LocallyPathConnectedSpace Y] {G A : Set Y}
    (hG : IsOpen G) (hGp : IsPathConnected G) (hA : A ⊆ G) (a : C(Y, T))
    (h : ¬ ∃ s : Y → T, ContinuousOn s A ∧ ∀ x ∈ A, 2 • s x = a x) {o : Y} (ho : o ∈ G) :
    ∃ p : Path o o, (∀ t, p t ∈ G) ∧ turn a p ≠ 0 := by
  classical
  by_contra! hcon
  have := isPathConnected_iff_pathConnectedSpace.1 hGp
  have := hG.locallyPathConnectedSpace
  obtain ⟨s, hs⟩ := exists_half (a.comp ⟨Subtype.val, continuous_subtypeVal⟩) (⟨o, ho⟩ : G)
    fun p ↦ hcon (p.map continuous_subtypeVal) fun t ↦ (p t).property
  let s' (x : Y) : T := if hx : x ∈ G then s ⟨x, hx⟩ else 0
  have hs' (x : G) : s' x = s x := dite_eq_left x.property
  refine h ⟨s', ?_, fun x hx ↦ ?_⟩
  · refine ContinuousOn.mono ?_ hA
    rw [continuousOn_iff_continuous_domRestrict]
    exact s.continuous.congr fun x ↦ (hs' x).symm
  · exact (congrArg (2 • ·) (hs' ⟨x, hA hx⟩)).trans (hs ⟨x, hA hx⟩)

end EvenCovers

namespace GraphCurve

open EvenCovers

/-- The curve is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace Curve := by
  let := metrizableSpaceMetric Curve
  have := Peano.locallyInjectivelyPathConnectedSpace (X := Curve)
  infer_instance

/-- Two maps with disjoint supports and two loops which detect them. -/
theorem exists_loops : ∃ (φ a : C(Curve, T)) (o : Curve) (α β : Path o o),
    (∀ x, φ x = 0 ∨ a x = 0) ∧ (∀ t, φ (α t) = 0) ∧ turn a α ≠ 0 ∧ turn φ β ≠ 0 := by
  have := locallyPathConnectedSpace
  obtain ⟨φ, a, A, O, hO, hAO, hA, ⟨o, ho⟩, hφ, ha, ha', hφ'⟩ := exists_pair
  let G := connectedComponentIn O o
  have hG : IsOpen G := hO.connectedComponentIn
  have hGp : IsPathConnected G := by
    rw [← hG.isConnected_iff_isPathConnected]
    exact isConnected_connectedComponentIn_iff.2 (hAO ho)
  have hAG : A ⊆ G := hA.subset_connectedComponentIn ho hAO
  obtain ⟨α, hα, hα'⟩ := exists_loop hG hGp hAG a ha' (hAG ho)
  have huniv : IsPathConnected (univ : Set Curve) := by
    rw [← isOpen_univ.isConnected_iff_isPathConnected]
    exact isConnected_univ
  obtain ⟨β, -, hβ⟩ := exists_loop (A := univ) isOpen_univ huniv subset_rfl φ
    (fun ⟨s, hs, hs'⟩ ↦ hφ' ⟨⟨s, continuousOn_univ.1 hs⟩, fun x ↦ hs' x trivial⟩) (mem_univ o)
  refine ⟨φ, a, o, α, β, fun x ↦ ?_, fun t ↦ hφ _ (connectedComponentIn_subset _ _ (hα t)), hα', hβ⟩
  by_cases hx : x ∈ A
  · exact Or.inl (hφ x (hAO hx))
  · exact Or.inr (ha x hx)

end GraphCurve

end TopologyByExample.OpenProblems.Resolved
