/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Refinements
import Mathlib.Order.Preorder.Finite
import Mathlib.Tactic.TypeStar

/-!
# Open cover refinements of C-spaces

Consider open sets contained in a principal upper set. They refine every open cover,
and in a C-space they cover the space. If finitely many cover the closure of a set
`t`, the inclusion-maximal ones cover `t`, and only finitely many of them meet `t`.
Using this for neighbourhoods and for singletons gives star-finite and point-finite
refinements respectively.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CSpace

variable {X : Type*} [TopologicalSpace X]

/-- Open sets contained in some principal upper set. -/
private def pieces (X : Type*) [TopologicalSpace X] : Set (Set X) :=
  {V | IsOpen V ∧ ∃ p : X, ∀ U : Set X, IsOpen U → p ∈ U → V ⊆ U}

private def maximalPieces (X : Type*) [TopologicalSpace X] : Set (Set X) :=
  {V | Maximal (· ∈ pieces X) V}

private theorem pieces_cover [CSpace X] : ⋃₀ pieces X = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨p, -, hx⟩ := exists_mem_interior_saturation univ isOpen_univ x (mem_univ x)
  refine mem_sUnion.mpr ⟨_, ⟨isOpen_interior, p, fun U ho hp y hy ↦ ?_⟩, hx⟩
  exact mem_sInter.mp (interior_subset hy) U ⟨ho, singleton_subset_iff.mpr hp⟩

private theorem refinement {V : Set (Set X)} (h : OpenRefinement (pieces X) V) :
    V ⊆ pieces X := by
  intro v hv
  obtain ⟨u, ⟨-, p, hp⟩, hsub⟩ := h.refines v hv
  exact ⟨h.isOpen v hv, p, fun W ho hw ↦ hsub.trans (hp W ho hw)⟩

private theorem maximal_refines {U : Set (Set X)} (ho : ∀ u ∈ U, IsOpen u)
    (hc : ⋃₀ U = univ) (v : Set X) (hv : v ∈ maximalPieces X) : ∃ u ∈ U, v ⊆ u := by
  obtain ⟨p, hp⟩ := hv.1.2
  obtain ⟨u, hu, hpu⟩ := Refinements.member hc p
  exact ⟨u, hu, hp u (ho u hu) hpu⟩

/-- Any piece meeting `t` lies in a member of any open cover of its closure. -/
private theorem contained {F : Set (Set X)} {t v : Set X} (hF : F ⊆ pieces X)
    (hc : closure t ⊆ ⋃₀ F) (hv : v ∈ pieces X) (hi : (v ∩ t).Nonempty) :
    ∃ u ∈ F, v ⊆ u := by
  obtain ⟨p, hp⟩ := hv.2
  obtain ⟨x, hx, ht⟩ := hi
  have hpt : p ∈ closure t :=
    mem_closure_iff.mpr fun U ho hu ↦ ⟨x, hp U ho hu hx, ht⟩
  obtain ⟨u, hu, hpu⟩ := mem_sUnion.mp (hc hpt)
  exact ⟨u, hu, hp u (hF hu).1 hpu⟩

/-- A finite cover of the closure detects all maximal pieces meeting the set. -/
private theorem finite_cover {F : Set (Set X)} {t : Set X} (hF : F ⊆ pieces X)
    (hf : F.Finite) (hc : closure t ⊆ ⋃₀ F) :
    t ⊆ ⋃₀ maximalPieces X ∧ {v ∈ maximalPieces X | (v ∩ t).Nonempty}.Finite := by
  constructor
  · intro x hx
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp (hc (subset_closure hx))
    obtain ⟨w, ⟨hw, hxw⟩, hm⟩ :=
      (hf.sep (x ∈ ·)).exists_maximal ⟨v, hv, hxv⟩
    refine mem_sUnion.mpr ⟨w, ⟨hF hw, ?_⟩, hxw⟩
    intro u hu hwu
    obtain ⟨a, ha, hua⟩ := contained hF hc hu ⟨x, hwu hxw, hx⟩
    exact hua.trans (hm ⟨ha, hua (hwu hxw)⟩ (hwu.trans hua))
  · refine hf.subset fun v hv ↦ ?_
    obtain ⟨u, hu, hvu⟩ := contained hF hc hv.1.1 hv.2
    exact (Subset.antisymm hvu (hv.1.2 (hF hu) hvu)) ▸ hu

