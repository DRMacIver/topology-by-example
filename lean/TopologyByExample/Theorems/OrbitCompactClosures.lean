/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StrongLocalCones
public import TopologyByExample.Theorems.MetaLindelofPoints
public import TopologyByExample.Theorems.CountableDispersionSet
import Mathlib.Topology.Separation.Connected

/-!
# Compact point closures in spaces with open homeomorphism orbits

Countable metacompactness makes point closures countably compact. With open
orbits and a countable dispersion set they are also countable, hence compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.OrbitCompactClosures

variable {X : Type*} [TopologicalSpace X] [OpenOrbitsSpace X]

/-- Submetacompactness makes point closures compact. -/
theorem r0_of_submetacompact [SubmetacompactSpace X] : R0Space X :=
  StrongLocalCones.r0_of_compact_closures isCompact_closure_singleton_of_submetacompact

/-- The meta-Lindelöf property and countable metacompactness suffice as well. -/
theorem r0_of_meta [MetaLindelofSpace X] [CountablyMetacompactSpace X] : R0Space X :=
  StrongLocalCones.r0_of_compact_closures isCompact_closure_singleton_of_meta_countablyMetacompact

variable [HasCountableDispersionSet X]

/-- For open orbits and countable dispersion, each singleton has countable closure. -/
theorem countable_closure (x : X) : (closure ({x} : Set X)).Countable := by
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  by_cases h : ∃ e : X ≃ₜ X, e x ∉ D
  · obtain ⟨e, hx⟩ := h
    have : TotallyDisconnectedSpace (Dᶜ : Set X) := totallyDisconnectedSpace_subtype_iff.mpr hd
    refine countable_of_injective_of_countable_image e.injective.injOn ?_
    rw [e.image_closure, image_singleton]
    refine (hc.insert (e x)).mono fun y hy ↦ ?_
    by_cases hD : y ∈ D
    · exact Or.inr hD
    have hs : (⟨e x, hx⟩ : (Dᶜ : Set X)) ⤳ ⟨y, hD⟩ :=
      (subtype_specializes_iff _ _).mpr (specializes_iff_mem_closure.mpr hy)
    exact Or.inl (congrArg Subtype.val hs.eq.symm)
  · refine hc.mono fun y hy ↦ ?_
    obtain ⟨e, he⟩ := (specializes_iff_mem_closure.mpr hy).mem_open (OpenOrbitsSpace.out y)
      ⟨Homeomorph.refl X, rfl⟩
    by_contra hn
    exact h ⟨e.symm, by rwa [← he, e.symm_apply_apply]⟩

/-- Countable metacompactness and countable dispersion imply R₀ for open orbits. -/
theorem r0_of_dispersion [CountablyMetacompactSpace X] : R0Space X :=
  StrongLocalCones.r0_of_compact_closures fun x ↦
    IsLindelof.isCompact (isCountablyCompact_closure_singleton_of_countablyMetacompact x)
      (countable_closure x).isLindelof

end TopologyByExample.OrbitCompactClosures
