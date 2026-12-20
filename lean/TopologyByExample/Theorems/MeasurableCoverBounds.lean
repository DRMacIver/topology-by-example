/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SparseTwin062
public import TopologyByExample.Cardinals.Basic
import TopologyByExample.Theorems.SparseTwin013
import Mathlib.Tactic.TypeStar

/-!
# Counting cover members below every measurable cardinal

Point-countable stars transfer a bound on the cardinality of closed discrete
sets to open covers. At Gδ points, a convergent countably complete ultrafilter
must be principal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter
open Cardinal hiding univ

namespace TopologyByExample.BelowMeasurable

variable {X : Type*}

private theorem large {ι : Type*} (u : Ultrafilter X) (hu : CountableInterFilter (u : Filter X))
    {T : Set X} (ht : T ∈ u) (h : BelowMeasurable ι) (A : ι → Set X)
    (hc : ∀ x ∈ T, ∃ i, x ∈ A i) : ∃ i, A i ∈ u := by
  classical
  obtain ⟨x, hx⟩ := Filter.nonempty_of_mem (show T ∈ (u : Filter X) from ht)
  obtain ⟨i, -⟩ := hc x hx
  have : Nonempty ι := ⟨i⟩
  choose! f hf using hc
  obtain ⟨j, hj⟩ := fiber u hu h f
  exact ⟨j, mem_of_superset (inter_mem ht hj) fun y hy ↦
    (show f y = j from hy.2) ▸ hf y hy.1⟩

