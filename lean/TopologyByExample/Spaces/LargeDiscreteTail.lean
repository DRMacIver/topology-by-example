/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompletelyBaire
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.StarCovering
public import TopologyByExample.Cardinals.Basic
public import Mathlib.Order.Filter.Cocardinal
import Mathlib.Analysis.Real.Cardinality

/-!
# A hyperconnected P-space with a large closed discrete tail

A nonempty open set omits at most continuum many ground points and may
contain any set of markers. The markers index a cover defeating each
countable point selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.LargeDiscreteTail

/-- Ground points are subsets of the real line. -/
abbrev D := Set ℝ

/-- Each marker records countably many ground points and one extra label. -/
abbrev Marker := {C : Set D // C.Countable} × D

/-- The disjoint union of ground points and markers. -/
inductive Point
  /-- A ground point. -/
  | cell (d : D)
  /-- A marker. -/
  | mark (m : Marker)

open Point

instance : Nontrivial Point :=
  ⟨cell ∅, mark (⟨∅, countable_empty⟩, ∅), by simp⟩

/-- The filter of ground sets omitting at most continuum many points. -/
noncomputable abbrev large : Filter D :=
  cocardinal D (isRegular_succ aleph0_le_continuum)

private instance : large.NeBot := by
  apply forall_mem_nonempty_iff_neBot.mp
  intro S hs
  by_contra h
  have hi := mem_cocardinal.mp hs
  rw [not_nonempty_iff_eq_empty.mp h, compl_empty, mk_univ, Order.lt_succ_iff] at hi
  have hd : #D = 2 ^ 𝔠 := by rw [show D = Set ℝ from rfl, mk_set, mk_real]
  exact (cantor 𝔠).not_ge (hd ▸ hi)

private instance : CountableInterFilter large :=
  CardinalInterFilter.toCountableInterFilter large (Order.lt_succ_iff.mpr aleph0_le_continuum)

private theorem co_small {S : Set D} (hs : #S ≤ 𝔠) : Sᶜ ∈ large :=
  compl_mem_cocardinal_of_card_lt (Order.lt_succ_iff.mpr hs)

instance : TopologicalSpace Point where
  IsOpen U := U.Nonempty → cell ⁻¹' U ∈ large
  isOpen_univ _ := univ_mem
  isOpen_inter _ _ hu hv h :=
    inter_mem (hu (h.mono inter_subset_left)) (hv (h.mono inter_subset_right))
  isOpen_sUnion S hs := by
    rintro ⟨x, V, hv, hx⟩
    exact mem_of_superset (hs V hv ⟨x, hx⟩) (preimage_mono (subset_sUnion_of_mem hv))

private def tag : Point → D
  | cell d => d
  | mark m => m.2

instance : T1Space Point where
  t1 x := by
    apply isOpen_compl_iff.mp
    intro _
    exact mem_of_superset (finite_singleton (tag x)).compl_mem_cocardinal
      fun _ hd he ↦ hd (congrArg tag he)

instance : PreirreducibleSpace Point where
  isPreirreducible_univ _ _ hu hv hn hm := by
    obtain ⟨d, hd, hd'⟩ := Filter.nonempty_of_mem
      (inter_mem (hu (hn.mono inter_subset_right)) (hv (hm.mono inter_subset_right)))
    exact ⟨cell d, trivial, hd, hd'⟩

instance : PSpace Point where
  isOpen_of_isGδ _ hs := by
    obtain ⟨U, hu, rfl⟩ := hs.eq_iInter_nat
    intro hn
    rw [preimage_iInter]
    exact countable_iInter_mem.mpr fun n ↦ hu n (hn.mono (iInter_subset _ _))

instance : BaireSpace Point where
  baire_property U ho hd := by
    have h : cell ⁻¹' (⋂ n, U n) ∈ large := by
      rw [preimage_iInter]
      exact countable_iInter_mem.mpr fun n ↦ ho n (hd n).nonempty
    obtain ⟨d, hd'⟩ := Filter.nonempty_of_mem h
    exact (show IsOpen (⋂ n, U n) from fun _ ↦ h).dense ⟨cell d, hd'⟩

/-- Every proper closed set is discrete. -/
theorem closed_discrete {F : Set Point} (hf : IsClosed F) (he : F ≠ Set.univ) : IsDiscrete F := by
  have h := hf.isOpen_compl (nonempty_compl.mpr he)
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨insert x Fᶜ, fun _ ↦ mem_of_superset h (preimage_mono (subset_insert _ _)), ?_⟩
  ext y
  simp only [mem_inter_iff, mem_insert_iff, mem_compl_iff, mem_singleton_iff]
  grind

/-- The full space is Baire and its proper closed subspaces are discrete. -/
theorem completelyBaire : CompletelyBaire Point := by
  intro F hf
  by_cases he : F = Set.univ
  · subst F
    exact isOpen_univ.isOpenEmbedding_subtypeVal.baireSpace
  let := (closed_discrete hf he).to_subtype
  exact CompletelyBaire.of_scattered.baire

/-- Every subset of a proper closed set is closed. -/
theorem nodec : NodecSpace Point := by
  intro A ha
  rw [← isOpen_compl_iff]
  have hd : Dense (closure A)ᶜ := interior_eq_empty_iff_dense_compl.mp ha
  have h := (show IsOpen (closure A)ᶜ from isClosed_closure.isOpen_compl) hd.nonempty
  exact fun _ ↦ mem_of_superset h
    (preimage_mono (compl_subset_compl.mpr subset_closure))

/-- The complement of any set of size at most continuum is nonempty and open. -/
theorem not_smallDensity : ¬ Cardinals.density Point ≤ 𝔠 := by
  intro h
  obtain ⟨A, hd, ha⟩ := (Cardinals.density_le_iff aleph0_le_continuum).mp h
  have hu : cell ⁻¹' Aᶜ ∈ large := by
    apply mem_of_superset (co_small ((mk_image_le (f := tag) (s := A)).trans ha))
    exact fun d hd hz ↦ hd ⟨cell d, hz, rfl⟩
  obtain ⟨d, hn⟩ := Filter.nonempty_of_mem hu
  obtain ⟨x, hx, hx'⟩ := hd.inter_open_nonempty Aᶜ (fun _ ↦ hu) ⟨cell d, hn⟩
  exact hx hx'

private def cover : Option Marker → Set Point
  | none => range cell
  | some m => insert (mark m) (cell '' m.1.valᶜ)

private theorem cover_open (i : Option Marker) : IsOpen (cover i) := by
  intro _
  cases i with
  | none => exact mem_of_superset univ_mem fun d _ ↦ mem_range_self d
  | some m =>
    exact mem_of_superset (co_small (m.1.property.le_aleph0.trans aleph0_le_continuum))
      fun d hd ↦ Or.inr (mem_image_of_mem _ hd)

private theorem cover_all : ∀ x : Point, ∃ i, x ∈ cover i := by
  rintro (d | m)
  · exact ⟨none, mem_range_self d⟩
  exact ⟨some m, Or.inl rfl⟩

private theorem unique_cover {m : Marker} {i : Option Marker} (h : mark m ∈ cover i) :
    i = some m := by
  cases i with
  | none => simp [cover] at h
  | some j => exact congrArg some (by simpa [cover, eq_comm] using h)

/-- The marker indexed by all selected labels has a unique cover member missing the selection. -/
theorem not_stronglyStarLindelof : ¬ StarCover.StronglyStarLindelof Point := by
  intro h
  obtain ⟨A, ha, hm⟩ := StarCover.PointStar.elim (b := .countable) h cover cover_open cover_all
  have hc := (show A.Countable from ha).image tag
  obtain ⟨r, hr⟩ := Filter.nonempty_of_mem (co_small (hc.le_aleph0.trans aleph0_le_continuum))
  let m : Marker := (⟨tag '' A, hc⟩, r)
  obtain ⟨i, hi, x, hx, hx'⟩ := hm (mark m)
  rw [unique_cover hi] at hx'
  rcases hx' with rfl | ⟨d, hd, rfl⟩
  · exact hr ⟨_, hx, rfl⟩
  exact hd ⟨_, hx, rfl⟩

end TopologyByExample.LargeDiscreteTail
