/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Unions
public import TopologyByExample.Forcing.Combinatorics.InfiniteSets
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.PartitionForcing.Definability
import Mathlib.Data.Set.Finite.Lemmas

/-!
# Interpolating between two countable families

The positive and negative tests are individually countable families. At each natural
number satisfy the first applicable test. If every opposing pair agrees outside a finite
set, each test then fails at only finitely many numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitStacks

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I J e k : ZFSet.{u}}

private theorem below_finite (he : IsInjection I ZFSet.omega e) (hk : k ∈ ZFSet.omega) :
    {i | i ∈ I ∧ apply e i ∈ k}.Finite :=
  (finite_of_mem_omega hk).of_injOn (f := apply e) (fun _ h ↦ h.2)
    fun _ hi _ hj ↦ he.apply_inj hi.1 hj.1

private theorem finite_cut {F : Set ZFSet.{u}} (hf : F.Finite)
    {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : ∀ i ∈ F, ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ∈ n → P i n) :
    ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ∈ n → ∀ i ∈ F, P i n := by
  induction F, hf using Set.Finite.induction_on with
  | empty => exact ⟨_, ZFSet.omega_zero, fun _ _ _ _ h ↦ h.elim⟩
  | @insert i F _ _ ih =>
    obtain ⟨a, ha, ha'⟩ := h i (.inl rfl)
    obtain ⟨b, hb, hb'⟩ := ih fun j hj ↦ h j (.inr hj)
    obtain ⟨m, hm, hh⟩ := omega_max ha hb
    refine ⟨m, hm, fun n hn hl j hj ↦ ?_⟩
    rcases hj with rfl | hj
    · exact ha' n hn (hh _ hn hl).1
    exact hb' n hn (hh _ hn hl).2 _ hj

/-- Two countable families of subsets of `ω`, one almost disjoint from the other,
can be separated modulo finite sets in the model. -/
theorem interpolate (hi : I ∈ V) (hic : IsCountableIn V I) (hj : J ∈ V)
    (hjc : IsCountableIn V J) {P Q : ZFSet.{u} → ZFSet.{u} → Prop}
    (hp : Definable2 V P) (hq : Definable2 V Q)
    (h : ∀ i ∈ I, ∀ j ∈ J, ∃ m ∈ ZFSet.omega,
      ∀ n ∈ ZFSet.omega, m ∈ n → P i n → Q j n → False) :
    ∃ Z ∈ V, Z ⊆ ZFSet.omega ∧
      (∀ i ∈ I, ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ∈ n → P i n → n ∈ Z) ∧
      ∀ j ∈ J, ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ∈ n → Q j n → n ∉ Z := by
  obtain ⟨e, he, hei⟩ := hic
  obtain ⟨f, hf, hfi⟩ := hjc
  let Z := ZFSet.sep (fun n ↦ ∃ i ∈ I, P i n ∧
    ∀ j ∈ J, apply f j ∈ apply e i → ¬ Q j n) ZFSet.omega
  have hz : Z ∈ V := sep_mem_of_definable (by zfdef [hp, hq]) omega_mem
  refine ⟨Z, hz, ZFSet.sep_subset, fun i hI ↦ ?_, fun j hJ ↦ ?_⟩
  · obtain ⟨m, hm, hh⟩ := finite_cut (below_finite hfi (apply_mem_codomain hei.1 hI))
      (P := fun j n ↦ P i n → Q j n → False) (fun j hj ↦ h _ hI j hj.1)
    exact ⟨m, hm, fun n hn hl ht ↦ ZFSet.mem_sep.mpr
      ⟨hn, i, hI, ht, fun j hj hx ↦ hh n hn hl _ ⟨hj, hx⟩ ht⟩⟩
  obtain ⟨m, hm, hh⟩ := finite_cut
    (below_finite hei (ZFSet.omega_succ (apply_mem_codomain hfi.1 hJ)))
    (P := fun i n ↦ P i n → Q j n → False) (fun i hi ↦ h _ hi.1 j hJ)
  refine ⟨m, hm, fun n hn hl ht hz ↦ ?_⟩
  obtain ⟨-, i, hI, hP, hQ⟩ := ZFSet.mem_sep.mp hz
  rcases (isOrdinal_omega.mem (apply_mem_codomain hei.1 hI)).mem_trichotomous
      (isOrdinal_omega.mem (apply_mem_codomain hfi.1 hJ)) with hlt | heq | hgt
  · exact hh n hn hl _ ⟨hI, ZFSet.mem_insert_of_mem _ hlt⟩ hP ht
  · exact hh n hn hl _ ⟨hI, ZFSet.mem_insert_iff.mpr (.inl heq)⟩ hP ht
  exact hQ j hJ hgt ht

end TopologyByExample.Forcing.OrbitStacks
