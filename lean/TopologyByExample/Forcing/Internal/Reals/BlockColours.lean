/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.FamilySizes
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Simultaneous two-colouring from failure of reaping

Given a family of unbounded subsets of ω, add all tails of these sets to the family.
If no family of this size reaps, a single set meets and misses each of these tails.
We use this to colour the intervals of a partition into two classes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {I : ZFSet.{u}}

/-- One colouring in the model has both colours arbitrarily late on each member
of this small definable family of subsets of ω. -/
theorem exists_two_colours (hr : ¬ ReapingLe M (ZFSet.prod I ZFSet.omega)) (hI : I ∈ M)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 M P)
    (hfreq : ∀ ξ ∈ I, ∀ k ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, k ⊆ i ∧ P ξ i) :
    ∃ c ∈ powersetIn M ZFSet.omega, ∀ ξ ∈ I, ∀ b ∈ zfNat.{u} 2, ∀ k ∈ ZFSet.omega,
      ∃ i ∈ ZFSet.omega, k ⊆ i ∧ P ξ i ∧ (b = zfNat 1 ↔ i ∈ c) := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hIw := prod_mem hI hw
  obtain ⟨S, hS, hSf, hS'⟩ := exists_selector_of_definable hIw (powersetIn_mem hw)
    (P := fun p A ↦ ∃ ξ ∈ I, ∃ k ∈ ZFSet.omega, p = ZFSet.pair ξ k ∧
      ∀ i ∈ ZFSet.omega, i ∈ A ↔ k ⊆ i ∧ P ξ i)
    (by zfdef [hP]) fun p hp ↦ by
      obtain ⟨ξ, hξ, k, hk, rfl⟩ := ZFSet.mem_prod.mp hp
      have hξM := trans hI hξ
      have hkM := trans hw hk
      let A := ZFSet.sep (fun i ↦ k ⊆ i ∧ P ξ i) ZFSet.omega
      have hA : A ∈ M := sep_mem_of_definable (by zfdef [hP]) hw
      exact ⟨A, (mem_powersetIn hw).mpr ⟨hA, ZFSet.sep_subset⟩, ξ, hξ, k, hk, rfl,
        fun i hi ↦ ZFSet.mem_sep.trans (and_iff_right hi)⟩
  have hsub {p} (hp : p ∈ ZFSet.prod I ZFSet.omega) :=
    ((mem_powersetIn hw).mp (apply_mem_codomain hSf hp)).2
  have hi (A) (hA : A ∈ ran S) : IsInfiniteSubOmega A := by
    obtain ⟨p, hp⟩ := mem_ran.mp hA
    have hp' := (ZFSet.pair_mem_prod.mp (hSf.1 hp)).1
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hSf) hp
    obtain ⟨ξ, hξ, k, hk, -, hset⟩ := hS' p hp'
    refine ⟨hsub hp', fun m hm ↦ ?_⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨i, hi, hki, hpi⟩ := hfreq ξ hξ _ (zfNat_mem_omega (max m k + 1))
    exact ⟨i, (hset i hi).mpr ⟨(zfNat_subset_iff.mpr
      ((le_max_right m k).trans (Nat.le_succ _))).trans hki, hpi⟩,
      hki (zfNat_mem_iff.mpr (Nat.lt_succ_of_le (le_max_left _ _)))⟩
  have hsplit : ∃ c ∈ powersetIn M ZFSet.omega, ∀ A ∈ ran S, ¬ (A ⊆ c ∨ A ∩ c = ∅) := by
    by_contra h
    refine hr ⟨_, ran_mem hS, hasInjectionIn_ran_of_func hIw hS hSf, hi, fun c hc ↦ ?_⟩
    by_contra h'
    exact h ⟨c, hc, fun A hA hn ↦ h' ⟨A, hA, hn⟩⟩
  obtain ⟨c, hc, hsplit⟩ := hsplit
  refine ⟨c, hc, fun ξ hξ b _ k hk ↦ ?_⟩
  have hpair := ZFSet.pair_mem_prod.mpr ⟨hξ, hk⟩
  obtain ⟨ξ', -, k', -, he, hset⟩ := hS' _ hpair
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  by_contra h
  apply hsplit _ (apply_mem_ran_of_isFunc hSf hpair)
  by_cases hb : b = zfNat 1
  · right
    apply ZFSet.ext
    intro i
    refine ⟨fun h' ↦ ?_, fun h' ↦ (ZFSet.notMem_empty _ h').elim⟩
    obtain ⟨hi, hic⟩ := ZFSet.mem_inter.mp h'
    have hw := hsub hpair hi
    obtain ⟨hki, hpi⟩ := (hset _ hw).mp hi
    exact (h ⟨i, hw, hki, hpi, iff_of_true hb hic⟩).elim
  left
  intro i hi
  by_contra hic
  have hw := hsub hpair hi
  obtain ⟨hki, hpi⟩ := (hset _ hw).mp hi
  exact h ⟨i, hw, hki, hpi, iff_of_false hb hic⟩

end TopologyByExample.Forcing.Internal
