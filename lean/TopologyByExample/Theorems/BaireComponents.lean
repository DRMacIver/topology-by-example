/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.LeafBundle026
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic.TypeStar

/-!
# Open components and covering properties

In an extremally disconnected space, an open set meeting a component has
the whole component in its closure. Local finiteness therefore bounds
the number of members meeting a component. On open components of a
Baire space the same holds for point-finite families of open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.BaireComponents

open LocalHomotopy

variable {X : Type*} [TopologicalSpace X]

/-- Compact open components supply both closed compact neighbourhoods
and locally finite refinements of arbitrary open covers. -/
theorem of_compact_components (h : OpenComponents X)
    (hk : ∀ x : X, IsCompact (connectedComponent x)) :
    ParacompactSpace X ∧ LocallyRelativelyCompactSpace X := by
  classical
  have ho := components_iff.mp h
  refine ⟨⟨fun ι U hU hcov ↦ ?_⟩, ⟨fun x ↦ ⟨_, ho x, mem_connectedComponent, ?_⟩⟩⟩
  · choose! F hF using fun C : Set X ↦ fun hc : IsCompact C ↦
      hc.elim_finite_subcover U hU (hcov.symm ▸ subset_univ _)
    let V (i : ι) := ⋃ (x : X) (_ : i ∈ F (connectedComponent x)), connectedComponent x ∩ U i
    refine ⟨ι, V, fun i ↦ isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦ (ho x).inter (hU i),
      eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_, fun i ↦ ⟨i, ?_⟩⟩
    · obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (hF _ (hk x) mem_connectedComponent)
      exact mem_iUnion.mpr ⟨i, mem_iUnion₂.mpr ⟨x, hi, mem_connectedComponent, hx⟩⟩
    · refine ⟨_, (ho x).mem_nhds mem_connectedComponent,
        (F (connectedComponent x)).finite_toSet.subset ?_⟩
      rintro i ⟨z, hz, hxz⟩
      obtain ⟨y, hi, hyz, _⟩ := mem_iUnion₂.mp hz
      rwa [(connectedComponent_eq hyz).trans (connectedComponent_eq hxz).symm] at hi
    exact iUnion_subset fun _ ↦ iUnion_subset fun _ ↦ inter_subset_right
  rw [isClosed_connectedComponent.closure_eq]
  exact hk x

variable [ExtremallyDisconnected X]

/-- An open set meeting a component has the entire component in its closure. -/
private theorem component_subset_closure {x : X} {U : Set X} (ho : IsOpen U)
    (h : (U ∩ connectedComponent x).Nonempty) : connectedComponent x ⊆ closure U := by
  obtain ⟨y, hy, hyc⟩ := h
  exact isPreconnected_connectedComponent.subset_isClopen
    ⟨isClosed_closure, ExtremallyDisconnected.open_closure U ho⟩ ⟨y, hyc, subset_closure hy⟩

/-- A point-finite open family is locally finite on a Baire space with
open components and extremal disconnectedness. -/
theorem locallyFinite [BaireSpace X] (h : OpenComponents X) {ι : Type*} {V : ι → Set X}
    (ho : ∀ i, IsOpen (V i)) (hf : ∀ x, {i | x ∈ V i}.Finite) : LocallyFinite V := by
  intro x
  have hc := components_iff.mp h x
  refine ⟨_, hc.mem_nhds mem_connectedComponent, ?_⟩
  by_contra hinf
  obtain ⟨s, hs, hsc, hsi⟩ := Set.Infinite.exists_subset_countable_infinite hinf
  let W (i : ι) := V i ∪ (connectedComponent x)ᶜ
  have hd (i : ι) (hi : i ∈ s) : Dense (W i) := by
    intro z
    by_cases hz : z ∈ connectedComponent x
    · exact closure_mono subset_union_left (component_subset_closure (ho i) (hs hi) hz)
    exact subset_closure (Or.inr hz)
  have hdense := dense_biInter_of_isOpen
    (fun i _ ↦ (ho i).union isClosed_connectedComponent.isOpen_compl) hsc hd
  obtain ⟨y, hy, hyi⟩ := hdense.inter_open_nonempty _ hc ⟨x, mem_connectedComponent⟩
  exact hsi ((hf y).subset fun i hi ↦ (mem_iInter₂.mp hyi i hi).resolve_right
    (fun hn ↦ hn hy))

/-- A point-finite refinement of a countable cover is already locally finite. -/
theorem countablyParacompact [BaireSpace X] [CountablyMetacompactSpace X]
    (h : OpenComponents X) : CountablyParacompactSpace X := by
  constructor
  intro U hu ho hc
  obtain ⟨V, hv, hcov, hf, hr⟩ := CountablyMetacompactSpace.pointFinite_refinement U hu ho hc
  exact ⟨V, hv, hcov, locallyFinite h (fun v : V ↦ hv v v.property) hf, hr⟩

