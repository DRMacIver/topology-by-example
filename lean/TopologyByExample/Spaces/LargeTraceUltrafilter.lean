/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.StarClosedSets
public import TopologyByExample.Theorems.Door
public import Mathlib.Analysis.Real.Cardinality
import all TopologyByExample.Spaces.CofiniteCosmall

/-!
# A large ultrafilter topology with a closed discrete set of labels

The filter is supported on the power set of ℝ. For each countable
subset of the support, uncountably many labels have an assigned
neighbourhood missing the subset.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter Function
open Cardinal hiding univ

namespace TopologyByExample.LargeTraceUltrafilter

/-- A label names a countable subset of the support and a real number. -/
abbrev Label := {S : Set (Set ℝ) // S.Countable} × ℝ

/-- The support together with its labels. -/
inductive Space
  /-- A point in the support. -/
  | core : Set ℝ → Space
  /-- A label. -/
  | mark : Label → Space

open Space

instance : Nontrivial Space :=
  ⟨core ∅, core univ, fun h ↦ notMem_empty 0 (core.inj h ▸ mem_univ _)⟩

/-- An ultrafilter concentrated on the support and containing every
complement of a set of size at most the continuum. -/
def u : Ultrafilter Space := (Ultrafilter.of CofiniteCosmall.large).map core

instance : TopologicalSpace Space where
  IsOpen S := S ∈ u ∨ S = ∅
  isOpen_univ := .inl univ_mem
  isOpen_inter S T := by
    rintro (hs | rfl) (ht | rfl)
    exacts [.inl (inter_mem hs ht), .inr (inter_empty _), .inr (empty_inter _),
      .inr (empty_inter _)]
  isOpen_sUnion S hs := by
    rcases (⋃₀ S).eq_empty_or_nonempty with he | ⟨x, V, hv, hx⟩
    · exact .inr he
    exact .inl (mem_of_superset ((hs V hv).resolve_right (show V.Nonempty from
      ⟨x, hx⟩).ne_empty) (subset_sUnion_of_mem hv))

private theorem open_of_small {S : Set Space} (h : #(core ⁻¹' Sᶜ) ≤ 𝔠) : IsOpen S := by
  refine Or.inl ?_
  rw [u, Ultrafilter.mem_map]
  apply Ultrafilter.of_le CofiniteCosmall.large
  apply mem_cocardinal.mpr
  rw [← preimage_compl]
  exact Order.lt_succ_iff.mpr h

instance : T1Space Space where
  t1 x := isOpen_compl_iff.mp (open_of_small (by
    rw [compl_compl]
    exact (mk_preimage_of_injective core _ (fun _ _ ↦ core.inj)).trans
      ((finite_singleton _).countable.le_aleph0.trans aleph0_le_continuum)))

instance : PreirreducibleSpace Space := by
  refine ⟨fun U V hu hv hn hm ↦ ?_⟩
  rw [univ_inter] at hn hm ⊢
  exact Ultrafilter.nonempty_of_mem (f := u)
    (inter_mem (Or.resolve_right hu hn.ne_empty) (Or.resolve_right hv hm.ne_empty))

instance : DoorSpace Space :=
  ⟨fun S ↦ (u.mem_or_compl_mem S).imp (fun h ↦ .inl h)
    (fun h ↦ isOpen_compl_iff.mp (.inl h))⟩

/-- Every dense set has cardinality greater than the continuum. -/
theorem not_smallDensity : ¬ Cardinals.density Space ≤ 𝔠 := by
  intro h
  obtain ⟨S, hd, hs⟩ := (Cardinals.density_le_iff aleph0_le_continuum).mp h
  have ho : IsOpen Sᶜ := open_of_small (by
    rw [compl_compl]
    exact (mk_preimage_of_injective core _ (fun _ _ ↦ core.inj)).trans hs)
  have he : S = univ := (isOpen_compl_iff.mp ho).closure_eq.symm.trans hd.closure_eq
  rw [he, mk_univ] at hs
  have hh := (mk_le_of_injective (f := core) (fun _ _ ↦ core.inj)).trans hs
  rw [mk_set, mk_real] at hh
  exact (cantor _).not_ge hh

private theorem open_of_countable {S : Set Space} (h : (core ⁻¹' Sᶜ).Countable) :
    IsOpen S := open_of_small (h.le_aleph0.trans aleph0_le_continuum)

private theorem labels_closed {D : Set Space} (hd : D ⊆ range mark) : IsClosed D := by
  refine isOpen_compl_iff.mp (open_of_countable ?_)
  rw [compl_compl]
  refine countable_empty.mono fun _ h ↦ ?_
  obtain ⟨_, he⟩ := hd h
  cases he

/-- Each countable set misses the assigned neighbourhood of some label. -/
theorem not_stronglyStarLindelof : ¬ StarCover.StronglyStarLindelof Space := by
  intro h
  have hd : IsDiscrete (range mark) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
      ⟨_, (labels_closed (sdiff_subset (t := {x}))).isOpen_compl,
        subset_antisymm ?_ (singleton_subset_iff.mpr ⟨fun h ↦ h.2 rfl, hx⟩)⟩
    exact fun _ hy ↦ by_contra fun hn ↦ hy.1 ⟨hy.2, hn⟩
  let U (i : Label) := insert (mark i) (core '' i.1.valᶜ)
  have ho (i) : IsOpen (U i) := by
    refine open_of_countable (i.1.property.mono fun y hy ↦ ?_)
    exact by_contra fun hn ↦ hy (.inr ⟨y, hn, rfl⟩)
  obtain ⟨A, ha, hh⟩ := StarCover.PointStar.hit_discrete (b := .countable) h
    (labels_closed Subset.rfl) hd (f := mark) (fun _ _ ↦ mark.inj) (mem_range_self)
    U ho (fun _ ↦ .inl rfl)
  have hc : A.Countable := ha
  let C := core ⁻¹' A
  have hs : C.Countable := hc.preimage (fun _ _ ↦ core.inj)
  have he := (hc.preimage (show Injective mark from fun _ _ ↦ mark.inj)).image Prod.snd
  obtain ⟨r, hr⟩ : ∃ r, r ∉ Prod.snd '' (mark ⁻¹' A) := by
    by_contra! h
    exact not_countable_univ (α := ℝ) (he.mono fun r _ ↦ h r)
  obtain ⟨z, hz, hU⟩ := hh (⟨C, hs⟩, r)
  rcases hU with rfl | ⟨y, hy, rfl⟩
  · exact hr ⟨(⟨C, hs⟩, r), hz, rfl⟩
  exact hy hz

end TopologyByExample.LargeTraceUltrafilter
