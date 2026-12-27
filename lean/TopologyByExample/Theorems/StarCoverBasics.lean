/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarCovering
public import TopologyByExample.Theorems.WeaklyLindelof
import Mathlib.Tactic.TypeStar

/-!
# Comparisons among star and closure covering conditions

Dense unions suffice for family stars, and point selections suffice
for the corresponding family selections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarCover

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y] {b : ClosureCoverSize}

/-- Strong star-compactness gives star-compactness. -/
theorem StronglyStarCompact.starCompact (h : StronglyStarCompact X) : StarCompact X :=
  PointStar.familyStar h

/-- Strong star-Lindelöfness gives star-Lindelöfness. -/
theorem StronglyStarLindelof.starLindelof (h : StronglyStarLindelof X) : StarLindelof X :=
  PointStar.familyStar h

/-- Finite selections of points are countable selections. -/
theorem StronglyStarCompact.stronglyStarLindelof (h : StronglyStarCompact X) :
    StronglyStarLindelof X := by
  intro 𝒰 ho hc
  obtain ⟨A, ha, he⟩ := h 𝒰 ho hc
  exact ⟨A, Set.Finite.countable ha, he⟩

/-- Finite selections of cover members are countable selections. -/
theorem StarCompact.starLindelof (h : StarCompact X) : StarLindelof X := by
  intro 𝒰 ho hc
  obtain ⟨𝒱, hs, hv, he⟩ := h 𝒰 ho hc
  exact ⟨𝒱, hs, Set.Finite.countable hv, he⟩

/-- A dense union of finitely many members suffices for star-compactness. -/
theorem StarCompact.of_quasiHClosed (h : QuasiHClosedSpace X) : StarCompact X := by
  intro 𝒰 ho hc
  obtain ⟨𝒱, hs, hv, hd⟩ := h 𝒰 ho hc
  refine ⟨𝒱, hs, hv, star_dense ho hc fun x ↦ ?_⟩
  obtain ⟨U, hu, hx⟩ := hd x
  exact closure_mono (subset_sUnion_of_mem hu) hx

/-- Weak Lindelöfness implies star-Lindelöfness. -/
theorem StarLindelof.of_weaklyLindelof [WeaklyLindelofSpace X] : StarLindelof X := by
  intro 𝒰 ho hc
  obtain ⟨𝒱, hs, hv, hd⟩ := WeaklyLindelofSpace.out 𝒰 ho hc
  exact ⟨𝒱, hs, hv, star_dense ho hc hd⟩

/-- A countable dense set works for every open cover. -/
theorem StronglyStarLindelof.of_separable [SeparableSpace X] : StronglyStarLindelof X := by
  obtain ⟨A, ha, hd⟩ := exists_countable_dense X
  exact fun _ ho hc ↦ ⟨A, ha, star_dense ho hc hd⟩

/-- A finite dense set works for every open cover. -/
theorem StronglyStarCompact.of_dense {A : Set X} (ha : A.Finite) (hd : Dense A) :
    StronglyStarCompact X :=
  fun _ ho hc ↦ ⟨A, ha, star_dense ho hc hd⟩

/-- A finite subcover gives a finite point selection. -/
theorem StronglyStarCompact.of_compact [CompactSpace X] : StronglyStarCompact X := by
  intro 𝒰 ho hc
  choose U hu hm using covered hc
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover U (fun x ↦ ho _ (hu x))
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hm x⟩)
  refine ⟨_, s.finite_toSet, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (hs (mem_univ x))
  exact mem_star.mpr ⟨_, hu i, hx, i, hi, hm i⟩

/-- A countable subcover gives a countable point selection. -/
theorem StronglyStarLindelof.of_lindelof [LindelofSpace X] : StronglyStarLindelof X := by
  intro 𝒰 ho hc
  choose U hu hm using covered hc
  obtain ⟨s, hs, he⟩ := isLindelof_univ.elim_countable_subcover U (fun x ↦ ho _ (hu x))
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hm x⟩)
  refine ⟨s, hs, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (he (mem_univ x))
  exact mem_star.mpr ⟨_, hu i, hx, i, hi, hm i⟩

end TopologyByExample.StarCover
