/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StronglyKCCriteria
public import TopologyByExample.Theorems.SmallClasses
import all TopologyByExample.Theorems.StronglyKCCriteria

/-!
# Compact closures via point-countable refinements

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StronglyKCCriteria

noncomputable section

variable {X : Type*} [TopologicalSpace X] [RegularSpace X]

/-- A countably compact set has compact closure if every open cover
has refinements that are point-countable at each point at some stage. -/
theorem compact_closure_of_stages {A : Set X} (ha : IsCountablyCompact A)
    (h : CoverRefinable X fun V ↦ ∀ x, ∃ n, {v ∈ V n | x ∈ v}.Countable) :
    IsCompact (closure A) := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U ho hu ↦ ?_
  let M := {V : Set X | IsOpen V ∧ (Disjoint V A ∨ ∃ i, closure V ⊆ U i)}
  have hc : ⋃₀ M = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ closure A
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hu hx)
      obtain ⟨S, hs, hsc, hsi⟩ := exists_mem_nhds_isClosed_subset ((ho i).mem_nhds hi)
      exact mem_sUnion.mpr ⟨interior S, ⟨isOpen_interior, Or.inr
        ⟨i, (closure_minimal interior_subset hsc).trans hsi⟩⟩,
        mem_interior_iff_mem_nhds.mpr hs⟩
    · exact mem_sUnion.mpr ⟨(closure A)ᶜ, ⟨isClosed_closure.isOpen_compl, Or.inl
        (disjoint_left.mpr fun _ h₁ h₂ ↦ h₁ (subset_closure h₂))⟩, hx⟩
  obtain ⟨F, hf, hfin, hcov⟩ := exists_finite_subcover_of_stages ha h (M := M)
    (fun _ hv ↦ hv.1) hc
  let C := {V ∈ F | ∃ i, closure V ⊆ U i}
  have hC : C.Finite := hfin.subset fun _ he ↦ he.1
  have sub : A ⊆ ⋃ V ∈ C, closure V := by
    intro x hx
    obtain ⟨V, hv, hxv⟩ := mem_sUnion.mp (hcov hx)
    exact mem_iUnion₂.mpr ⟨V, ⟨hv, (hf hv).2.resolve_left fun d ↦
      disjoint_left.mp d hxv hx⟩, subset_closure hxv⟩
  have sub' := closure_minimal sub (hC.isClosed_biUnion fun _ _ ↦ isClosed_closure)
  choose i hi using fun V : C ↦ V.property.2
  have := hC.fintype
  refine ⟨Finset.univ.image i, fun x hx ↦ ?_⟩
  obtain ⟨V, hv, hxv⟩ := mem_iUnion₂.mp (sub' hx)
  exact mem_iUnion₂.mpr ⟨i ⟨V, hv⟩, Finset.mem_image.mpr
    ⟨⟨V, hv⟩, Finset.mem_univ _, rfl⟩, hi ⟨V, hv⟩ hxv⟩

/-- Meta-Lindelöf refinements need only a single stage. -/
theorem compact_closure_meta [h : MetaLindelofSpace X] {A : Set X}
    (ha : IsCountablyCompact A) : IsCompact (closure A) := by
  apply compact_closure_of_stages ha
  constructor
  intro U ho hu
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hu
  exact ⟨V, hv, fun x ↦ ⟨0, hp x⟩⟩

/-- A point-finite stage at a point is point-countable there. -/
theorem compact_closure_submeta [h : SubmetacompactSpace X] {A : Set X}
    (ha : IsCountablyCompact A) : IsCompact (closure A) := by
  apply compact_closure_of_stages ha
  constructor
  intro U ho hu
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hu
  refine ⟨V, hv, fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := hp x
  exact ⟨n, hn.countable⟩

variable [T1Space X] [h : AnticompactSpace X]

/-- Countably compact sets in anticompact regular T₁ meta-Lindelöf spaces are finite. -/
theorem anticompact_meta [MetaLindelofSpace X] : StronglyKCSpace X :=
  ⟨fun _ ha ↦ ((h.finite_of_isCompact _ (compact_closure_meta ha)).subset subset_closure).isClosed⟩

/-- The same conclusion holds with a sequence of point-finite stages. -/
theorem anticompact_submeta [SubmetacompactSpace X] : StronglyKCSpace X :=
  ⟨fun _ ha ↦ ((h.finite_of_isCompact _ (compact_closure_submeta ha)).subset
    subset_closure).isClosed⟩

end

end TopologyByExample.StronglyKCCriteria