/-- C-spaces with compact closed neighbourhoods are strongly paracompact. -/
theorem stronglyParacompact_of_locallyRelativelyCompact [CSpace X]
    [LocallyRelativelyCompactSpace X] : StronglyParacompactSpace X := by
  have local_cover (x : X) : ∃ t : Set X, IsOpen t ∧ x ∈ t ∧ t ⊆ ⋃₀ maximalPieces X ∧
      {v ∈ maximalPieces X | (v ∩ t).Nonempty}.Finite := by
    obtain ⟨t, ht, hx, hk⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure x
    obtain ⟨F, hF, hf, hc⟩ := hk.elim_finite_subcover_image (b := pieces X) (c := id)
      (fun _ hu ↦ hu.1) (by simp only [id, ← sUnion_eq_biUnion, pieces_cover, subset_univ])
    exact ⟨t, ht, hx, finite_cover hF hf (by simpa only [id, ← sUnion_eq_biUnion] using hc)⟩
  refine ⟨fun U ho hc ↦ ⟨fun _ ↦ maximalPieces X, fun _ ↦
    ⟨fun _ hv ↦ hv.1.1, ?_, maximal_refines ho hc⟩, ?_⟩⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨_, -, hx, hs, -⟩ := local_cover x
    exact hs hx
  · intro v hv
    obtain ⟨p, hp⟩ := hv.1.2
    obtain ⟨t, ht, hx, -, hf⟩ := local_cover p
    exact hf.subset fun _ hu ↦ ⟨hu.1, hu.2.mono (inter_subset_inter_right _ (hp t ht hx))⟩

private theorem metacompact_of_finite_cover
    (h : ∀ x : X, ∃ F ⊆ pieces X, F.Finite ∧ closure {x} ⊆ ⋃₀ F) :
    MetacompactSpace X := by
  have local_cover (x : X) : x ∈ ⋃₀ maximalPieces X ∧ {v ∈ maximalPieces X | x ∈ v}.Finite := by
    obtain ⟨F, hF, hf, hc⟩ := h x
    obtain ⟨hs, hfin⟩ := finite_cover hF hf hc
    exact ⟨hs rfl, hfin.subset fun v hv ↦ ⟨hv.1, x, hv.2, rfl⟩⟩
  refine ⟨fun U ho hc ↦ ⟨maximalPieces X, fun _ hv ↦ hv.1.1,
    eq_univ_of_forall fun x ↦ (local_cover x).1, ?_, maximal_refines ho hc⟩⟩
  intro x
  exact ((local_cover x).2.preimage Subtype.val_injective.injOn).subset
    fun v hx ↦ ⟨v.property, hx⟩

private theorem star_covers {V : Set (Set X)} (ho : ∀ v ∈ V, IsOpen v)
    (hc : ⋃₀ V = univ) (x : X) : closure {x} ⊆ ⋃₀ {v ∈ V | x ∈ v} := by
  intro y hy
  obtain ⟨v, hv, hyv⟩ := Refinements.member hc y
  exact mem_sUnion.mpr ⟨v, ⟨hv, specLE_iff_forall_isOpen.mp hy v (ho v hv) hyv⟩, hyv⟩

/-- Submetacompact C-spaces are metacompact. -/
theorem metacompact_of_submetacompact [CSpace X] [h : SubmetacompactSpace X] :
    MetacompactSpace X := by
  obtain ⟨V, hv, hf⟩ := h.refineCover (pieces X) (fun _ hu ↦ hu.1) pieces_cover
  refine metacompact_of_finite_cover fun x ↦ ?_
  obtain ⟨n, hn⟩ := hf x
  exact ⟨{v ∈ V n | x ∈ v}, fun _ hu ↦ refinement (hv n) hu.1, hn,
    star_covers (hv n).isOpen (hv n).cover x⟩

/-- Countably metacompact meta-Lindelöf C-spaces are metacompact. -/
theorem metacompact_of_countablyMetacompact_metaLindelof [CSpace X]
    [CountablyMetacompactSpace X] [h : MetaLindelofSpace X] : MetacompactSpace X := by
  obtain ⟨V, hv, hf⟩ := h.refineCover (pieces X) (fun _ hu ↦ hu.1) pieces_cover
  refine metacompact_of_finite_cover fun x ↦ ?_
  obtain ⟨W, ho, hc, hfw, hr⟩ := CountablyMetacompactSpace.pointFinite_refinement
    (insert (closure {x})ᶜ {v ∈ V 0 | x ∈ v}) ((hf x).insert _)
    (forall_mem_insert.mpr ⟨isClosed_closure.isOpen_compl, fun _ hz ↦ (hv 0).isOpen _ hz.1⟩)
    (by
      rw [sUnion_insert]
      exact eq_univ_of_forall fun y ↦ or_iff_not_imp_left.mpr fun hy ↦
        star_covers (hv 0).isOpen (hv 0).cover x (not_not.mp hy))
  have fin : {v ∈ W | x ∈ v}.Finite :=
    ((hfw x).image Subtype.val).subset fun v h ↦ ⟨⟨v, h.1⟩, h.2, rfl⟩
  refine ⟨_, ?_, fin, star_covers ho hc x⟩
  intro v hvw
  obtain ⟨u, (rfl | hu), hsub⟩ := hr v hvw.1
  · exact (hsub hvw.2 (subset_closure rfl)).elim
  obtain ⟨-, p, hp⟩ := refinement (hv 0) hu.1
  exact ⟨ho v hvw.1, p, fun U hU hx ↦ hsub.trans (hp U hU hx)⟩

end TopologyByExample.CSpace
