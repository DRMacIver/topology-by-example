/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalRanks.NarrowPoset
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Bounding marked sequences of conditions

At each stage we record earlier markers in the value at the new
marker. In the union of the sequence the markers themselves witness
the cofinality requirement at the next unassigned point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Narrow

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A descending sequence with strictly increasing final points, each listed
in the value assigned at every later final point. -/
structure Chain (M : Set ZFSet.{u}) [TransitiveModel M] (δ f : ZFSet.{u}) : Prop where
  short : δ ∈ height M
  code : f ∈ M
  acts : IsFunc δ (pool M) f
  extends_at : ∀ i ∈ δ, ∀ j ∈ i, apply f j ⊆ apply f i
  later : ∀ i ∈ δ, ∀ j ∈ i, sqTop (apply f j) ∈ sqTop (apply f i)
  records : ∀ i ∈ δ, ∀ j ∈ i, sqTop (apply f j) ∈ apply (apply f i) (sqTop (apply f i))

namespace Chain

variable {δ f i j z : ZFSet.{u}} (C : Chain M δ f)
include C

theorem entry (hi : i ∈ δ) : Cond M (apply f i) :=
  (mem_pool.mp (apply_mem_codomain C.acts hi)).2

theorem ordinal : δ.IsOrdinal := height_ord.mem C.short

theorem ran_iff : z ∈ ran f ↔ ∃ i ∈ δ, z = apply f i := by
  rw [mem_ran_iff (isFunction_of_isFunc C.acts), dom_eq_of_isFunc C.acts]

theorem comp (hi : i ∈ δ) (hj : j ∈ δ) : apply f i ⊆ apply f j ∨ apply f j ⊆ apply f i := by
  rcases (C.ordinal.mem hi).mem_trichotomous (C.ordinal.mem hj) with h | rfl | h
  · exact Or.inl (C.extends_at j hj i h)
  · exact Or.inl subset_rfl
  exact Or.inr (C.extends_at i hi j h)

theorem union_func : IsFunction (sUnion (ran f)) := by
  apply isFunction_sUnion
  · intro p hp
    obtain ⟨i, hi, rfl⟩ := C.ran_iff.mp hp
    exact (C.entry hi).1
  · intro p hp q hq
    obtain ⟨i, hi, rfl⟩ := C.ran_iff.mp hp
    obtain ⟨j, hj, rfl⟩ := C.ran_iff.mp hq
    exact C.comp hi hj

theorem below (hi : i ∈ δ) : apply f i ⊆ sUnion (ran f) :=
  fun _ hz ↦ mem_sUnion.mpr ⟨_, C.ran_iff.mpr ⟨i, hi, rfl⟩, hz⟩

theorem mem_domain : z ∈ dom (sUnion (ran f)) ↔ ∃ i ∈ δ, z ∈ dom (apply f i) := by
  constructor
  · intro hz
    obtain ⟨w, hw⟩ := mem_dom.mp hz
    obtain ⟨p, hp, h⟩ := mem_sUnion.mp hw
    obtain ⟨i, hi, rfl⟩ := C.ran_iff.mp hp
    exact ⟨i, hi, mem_dom.mpr ⟨w, h⟩⟩
  rintro ⟨i, hi, hz⟩
  exact finSeqs_subset_dom_of_subset (C.below hi) hz

theorem domain_ord : (dom (sUnion (ran f))).IsOrdinal := by
  rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
  constructor
  · intro x hx y hy
    obtain ⟨i, hi, hx⟩ := C.mem_domain.mp hx
    exact C.mem_domain.mpr ⟨i, hi, (C.entry hi).dom_ord.isTransitive _ hx hy⟩
  intro x hx
  obtain ⟨i, hi, hx⟩ := C.mem_domain.mp hx
  exact (C.entry hi).dom_ord.mem hx

