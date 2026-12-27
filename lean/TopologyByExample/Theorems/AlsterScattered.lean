/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlsterRothberger
public import TopologyByExample.Theorems.ProjectiveScattered
public import TopologyByExample.Theorems.DeltaSetSpaceLocal
public import TopologyByExample.Theorems.StrategicAlster
import TopologyByExample.Theorems.ChoquetCharacterization
import TopologyByExample.Theorems.Paracompactness

/-!
# Alster spaces with scattered compact subsets

Compact scattered spaces have Lindelöf Gδ modification. Applying
this to all compact subsets gives tests for Alster spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.LindelofGDeltaModification

variable {X : Type*} [TopologicalSpace X]

/-- Scatteredness on compact subsets suffices in an Alster space. -/
theorem of_compact_scattered (h : Alster X)
    (hs : ∀ K : Set X, IsCompact K → ScatteredSpace K) : LindelofGDeltaModification X := by
  refine of_alster_compact h fun K hk ↦ ?_
  have := hs K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  exact of_strategicallyRothberger CoverGames.strategicallyRothberger_of_scattered

/-- Scattered Alster spaces have Lindelöf modification. -/
theorem of_scattered [ScatteredSpace X] (h : Alster X) : LindelofGDeltaModification X :=
  of_compact_scattered h fun _ _ ↦
    ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal

/-- On Hausdorff Δ-spaces the Alster condition suffices. -/
theorem of_deltaSet [T2Space X] (h : Alster X) (hd : DeltaSetSpace X) :
    LindelofGDeltaModification X :=
  of_compact_scattered h fun _ hk ↦ hd.compact_scattered hk

/-- The Alster and projective Rothberger properties together suffice
under functional Hausdorffness. -/
theorem of_projectivelyRothberger [FunctionallyHausdorffSpace X] (h : Alster X)
    (hr : ProjectivelyRothberger X) : LindelofGDeltaModification X :=
  of_compact_scattered h fun _ hk ↦ hr.compact_scattered hk

end TopologyByExample.LindelofGDeltaModification
