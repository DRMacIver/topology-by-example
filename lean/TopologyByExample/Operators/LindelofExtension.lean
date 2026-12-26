/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.DispersionPoint
import Mathlib.Tactic.TypeStar

/-!
# The one-point Lindelöf extension

Adjoin one point whose open neighbourhoods have closed countable
complements in the old space. If the old space is a nonempty crowded
T₁ P-space, each open neighbourhood of this point meets every nonempty
open set. A totally disconnected original space then gives a dispersion point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- The points of the one-point Lindelöf extension. -/
inductive LindelofExtension (X : Type*) where
  /-- A point of the original space. -/
  | point (x : X)
  /-- The added point. -/
  | top

namespace LindelofExtension

variable {X : Type*}

instance : Nonempty (LindelofExtension X) := ⟨top⟩

/-- The new point is present even for the empty space. -/
theorem not_empty : ¬ IsEmpty (LindelofExtension X) := fun h ↦ h.false top

instance [Nonempty X] : Nontrivial (LindelofExtension X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact ⟨point x, top, by simp⟩

/-- The original copy is the complement of the new point. -/
theorem range_point : range (point : X → LindelofExtension X) = {top}ᶜ := by
  ext x
  cases x <;> simp

theorem point_injective : Function.Injective (point : X → LindelofExtension X) :=
  fun _ _ h ↦ point.inj h

/-- Adding a point preserves and reflects countability. -/
theorem countable_iff : Countable (LindelofExtension X) ↔ Countable X := by
  refine ⟨fun _ ↦ Function.Injective.countable point_injective, fun _ ↦ ?_⟩
  rw [← countable_univ_iff]
  refine ((countable_range point).insert top).mono ?_
  rintro (x | _) _
  · exact .inr (mem_range_self _)
  exact .inl rfl

variable [TopologicalSpace X]

instance : TopologicalSpace (LindelofExtension X) where
  IsOpen U := IsOpen (point ⁻¹' U) ∧ (top ∈ U → Uᶜ.Countable)
  isOpen_univ := by simp
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun h ↦ ?_⟩
    rw [compl_inter]
    exact (hu.2 h.1).union (hv.2 h.2)
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    intro ht
    obtain ⟨U, hu, h⟩ := mem_sUnion.mp ht
    exact ((hs U hu).2 h).mono (compl_subset_compl.mpr (subset_sUnion_of_mem hu))

theorem isOpen_iff {U : Set (LindelofExtension X)} :
    IsOpen U ↔ IsOpen (point ⁻¹' U) ∧ (top ∈ U → Uᶜ.Countable) := Iff.rfl

/-- The original copy is an open subspace. -/
theorem isOpenEmbedding_point : IsOpenEmbedding (point : X → LindelofExtension X) := by
  refine .of_continuous_injective_isOpenMap
    (continuous_def.mpr fun _ h ↦ h.1) point_injective fun U hu ↦ ?_
  refine ⟨?_, ?_⟩
  · rwa [point_injective.preimage_image]
  simp

/-- The extension is T₁ exactly when the original space is T₁. -/
theorem t1Space_iff : T1Space (LindelofExtension X) ↔ T1Space X := by
  refine ⟨fun _ ↦ isOpenEmbedding_point.isEmbedding.t1Space, fun _ ↦ ⟨fun z ↦ ?_⟩⟩
  refine isOpen_compl_iff.mp ⟨?_, fun _ ↦ by simp⟩
  rw [preimage_compl]
  cases z with
  | point x =>
    rw [show point ⁻¹' ({point x} : Set (LindelofExtension X)) = {x} by ext; simp]
    exact isClosed_singleton.isOpen_compl
  | top =>
    have h : point ⁻¹' ({top} : Set (LindelofExtension X)) = ∅ := by ext; simp
    simp [h]

private theorem countable_compl {U : Set (LindelofExtension X)}
    (hu : IsGδ U) (ht : top ∈ U) : Uᶜ.Countable := by
  obtain ⟨V, hv, rfl⟩ := hu.eq_iInter_nat
  rw [compl_iInter]
  exact countable_iUnion fun n ↦ (hv n).2 (mem_iInter.mp ht n)

/-- The P-space property is preserved and reflected. -/
theorem pSpace_iff : PSpace (LindelofExtension X) ↔ PSpace X := by
  refine ⟨fun _ ↦ PSpace.of_isInducing isOpenEmbedding_point.isInducing,
    fun _ ↦ ⟨fun U hu ↦ ?_⟩⟩
  exact ⟨isOpen_of_isGδ (hu.preimage isOpenEmbedding_point.continuous), countable_compl hu⟩

/-- Countable pseudocharacter at the added point forces countability. -/
theorem countable_of_top_gδ (h : IsGδ ({top} : Set (LindelofExtension X))) :
    Countable X := by
  rw [← countable_univ_iff]
  have ht := countable_compl h (mem_singleton _)
  exact (ht.preimage point_injective).mono fun _ _ ↦ by simp

/-- If every point of the extension is a Gδ point, the old space is countable. -/
theorem countable_of_gdelta (h : ∀ x : LindelofExtension X, IsGδ ({x} : Set _)) :
    Countable X := countable_of_top_gδ (h top)

/-- The added point is isolated precisely when the old space is countable. -/
theorem open_top_iff : IsOpen ({top} : Set (LindelofExtension X)) ↔ Countable X := by
  refine ⟨fun h ↦ countable_of_top_gδ h.isGδ, fun hc ↦ ?_⟩
  have := countable_iff.mpr hc
  refine ⟨?_, fun _ ↦ to_countable _⟩
  have h : point ⁻¹' ({top} : Set (LindelofExtension X)) = ∅ := by ext; simp
  rw [h]
  exact isOpen_empty

/-- The existence of an isolated point is decided by countability and old isolated points. -/
theorem isolated_iff : HasIsolatedPoint (LindelofExtension X) ↔
    Countable X ∨ HasIsolatedPoint X := by
  constructor
  · rintro ⟨z, hz⟩
    cases z with
    | point x =>
      have h := hz.preimage isOpenEmbedding_point.continuous
      rw [show point ⁻¹' ({point x} : Set (LindelofExtension X)) = {x} by ext; simp] at h
      exact .inr ⟨x, h⟩
    | top => exact .inl (open_top_iff.mp hz)
  rintro (hc | ⟨x, hx⟩)
  · exact ⟨top, open_top_iff.mpr hc⟩
  exact ⟨point x, by simpa only [image_singleton] using isOpenEmbedding_point.isOpenMap _ hx⟩

/-- The complement of an open neighbourhood of the added point is countable. -/
theorem lindelof : LindelofSpace (LindelofExtension X) := by
  refine ⟨isLindelof_of_countable_subcover fun U ho hc ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_univ top))
  have h := ((ho i).2 hi).isLindelof
  obtain ⟨s, hs, hcov⟩ := h.elim_countable_subcover U ho ((subset_univ _).trans hc)
  refine ⟨insert i s, hs.insert i, fun x _ ↦ ?_⟩
  by_cases hx : x ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, mem_insert _ _, hx⟩
  obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp (hcov hx)
  exact mem_iUnion₂.mpr ⟨j, mem_insert_of_mem _ hj, h⟩

/-- Compactness depends only on the countable closed subsets of the old space. -/
theorem compact_iff : CompactSpace (LindelofExtension X) ↔
    ∀ s : Set X, IsClosed s → s.Countable → IsCompact s := by
  classical
  constructor
  · intro _ s hs hc
    rw [isOpenEmbedding_point.isEmbedding.isCompact_iff]
    apply IsClosed.isCompact
    refine isOpen_compl_iff.mp ⟨?_, fun _ ↦ by simpa only [compl_compl] using hc.image point⟩
    rw [preimage_compl, point_injective.preimage_image]
    exact hs.isOpen_compl
  intro h
  refine ⟨isCompact_of_finite_subcover fun U ho hc ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_univ top))
  have hk : IsCompact (point ⁻¹' (U i)ᶜ) :=
    h _ ((ho i).isClosed_compl.preimage isOpenEmbedding_point.continuous)
      (((ho i).2 hi).preimage point_injective)
  have he : point '' (point ⁻¹' (U i)ᶜ) = (U i)ᶜ := by
    rw [image_preimage_eq_of_subset]
    rw [range_point]
    exact compl_subset_compl.mpr (singleton_subset_iff.mpr hi)
  have hk' := hk.image isOpenEmbedding_point.continuous
  rw [he] at hk'
  obtain ⟨s, hs⟩ := hk'.elim_finite_subcover U ho ((subset_univ _).trans hc)
  refine ⟨insert i s, fun x _ ↦ ?_⟩
  by_cases hx : x ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hx⟩
  obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp (hs hx)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, h⟩

/-- Countably compact spaces have compact one-point Lindelöf extensions. -/
theorem compact [CountablyCompactSpace X] : CompactSpace (LindelofExtension X) :=
  compact_iff.mpr fun _ hs hc ↦ hc.isLindelof.isCompact hs.isCountablyCompact

private theorem no_countable_open [PSpace X] [T1Space X] (hn : ¬HasIsolatedPoint X)
    {U : Set X} (hu : IsOpen U) (hc : U.Countable) : U = ∅ := by
  refine eq_empty_of_forall_notMem fun x hx ↦ hn ⟨x, ?_⟩
  have h : IsClosed (U \ {x}) := PSpace.isClosed_of_countable (hc.mono sdiff_subset)
  rw [show ({x} : Set X) = U \ (U \ {x}) by ext y; simp only [mem_sdiff, mem_singleton_iff]; grind]
  exact hu.sdiff h

/-- No old point can be separated from the new point by disjoint open sets. -/
theorem connected [PSpace X] [T1Space X] (hn : ¬HasIsolatedPoint X) :
    PreconnectedSpace (LindelofExtension X) := by
  have aux (U V : Set (LindelofExtension X)) (hu : IsOpen U) (hv : IsOpen V)
      (hc : univ ⊆ U ∪ V) (hd : univ ∩ (U ∩ V) = ∅) (ht : top ∈ U) : univ ⊆ U := by
    have hs : V ⊆ Uᶜ := fun z hz hu ↦ notMem_empty z (hd ▸ ⟨mem_univ z, hu, hz⟩)
    have he := no_countable_open hn hv.1
      (((hu.2 ht).mono hs).preimage point_injective)
    rintro (x | _) _
    · exact (hc (mem_univ (point x))).resolve_right fun h ↦
        notMem_empty x (he ▸ (show x ∈ point ⁻¹' V from h))
    exact ht
  refine ⟨isPreconnected_iff_subset_of_disjoint.mpr fun U V hu hv hc hd ↦ ?_⟩
  rcases hc (mem_univ top) with ht | ht
  · exact .inl (aux U V hu hv hc hd ht)
  exact .inr (aux V U hv hu (by rwa [union_comm]) (by rwa [inter_comm V U]) ht)

/-- The added point is a dispersion point if the old space is also totally disconnected. -/
theorem dispersion [PSpace X] [T1Space X] [TotallyDisconnectedSpace X]
    (hn : ¬HasIsolatedPoint X) : HasDispersionPoint (LindelofExtension X) := by
  have := connected hn
  refine ⟨top, ?_⟩
  rw [← range_point]
  exact isOpenEmbedding_point.isEmbedding.isTotallyDisconnected_range.mpr inferInstance

end LindelofExtension

end TopologyByExample
