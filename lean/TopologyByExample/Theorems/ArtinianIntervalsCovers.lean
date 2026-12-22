/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianIntervals
public import TopologyByExample.Theorems.LocalProperties
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Tactic.TypeStar

/-!
# Covers and local sizes of paired intervals

The upper endpoint projects continuously onto the original linear order.
A chosen diagonal suffices to test covers when the order has no greatest
element. Initial segments bound both endpoints in each least neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.PairedInterval

variable {A : Type*} [LinearOrder A] [TopologicalSpace A] [Topology.IsLowerSet A]

/-- The upper endpoint is continuous for the lower topologies. -/
theorem continuous_hi : Continuous (hi : PairedInterval A → A) :=
  Topology.IsLowerSet.monotone_iff_continuous.mp fun _ _ h ↦ (le_iff.mp h).2.1

/-- Each diagonal is continuous. -/
theorem continuous_diagonal (b : Bool) : Continuous (diagonal (A := A) b) :=
  Topology.IsLowerSet.monotone_iff_continuous.mp fun _ _ h ↦ le_iff.mpr ⟨h, h, Or.inl rfl⟩

omit [TopologicalSpace A] [Topology.IsLowerSet A] in
/-- The upper endpoint is surjective. -/
theorem surjective_hi : Function.Surjective (hi : PairedInterval A → A) :=
  fun t ↦ ⟨diagonal false t, rfl⟩

/-- A cofinal diagonal detects the Lindelöf property. -/
theorem lindelof_iff [NoMaxOrder A] : LindelofSpace (PairedInterval A) ↔ LindelofSpace A := by
  refine ⟨fun _ ↦ LindelofSpace.of_continuous_surjective continuous_hi surjective_hi,
    fun _ ↦ ?_⟩
  refine isLindelof_univ_iff.mp (isLindelof_of_countable_subcover ?_)
  intro ι U ho hc
  obtain ⟨D, hd, hs⟩ := (isLindelof_univ (X := A)).elim_countable_subcover
    (fun i ↦ diagonal false ⁻¹' U i) (fun i ↦ (ho i).preimage (continuous_diagonal _))
    (fun t _ ↦ mem_iUnion.mpr (show ∃ i, diagonal false t ∈ U i from
      mem_iUnion.mp (hc (mem_univ _))))
  refine ⟨D, hd, fun x _ ↦ ?_⟩
  obtain ⟨t, ht⟩ := cofinal false x
  obtain ⟨i, hi, hh⟩ := mem_iUnion₂.mp (hs (mem_univ t))
  exact mem_iUnion₂.mpr ⟨i, hi, (spec.mpr ht).mem_open (ho i) hh⟩

/-- A cofinal diagonal detects countable compactness. -/
theorem countablyCompact_iff [NoMaxOrder A] :
    CountablyCompactSpace (PairedInterval A) ↔ CountablyCompactSpace A := by
  rw [← isCountablyCompact_univ_iff, ← isCountablyCompact_univ_iff]
  constructor
  · intro h
    have he := h.image continuous_hi
    rwa [image_univ, surjective_hi.range_eq] at he
  rw [isCountablyCompact_iff_countable_open_cover, isCountablyCompact_iff_countable_open_cover]
  intro h U ho hc
  obtain ⟨D, hs⟩ := h (fun i ↦ diagonal false ⁻¹' U i)
    (fun i ↦ (ho i).preimage (continuous_diagonal _))
    (fun t _ ↦ mem_iUnion.mpr (show ∃ i, diagonal false t ∈ U i from
      mem_iUnion.mp (hc (mem_univ _))))
  refine ⟨D, fun x _ ↦ ?_⟩
  obtain ⟨t, ht⟩ := cofinal false x
  obtain ⟨i, hi, hh⟩ := mem_iUnion₂.mp (hs (mem_univ t))
  exact mem_iUnion₂.mpr ⟨i, hi, (spec.mpr ht).mem_open (ho i) hh⟩

omit [TopologicalSpace A] [Topology.IsLowerSet A] in
private theorem bound (x : PairedInterval A) :
    Iic x ⊆ (fun y : PairedInterval A ↦ (y.sheet, y.lo, y.hi)) ⁻¹'
      (univ ×ˢ Iic x.hi ×ˢ Iic x.hi) :=
  fun _ hy ↦ ⟨mem_univ _, (le_iff.mp hy).1.trans x.valid, (le_iff.mp hy).2.1⟩

private theorem down {B : Type*} [Preorder B] [TopologicalSpace B] [Topology.IsLowerSet B] (x : B) :
    Iic x ∈ 𝓝 x := by
  rw [Topology.IsLowerSet.nhds_eq_principal_Iic]
  exact Filter.mem_principal.mpr subset_rfl

/-- The least neighbourhoods are finite exactly when they are finite
in the underlying order. -/
theorem locallyFinite_iff : LocallyFiniteSpace (PairedInterval A) ↔ LocallyFiniteSpace A := by
  constructor
  · refine fun h ↦ ⟨fun x ↦ ?_⟩
    obtain ⟨U, hu, hf⟩ := h.out (diagonal false x)
    exact ⟨_, (continuous_diagonal false).continuousAt hu,
      hf.preimage (show Function.Injective (diagonal (A := A) false) from
        fun _ _ he ↦ congrArg hi he).injOn⟩
  refine fun h ↦ ⟨fun x ↦ ⟨Iic x, down _, ?_⟩⟩
  obtain ⟨U, hu, hf⟩ := h.out x.hi
  rw [Topology.IsLowerSet.nhds_eq_principal_Iic, Filter.mem_principal] at hu
  have hs := hf.subset hu
  exact ((finite_univ.prod (hs.prod hs)).preimage injective.injOn).subset (bound x)

/-- The least neighbourhoods are countable exactly when they are countable
in the underlying order. -/
theorem locallyCountable_iff :
    LocallyCountableSpace (PairedInterval A) ↔ LocallyCountableSpace A := by
  constructor
  · refine fun h ↦ ⟨fun x ↦ ?_⟩
    obtain ⟨U, hu, hf⟩ := h.out (diagonal false x)
    exact ⟨_, (continuous_diagonal false).continuousAt hu,
      hf.preimage (show Function.Injective (diagonal (A := A) false) from
        fun _ _ he ↦ congrArg hi he)⟩
  refine fun h ↦ ⟨fun x ↦ ⟨Iic x, down _, ?_⟩⟩
  obtain ⟨U, hu, hf⟩ := h.out x.hi
  rw [Topology.IsLowerSet.nhds_eq_principal_Iic, Filter.mem_principal] at hu
  have hs := hf.mono hu
  exact ((countable_univ.prod (hs.prod hs)).preimage injective).mono (bound x)

end TopologyByExample.PairedInterval
