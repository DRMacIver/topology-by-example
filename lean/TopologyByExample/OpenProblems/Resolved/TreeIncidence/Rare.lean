/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Cardinals.Finite
public import TopologyByExample.Forcing.CoherentTree.Antichains
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Read
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Syntax
import TopologyByExample.Forcing.Combinatorics.UncountableFamilies

/-!
# Countable exceptional sets in an internal Δ-system

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Incidence

open TransitiveModel PureDelta0


open CoherentTree

/-- The exceptions in a family are covered by a countable set in the model.
The predicate itself need not be definable. -/
def Rare (K : Set Z) (A : Z) (P : Z → Prop) : Prop :=
  ∃ D ∈ K, IsCountableIn K D ∧ ∀ p ∈ A, P p → p ∈ D

variable {K : Set Z} [TransitiveModel K] {A B Y : Z} {P Q : Z → Prop}

omit [TransitiveModel K] in
/-- Strengthen an exceptional predicate. -/
theorem Rare.mono (h : Rare K A P) (hp : ∀ p ∈ A, Q p → P p) : Rare K A Q := by
  obtain ⟨D, hd, hc, he⟩ := h
  exact ⟨D, hd, hc, fun p hq ha ↦ he p hq (hp p hq ha)⟩

/-- A union of two exceptional sets is exceptional. -/
theorem Rare.or (h : Rare K A P) (h' : Rare K A Q) : Rare K A (fun p ↦ P p ∨ Q p) := by
  obtain ⟨D, hd, hc, he⟩ := h
  obtain ⟨E, hd', hc', he'⟩ := h'
  exact ⟨_, union_mem hd hd', isCountableIn_union hd hd' hc hc',
    fun p hp h ↦ ZFSet.mem_union.mpr (h.imp (he p hp) (he' p hp))⟩

/-- Avoid a countable exception in any uncountable subfamily. -/
theorem Rare.avoid (h : Rare K A P) (hb : B ∈ K) (hs : B ⊆ A) (hu : ¬ IsCountableIn K B) :
    ∃ p ∈ B, ¬ P p := by
  obtain ⟨D, hd, hc, he⟩ := h
  by_contra! hn
  exact hu (isCountableIn_of_subset hb hd (fun p hp ↦ he p (hs hp) (hn p hp)) hc)

/-- Exceptional predicates may be combined over external finite index sets. -/
theorem rare_finite {ι : Type*} {s : Set ι} (hs : s.Finite) {R : Z → ι → Prop}
    (h : ∀ i ∈ s, Rare K A (fun p ↦ R p i)) : Rare K A (fun p ↦ ∃ i ∈ s, R p i) := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨∅, empty_mem K, isCountableIn_empty, by simp⟩
  | @insert i s _ _ ih =>
    exact ((h i (Set.mem_insert _ _)).or (ih fun j hj ↦ h j (.inr hj))).mono
      fun _ _ he ↦ by simpa only [Set.exists_mem_insert] using he

/-- A fixed element outside the root occurs at most once. -/
theorem rare_single (hA : A ∈ K)
    (h : ∀ p ∈ A, ∀ q ∈ A, P p → P q → p = q) : Rare K A P := by
  by_cases he : ∃ p ∈ A, P p
  · obtain ⟨p, hp, h'⟩ := he
    have hpk := trans hA hp
    exact ⟨insert p ∅, insert_mem hpk (empty_mem K), isCountableIn_of_isFiniteIn
      (insert_mem hpk (empty_mem K)) (isFiniteIn_insert hpk (empty_mem K) isFiniteIn_empty),
      fun q hq hh ↦ ZFSet.mem_insert_iff.mpr (.inl (h q hq p hp hh h'))⟩
  exact ⟨∅, empty_mem K, isCountableIn_empty, fun p hp hh ↦ (he ⟨p, hp, hh⟩).elim⟩

/-- Countably many definably indexed exceptional predicates are still exceptional. -/
theorem rare_bex (hA : A ∈ K) (hy : Y ∈ K) (hc : IsCountableIn K Y)
    {R : Z → Z → Prop} (hr : Definable2 K R) (h : ∀ i ∈ Y, Rare K A (fun p ↦ R p i)) :
    Rare K A (fun p ↦ ∃ i ∈ Y, R p i) := by
  let B := ZFSet.sep (fun p ↦ ∃ i ∈ Y, R p i) A
  have hb : B ∈ K := sep_mem_of_definable ((DefinablePred.bex_const trans hy
    (hr.reindex (fun | 0 => 1 | _ => 0))).of_iff fun _ _ ↦ Iff.rfl) hA
  refine ⟨B, hb, ?_, fun _ hp hh ↦ ZFSet.mem_sep.mpr ⟨hp, hh⟩⟩
  by_contra hu
  obtain ⟨i, hi, hi'⟩ := exists_uncountable_class hb hy hc hu hr
    (fun p hp ↦ (ZFSet.mem_sep.mp hp).2)
  have hs : ZFSet.sep (fun p ↦ R p i) B ∈ K := sep_mem_of_definable
    (((hr.reindex (fun | 0 => 1 | _ => 0)).spec (trans hy hi)).of_iff fun _ _ ↦ Iff.rfl) hb
  obtain ⟨p, hp, hn⟩ := (h i hi).avoid hs (fun _ h ↦ ZFSet.sep_subset (ZFSet.sep_subset h)) hi'
  exact hn (ZFSet.mem_sep.mp hp).2

end TopologyByExample.Forcing.Incidence
