/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicityComparisons
public import TopologyByExample.Theorems.BasisMultiplicityDiscrete
public import TopologyByExample.Theorems.Refinements
import Mathlib.Tactic.TypeStar

/-!
# Basis multiplicities and refinements of covers

Keep the members of a basis subordinate to a cover. Conversely, refining
all covers of a development gives a basis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem basic_refinement {B U : Set (Set X)} (hb : IsTopologicalBasis B)
    (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) :
    ∃ V ⊆ B, OpenRefinement U V := by
  let V := {v ∈ B | ∃ u ∈ U, v ⊆ u}
  refine ⟨V, fun _ h ↦ h.1, fun _ h ↦ hb.isOpen h.1, eq_univ_of_forall fun x ↦ ?_,
    fun _ h ↦ h.2⟩
  obtain ⟨u, hu, hx⟩ := Refinements.member hc x
  obtain ⟨v, hv, hxv, hs⟩ := hb.exists_subset_of_mem_open hx (ho u hu)
  exact mem_sUnion.mpr ⟨v, ⟨hv, u, hu, hs⟩, hxv⟩

/-- Every point-finite basis gives point-finite refinements of all covers. -/
theorem HasPointFiniteBase.metacompact (h : HasPointFiniteBase X) : MetacompactSpace X := by
  obtain ⟨B, hb, h⟩ := h
  constructor
  intro U ho hc
  obtain ⟨V, hv, hr⟩ := basic_refinement hb ho hc
  refine ⟨V, hr.isOpen, hr.cover, fun x ↦ ?_, hr.refines⟩
  refine Set.Finite.of_finite_image ((h x).subset ?_) Subtype.val_injective.injOn
  rintro _ ⟨v, hx, rfl⟩
  exact ⟨hv v.property, hx⟩

/-- Every point-countable basis gives point-countable refinements of all covers. -/
theorem HasPointCountableBase.metaLindelof (h : HasPointCountableBase X) :
    MetaLindelofSpace X := by
  obtain ⟨B, hb, h⟩ := h
  constructor
  intro U ho hc
  obtain ⟨V, hv, hr⟩ := basic_refinement hb ho hc
  refine ⟨fun _ ↦ V, fun _ ↦ hr, fun x ↦ Set.Countable.mono ?_ (h x)⟩
  exact fun _ hy ↦ ⟨hv hy.1, hy.2⟩

/-- Locally countable bases give locally countable refinements. -/
theorem HasLocallyCountableBase.paraLindelof (h : HasLocallyCountableBase X) :
    ParaLindelofSpace X := by
  obtain ⟨B, hb, h⟩ := h
  constructor
  intro U ho hc
  obtain ⟨V, hv, hr⟩ := basic_refinement hb ho hc
  refine ⟨fun _ ↦ V, fun _ ↦ hr, fun x ↦ ?_⟩
  obtain ⟨W, hw, hm⟩ := h x
  refine ⟨W, hw, Set.Countable.mono ?_ hm⟩
  exact fun _ hy ↦ ⟨hv hy.1, hy.2⟩

/-- A locally finite basis restricts to a star-finite one. -/
theorem HasLocallyFiniteBase.stronglyParacompact (h : HasLocallyFiniteBase X) :
    StronglyParacompactSpace X := by
  obtain ⟨B, hb, h⟩ := h
  let D := {U ∈ B | {V ∈ B | (V ∩ U).Nonempty}.Finite}
  have hd : IsTopologicalBasis D := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hu ↦ hb.isOpen hu.1) ?_
    intro x W hx hw
    obtain ⟨V, hv, hm⟩ := BasisMultiplicity.locallyFinite_iff.mpr h x
    obtain ⟨U, hu, hxU, hs⟩ :=
      hb.mem_nhds_iff.mp (Filter.inter_mem (hw.mem_nhds hx) (show V ∈ 𝓝 x from hv))
    refine ⟨U, ⟨hu, Set.Finite.subset hm ?_⟩, hxU, hs.trans inter_subset_left⟩
    rintro A ⟨ha, y, hy, hy'⟩
    exact ⟨ha, y, hy, (hs hy').2⟩
  constructor
  intro U ho hc
  obtain ⟨V, hv, hr⟩ := basic_refinement hd ho hc
  exact ⟨fun _ ↦ V, fun _ ↦ hr,
    fun _ ht ↦ (hv ht).2.subset fun _ hy ↦ ⟨(hv hy.1).1, hy.2⟩⟩

namespace BasisMultiplicity

/-- Refine each stage of a development to obtain a basis with the required bounds. -/
theorem of_refinement [Develop.Developable X] {t : Test} {b : Bound}
    (h : ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
      ∃ V, OpenRefinement U V ∧ Limited t b V) :
    HasBase ℕ t b X := by
  obtain ⟨U, ho, hs⟩ := Develop.Developable.out (X := X)
  choose V hv hm using fun n ↦ h (range (U n))
    (forall_mem_range.mpr fun x ↦ (ho n x).1)
    (eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, mem_range_self x, (ho n x).2⟩)
  refine ⟨V, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, hm⟩
  · intro A ha
    obtain ⟨n, hn⟩ := mem_iUnion.mp ha
    exact (hv n).isOpen A hn
  intro x A hx ha
  obtain ⟨n, hn⟩ := hs x A (ha.mem_nhds hx)
  obtain ⟨W, hw, hxW⟩ := Refinements.member (hv n).cover x
  obtain ⟨_, ⟨y, rfl⟩, hW⟩ := (hv n).refines W hw
  exact ⟨W, mem_iUnion.mpr ⟨n, hw⟩, hxW, hW.trans (hn y (hW hxW))⟩

end BasisMultiplicity

open BasisMultiplicity

/-- A metacompact development gives a σ-point-finite basis. -/
theorem HasSigmaPointFiniteBase.of_developable [Develop.Developable X] [MetacompactSpace X] :
    HasSigmaPointFiniteBase X := by
  refine sigmaPointFinite.mpr (of_refinement fun _ ho hc ↦ ?_)
  obtain ⟨V, hv, h⟩ := finite_refinement ho hc
  exact ⟨V, hv, point_iff.mpr h⟩

/-- Meta-Lindelöfness and a development give a point-countable basis. -/
theorem HasPointCountableBase.of_developable [Develop.Developable X] [hl : MetaLindelofSpace X] :
    HasPointCountableBase X := by
  refine pointCountable_iff_sigma.mpr (of_refinement fun U ho hc ↦ ?_)
  obtain ⟨V, hv, h⟩ := hl.refineCover U ho hc
  exact ⟨V 0, hv 0, point_iff.mpr h⟩

/-- Para-Lindelöfness and a development give a σ-locally countable basis. -/
theorem HasSigmaLocallyCountableBase.of_developable
    [Develop.Developable X] [hl : ParaLindelofSpace X] : HasSigmaLocallyCountableBase X := by
  refine sigmaLocallyCountable.mpr (of_refinement fun U ho hc ↦ ?_)
  obtain ⟨V, hv, h⟩ := hl.refineCover U ho hc
  exact ⟨V 0, hv 0, h⟩

end TopologyByExample
