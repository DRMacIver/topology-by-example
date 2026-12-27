/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneUnions
public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Cardinals.FunctionsGCH
public import TopologyByExample.Forcing.Cardinals.Powerset
public import TopologyByExample.Forcing.Cohen.Inclusion
public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.Model.ChoiceRecursion
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Counting countable subsets inside a model of CH

A family of size at most the first uncountable cardinal still has at most that
many countable subsets. The enumerations used for this bound belong to the model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A B f x y : ZFSet.{u}}

/-- The bound used for sets of possible restrictions below a stage of ω₂. -/
abbrev Small (M : Set ZFSet.{u}) [TransitiveModel M] (A : ZFSet.{u}) :=
  HasInjectionIn M A (aleph1In M)

/-- Images of small sets under internal functions are small. -/
theorem Small.range (ha : Small M A) (haM : A ∈ M) (hf : f ∈ M)
    (h : ZFSet.IsFunc A B f) : Small M (ran f) :=
  hasInjectionIn_trans (ran_mem hf) haM aleph1In_mem (hasInjectionIn_ran_of_func haM hf h) ha

/-- Inclusion of a countable set in the small sets. -/
theorem small_of_countable (ha : A ∈ M) (hc : IsCountableIn M A) : Small M A :=
  hasInjectionIn_trans ha omega_mem aleph1In_mem hc
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)

/-- A value of a total internal function occurs in its graph. -/
theorem graph (hf : ZFSet.IsFunc A B f) (hx : x ∈ A) : ZFSet.pair x (apply f x) ∈ f :=
  pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hx)

/-- Membership in the range of a total function. -/
theorem range_iff (hf : ZFSet.IsFunc A B f) :
    y ∈ ran f ↔ ∃ x ∈ A, apply f x = y := by
  rw [mem_ran]
  exact ⟨fun ⟨x, h⟩ ↦ ⟨x, (ZFSet.pair_mem_prod.mp (hf.1 h)).1,
    apply_eq_of_mem (isFunction_of_isFunc hf) h⟩, fun ⟨x, hx, he⟩ ↦
    ⟨x, he ▸ pair_apply_mem_of_isFunc hf hx⟩⟩

/-- Cardinality bound for the set of internal sequences from a small set. -/
theorem Small.sequences (h : Small M A) (ha : A ∈ M) (hCH : CHIn M) :
    Small M (funsIn M ZFSet.omega A) := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hP := powersetIn_mem hω
  have hA := hasInjectionIn_trans ha aleph1In_mem hP h (hasInjectionIn_cardSuccIn_powersetIn hω)
  exact hasInjectionIn_trans (funsIn_mem hω ha) (funsIn_mem hω hP) aleph1In_mem
    (hasInjectionIn_funsIn_of_codomain hω ha hP hA)
    (hasInjectionIn_trans (funsIn_mem hω hP) (powersetIn_mem (prod_mem hω hω)) aleph1In_mem
      (hasInjectionIn_funsIn_powersetIn hω hω)
      (hasInjectionIn_trans (powersetIn_mem (prod_mem hω hω)) hP aleph1In_mem
        (hasInjectionIn_powersetIn_of_hasInjectionIn (prod_mem hω hω) hω
          hasInjectionIn_omega_prod_omega) hCH))

/-- The binary relation saying that the second argument enumerates the first. -/
theorem definable_range : Definable2 M (fun S g ↦ ran g = S) := by
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have d : DefinablePred M (fun ρ ↦
      ∀ z ∈ M, (∃ a ∈ M, ZFSet.pair a z ∈ ρ 1) ↔ z ∈ ρ 0) :=
    DefinablePred.all ((DefinablePred.ex (Delta0Pred.pair_mem ht hn 0 1 3).toDefinable).iff
      (DefinablePred.mem hn 0 1))
  refine d.of_iff fun ρ hρ ↦ ?_
  constructor
  · intro h
    ext z
    constructor
    · intro hz
      obtain ⟨a, ha⟩ := mem_ran.mp hz
      exact (h z (ht (ran_mem (hρ 1)) hz)).mp
        ⟨a, ht (dom_mem (hρ 1)) (mem_dom.mpr ⟨z, ha⟩), ha⟩
    · intro hz
      obtain ⟨a, _, ha⟩ := (h z (ht (hρ 0) hz)).mpr hz
      exact mem_ran.mpr ⟨a, ha⟩
  intro h z _
  rw [← h, mem_ran]
  exact ⟨fun ⟨a, _, ha⟩ ↦ ⟨a, ha⟩,
    fun ⟨a, ha⟩ ↦ ⟨a, ht (dom_mem (hρ 1)) (mem_dom.mpr ⟨z, ha⟩), ha⟩⟩

/-- In a model of CH a set of size at most ℵ₁ has at most ℵ₁ countable subsets. -/
theorem Small.countable_subsets (h : Small M A) (ha : A ∈ M) (hCH : CHIn M) :
    Small M (cntSubsetsIn M A) := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hf := funsIn_mem hw ha
  have he : (∅ : ZFSet.{u}) ∈ M := empty_mem M
  have hs := cntSubsetsIn_mem ha
  have hu := union_mem hf (singleton_mem he)
  obtain ⟨g, hg, hgf, hgr⟩ := Singular.select_rel hs hu definable_range (by
    intro S hS
    obtain ⟨hSM, hSub, hCnt⟩ := (mem_cntSubsetsIn ha).mp hS
    rcases ZFSet.eq_empty_or_nonempty S with rfl | ⟨s, hs'⟩
    · exact ⟨∅, ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl)),
        ZFSet.ext fun x ↦ by simp [mem_ran]⟩
    obtain ⟨g, hg, he⟩ := exists_funsIn_ran_eq_of_isCountableIn hSM ha hSub hCnt hs'
    exact ⟨g, ZFSet.mem_union.mpr (.inl hg), he⟩)
  refine hasInjectionIn_trans hs hu aleph1In_mem ⟨g, hg, hgf, ?_⟩
    (hasInjectionIn_union_aleph1 hf (singleton_mem he) (h.sequences ha hCH)
      (small_of_countable (singleton_mem he) (isCountableIn_singleton he)))
  exact fun _ _ _ _ _ _ hx hy ↦ (hgr _ _ hx).symm.trans (hgr _ _ hy)

end TopologyByExample.Forcing.CohenSymmetry
