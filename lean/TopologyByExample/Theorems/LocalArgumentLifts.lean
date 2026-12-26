/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalArguments
public import TopologyByExample.Theorems.LocalHomotopy
public import Mathlib.Topology.Homotopy.Contractible
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Common argument neighbourhoods from local homotopies

Local contractions in the ambient space supply common
neighbourhoods for taking continuous arguments of all circle-valued
maps. When the source is locally path connected, it suffices to contract
small based loops.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Topology

namespace TopologyByExample

/-- Nullhomotopic maps lift through any surjective covering. -/
theorem exists_lift_of_nullhomotopic {X E B : Type*}
    [TopologicalSpace X] [TopologicalSpace E] [TopologicalSpace B]
    {q : E → B} (hq : IsCoveringMap q) (hs : Surjective q)
    {f : C(X, B)} (hf : f.Nullhomotopic) :
    ∃ g : C(X, E), ∀ x, q (g x) = f x := by
  obtain ⟨b, hb⟩ := hf
  obtain ⟨e, he⟩ := hs b
  obtain ⟨H⟩ := hb.symm
  let c := ContinuousMap.const X e
  have h₀ (x : X) : H.toContinuousMap (0, x) = q (c x) := (H.apply_zero x).trans he.symm
  let G := hq.liftHomotopy H.toContinuousMap c h₀
  exact ⟨⟨fun x ↦ G (1, x), G.continuous.comp (continuous_const.prodMk continuous_id)⟩,
    fun x ↦ (congrFun (hq.liftHomotopy_lifts _ _ h₀) (1, x)).trans (H.apply_one x)⟩

variable {X : Type*} [TopologicalSpace X]

/-- Semilocal simple connectivity supplies common argument
neighbourhoods in a locally path connected space. -/
theorem hasLocalArguments_of_semiSimple [LocallyPathConnectedSpace X]
    (h : LocalHomotopy.SemiSimple X) : HasLocalArguments X :=
  hasLocalArguments_of_small_loops h

/-- Semilocal contractibility supplies common argument neighbourhoods
without any local path connectedness assumption. -/
theorem hasLocalArguments_of_semiContractible
    (h : LocalHomotopy.SemiContractible X) : HasLocalArguments X := by
  intro x
  obtain ⟨V, hv, hc⟩ := h x
  exact ⟨V, hv, fun f ↦ exists_lift_of_nullhomotopic Circle.isCoveringMap_exp
    Circle.exp_surjective (hc.comp_right f)⟩

end TopologyByExample
