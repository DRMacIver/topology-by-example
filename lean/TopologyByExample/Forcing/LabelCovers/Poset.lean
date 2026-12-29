/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Blocks
public import TopologyByExample.Forcing.HereditaryRows.FreePoset
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Forcing with finite free sets

Conditions are finite sets of countable ordinals avoiding all directed edges from an earlier
to a later vertex. For compatibility of two conditions it suffices to check the edges between
their disjoint parts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel FreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R p q r s t : ZFSet.{u}}

theorem empty_free : ∅ ∈ freeParts V R :=
  ZFSet.mem_sep.mpr ⟨empty_mem_finSubsetsIn aleph1In_mem, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

/-- Finite free subsets of `ω₁`, ordered by reverse inclusion. -/
def poset (hR : R ∈ V) : ForcingPoset V where
  P := freeParts V R
  le := ZFSet.pairSep (fun p q ↦ q ⊆ p) (freeParts V R) (freeParts V R)
  one := ∅
  P_mem := freeParts_mem hR
  le_mem := pairSep_mem ((PureDelta0.subset 1 0).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl)
    (freeParts_mem hR) (freeParts_mem hR)
  one_mem := empty_mem V
  one_mem_P := empty_free
  le_subset z hz := by
    obtain ⟨p, hp, q, hq, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩
  le_refl p hp := pair_mem_pairSep.mpr ⟨hp, hp, subset_rfl⟩
  le_trans p q r h h' := by
    obtain ⟨hp, -, h⟩ := pair_mem_pairSep.mp h
    obtain ⟨-, hr, h'⟩ := pair_mem_pairSep.mp h'
    exact pair_mem_pairSep.mpr ⟨hp, hr, fun _ hx ↦ h (h' hx)⟩
  le_one p hp := pair_mem_pairSep.mpr ⟨hp, empty_free, ZFSet.empty_subset _⟩

variable {hR : R ∈ V}

theorem mem_poset : p ∈ (poset hR).P ↔ p ∈ finSubsetsIn V (aleph1In V) ∧ Misses R p p :=
  by
    change p ∈ freeParts V R ↔ _
    rw [freeParts, ZFSet.mem_sep]
    rfl

theorem le_iff : (poset hR).Le p q ↔ p ∈ (poset hR).P ∧ q ∈ (poset hR).P ∧ q ⊆ p :=
  pair_mem_pairSep

/-- Each countable ordinal gives a singleton condition. -/
theorem singleton_mem_poset (hi : p ∈ aleph1In V) : {p} ∈ (poset hR).P := by
  refine mem_poset.mpr ⟨singleton_mem_finSubsetsIn aleph1In_mem hi, fun i hi j hj hij ↦ ?_⟩
  obtain rfl := ZFSet.mem_singleton.mp hi
  obtain rfl := ZFSet.mem_singleton.mp hj
  exact (ZFSet.mem_irrefl _ hij).elim

/-- Every subset of a condition is again a condition. -/
theorem subset_mem_poset (hp : p ∈ (poset hR).P) (hs : s ⊆ p) : s ∈ (poset hR).P :=
  let ⟨hf, hh⟩ := mem_poset.mp hp
  mem_poset.mpr ⟨mem_finSubsetsIn_of_subset aleph1In_mem hf hs,
    fun i hi j hj ↦ hh i (hs hi) j (hs hj)⟩

/-- The poset admits a coding by countable ordinals. -/
theorem small_poset (hR : R ∈ V) : HasInjectionIn V (poset hR).P (aleph1In V) :=
  have h1 := aleph1In_mem (M := V)
  hasInjectionIn_trans (poset hR).P_mem (finSubsetsIn_mem h1) h1
    (hasInjectionIn_of_subset (poset hR).P_mem fun _ hp ↦ (mem_poset.mp hp).1)
    (hasInjectionIn_finSubsetsIn h1 h1 isCardinalIn_aleph1In omega_subset_aleph1In
      (hasInjectionIn_refl h1))

/-- The union of two compatible conditions is a condition. -/
theorem union_mem_poset (h : (poset hR).Compat p q) : p ∪ q ∈ (poset hR).P := by
  obtain ⟨r, hr, hp, hq⟩ := h
  exact subset_mem_poset hr fun _ hx ↦
    (ZFSet.mem_union.mp hx).elim ((le_iff.mp hp).2.2 ·) ((le_iff.mp hq).2.2 ·)

/-- Free unions give compatible conditions. -/
theorem compat_of_union (hp : p ∈ (poset hR).P) (hq : q ∈ (poset hR).P)
    (hu : p ∪ q ∈ (poset hR).P) : (poset hR).Compat p q :=
  ⟨_, hu, le_iff.mpr ⟨hu, hp, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩,
    le_iff.mpr ⟨hu, hq, fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩

/-- Only edges between the two disjoint parts can spoil compatibility. -/
theorem compat_of_misses (hp : p ∈ (poset hR).P) (hq : q ∈ (poset hR).P)
    (hs : ∀ i ∈ p, i ∉ q → i ∈ s) (ht : ∀ i ∈ q, i ∉ p → i ∈ t)
    (hst : Misses R s t) (hts : Misses R t s) : (poset hR).Compat p q := by
  obtain ⟨hf, hm⟩ := mem_poset.mp hp
  obtain ⟨hg, hn⟩ := mem_poset.mp hq
  refine compat_of_union hp hq (mem_poset.mpr
    ⟨union_mem_finSubsetsIn aleph1In_mem hf hg, fun i hi j hj hij ↦ ?_⟩)
  rcases ZFSet.mem_union.mp hi with hi | hi <;> rcases ZFSet.mem_union.mp hj with hj | hj
  · exact hm i hi j hj hij
  · by_cases hi' : i ∈ q
    · exact hn i hi' j hj hij
    by_cases hj' : j ∈ p
    · exact hm i hi j hj' hij
    exact hst i (hs i hi hi') j (ht j hj hj') hij
  · by_cases hi' : i ∈ p
    · exact hm i hi' j hj hij
    by_cases hj' : j ∈ q
    · exact hn i hi j hj' hij
    exact hts i (ht i hi hi') j (hs j hj hj') hij
  · exact hn i hi j hj hij

end TopologyByExample.Forcing.LabelCovers
