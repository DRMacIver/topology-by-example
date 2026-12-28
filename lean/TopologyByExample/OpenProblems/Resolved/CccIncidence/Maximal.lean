/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.Forcing.PPoint.Recursion
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Ban

/-!
# Internal maximal families of finite character

Select a maximal family of labels avoiding a specified collection of
nonempty finite sets, using a binary choice at each ordinal. An omitted
label completes a forbidden set with finitely many earlier labels.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

variable {I J B A f x y : ZFSet.{u}}

/-- The value of an internal function belongs to its graph. -/
theorem edge (hf : ZFSet.IsFunc A B f) (hx : x ∈ A) : ZFSet.pair x (apply f x) ∈ f :=
  pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hx)

/-- Greedy selection avoiding a family of finite obstructions. -/
theorem maximal_family (hi : I ∈ V) (ho : ZFSet.IsOrdinal I) (hb : B ∈ V)
    (hf : ∀ a ∈ B, Set.Finite {i | i ∈ a}) (he : ∅ ∉ B) :
    ∃ J ∈ V, J ⊆ I ∧ (∀ a ∈ B, ¬ a ⊆ J) ∧
      ∀ i ∈ I, i ∉ J → ∃ a ∈ B, i ∈ a ∧ a ⊆ insert i J := by
  let P (i g : ZFSet.{u}) := ∃ a ∈ B, i ∈ a ∧ ∀ j ∈ a, j = i ∨ ZFSet.pair j ∅ ∈ g
  let R (i g y : ZFSet.{u}) := y = ∅ ↔ ¬ P i g
  have hR : Definable3 V R := by unfold R P; zfdef
  obtain ⟨f, hfv, hff, hs⟩ := exists_recursion_of_definable hi ho omega_mem ZFSet.omega_zero hR
  let J := ZFSet.sep (fun i ↦ ZFSet.pair i ∅ ∈ f) I
  have hm (i) (h : i ∈ I) : i ∈ J ↔ ¬ P i (restrict f i) := by
    have hy : ∃ y ∈ ZFSet.omega, R i (restrict f i) y := by
      by_cases hp : P i (restrict f i)
      · refine ⟨_, ZFSet.omega_succ ZFSet.omega_zero, fun e ↦ ?_, fun hn ↦ (hn hp).elim⟩
        have h' := ZFSet.mem_insert (∅ : ZFSet.{u}) ∅
        rw [e] at h'
        exact (ZFSet.notMem_empty _ h').elim
      exact ⟨_, ZFSet.omega_zero, fun _ ↦ hp, fun _ ↦ rfl⟩
    have hd : apply f i = ∅ ↔ ¬ P i (restrict f i) := hs i h hy
    rw [← hd, show i ∈ J ↔ _ from ZFSet.mem_sep, and_iff_right h]
    exact ⟨apply_eq_of_mem (isFunction_of_isFunc hff), fun e ↦ e ▸ edge hff h⟩
  refine ⟨J, sep_mem_of_definable (by zfdef) hi, ZFSet.sep_subset, ?_, ?_⟩
  · intro a ha hsub
    rcases ZFSet.eq_empty_or_nonempty a with rfl | ⟨x, hx⟩
    · exact he ha
    obtain ⟨i, hit, hmax⟩ := (hf a ha).toFinset.exists_max_image ZFSet.rank
      ⟨x, (hf a ha).mem_toFinset.mpr hx⟩
    have hit := (hf a ha).mem_toFinset.mp hit
    have hi' := (ZFSet.mem_sep.mp (hsub hit)).1
    refine (hm i hi').mp (hsub hit) ⟨a, ha, hit, fun j hj ↦ ?_⟩
    obtain ⟨hj', h'⟩ := ZFSet.mem_sep.mp (hsub hj)
    rcases (ho.mem hj').mem_trichotomous (ho.mem hi') with ht | e | ht
    · exact .inr (pair_mem_restrict.mpr ⟨h', ht⟩)
    · exact .inl e
    exact (not_lt.mpr (hmax j ((hf a ha).mem_toFinset.mpr hj)) (ZFSet.rank_lt_of_mem ht)).elim
  intro i hi' hn
  obtain ⟨a, ha, hit, hsub⟩ := not_not.mp (mt (hm i hi').mpr hn)
  refine ⟨a, ha, hit, fun j hj ↦ ?_⟩
  rcases hsub j hj with rfl | h
  · exact ZFSet.mem_insert _ _
  obtain ⟨h₁, h₂⟩ := pair_mem_restrict.mp h
  exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr ⟨ho.isTransitive _ hi' h₂, h₁⟩)

end TopologyByExample.Forcing.ENS