/-- Even components which are not open are countably compact under
countable paracompactness and extremal disconnectedness. -/
theorem countablyCompact_component [CountablyParacompactSpace X] (x : X) :
    IsCountablyCompact (connectedComponent x) := by
  classical
  refine isCountablyCompact_iff_countable_open_cover.mpr fun U ho hc ↦ ?_
  obtain ⟨V, hv, hcov, hlf, hsub⟩ := CountablyParacompactSpace.locallyFinite_refinement
    (insert (connectedComponent x)ᶜ (range U)) ((countable_range U).insert _)
    (forall_mem_insert.mpr ⟨isClosed_connectedComponent.isOpen_compl, forall_mem_range.mpr ho⟩)
    (by
      rw [sUnion_insert, sUnion_range]
      exact eq_univ_of_forall fun y ↦ or_iff_not_imp_left.mpr fun hy ↦ hc (not_not.mp hy))
  obtain ⟨W, hw, hfin⟩ := hlf x
  let M := {v : V | (v.val ∩ connectedComponent x).Nonempty}
  have hm : M.Finite := by
    apply hfin.subset
    intro v hm
    have hx := component_subset_closure (hv _ v.property) hm mem_connectedComponent
    obtain ⟨z, hzw, hzv⟩ := mem_closure_iff_nhds.mp hx W hw
    exact ⟨z, hzv, hzw⟩
  have : Fintype M := hm.fintype
  have refines (v : M) : ∃ i, v.val.val ⊆ U i := by
    obtain ⟨_, (rfl | ⟨i, rfl⟩), hs⟩ := hsub _ v.val.property
    · obtain ⟨z, hz, hzc⟩ := v.property
      exact (hs hz hzc).elim
    exact ⟨i, hs⟩
  choose f hf using refines
  refine ⟨Finset.univ.image f, fun y hy ↦ ?_⟩
  obtain ⟨v, hv', hyv⟩ := Refinements.member hcov y
  let w : M := ⟨⟨v, hv'⟩, y, hyv, hy⟩
  exact mem_iUnion₂.mpr ⟨f w, Finset.mem_image_of_mem _ (Finset.mem_univ w), hf w hyv⟩

/-- Either covering hypothesis upgrades countable compactness of the closed
components to compactness. -/
theorem compact_component [CountablyParacompactSpace X]
    (h : SubmetacompactSpace X ∨ MetaLindelofSpace X) (x : X) :
    IsCompact (connectedComponent x) := by
  rcases h with h | h
  · exact compact_of_submeta isClosed_connectedComponent (countablyCompact_component x)
  exact compact_of_meta isClosed_connectedComponent (countablyCompact_component x)

/-- A countably paracompact meta-Lindelöf space with these components is paracompact. -/
theorem paracompact_meta [CountablyParacompactSpace X] [MetaLindelofSpace X]
    (h : OpenComponents X) : ParacompactSpace X :=
  (of_compact_components h (compact_component (.inr inferInstance))).1

/-- Countable paracompactness and the meta-Lindelöf property give compact open components. -/
theorem locallyRelativelyCompact_meta [CountablyParacompactSpace X] [MetaLindelofSpace X]
    (h : OpenComponents X) : LocallyRelativelyCompactSpace X :=
  (of_compact_components h (compact_component (.inr inferInstance))).2

/-- A countably paracompact submetacompact space with these components is paracompact. -/
theorem paracompact_submeta [CountablyParacompactSpace X] [SubmetacompactSpace X]
    (h : OpenComponents X) : ParacompactSpace X :=
  (of_compact_components h (compact_component (.inl inferInstance))).1

/-- Countable paracompactness and submetacompactness give compact open components. -/
theorem locallyRelativelyCompact_submeta [CountablyParacompactSpace X] [SubmetacompactSpace X]
    (h : OpenComponents X) : LocallyRelativelyCompactSpace X :=
  (of_compact_components h (compact_component (.inl inferInstance))).2

/-- Baire category gives paracompactness under submetacompactness. -/
theorem paracompact_baire [BaireSpace X] [SubmetacompactSpace X]
    (h : OpenComponents X) : ParacompactSpace X := by
  have := Refinements.countablyMetacompact_of_submeta (X := X)
  have := countablyParacompact h
  exact paracompact_submeta h

/-- Baire category gives local relative compactness under submetacompactness. -/
theorem locallyRelativelyCompact_baire [BaireSpace X] [SubmetacompactSpace X]
    (h : OpenComponents X) : LocallyRelativelyCompactSpace X := by
  have := Refinements.countablyMetacompact_of_submeta (X := X)
  have := countablyParacompact h
  exact locallyRelativelyCompact_submeta h

end TopologyByExample.BaireComponents
