/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.AlexandrovDiscrete
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Countable tightness and dense subsets of P-spaces

Countable tightness reduces the test for openness of an arbitrary intersection
to a countable family. In a T₁ P-space, every countable dense subset is the whole
space, so the identity suffices for countable dense homogeneity.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.PSpace

variable {X : Type*} [TopologicalSpace X] [PSpace X]

/-- A countably tight P-space is Alexandrov, without any separation assumption. -/
theorem alexandrovDiscrete_of_countablyTightSpace [CountablyTightSpace X] :
    AlexandrovDiscrete X where
  isOpen_sInter S hS := by
    apply isClosed_compl_iff.mp
    apply isClosed_of_closure_subset
    intro x hx hxS
    obtain ⟨A, hA, hc, hxA⟩ := CountablyTightSpace.out _ x hx
    have : Countable A := hc.to_subtype
    have hex (a : A) : ∃ U ∈ S, (a : X) ∉ U := by
      have ha : (a : X) ∉ ⋂₀ S := hA a.property
      simpa using ha
    choose U hU hmiss using hex
    have ho := PSpace.isOpen_iInter U fun a ↦ hS _ (hU a)
    have hxU : x ∈ ⋂ a, U a := mem_iInter.mpr fun a ↦ sInter_subset_of_mem (hU a) hxS
    obtain ⟨y, hy, hyA⟩ := mem_closure_iff.mp hxA _ ho hxU
    exact hmiss ⟨y, hyA⟩ (mem_iInter.mp hy ⟨y, hyA⟩)

/-- Countable dense subsets of a T₁ P-space are all fixed by the identity. -/
theorem countableDenseHomogeneousSpace_of_t1Space [T1Space X] :
    CountableDenseHomogeneousSpace X where
  out A B hA hdA hB hdB := by
    have ha : A = univ := (PSpace.isClosed_of_countable hA).closure_eq.symm.trans hdA.closure_eq
    have hb : B = univ := (PSpace.isClosed_of_countable hB).closure_eq.symm.trans hdB.closure_eq
    exact ⟨Homeomorph.refl X, by simp [ha, hb]⟩

end TopologyByExample.PSpace
