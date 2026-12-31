/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CollectionwiseGameBounds
public import TopologyByExample.Theorems.ParacompactStrategy
import all TopologyByExample.Theorems.CoverGames

/-!
# Menger games on almost hereditarily Lindelöf spaces

For each history, the exteriors of all responses cover the complement
of the intersection of their closures. By hypothesis countably many closures
of exteriors suffice. Each is disjoint from the corresponding open
response, as needed to construct a losing play if some target is missed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

universe u

namespace TopologyByExample.CoverGames.AlmostLindelofGames

open CompactTests

variable {X : Type u} [TopologicalSpace X]

private theorem sigma (hL : AlmostHereditarilyLindelof X)
    (compact : ∀ C : Set X, IsClosed C →
      (∀ U : Set (Set X), Legal .point U →
        ∃ V ⊆ U, V.Finite ∧ C ⊆ closure (⋃₀ V)) → IsCompact C)
    (hm : Wins .point .fin .history X) : SigmaCompactSpace X := by
  obtain ⟨A, hA, hcov⟩ := compact_targets_of_closures (k := .point)
    (by rintro _ ⟨x, rfl⟩; exact isCompact_singleton) hL compact hm
  refine ⟨⟨A, hA, eq_univ_of_forall fun x ↦ ?_⟩⟩
  obtain ⟨n, hn⟩ := hcov {x} ⟨x, rfl⟩
  exact mem_iUnion.mpr ⟨n, hn rfl⟩

private theorem hemi (hL : AlmostHereditarilyLindelof X)
    (compact : ∀ C : Set X, IsClosed C →
      (∀ U : Set (Set X), Legal .point U →
        ∃ V ⊆ U, V.Finite ∧ C ⊆ closure (⋃₀ V)) → IsCompact C)
    (hm : Wins .compact .fin .history X) : Hemicompact X := by
  obtain ⟨A, hA, hcov⟩ := compact_targets_of_closures (k := .compact)
    (fun _ h ↦ h) hL compact hm
  exact ⟨A, hA, hcov⟩

/-- An almost hereditarily Lindelöf paracompact strategically Menger space is σ-compact. -/
theorem sigma_of_paracompact [ParacompactSpace X] (hL : AlmostHereditarilyLindelof X)
    (hm : Wins .point .fin .history X) : SigmaCompactSpace X :=
  sigma hL (fun _ ↦ SatE.isCompact_of_finite_dense_of_paracompact) hm

/-- An almost hereditarily Lindelöf paracompact strategically k-Menger space is hemicompact. -/
theorem hemi_of_paracompact [ParacompactSpace X] (hL : AlmostHereditarilyLindelof X)
    (hm : Wins .compact .fin .history X) : Hemicompact X :=
  hemi hL (fun _ ↦ SatE.isCompact_of_finite_dense_of_paracompact) hm

variable [CollectionwiseHausdorffSpace X]

/-- A strategically Menger collectionwise Hausdorff D-space
is almost hereditarily Lindelöf only if it is σ-compact. -/
theorem sigma_of_dSpace (hL : AlmostHereditarilyLindelof X) (hd : VanDouwenDSpace X)
    (hm : Wins .point .fin .history X) : SigmaCompactSpace X :=
  sigma hL (fun _ ↦ compact_of_finite_dense hd) hm

/-- A strategically k-Menger collectionwise Hausdorff D-space
is almost hereditarily Lindelöf only if it is hemicompact. -/
theorem hemi_of_dSpace (hL : AlmostHereditarilyLindelof X) (hd : VanDouwenDSpace X)
    (hm : Wins .compact .fin .history X) : Hemicompact X :=
  hemi hL (fun _ ↦ compact_of_finite_dense hd) hm

end TopologyByExample.CoverGames.AlmostLindelofGames
