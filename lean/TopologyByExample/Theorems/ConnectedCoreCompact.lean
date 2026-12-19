/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarCountableCovers
import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Connected core-compact para-Lindelöf spaces

Refine an open cover first by sets way below its members and then by a locally
countable family. The latter cover is star-countable, so connectedness gives
a countable subcover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A set way below an open set meets only countably many members of a locally
countable family. -/
theorem WayBelowOpen.countable_meeting {V U : Set X} {B : Set (Set X)}
    (h : WayBelowOpen V U)
    (hb : ∀ x, ∃ t ∈ 𝓝 x, {b ∈ B | (b ∩ t).Nonempty}.Countable) :
    {b ∈ B | (b ∩ V).Nonempty}.Countable := by
  let hits (W : Set X) := {b ∈ B | (b ∩ W).Nonempty}
  let 𝒰 := {W : Set X | IsOpen W ∧ (hits W).Countable}
  have hcov : U ⊆ ⋃₀ 𝒰 := by
    intro x _
    obtain ⟨t, ht, hc⟩ := hb x
    refine mem_sUnion.mpr ⟨interior t, ⟨isOpen_interior, hc.mono ?_⟩,
      mem_interior_iff_mem_nhds.mpr ht⟩
    exact fun _ hb ↦ ⟨hb.1, hb.2.mono (inter_subset_inter_right _ interior_subset)⟩
  obtain ⟨F, hF, hfin, hV⟩ := h.2 𝒰 (fun _ hW ↦ hW.1) hcov
  refine (hfin.countable.biUnion (t := fun W _ ↦ hits W) fun _ hW ↦ (hF hW).2).mono ?_
  rintro b ⟨hb, x, hx, hxV⟩
  obtain ⟨W, hw, hxw⟩ := mem_sUnion.mp (hV hxV)
  exact mem_iUnion₂.mpr ⟨W, hw, hb, x, hx, hxw⟩

variable [CoreCompactSpace X] [ParaLindelofSpace X]

/-- Every open cover of a core-compact para-Lindelöf space has a star-countable
open refinement whose members are way below the original members. -/
theorem exists_starCountableCover_of_coreCompact_paraLindelof {ι : Type*}
    (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hc : univ ⊆ ⋃ i, U i) :
    ∃ V : Set (Set X), StarCountableCover (fun v : V ↦ v.val) ∧
      ∀ v : V, ∃ i, WayBelowOpen v.val (U i) := by
  let W := {w : Set X | IsOpen w ∧ ∃ i, WayBelowOpen w (U i)}
  have hw : ⋃₀ W = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_univ x))
    obtain ⟨w, hwo, hx, hwu⟩ := CoreCompactSpace.exists_wayBelowOpen _ (ho i) x hi
    exact mem_sUnion.mpr ⟨w, ⟨hwo, i, hwu⟩, hx⟩
  obtain ⟨V, hv, hloc⟩ := (‹ParaLindelofSpace X›).refineCover W (fun _ h ↦ h.1) hw
  have below (v : V 0) : ∃ i, WayBelowOpen v.val (U i) := by
    obtain ⟨w, ⟨_, i, hi⟩, hsub⟩ := (hv 0).refines v.val v.property
    exact ⟨i, WayBelowOpen.mono hsub hi subset_rfl⟩
  refine ⟨V 0, ⟨fun v ↦ (hv 0).isOpen _ v.property,
    sUnion_eq_iUnion.symm.trans (hv 0).cover, ?_⟩, below⟩
  intro v
  obtain ⟨i, hi⟩ := below v
  refine ((hi.countable_meeting hloc).preimage
    (f := ((↑) : V 0 → Set X)) Subtype.val_injective).mono ?_
  exact fun w hw ↦ ⟨w.property, hw⟩

/-- Every connected core-compact para-Lindelöf space is Lindelöf. -/
theorem lindelof_of_connected_coreCompact_paraLindelof [PreconnectedSpace X] :
    LindelofSpace X := by
  refine ⟨isLindelof_of_countable_subcover fun U ho hc ↦ ?_⟩
  obtain ⟨V, hv, hsub⟩ := exists_starCountableCover_of_coreCompact_paraLindelof U ho hc
  obtain ⟨S, hs, hcov⟩ := hv.countable_subcover
  choose i hi using hsub
  refine ⟨i '' S, hs.image i, fun x hx ↦ ?_⟩
  obtain ⟨v, hvS, hxv⟩ := mem_iUnion₂.mp (hcov.ge hx)
  exact mem_iUnion₂.mpr ⟨i v, mem_image_of_mem i hvS, (hi v).1 hxv⟩

end TopologyByExample