private theorem of_continuum (h : #X ≤ 𝔠) : BelowMeasurable X :=
  two_continuum (h.trans (cantor _).le)

variable [TopologicalSpace X]

private theorem small_extent
    (he : ¬∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D)
    {D : Set X} (hc : IsClosed D) (hd : IsDiscrete D) : BelowMeasurable D :=
  of_continuum (le_of_not_ge fun h ↦ he ⟨D, hc, hd, h⟩)

private theorem of_open_covers (hg : ∀ x : X, IsGδ ({x} : Set X))
    (hc : ∀ (u : Ultrafilter X), CountableInterFilter (u : Filter X) →
      ∀ N : X → Set X, (∀ x, x ∈ N x ∧ IsOpen (N x)) → ∃ x, N x ∈ u) :
    BelowMeasurable X := by
  constructor
  intro u hu
  by_contra! hn
  have miss (x : X) : ∃ V : Set X, x ∈ V ∧ IsOpen V ∧ V ∉ u := by
    obtain ⟨U, ho, he⟩ := (hg x).eq_iInter_nat
    have : ¬∀ n, U n ∈ u := fun h ↦ hn x (he.symm ▸
      (show (⋂ n, U n) ∈ (u : Filter X) from countable_iInter_mem.mpr h))
    obtain ⟨n, h⟩ := not_forall.mp this
    exact ⟨_, mem_iInter.mp (he ▸ mem_singleton x) n, ho n, h⟩
  choose N hx ho hm using miss
  obtain ⟨x, hx⟩ := hc u hu N fun x ↦ ⟨hx x, ho x⟩
  exact hm x hx

private theorem large_of_stars (u : Ultrafilter X) (hu : CountableInterFilter (u : Filter X))
    {T : Set X} (ht : T ∈ u) {D : Set X} (hd : BelowMeasurable D)
    {N : X → Set X} {V : Set (Set X)} (hv : OpenRefinement (range N) V)
    (hp : ∀ d ∈ D, {v ∈ V | d ∈ v}.Countable)
    (hcov : ∀ x ∈ T, ∃ d ∈ D, ∃ v ∈ V, d ∈ v ∧ x ∈ v) :
    ∃ x, N x ∈ u := by
  let S (d : D) := {v ∈ V | d.val ∈ v}
  let A (d : D) := ⋃₀ S d
  obtain ⟨d, hn⟩ := large u hu ht hd A fun x hx ↦ by
    obtain ⟨d, hd, v, hv, hdv, hxv⟩ := hcov x hx
    exact ⟨⟨d, hd⟩, mem_sUnion.mpr ⟨v, ⟨hv, hdv⟩, hxv⟩⟩
  have : Countable (S d) := (hp d d.property).to_subtype
  obtain ⟨v, hm⟩ := large u hu hn of_countable (fun v : S d ↦ v.val) fun x hx ↦ by
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp hx
    exact ⟨⟨v, hv⟩, hxv⟩
  obtain ⟨_, ⟨x, rfl⟩, hs⟩ := hv.refines v.val v.property.1
  exact ⟨x, mem_of_superset hm hs⟩

private theorem independent [T1Space X] {U V : Set (Set X)}
    (hv : OpenRefinement U V) (T : Set X) :
    ∃ D ⊆ T, IsClosed D ∧ IsDiscrete D ∧
      ∀ x ∈ T, ∃ d ∈ D, ∃ v ∈ V, d ∈ v ∧ x ∈ v := by
  classical
  let P := {D : Set X | D ⊆ T ∧ ∀ v ∈ V, (v ∩ D).Subsingleton}
  obtain ⟨D, ⟨ht, hd⟩, hm⟩ := zorn_subset P fun c hc hch ↦ by
    refine ⟨⋃₀ c, ⟨sUnion_subset fun s hs ↦ (hc hs).1, ?_⟩,
      fun s hs ↦ subset_sUnion_of_mem hs⟩
    intro v hv x hx y hy
    obtain ⟨s, hs, hxs⟩ := mem_sUnion.mp hx.2
    obtain ⟨t, ht, hyt⟩ := mem_sUnion.mp hy.2
    rcases hch.total hs ht with h | h
    · exact (hc ht).2 v hv ⟨hx.1, h hxs⟩ ⟨hy.1, hyt⟩
    · exact (hc hs).2 v hv ⟨hx.1, hxs⟩ ⟨hy.1, h hyt⟩
  have hcd : IsClosed D ∧ IsDiscrete D := by
    apply isClosed_and_isDiscrete_iff_forall_not_accPt.mpr
    intro x hx
    obtain ⟨v, hv', hxv⟩ := Refinements.member hv.cover x
    have hf := (hd v hv').finite
    have hc := (hf.sdiff (t := {x})).isClosed
    obtain ⟨y, ⟨⟨hyv, h⟩, hyD⟩, hne⟩ := accPt_iff_nhds.mp hx _
      (((hv.isOpen _ hv').sdiff hc).mem_nhds ⟨hxv, fun h ↦ h.2 rfl⟩)
    exact h ⟨⟨hyv, hyD⟩, hne⟩
  refine ⟨D, ht, hcd.1, hcd.2, fun x hx ↦ ?_⟩
  by_contra hn
  have h : insert x D ∈ P := by
    refine ⟨insert_subset hx ht, fun v hv a ha b hb ↦ ?_⟩
    rcases ha.2 with rfl | hda <;> rcases hb.2 with rfl | hdb
    · rfl
    · exact (hn ⟨_, hdb, v, hv, hb.1, ha.1⟩).elim
    · exact (hn ⟨_, hda, v, hv, ha.1, hb.1⟩).elim
    · exact hd v hv ⟨ha.1, hda⟩ ⟨hb.1, hdb⟩
  obtain ⟨v, hv', hxv⟩ := Refinements.member hv.cover x
  exact hn ⟨x, hm h (subset_insert x D) (mem_insert _ _), v, hv', hxv, hxv⟩

/-- If open refinements in countably many layers attain countable order at every
point, an extent bound suffices to make countably complete ultrafilters principal
in the presence of Gδ points. -/
theorem of_gdelta_layers
    (hr : CoverRefinable X fun V ↦ ∀ x, ∃ n, {v ∈ V n | x ∈ v}.Countable)
    (he : ¬∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D)
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : BelowMeasurable X := by
  have := t1Space_of_gdeltaPoints hg
  apply of_open_covers hg
  intro u hu N hn
  obtain ⟨V, hv, hp⟩ := hr.refineCover (range N) (forall_mem_range.mpr fun x ↦ (hn x).2)
    (by rw [sUnion_range]; exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, (hn x).1⟩)
  let T (n : ℕ) := {x | {v ∈ V n | x ∈ v}.Countable}
  obtain ⟨n, ht⟩ := large u hu Filter.univ_mem of_countable T fun x _ ↦ hp x
  obtain ⟨D, hd, hc, hi, hs⟩ := independent (hv n) (T n)
  exact large_of_stars u hu ht (small_extent he hc hi) (hv n) (fun _ h ↦ hd h) hs

/-- Meta-Lindelöf spaces with Gδ points and no closed discrete subset of size
continuum have size below every measurable cardinal. -/
theorem of_gdelta_meta [h : MetaLindelofSpace X]
    (he : ¬∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D)
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : BelowMeasurable X := by
  refine of_gdelta_layers ⟨fun U ho hc ↦ ?_⟩ he hg
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hc
  exact ⟨V, hv, fun x ↦ ⟨0, hp x⟩⟩

/-- Submetacompact spaces with Gδ points and no closed discrete subset of size
continuum have size below every measurable cardinal. -/
theorem of_gdelta_submeta [h : SubmetacompactSpace X]
    (he : ¬∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D)
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : BelowMeasurable X := by
  refine of_gdelta_layers ⟨fun U ho hc ↦ ?_⟩ he hg
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hc
  refine ⟨V, hv, fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := hp x
  exact ⟨n, hn.countable⟩

/-- In a van Douwen D-space use the closed discrete kernel to index a small subcover. -/
theorem of_gdelta_vanDouwen (h : VanDouwenDSpace X)
    (he : ¬∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D)
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : BelowMeasurable X := by
  apply of_open_covers hg
  intro u hu N hn
  obtain ⟨D, hc, hi, hs⟩ := h N hn
  obtain ⟨d, hd⟩ := large u hu Filter.univ_mem (small_extent he hc hi)
    (fun d : D ↦ N d.val) fun x hx ↦ by
      obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hs.symm ▸ hx : x ∈ ⋃ d ∈ D, N d)
      exact ⟨⟨y, hy⟩, hxy⟩
  exact ⟨d, hd⟩

/-- A small dense set also bounds the number of nonempty members of a
point-countable refinement. -/
theorem of_gdelta_meta_density [h : MetaLindelofSpace X] (hd : Cardinals.density X ≤ 𝔠)
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : BelowMeasurable X := by
  obtain ⟨D, hD, hs⟩ := Cardinals.exists_dense_mk_le_density X
  apply of_open_covers hg
  intro u hu N hn
  obtain ⟨V, hv, hp⟩ := h.refineCover (range N) (forall_mem_range.mpr fun x ↦ (hn x).2)
    (by rw [sUnion_range]; exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, (hn x).1⟩)
  refine large_of_stars u hu Filter.univ_mem (of_continuum (hs.trans hd)) (hv 0)
    (fun d _ ↦ hp d) fun x _ ↦ ?_
  obtain ⟨v, hv', hx⟩ := Refinements.member (hv 0).cover x
  obtain ⟨d, hvd, hd⟩ := hD.inter_open_nonempty _ ((hv 0).isOpen v hv') ⟨x, hx⟩
  exact ⟨d, hd, v, hv', hvd, hx⟩

end TopologyByExample.BelowMeasurable
