/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
public import TopologyByExample.Theorems.ClosedRetracts

/-!
# Countably compact sets in sequentially discrete spaces

Deleting a point preserves countable compactness in a sequentially
discrete space. If countably compact sets are closed, this makes each
such set discrete and hence finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SequentiallyDiscreteSpace

variable {X : Type*} [TopologicalSpace X] [SequentiallyDiscreteSpace X]

/-- An infinite subset still has an accumulation point away from any given
point, since infinitely many of its members miss some neighbourhood there. -/
theorem isCountablyCompact_sdiff_singleton {A : Set X} (hA : IsCountablyCompact A) (x : X) :
    IsCountablyCompact (A \ {x}) := by
  have : T1Space X := t1Space
  refine isCountablyCompact_iff_infinite_subset_has_accPt.mpr fun B hB hi ↦ ?_
  obtain ⟨U, ho, hx, hinf⟩ := exists_isOpen_infinite_diff hi x
  obtain ⟨y, hy, hay⟩ := isCountablyCompact_iff_infinite_subset_has_accPt.mp hA (B \ U)
    (fun z hz ↦ (hB hz.1).1) hinf
  have hm := mem_closure_iff_nhdsWithin_neBot.mpr (accPt_principal_iff_nhdsWithin.mp hay)
  have hyu : y ∉ U :=
    closure_minimal (s := (B \ U) \ {y}) (fun _ hz ↦ hz.1.2)
      ho.isClosed_compl hm
  exact ⟨y, ⟨hy, fun he ↦ hyu ((mem_singleton_iff.mp he).symm ▸ hx)⟩,
    hay.mono (principal_mono.mpr sdiff_subset)⟩

variable [StronglyKCSpace X]

/-- A countably compact set in a sequentially discrete strongly KC space is finite. -/
theorem finite_of_isCountablyCompact {A : Set X} (hA : IsCountablyCompact A) : A.Finite := by
  have : T1Space X := t1Space
  by_contra hi
  obtain ⟨x, _, hx⟩ := isCountablyCompact_iff_infinite_subset_has_accPt.mp hA A Subset.rfl hi
  have hc := StronglyKCSpace.out _ (isCountablyCompact_sdiff_singleton hA x)
  have hm : x ∈ closure (A \ {x}) :=
    mem_closure_iff_nhdsWithin_neBot.mpr (accPt_principal_iff_nhdsWithin.mp hx)
  rw [hc.closure_eq] at hm
  exact hm.2 rfl

/-- Every sequentially discrete strongly KC space is anticompact. -/
theorem anticompact_of_stronglyKC : AnticompactSpace X where
  finite_of_isCompact _ hk := finite_of_isCountablyCompact hk.isCountablyCompact

/-- A countably compact sequentially discrete strongly KC space is finite. -/
theorem finite_of_countablyCompact_of_stronglyKC [CountablyCompactSpace X] : Finite X :=
  finite_univ_iff.mp (finite_of_isCountablyCompact CountablyCompactSpace.isCountablyCompact_univ)

end TopologyByExample.SequentiallyDiscreteSpace
