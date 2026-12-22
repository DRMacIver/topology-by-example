/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianEnds
public import TopologyByExample.Theorems.ArtinianExtensions
public import TopologyByExample.Theorems.ArtinianDeformationUnit
import all TopologyByExample.Theorems.PointedContractionLaws
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Replacing two poles by open-ended summands

A generic point in each of two upper summands gives a deformation retraction
onto the two-pole extension. A focal point below suffices for contractions
relative to every point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.ArtinianEnds.End

universe u

open ContinuousMap TwoPoleExtension PointedContractions

variable {X T Y : Type u} [TopologicalSpace X] [TopologicalSpace T] [TopologicalSpace Y]

private theorem continuous_pair {X T Y : Type*} [TopologicalSpace X] [TopologicalSpace T]
    [TopologicalSpace Y] {f : End X T → Y} (hl : Continuous (f ∘ low))
    (hh : Continuous (f ∘ high)) (hf : ∀ x t, f (low x) ⤳ f (high t)) :
    Continuous f := continuous_def.mpr fun _ h ↦
  ⟨h.preimage hl, h.preimage hh, fun t ht x ↦ (hf x t).mem_open h ht⟩

/-- Two upper summands above a common equator. -/
abbrev FreePoles (X T : Type u) := End X (T ⊕ T)

private def toPoles : C(FreePoles X T, TwoPoleExtension X) where
  toFun
    | low x => base x
    | high (.inl _) => pole false
    | high (.inr _) => pole true
  continuous_toFun := by
    refine continuous_pair openEmbedding.continuous
      (continuous_sum_dom.mpr ⟨continuous_const, continuous_const⟩) ?_
    rintro x (t | t)
    · exact specializes_iff_forall_open.mpr fun _ h hh ↦ h.2 _ hh x
    exact specializes_iff_forall_open.mpr fun _ h hh ↦ h.2 _ hh x

private def fromPoles (b : T) : C(TwoPoleExtension X, FreePoles X T) where
  toFun
    | base x => low x
    | pole false => high (.inl b)
    | pole true => high (.inr b)
  continuous_toFun := by
    refine continuous_def.mpr fun _ h ↦ ⟨h.1, ?_⟩
    rintro (_ | _) hh x
    · exact h.2.2 _ hh x
    exact h.2.2 _ hh x

/-- Each upper summand retracts onto its generic point. -/
theorem pole_retraction {b : T} (hb : ∀ t, b ⤳ t) :
    ∃ (r : C(FreePoles X T, TwoPoleExtension X)) (i : C(TwoPoleExtension X, FreePoles X T)),
      (∀ x, r (i x) = x) ∧ (ContinuousMap.id _).Homotopic (i.comp r) := by
  refine ⟨toPoles, fromPoles b, ?_, ?_⟩
  · rintro (x | (_ | _)) <;> rfl
  apply Homotopic.symm
  apply SpecializationContractions.homotopic_of_specializes
  rintro (x | (t | t))
  · exact specializes_rfl
  · exact high_spec.mpr ((hb t).map continuous_inl)
  exact high_spec.mpr ((hb t).map continuous_inr)

private def collapseHigh {b : X} (hb : ∀ x, x ⤳ b) : C(End X T, X) where
  toFun
    | low x => x
    | high _ => b
  continuous_toFun := continuous_pair continuous_id continuous_const (fun x _ ↦ hb x)

private def collapseLow : C(End X T, End Unit T) where
  toFun
    | low _ => low ()
    | high t => high t
  continuous_toFun := continuous_pair continuous_const high_closed.continuous
    (fun _ _ ↦ across _ _)

private def includeHigh (b : X) : C(End Unit T, End X T) where
  toFun
    | low _ => low b
    | high t => high t
  continuous_toFun := continuous_pair continuous_const high_closed.continuous
    (fun _ _ ↦ across _ _)

/-- The ordered sum over an Artinian space with a focal point contracts
relative to each of its points, with arbitrary upper summand. -/
theorem pointed_of_focal [ArtinianSpace X] {b : X} (hb : ∀ x, x ⤳ b) (z : End X T) :
    HomotopicRel (ContinuousMap.id _) (ContinuousMap.const _ z) {z} := by
  cases z with
  | low x =>
    let i : C(X, End X T) := ⟨low, low_open.continuous⟩
    have : UltraconnectedSpace X := ultraconnectedSpace_iff_exists_specializes.mpr
      fun y w ↦ ⟨b, hb y, hb w⟩
    apply ArtinianSpace.lift_pointed (collapseHigh hb) i (fun _ ↦ rfl)
      (D := {i x}) _ x (mem_singleton _) (ArtinianSpace.pointed_ultraconnected _)
    apply HomotopicRel.symm
    refine relative_of_specializes _ ?_ rfl
    rintro (y | t)
    · exact specializes_rfl
    exact across _ _
  | high t =>
    have : HasGenericPoint (End Unit T) :=
      ⟨low (), by rintro (⟨⟩ | u) <;> first | exact specializes_rfl | exact across _ _⟩
    apply ArtinianSpace.lift_pointed collapseLow (includeHigh b)
      (by rintro (⟨⟩ | u) <;> rfl)
      (D := {high t}) _ (high t) (mem_singleton _) (of_generic _)
    refine relative_of_specializes _ ?_ rfl
    rintro (x | u)
    · exact low_spec.mpr (hb _)
    exact specializes_rfl

end TopologyByExample.ArtinianEnds.End
