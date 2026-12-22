/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedPeriodic
public import TopologyByExample.Theorems.ArtinianConstructions
import TopologyByExample.Theorems.InseparableActions

/-!
# Finite homeomorphism groups on Artinian quotients

A finite homeomorphism group permits only finitely many nonsingleton
fibres in the Kolmogorov quotient. Finiteness therefore descends.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.HomeoGroups

universe u

/-- Finiteness of the homeomorphism group passes to the Kolmogorov
quotient of an Artinian space. -/
theorem finite_of_artinian_quotient {X : Type u} [TopologicalSpace X]
    [ArtinianSpace X] [hf : FiniteHomeomorphismGroup X] :
    FiniteHomeomorphismGroup (SeparationQuotient X) := by
  have : Finite (X ≃ₜ X) := hf.out
  have : CountableHomeomorphismGroup X := ⟨inferInstance⟩
  have : ArtinianSpace (SeparationQuotient X) :=
    ArtinianSpace.separationQuotient_iff.mpr inferInstance
  let p := (SeparationQuotient.mk : X → SeparationQuotient X)
  have h : IndiscreteFibres (fun z ↦ #{x | p x = z}) p :=
    ⟨SeparationQuotient.isInducing_mk, SeparationQuotient.surjective_mk, fun _ ↦ rfl⟩
  refine MarkedFibres.InfiniteBase.finite_descends h
    ((finite_inseparable_points (X := X)).image p) (κ := 1) ?_ hf
  intro z hz
  obtain ⟨x, rfl⟩ := h.surjective z
  have he : {y | p y = p x} = {x} := by
    apply eq_singleton_iff_unique_mem.mpr
    refine ⟨rfl, fun y hy ↦ by_contra fun hne ↦ hz ?_⟩
    exact ⟨x, ⟨y, hne, (SeparationQuotient.mk_eq_mk.mp hy).symm⟩, rfl⟩
  exact (congrArg (fun s : Set X ↦ #s) he).trans (mk_singleton x)

end TopologyByExample.HomeoGroups
