/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionBasics
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Spaces.RealExtensions
import Mathlib.Topology.Separation.Regular

/-!
# Continuous maps after countable deletions

When each nonempty old open set is uncountable, every refined
continuous map into a regular space was already continuous before
refinement. In particular the real functions are unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

variable {X : Type} [TopologicalSpace X]

/-- A coarser metrizable topology survives refinement. -/
theorem submetrizable [MetrizableSpace X] : SubmetrizableSpace (CountableDeletion X) :=
  RealExtension.submetrizableSpace_of_continuous_injective continuousOut bijective_out.1

/-- Total disconnectedness survives refinement. -/
theorem totallyDisconnected [TotallyDisconnectedSpace X] :
    TotallyDisconnectedSpace (CountableDeletion X) :=
  ⟨isTotallyDisconnectedOfOut (isTotallyDisconnected_of_totallyDisconnectedSpace _)⟩

variable (ho : ∀ V : Set X, IsOpen V → V.Nonempty → ¬V.Countable)
include ho

/-- An open set of the original space lies in the refined closure
of any set containing all but countably many of its points. -/
theorem subset_closure {V : Set X} {A : Set (CountableDeletion X)}
    (hv : IsOpen V) (hc : (out ⁻¹' V \ A).Countable) : out ⁻¹' V ⊆ closure A := by
  intro p hp
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  obtain ⟨W, hw, hy, hd⟩ := near_open hu hx
  by_contra h
  apply ho _ (hv.inter hw) ⟨out p, hp, hy⟩
  apply ((hc.union hd).image out).mono
  intro y hym
  by_cases ha : mk y ∈ A
  · exact ⟨mk y, .inr ⟨hym.2, fun hmem ↦ h ⟨_, hmem, ha⟩⟩, rfl⟩
  exact ⟨mk y, .inl ⟨hym.1, ha⟩, rfl⟩

/-- The refinement creates no new continuous maps into regular spaces. -/
theorem continuous_iff {Y : Type*} [TopologicalSpace Y] [RegularSpace Y]
    {f : CountableDeletion X → Y} : Continuous f ↔ Continuous (f ∘ mk) := by
  refine ⟨fun hf ↦ continuous_iff_continuousAt.mpr fun x ↦ ?_, fun h ↦ h.comp continuousOut⟩
  refine tendsto_def.mpr fun U hu ↦ ?_
  obtain ⟨K, hk, hkc, hs⟩ := exists_mem_nhds_isClosed_subset hu
  obtain ⟨V, hv, hx, hc⟩ := near_open (isOpen_interior.preimage hf)
    (show mk x ∈ f ⁻¹' interior K from mem_interior_iff_mem_nhds.mpr hk)
  have hsub := (subset_closure ho hv hc).trans
    (closure_minimal (preimage_mono interior_subset) (hkc.preimage hf))
  exact mem_of_superset (hv.mem_nhds hx) fun y hy ↦ hs (hsub (show mk y ∈ out ⁻¹' V from hy))

/-- Pseudocompactness is unchanged by countable deletions. -/
theorem pseudocompact_iff : PseudocompactSpace (CountableDeletion X) ↔ PseudocompactSpace X := by
  constructor
  · rintro ⟨h⟩
    exact ⟨fun f ↦ h ⟨f ∘ out, f.continuous.comp continuousOut⟩⟩
  rintro ⟨h⟩
  exact ⟨fun f ↦ h ⟨f ∘ mk, (continuous_iff ho).mp f.continuous⟩⟩

end TopologyByExample.CountableDeletion
