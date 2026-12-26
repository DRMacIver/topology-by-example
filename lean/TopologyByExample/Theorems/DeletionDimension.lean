/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableDeletion
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Regular subspaces after countable deletions

In a hereditarily Lindelöf space with countable tightness, allowing countable
deletions from open sets forces all regular subspaces to be countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

variable {X : Type} [TopologicalSpace X] [HereditarilyLindelofSpace X]

private theorem countable_small_traces (L : Set X) :
    {x ∈ L | ∃ V ∈ 𝓝 x, (L ∩ V).Countable}.Countable := by
  let A := {x ∈ L | ∃ V ∈ 𝓝 x, (L ∩ V).Countable}
  let B := {V : Set X | IsOpen V ∧ (L ∩ V).Countable}
  have hc : A ⊆ ⋃ v : B, v.val := by
    rintro x ⟨_, V, hv, h⟩
    exact mem_iUnion.mpr ⟨⟨interior V, isOpen_interior,
      h.mono (inter_subset_inter_right L interior_subset)⟩, mem_interior_iff_mem_nhds.mpr hv⟩
  obtain ⟨T, ht, he⟩ := (HereditarilyLindelofSpace.isLindelof A).elim_countable_subcover
    (fun v : B ↦ v.val) (fun v ↦ v.property.1) hc
  refine (ht.biUnion fun v _ ↦ v.property.2).mono fun x hx ↦ ?_
  obtain ⟨v, hv, hxv⟩ := mem_iUnion₂.mp (he hx)
  exact mem_iUnion₂.mpr ⟨v, hv, hx.1, hxv⟩

variable [CountablyTightSpace X]

/-- Every regular subspace of the countable-deletion refinement is countable. -/
theorem countable_of_regular (S : Set (CountableDeletion X)) [RegularSpace S] : S.Countable := by
  let L := mk ⁻¹' S
  let A := {x ∈ L | ∃ V ∈ 𝓝 x, (L ∩ V).Countable}
  have ha : A.Countable := countable_small_traces L
  refine Set.Countable.mono ?_ (ha.image (mk : X → CountableDeletion X))
  intro y hy
  refine ⟨out y, ?_, rfl⟩
  let x := out y
  have hxl : x ∈ L := hy
  by_contra hx
  have hcl : x ∈ closure (L \ insert x A) := by
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    by_contra hn
    refine hx ⟨hxl, U, hu, (ha.insert x).mono ?_⟩
    rintro z ⟨hz, hzU⟩
    exact by_contra fun he ↦ hn ⟨z, hzU, hz, he⟩
  obtain ⟨D, hd, hdc, hxd⟩ := CountablyTightSpace.out _ _ hcl
  let E := (out : CountableDeletion X → X) ⁻¹' D
  have he : IsClosed E := isClosedOfCountable (hdc.preimage fun _ _ h ↦ h)
  let a : S := ⟨y, hy⟩
  have hae : a ∈ Subtype.val ⁻¹' Eᶜ := fun h ↦ (hd h).2 (mem_insert _ _)
  obtain ⟨W, hw, hwc, hwe⟩ := exists_mem_nhds_isClosed_subset
    ((he.isOpen_compl.preimage continuous_subtypeVal).mem_nhds hae)
  obtain ⟨P, hp, hpw⟩ := isOpen_induced_iff.mp (isOpen_interior (s := W))
  obtain ⟨Q, hq, hqw⟩ := isOpen_induced_iff.mp hwc.isOpen_compl
  have hap : a.val ∈ P := by
    change a ∈ Subtype.val ⁻¹' P
    rw [hpw]
    exact mem_interior_iff_mem_nhds.mpr hw
  obtain ⟨U, hu, hxu, I, hi, hP⟩ := isOpenIff.mp hp _ hap
  obtain ⟨d, hdu, hdd⟩ := mem_closure_iff_nhds.mp hxd U (hu.mem_nhds hxu)
  let b : S := ⟨mk d, (hd hdd).1⟩
  have hbq : b.val ∈ Q := by
    change b ∈ Subtype.val ⁻¹' Q
    rw [hqw]
    exact fun h ↦ hwe h hdd
  obtain ⟨V, hv, hdv, J, hj, hQ⟩ := isOpenIff.mp hq _ hbq
  refine (hd hdd).2 (Or.inr ⟨(hd hdd).1, _, (hu.inter hv).mem_nhds ⟨hdu, hdv⟩,
    (hi.union hj).mono ?_⟩)
  rintro z ⟨hz, hzU, hzV⟩
  by_contra hn
  let c : S := ⟨mk z, hz⟩
  have hcp : c ∈ Subtype.val ⁻¹' P := hP _ hzU (fun h ↦ hn (Or.inl h))
  have hcq : c ∈ Subtype.val ⁻¹' Q := hQ _ hzV (fun h ↦ hn (Or.inr h))
  rw [hpw] at hcp
  rw [hqw] at hcq
  exact hcq (interior_subset hcp)

/-- Countable dimensionality of the refinement forces countability. -/
theorem countable_of_countableDimensional [CountableDimensionalSpace (CountableDeletion X)] :
    Countable X := by
  obtain ⟨S, he, hs⟩ := CountableDimensionalSpace.out (X := CountableDeletion X)
  have hc := countable_iUnion fun n ↦ countable_of_regular (S n)
  rw [he] at hc
  exact countable_univ_iff.mp hc

end TopologyByExample.CountableDeletion
