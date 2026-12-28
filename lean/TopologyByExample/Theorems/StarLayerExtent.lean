/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicity
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.StarCovering

/-!
# Star selections and countable extent

In a star-Lindelöf space a locally countable open family covering a closed set
has a countable subfamily covering it. Apply this to a closed discrete subspace
one basic layer at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarCover.StarLindelof

variable {X : Type*} [TopologicalSpace X]

/-- A locally countable family of open sets covering a closed set in a star-Lindelöf space
has a countable subfamily covering that set. -/
theorem countable_subcover (h : StarLindelof X) {D : Set X} (hd : IsClosed D)
    (B : Set (Set X)) (ho : ∀ U ∈ B, IsOpen U) (hc : D ⊆ ⋃₀ B)
    (hl : ∀ x : X, ∃ V ∈ 𝓝 x, {U ∈ B | (U ∩ V).Nonempty}.Countable) :
    ∃ A ⊆ B, A.Countable ∧ D ⊆ ⋃₀ A := by
  let hit (V : Set X) := {U ∈ B | (U ∩ V).Nonempty}
  let 𝒰 := {V : Set X | IsOpen V ∧ (hit V).Countable ∧ (V ⊆ Dᶜ ∨ ∃ U ∈ B, V ⊆ U)}
  have cover : ⋃₀ 𝒰 = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨V, hv, hv'⟩ := hl x
    have hw : ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ (W ⊆ Dᶜ ∨ ∃ U ∈ B, W ⊆ U) := by
      by_cases hx : x ∈ D
      · obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp (hc hx)
        exact ⟨U, ho _ hu, hxu, .inr ⟨U, hu, Subset.rfl⟩⟩
      exact ⟨Dᶜ, hd.isOpen_compl, hx, .inl Subset.rfl⟩
    obtain ⟨W, hw, hx, hsub⟩ := hw
    refine mem_sUnion.mpr ⟨interior V ∩ W, ⟨isOpen_interior.inter hw, hv'.mono ?_, ?_⟩,
      mem_interior_iff_mem_nhds.mpr hv, hx⟩
    · rintro U ⟨hu, y, hy, hy', -⟩
      exact ⟨hu, y, hy, interior_subset hy'⟩
    · rcases hsub with hs | ⟨U, hu, hs⟩
      · exact .inl (inter_subset_right.trans hs)
      exact .inr ⟨U, hu, inter_subset_right.trans hs⟩
  obtain ⟨𝒱, hv, hcount, he⟩ := h 𝒰 (fun _ hU ↦ hU.1) cover
  have hv' : 𝒱.Countable := hcount
  refine ⟨⋃ V ∈ 𝒱, hit V, ?_, hv'.biUnion fun _ hV ↦ (hv hV).2.1, ?_⟩
  · intro U hu
    obtain ⟨V, _, hU⟩ := mem_iUnion₂.mp hu
    exact hU.1
  intro x hx
  have hmem : x ∈ star (⋃₀ 𝒱) 𝒰 := he.symm ▸ mem_univ x
  obtain ⟨W, hw, hxw, V, hV, y, hy, hy'⟩ := mem_family_star.mp hmem
  obtain ⟨U, hu, hs⟩ := hw.2.2.resolve_left fun hwd ↦ hwd hxw hx
  exact mem_sUnion.mpr ⟨U, mem_iUnion₂.mpr ⟨V, hV, hu, y, hs hy, hy'⟩, hs hxw⟩

/-- A σ-locally countable base gives countable extent in a star-Lindelöf space. -/
theorem countableExtent (h : StarLindelof X) (hb : HasSigmaLocallyCountableBase X) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  obtain ⟨B, hb, hl⟩ := hb
  refine countableExtent_iff.mpr fun D hc hd ↦ ?_
  let C (n : ℕ) := {U ∈ B n | (D ∩ U).Countable}
  have small (n : ℕ) : (D ∩ ⋃₀ C n).Countable := by
    have ho : ∀ U ∈ C n, IsOpen U :=
      fun _ hu ↦ hb.isOpen (mem_iUnion.mpr ⟨n, hu.1⟩)
    have hloc (x : X) : ∃ V ∈ 𝓝 x, {U ∈ C n | (U ∩ V).Nonempty}.Countable := by
      obtain ⟨V, hv, hV⟩ := hl n x
      refine ⟨V, hv, hV.mono ?_⟩
      exact fun _ hu ↦ ⟨hu.1.1, hu.2⟩
    have hclosed : IsClosed (D ∩ ⋃₀ C n) :=
      isClosed_of_subset_discrete_closed inter_subset_left hd hc
    obtain ⟨A, ha, hcount, hsub⟩ := h.countable_subcover hclosed (C n) ho inter_subset_right hloc
    refine (hcount.biUnion fun U hU ↦ (ha hU).2).mono fun x hx ↦ ?_
    obtain ⟨U, hu, hxU⟩ := mem_sUnion.mp (hsub hx)
    exact mem_iUnion₂.mpr ⟨U, hu, hx.1, hxU⟩
  refine (countable_iUnion small).mono fun x hx ↦ ?_
  obtain ⟨V, ho, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
  have hxV : x ∈ V := (show x ∈ V ∩ D by rw [he]; rfl).1
  obtain ⟨U, hu, hxU, hsub⟩ := hb.mem_nhds_iff.mp (ho.mem_nhds hxV)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  have hcount : (D ∩ U).Countable := by
    refine (countable_singleton x).mono ?_
    rw [← he]
    exact fun _ h ↦ ⟨hsub h.2, h.1⟩
  exact mem_iUnion.mpr ⟨n, hx, mem_sUnion.mpr ⟨U, ⟨hn, hcount⟩, hxU⟩⟩

end TopologyByExample.StarCover.StarLindelof
