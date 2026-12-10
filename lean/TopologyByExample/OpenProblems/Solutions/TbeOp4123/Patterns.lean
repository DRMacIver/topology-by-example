/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2247.Window

/-!
# Finite open tests in a Wijsman π-base

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4123

open Set Filter Topology TopologicalSpace Function

noncomputable section

open QagtPartQ2 TbeOp2247 Metric

variable {X : Type} [MetricSpace X]

/-- The Wijsman topology on the hyperspace, used locally in this file. -/
local instance instWijsmanPatterns : TopologicalSpace (VietorisHyperspace X) :=
  wijsmanTopology X

/-- A π-base consists of nonempty opens and refines every nonempty open. -/
@[expose] def PiBase {Z : Type} [TopologicalSpace Z] (G : Set (Set Z)) : Prop :=
  (∀ P ∈ G, IsOpen P ∧ P.Nonempty) ∧
    ∀ U : Set Z, IsOpen U → U.Nonempty → ∃ P ∈ G, P ⊆ U

/-- A finite set obtained by selecting one point at each index. -/
@[expose] def finiteTuple {J : Type} [Finite J] [Nonempty J] (f : J → X) : VietorisHyperspace X :=
  ⟨range f, (finite_range _).isClosed, range_nonempty _⟩

private theorem continuous_tuple {J : Type} [Finite J] [Nonempty J] :
    Continuous (finiteTuple (X := X) (J := J)) := by
  classical
  let := Fintype.ofFinite J
  apply continuous_induced_rng.mpr
  apply continuous_pi
  intro y
  have h := Continuous.finset_inf'_apply (s := (Finset.univ : Finset J)) Finset.univ_nonempty
    (f := fun i (p : J → X) ↦ dist y (p i)) (fun i _ ↦ continuous_const.dist (continuous_apply i))
  apply h.congr
  intro p
  change Finset.univ.inf' _ (fun i ↦ dist y (p i)) = sInf (dist y '' range p)
  rw [((isGLB_infDist (range_nonempty p)).csInf_eq ((range_nonempty p).image _))]
  apply le_antisymm
  · apply (le_infDist (range_nonempty p)).mpr
    rintro _ ⟨i, rfl⟩
    exact Finset.inf'_le _ (Finset.mem_univ i)
  · exact Finset.le_inf' _ _ fun i _ ↦ infDist_le_dist_of_mem (mem_range_self i)

/-- Finite open tests from a prescribed π-base. -/
structure Pattern (X : Type) [MetricSpace X] (G : Set (Set X)) where
  /-- The prescribed tests. -/
  parts : Finset (Set X)
  /-- At least one test is imposed. -/
  inhabited : parts.Nonempty
  /-- Each test is from the prescribed family. -/
  fromBase : ∀ P ∈ parts, P ∈ G
  /-- The corresponding hyperspace open set. -/
  target : Set (VietorisHyperspace X)
  /-- It is open and nonempty. -/
  proper : IsOpen[wijsmanTopology X] target ∧ target.Nonempty
  /-- Each member must meet all tests. -/
  hits : ∀ F ∈ target, ∀ P ∈ parts, (F.val ∩ P).Nonempty
  /-- Arbitrary choices of points in the parts are permitted if every test is hit. -/
  free : ∀ F : VietorisHyperspace X, (∀ x ∈ F.val, ∃ P ∈ parts, x ∈ P) →
    (∀ P ∈ parts, (F.val ∩ P).Nonempty) → F ∈ target

/-- Every nonempty Wijsman open contains an independent pattern from any π-base. -/
theorem pattern_inside {G : Set (Set X)} (hG : PiBase G) {U : Set (VietorisHyperspace X)}
    (ho : IsOpen U) (hne : U.Nonempty) : ∃ p : Pattern X G, p.target ⊆ U := by
  classical
  obtain ⟨A, ha⟩ := hne
  let w := (window_exists ho ha).some
  let J := ↥w.needs
  choose y hy hyo using fun i : J ↦ (w.tests i i.property).2
  choose P hP hsub using fun i : J ↦ hG.2 (i.val ∩ w.room)
    ((w.tests i i.property).1.inter w.room_nhds.1) ⟨y i, hyo i, w.room_nhds.2 (hy i)⟩
  let B := Finset.univ.image P
  let W := w.lower ∩ ⋂ i : J, {F : VietorisHyperspace X | (F.val ∩ P i).Nonempty}
  have hmem (i : J) : P i ∈ B := Finset.mem_image_of_mem _ (Finset.mem_univ i)
  have free (F : VietorisHyperspace X) (hb : ∀ x ∈ F.val, ∃ S ∈ B, x ∈ S)
      (ht : ∀ S ∈ B, (F.val ∩ S).Nonempty) : F ∈ W := by
    refine ⟨w.free F ?_, mem_iInter.mpr fun i ↦ ht _ (hmem i)⟩
    intro x hx
    obtain ⟨S, hS, hxs⟩ := hb x hx
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hS
    exact (hsub i hxs).2
  let : Nonempty J := w.inhabited.to_subtype
  choose z hz using fun i : J ↦ (hG.1 _ (hP i)).2
  refine ⟨⟨B, Finset.univ_nonempty.image _, ?_, W, ⟨?_, ?_⟩, ?_, free⟩, ?_⟩
  · intro S hS
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hS
    exact hP i
  · exact w.neighborhood.1.inter (isOpen_iInter_of_finite fun i ↦ open_hits (hG.1 _ (hP i)).1)
  · refine ⟨finiteTuple z, free _ ?_ ?_⟩
    · rintro _ ⟨i, rfl⟩
      exact ⟨_, hmem i, hz i⟩
    · intro S hS
      obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hS
      exact ⟨z i, mem_range_self i, hz i⟩
  · intro F hF S hS
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hS
    exact mem_iInter.mp hF.2 i
  · intro F hF
    apply w.capture F (w.inside F hF.1)
    intro S hS
    let i : J := ⟨S, hS⟩
    obtain ⟨z, hz, hzi⟩ := mem_iInter.mp hF.2 i
    exact ⟨z, hz, (hsub i hzi).1⟩

/-- Forcing a hit throughout the closure of a pattern encloses a whole closed test. -/
theorem force_closure {G : Set (Set X)} (p : Pattern X G) (S : Set X)
    (h : ∀ F ∈ closure p.target, (F.val ∩ S).Nonempty) :
    ∃ P ∈ p.parts, closure P ⊆ S := by
  classical
  by_contra! hn
  let J := ↥p.parts
  let : Nonempty J := p.inhabited.to_subtype
  choose z hz hzS using fun i : J ↦ not_subset.mp (hn i.val i.property)
  let T : Set (J → X) := Set.pi univ fun i ↦ i.val
  have hcl : z ∈ closure T := mem_closure_pi.mpr fun i _ ↦ hz i
  have hsub : finiteTuple '' T ⊆ p.target := by
    rintro _ ⟨v, hv, rfl⟩
    refine p.free _ ?_ ?_
    · rintro _ ⟨i, rfl⟩
      exact ⟨i, i.property, hv i trivial⟩
    · intro P hP
      let i : J := ⟨P, hP⟩
      exact ⟨v i, mem_range_self i, hv i trivial⟩
  have hF := (closure_mono hsub) (image_closure_subset_closure_image continuous_tuple ⟨z, hcl, rfl⟩)
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := h (finiteTuple z) hF
  exact hzS i hi

end

end TopologyByExample.OpenProblems.Solutions.TbeOp4123

