/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianExtensions
import TopologyByExample.Operators.TwoPoleTransfers
import TopologyByExample.Theorems.SpecializationContractions
import Mathlib.Tactic.TypeStar

/-!
# A finite model at two marked poles

Adding two incomparable upper bounds to a space with a least point
gives a three-point strong deformation retract. The poles alone cannot
be the image of a retraction, since they have a common lower bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.TwoPoleExtension

variable {X : Type*} [TopologicalSpace X]

/-- The intersection of the two principal neighbourhoods consists of the original points. -/
theorem common_lower_poles (x : TwoPoleExtension X) :
    (∀ b, x ⤳ pole b) ↔ x ∈ range base := by
  constructor
  · intro h
    cases x with
    | base a => exact mem_range_self a
    | pole c =>
      have he := specializes_iff_mem_closure.mp (h (!c))
      rw [(isClosed_singleton_pole c).closure_eq, mem_singleton_iff, pole.injEq] at he
      cases c <;> contradiction
  rintro ⟨a, rfl⟩ b
  exact specializes_iff_forall_open.mpr fun U hU hp ↦ hU.2 b hp a

/-- A continuous map that fixes both marked poles must take the original points
to original points, so none can retract a nonempty base onto just the poles. -/
theorem maps_base_of_fixes_poles (f : C(TwoPoleExtension X, TwoPoleExtension X))
    (hf : ∀ b, f (pole b) = pole b) (a : X) : f (base a) ∈ range base := by
  apply (common_lower_poles _).mp
  intro b
  rw [← hf b]
  exact ((common_lower_poles _).mpr (mem_range_self a) b).map f.continuous

/-- If the original space has a least point, retain just that point and the poles.
The deformation fixes all three points throughout. -/
theorem pole_deformation (a : X) (ha : ∀ x, a ⤳ x) :
    ∃ f : C(TwoPoleExtension X, TwoPoleExtension X),
      (∀ x, f (base x) = base a) ∧ (∀ b, f (pole b) = pole b) ∧
      (∀ x, f x ⤳ x) ∧ (ContinuousMap.id _).HomotopicRel f (insert (base a) (range pole)) := by
  classical
  let g : TwoPoleExtension X → TwoPoleExtension X
    | base _ => base a
    | pole b => pole b
  have hc : Continuous g := by
    apply continuous_def.mpr
    intro U hU
    refine ⟨?_, fun b hb _ ↦ hU.2 b hb a⟩
    exact (show Continuous (g ∘ base) from continuous_const).isOpen_preimage _ hU
  let f : C(TwoPoleExtension X, TwoPoleExtension X) := ⟨g, hc⟩
  have h (x) : f x ⤳ x := by
    cases x with
    | base y => exact (ha y).map openEmbedding.continuous
    | pole b => exact specializes_rfl
  let S : Set (I × TwoPoleExtension X) := Prod.fst ⁻¹' ({0} : Set I)
  have hs : IsClosed S := isClosed_singleton.preimage continuous_fst
  refine ⟨f, fun _ ↦ rfl, fun _ ↦ rfl, h, ⟨{
    toFun := S.piecewise Prod.snd (f ∘ Prod.snd)
    continuous_toFun := hs.continuous_piecewise_of_specializes continuous_snd
      (f.continuous.comp continuous_snd) (fun p ↦ h p.2)
    map_zero_left := fun x ↦ by simp [S, Set.piecewise]
    map_one_left := fun x ↦ by simp [S, Set.piecewise]
    prop' := ?_ }⟩⟩
  rintro t x (rfl | ⟨b, rfl⟩) <;> simp [Set.piecewise, f, g]

end TopologyByExample.TwoPoleExtension