theorem marker_set :
    ∃ A ∈ M, (∀ z, z ∈ A ↔ ∃ i ∈ δ, z = sqTop (apply f i)) ∧
      HasInjectionIn M A δ ∧ ∃ β ∈ height M, A ⊆ β := by
  have hm := trans height_mem C.short
  have hm' := C.code
  obtain ⟨g, hg, hu, hd, he⟩ := mkFuncIn_mem hm (F := fun i ↦ sqTop (apply f i))
    (fun i hi ↦ trans height_mem (C.entry hi).top.1) (by unfold sqTop; zfdef)
  have hh : IsFunc δ (height M) g := isFunc_of_apply_mem hu hd fun i hi ↦ by
    rw [he i hi]
    exact (C.entry hi).top.1
  obtain ⟨β, hβ, hb⟩ := height_reg.2.2 _ C.short _ hg hh
  refine ⟨ran g, ran_mem hg, ?_, hasInjectionIn_ran_of_func hm hg hh,
    β, hβ, fun z hz ↦ ?_⟩
  · intro z
    rw [mem_ran_iff hu, hd]
    exact exists_congr fun i ↦ and_congr_right fun hi ↦ by rw [he i hi]
  rw [mem_ran_iff hu, hd] at hz
  obtain ⟨i, hi, rfl⟩ := hz
  exact hb i hi

/-- Strict upper bound below the successor, supplied by its regularity. -/
theorem domain_short : dom (sUnion (ran f)) ∈ height M := by
  obtain ⟨A, _, he, _, β, hβ, hb⟩ := C.marker_set
  have hsub : dom (sUnion (ran f)) ⊆ β := by
    intro z hz
    obtain ⟨i, hi, h⟩ := C.mem_domain.mp hz
    have ht := hb ((he _).mpr ⟨i, hi, rfl⟩)
    rw [(C.entry hi).top.2, mem_zfSucc] at h
    exact h.elim (fun h' ↦ h'.symm ▸ ht) (fun h₁ ↦ (height_ord.mem hβ).subset_of_mem ht h₁)
  rcases C.domain_ord.mem_trichotomous (height_ord.mem hβ) with h | h | h
  · exact height_ord.subset_of_mem hβ h
  · exact h.symm ▸ hβ
  exact (mem_irrefl _ (hsub h)).elim

/-- The earlier markers suffice even at the union of a sequence of length ℵω. -/
theorem hits : Hits M (sUnion (ran f)) (dom (sUnion (ran f))) := by
  obtain ⟨A, ha, he, _⟩ := C.marker_set
  refine ⟨A, ha, ?_, ?_, ?_⟩
  · intro z hz
    obtain ⟨i, hi, rfl⟩ := (he _).mp hz
    exact C.mem_domain.mpr ⟨i, hi, (C.entry hi).last⟩
  · intro z hz
    obtain ⟨i, hi, h⟩ := C.mem_domain.mp hz
    refine ⟨_, (he _).mpr ⟨i, hi, rfl⟩, ?_⟩
    rw [(C.entry hi).top.2, mem_zfSucc] at h
    rcases h with rfl | h
    · exact subset_rfl
    exact (height_ord.mem (C.entry hi).top.1).subset_of_mem h
  · intro b hb a ha hab
    obtain ⟨i, hi, rfl⟩ := (he _).mp hb
    obtain ⟨j, hj, rfl⟩ := (he _).mp ha
    rw [apply_eq_of_subset (C.entry hi).1 C.union_func (C.below hi) (C.entry hi).last]
    rcases (C.ordinal.mem hj).mem_trichotomous (C.ordinal.mem hi) with h | rfl | h
    · exact C.records _ hi _ h
    · exact (mem_irrefl _ hab).elim
    exact (mem_asymm hab (C.later _ hj _ h)).elim

theorem lower : ∃ p ∈ pool M, ∀ i ∈ δ, apply f i ⊆ p := by
  have good (z) (hz : z ∈ dom (sUnion (ran f))) : GoodAt M (sUnion (ran f)) z := by
    obtain ⟨i, hi, h⟩ := C.mem_domain.mp hz
    exact ((C.entry hi).2.2 _ h).extend (C.entry hi).1 C.union_func (C.below hi)
      (C.entry hi).dom_ord h
  obtain ⟨p, hp, hsub, _⟩ := finish (sUnion_mem (ran_mem C.code)) C.union_func C.domain_short
    good C.hits (empty_mem _) (empty_subset _) small_zero
  exact ⟨p, hp, fun _ hi ↦ (C.below hi).trans hsub⟩

end Chain

end TopologyByExample.Forcing.Narrow
