/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformAttachment
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Covering dimension after attaching an isolated point

Assign each mark to one member of the cover before shrinking on the
base. The lifted sets retain the order on the base and have order at
most the number of marks at the additional point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.UltrafilterAttachment

variable {D : Type*} [TopologicalSpace D] {K : Set D}

/-- Adjoin the single core point precisely when the given subset meets a mark. -/
def liftOpen (K U : Set D) : Set (UltrafilterAttachment (pure () : Ultrafilter Unit) K) :=
  {x | Sum.elim (fun _ ↦ (U ∩ K).Nonempty) (· ∈ U) x}

/-- This is the least open set with the given open trace. -/
theorem isOpen_liftOpen (K : Set D) {U : Set D} (hu : IsOpen U) : IsOpen (liftOpen K U) := by
  refine isOpen_iff.mpr ⟨hu, ?_⟩
  rintro (a | d) hx hm
  · exact hx
  exact show (U ∩ K).Nonempty from ⟨d, hx, hm⟩

/-- The lift refines every open set whose trace contains the original set. -/
theorem liftOpen_subset {U : Set D} {V : Set (UltrafilterAttachment (pure () : Ultrafilter Unit) K)}
    (hv : IsOpen V) (hs : U ⊆ base ⁻¹' V) : liftOpen K U ⊆ V := by
  rintro (a | d) hx
  · obtain ⟨x, hxU, hxK⟩ := (show (U ∩ K).Nonempty from hx)
    exact (isOpen_iff.mp hv).2 (base x) (hs hxU) hxK
  exact hs hx

/-- An upper bound `n` on covering dimension passes to the attachment when
the nonempty set of marks has at most `n + 1` elements. -/
theorem coveringDimLe_singleton [T1Space D] {n : ℕ} (hd : CoveringDimLe D n)
    (hk : K.Nonempty) (hfin : K.Finite) (hcard : K.ncard ≤ n + 1) :
    CoveringDimLe (UltrafilterAttachment (pure () : Ultrafilter Unit) K) n := by
  classical
  intro m U hu hc
  choose j hj using fun d : D ↦ mem_iUnion.mp (show base d ∈ ⋃ i, U i by rw [hc]; trivial)
  let W (i : Fin m) := base ⁻¹' U i \ {d ∈ K | j d ≠ i}
  have hw (i) : IsOpen (W i) := (isOpen_iff.mp (hu i)).1.sdiff
    ((hfin.subset (sep_subset _ _)).isClosed)
  have hwc : (⋃ i, W i) = univ :=
    eq_univ_of_forall fun d ↦ mem_iUnion.mpr ⟨j d, hj d, fun h ↦ h.2 rfl⟩
  obtain ⟨V, hv, hs, he, hn⟩ := hd m W hw hwc
  refine ⟨fun i ↦ liftOpen K (V i), fun i ↦ isOpen_liftOpen K (hv i),
    fun i ↦ liftOpen_subset (hu i) ((hs i).trans sdiff_subset), ?_, ?_⟩
  · refine eq_univ_of_forall ?_
    have cov (d : D) : ∃ i, d ∈ V i := mem_iUnion.mp (by rw [he]; trivial)
    rintro (a | d)
    · obtain ⟨k, hK⟩ := hk
      obtain ⟨i, hi⟩ := cov k
      exact mem_iUnion.mpr ⟨i, show (V i ∩ K).Nonempty from ⟨k, hi, hK⟩⟩
    obtain ⟨i, hi⟩ := cov d
    exact mem_iUnion.mpr ⟨i, hi⟩
  rintro (a | d)
  · have hsub : {i | (core a) ∈ liftOpen K (V i)} ⊆ j '' K := by
      intro i hi
      obtain ⟨k, hvk, hK⟩ := (show (V i ∩ K).Nonempty from hi)
      exact ⟨k, hK, by_contra fun h ↦ (hs i hvk).2 ⟨hK, h⟩⟩
    exact (ncard_le_ncard hsub (hfin.image j)).trans ((ncard_image_le hfin).trans hcard)
  exact hn d

/-- A singleton core and at most two marks preserve dimension at most one. -/
theorem dimAtMostOne_singleton [T1Space D] [DimAtMostOneSpace D]
    (hk : K.Nonempty) (hfin : K.Finite) (hcard : K.ncard ≤ 2) :
    DimAtMostOneSpace (UltrafilterAttachment (pure () : Ultrafilter Unit) K) :=
  ⟨coveringDimLe_singleton DimAtMostOneSpace.out hk hfin hcard⟩

end TopologyByExample.UltrafilterAttachment
