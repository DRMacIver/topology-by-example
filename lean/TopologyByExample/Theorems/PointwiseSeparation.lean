/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Theorems.GridProperties

/-!
# Separation by evaluation and constant functions

Evaluation separates distinct maps at a coordinate where they differ. Conversely, constant
maps embed the codomain whenever the domain is nonempty.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem eval_continuous (x : X) :
    Continuous (fun f : PointwiseFunctionSpace X Y ↦ f.toFun x) :=
  (continuous_apply x).comp isEmbedding_toFun.continuous

private theorem differ {f g : PointwiseFunctionSpace X Y} (h : f ≠ g) :
    ∃ x, f.toFun x ≠ g.toFun x :=
  not_forall.mp fun he ↦ h (isEmbedding_toFun.injective (funext he))

/-- Closed neighbourhoods separating two values pull back along evaluation. -/
theorem t25Space (_ : T25Space Y) : T25Space (PointwiseFunctionSpace X Y) where
  t2_5 f g h := by
    obtain ⟨x, hx⟩ := differ h
    exact (tendsto_lift'_closure_nhds (eval_continuous x) f).disjoint (T25Space.t2_5 hx)
      (tendsto_lift'_closure_nhds (eval_continuous x) g)

/-- Real-valued separators pull back along evaluation. -/
theorem functionallyHausdorffSpace (_ : FunctionallyHausdorffSpace Y) :
    FunctionallyHausdorffSpace (PointwiseFunctionSpace X Y) := by
  refine ⟨fun f g h ↦ ?_⟩
  obtain ⟨x, hx⟩ := differ h
  obtain ⟨u, hf, hg⟩ := FunctionallyHausdorffSpace.exists_continuousMap _ _ hx
  exact ⟨u.comp ⟨_, eval_continuous x⟩, hf, hg⟩

/-- The copy of the target consisting of all constant maps. -/
def constants (X : Type*) [TopologicalSpace X] (y : Y) : PointwiseFunctionSpace X Y :=
  ⟨ContinuousMap.const X y⟩

variable [Nonempty X]

/-- Evaluation at a fixed point gives a continuous left inverse to the constant map inclusion. -/
theorem isEmbedding_constants : IsEmbedding (constants X (Y := Y)) := by
  let x := Classical.arbitrary X
  have hc : Continuous (constants X (Y := Y)) :=
    continuous_induced_rng.mpr (continuous_pi fun _ ↦ continuous_id)
  exact IsEmbedding.of_leftInverse (fun _ ↦ rfl) (eval_continuous x) hc

/-- Constant functions reflect T₀ to the codomain. -/
theorem reflectT0Space (_ : T0Space (PointwiseFunctionSpace X Y)) :
    T0Space Y :=
  (isEmbedding_constants (X := X)).t0Space

/-- Constant functions reflect T₁ to the codomain. -/
theorem reflectT1Space (_ : T1Space (PointwiseFunctionSpace X Y)) :
    T1Space Y :=
  (isEmbedding_constants (X := X)).t1Space

/-- Constant functions reflect Hausdorffness to the codomain. -/
theorem reflectT2Space (_ : T2Space (PointwiseFunctionSpace X Y)) :
    T2Space Y :=
  (isEmbedding_constants (X := X)).t2Space

/-- Constant functions reflect the Urysohn property to the codomain. -/
theorem reflectT25Space (_ : T25Space (PointwiseFunctionSpace X Y)) :
    T25Space Y :=
  (isEmbedding_constants (X := X)).t25Space

/-- Constant functions reflect regularity to the codomain. -/
theorem reflectRegularSpace (_ : RegularSpace (PointwiseFunctionSpace X Y)) :
    RegularSpace Y :=
  (isEmbedding_constants (X := X)).isInducing.regularSpace

/-- Constant functions reflect complete regularity to the codomain. -/
theorem reflectCompletelyRegularSpace (_ : CompletelyRegularSpace (PointwiseFunctionSpace X Y)) :
    CompletelyRegularSpace Y :=
  (isEmbedding_constants (X := X)).isInducing.completelyRegularSpace

/-- Constant functions reflect functional Hausdorffness to the codomain. -/
theorem reflectFunctionallyHausdorffSpace
    (_ : FunctionallyHausdorffSpace (PointwiseFunctionSpace X Y)) :
    FunctionallyHausdorffSpace Y :=
  FunctionallyHausdorffSpace.of_injective_continuous
    (isEmbedding_constants (X := X)).injective
    (isEmbedding_constants (X := X)).continuous

end TopologyByExample.PointwiseFunctionSpace
