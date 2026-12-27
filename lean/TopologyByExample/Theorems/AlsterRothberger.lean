/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GDeltaLindelof
public import TopologyByExample.Theorems.LindelofPowerCovers
public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.RothbergerGDelta
import TopologyByExample.Theorems.HurewiczPowers
import TopologyByExample.Theorems.DimensionPairs

/-!
# Alster and Rothberger spaces

A space has Lindelöf Gδ modification exactly when it is both
Alster and Rothberger. More generally the Alster property lets
one test Gδ covers on compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function TopologicalSpace

namespace TopologyByExample

open GDeltaCover CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- On an Alster space, having countable subcovers on compact sets
suffices for the same conclusion on the whole space. -/
theorem Alster.countablyCovered (h : Alster X) {G : Set (Set X)}
    (ho : ∀ U ∈ G, IsGδ U)
    (hk : ∀ K : Set X, IsCompact K → CountablyCovered G K) :
    CountablyCovered G univ := by
  let B := {H : Set X | IsGδ H ∧ CountablyCovered G H}
  have hb (K : Set X) (hK : IsCompact K) : ∃ H ∈ B, K ⊆ H := by
    obtain ⟨H, hh, he, hi⟩ := (hk K hK).enlarge hK ho
    exact ⟨H, ⟨hh, hi⟩, he⟩
  obtain ⟨D, hd, hc, he⟩ := Alster.iff_compact_cover.mp h B (fun _ hb ↦ hb.1) hb
  exact he ▸ CountablyCovered.sUnion hc (fun _ hh ↦ (hd hh).2)

namespace LindelofGDeltaModification

/-- The equivalent relative covering statement on the whole space. -/
theorem iff_countablyCovered : LindelofGDeltaModification X ↔
    ∀ G : Set (Set X), (∀ U ∈ G, IsGδ U) → ⋃₀ G = univ → CountablyCovered G univ := by
  rw [iff_covers]
  simp only [CountablyCovered, univ_subset_iff]

/-- A continuous image of a space with Lindelöf Gδ modification
is countably covered by every ambient Gδ cover. -/
theorem countablyCovered (h : LindelofGDeltaModification X) {G : Set (Set Y)}
    (ho : ∀ U ∈ G, IsGδ U) (he : ⋃₀ G = univ) {f : X → Y} (hf : Continuous f) :
    CountablyCovered G (range f) := by
  let U : G → Set (GDeltaModification X) := fun A ↦
    GDeltaModification.val ⁻¹' (f ⁻¹' A.val)
  have hop (A : G) : IsOpen (U A) :=
    GDeltaModification.isOpen_preimage ((ho _ A.property).preimage hf)
  have hs : univ ⊆ ⋃ A, U A := by
    intro x _
    obtain ⟨A, ha, hx⟩ := mem_sUnion.mp (he.symm ▸ mem_univ (f x.val))
    exact mem_iUnion.mpr ⟨⟨A, ha⟩, hx⟩
  obtain ⟨I, hi, hc⟩ := isLindelof_univ.elim_countable_subcover U hop hs
  refine ⟨Subtype.val '' I, Subtype.coe_image_subset _ _, hi.image _, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨A, ha, hx⟩ := mem_iUnion₂.mp (hc (mem_univ (GDeltaModification.mk x)))
  exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ ha, hx⟩

/-- If every compact subset has Lindelöf Gδ modification,
then the Alster condition suffices. -/
theorem of_alster_compact (h : Alster X)
    (hk : ∀ K : Set X, IsCompact K → LindelofGDeltaModification K) :
    LindelofGDeltaModification X := by
  refine iff_countablyCovered.mpr fun G ho he ↦ h.countablyCovered ho fun K hK ↦ ?_
  simpa using countablyCovered (hk K hK) ho he continuous_subtypeVal

/-- In particular compact subsets may be assumed countable. -/
theorem of_alster_countable (h : Alster X) (hk : CompactSetsCountable X) :
    LindelofGDeltaModification X := by
  refine of_alster_compact h fun K hK ↦ ?_
  have : Countable K := (hk K hK).to_subtype
  exact of_countable

/-- Alster and Rothberger together give Lindelöf Gδ modification. -/
theorem of_alster_rothberger (h : Alster X) (hw : Wins .point .one .sequence X) :
    LindelofGDeltaModification X :=
  iff_countablyCovered.mpr fun _ ho he ↦ h.countablyCovered ho fun _ hk ↦
    countablyCovered_of_compact hw ho he hk

/-- No separation assumption is needed for either direction. -/
theorem iff_alster_rothberger :
    LindelofGDeltaModification X ↔ Alster X ∧ Wins .point .one .sequence X :=
  ⟨fun h ↦ ⟨alster h, rothberger_of_omega (omegaGamma h).omegaRothberger⟩,
    fun h ↦ of_alster_rothberger h.1 h.2⟩

end LindelofGDeltaModification

end TopologyByExample
