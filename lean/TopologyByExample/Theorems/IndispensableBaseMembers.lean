/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicityCompact
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.LindelofSigma
import TopologyByExample.Theorems.LeafBundle006

/-!
# Point-countable bases and finite subcovers

In an R₀ space we can make each nonempty basic set the sole member of
a basic open cover through a chosen point. A countable family of sets
on which finite subfamilies still suffice then detects every nonempty
basic set as indispensable in a finite cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

open BasisMultiplicity

variable {X : Type*} [TopologicalSpace X] [R0Space X]

/-- A point-countable base is countable if a countable family supplies, for every
point and open cover, a set containing the point covered by finitely many members. -/
theorem countable_basis_of_finite_subcovers {B : Set (Set X)} (hb : IsTopologicalBasis B)
    (hc : ∀ x : X, {U ∈ B | x ∈ U}.Countable) {N : Set (Set X)} (hn : N.Countable)
    (h : ∀ x : X, ∀ C : Set (Set X), (∀ V ∈ C, IsOpen V) → (∀ y, ∃ V ∈ C, y ∈ V) →
      ∃ A ∈ N, x ∈ A ∧ ∃ F ⊆ C, F.Finite ∧ A ⊆ ⋃₀ F) : B.Countable := by
  refine ((hn.biUnion fun A _ ↦ countable_iUnion (countable_essential hc A)).insert ∅).mono ?_
  intro U hu
  rcases U.eq_empty_or_nonempty with he | ⟨x, hx⟩
  · exact Or.inl he
  let C := {V ∈ B | x ∈ V → V = U}
  have hcov (y : X) : ∃ V ∈ C, y ∈ V := by
    by_cases hy : y ∈ U
    · exact ⟨U, ⟨hu, fun _ ↦ rfl⟩, hy⟩
    have hy' : y ∈ (closure {x})ᶜ := fun he ↦
      hy ((specializes_iff_mem_closure.mpr he).symm.mem_open (hb.isOpen hu) hx)
    obtain ⟨V, hv, hyv, hs⟩ := hb.mem_nhds_iff.mp (isClosed_closure.isOpen_compl.mem_nhds hy')
    exact ⟨V, ⟨hv, fun hxv ↦ (hs hxv (subset_closure rfl)).elim⟩, hyv⟩
  obtain ⟨A, ha, hxa, F, hf, hfin, hsub⟩ := h x C (fun _ hv ↦ hb.isOpen hv.1) hcov
  obtain ⟨V, hv, hxv⟩ := mem_sUnion.mp (hsub hxa)
  have huF : U ∈ F := (hf hv).2 hxv ▸ hv
  right
  refine mem_biUnion ha (mem_iUnion.mpr
    ⟨hfin.toFinset.card, hfin.toFinset, le_rfl, ?_, ?_, hfin.mem_toFinset.mpr huF, x, hxa, ?_⟩)
  · exact fun _ hw ↦ (hf (hfin.mem_toFinset.mp hw)).1
  · intro y hy
    obtain ⟨W, hw, hyw⟩ := mem_sUnion.mp (hsub hy)
    exact ⟨W, hfin.mem_toFinset.mpr hw, hyw⟩
  · exact fun _ hw ↦ (hf (hfin.mem_toFinset.mp hw)).2

/-- A Lindelöf Σ-space supplies a network member inside the union of a finite
subcover of the compact set through a given point. -/
theorem HasPointCountableBase.secondCountable_of_lindelofSigma (hb : HasPointCountableBase X)
    (h : LindelofSigma X) : SecondCountableTopology X := by
  obtain ⟨B, hb, hc⟩ := hb
  obtain ⟨N, hn, h⟩ := h
  refine hb.secondCountableTopology (countable_basis_of_finite_subcovers hb hc hn ?_)
  intro x C ho hcov
  obtain ⟨K, hx, hk, hK⟩ := h x
  have he : K ⊆ ⋃ V ∈ C, V := by
    intro y _
    obtain ⟨V, hv, hy⟩ := hcov y
    exact mem_iUnion₂.mpr ⟨V, hv, hy⟩
  obtain ⟨F, hf, hfin, hsub⟩ := hk.elim_finite_subcover_image (c := id) ho he
  have hKF : K ⊆ ⋃₀ F := by simpa only [sUnion_eq_biUnion, id_eq] using hsub
  have hopen : IsOpen (⋃₀ F) := isOpen_sUnion fun V hv ↦ ho V (hf hv)
  obtain ⟨A, ha, hka, hA⟩ := hK _ (hopen.mem_nhdsSet.mpr hKF)
  exact ⟨A, ha, hka hx, F, hf, hfin, hA⟩

/-- In a σ-relatively compact space, choose a relatively compact piece through the point. -/
theorem HasPointCountableBase.secondCountable_of_sigmaRelative [CoverGames.SigmaRelative X]
    (hb : HasPointCountableBase X) : SecondCountableTopology X := by
  obtain ⟨B, hb, hc⟩ := hb
  obtain ⟨S, hs, hr⟩ := CoverGames.SigmaRelative.out (X := X)
  refine hb.secondCountableTopology
    (countable_basis_of_finite_subcovers hb hc (countable_range S) ?_)
  intro x C ho hcov
  obtain ⟨n, hn⟩ := iUnion_eq_univ_iff.mp hs x
  obtain ⟨U, hu, -⟩ := hcov x
  exact ⟨S n, mem_range_self n, hn, hr n C (SatX3.legal_point_iff.mpr ⟨⟨U, hu⟩, ho, hcov⟩)⟩

end TopologyByExample
