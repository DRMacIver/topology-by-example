/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GammaSelections
public import Mathlib.Order.Filter.AtTopBot.Finite

/-!
# Removing repetitions and repeating finite selections

An infinite range admits an increasing subsequence with distinct values.
For gamma covers this gives genuine eventual membership along the subsequence.
For Menger spaces, applying the selection property to every tail and combining
finitely many selections at each index makes every point recur infinitely often.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.SelectionPrinciples

/-- An infinite range has a strictly increasing subsequence with distinct values. -/
theorem exists_strictMono_injective_subsequence {α : Type*} {u : ℕ → α}
    (hu : (range u).Infinite) :
    ∃ e : ℕ → ℕ, StrictMono e ∧ Function.Injective (u ∘ e) := by
  classical
  let v := hu.natEmbedding (range u)
  choose e he using fun n ↦ (v n).property
  have hei : Function.Injective e := by
    intro n m h
    apply v.injective
    apply Subtype.ext
    exact (he n).symm.trans (h ▸ he m)
  have ht : Tendsto e atTop atTop := by
    apply tendsto_atTop.2
    intro k
    have hfin := (finite_Iio k).preimage hei.injOn
    simpa only [Nat.cofinite_eq_atTop, mem_preimage, mem_Iio, not_lt] using
      hfin.eventually_cofinite_notMem
  obtain ⟨φ, hφ, hmono⟩ := strictMono_subseq_of_tendsto_atTop ht
  refine ⟨e ∘ φ, hmono, ?_⟩
  intro n m h
  apply hφ.injective
  apply v.injective
  apply Subtype.ext
  exact (he (φ n)).symm.trans (h.trans (he (φ m)))

/-- Distinctly enumerated members of a gamma cover eventually contain each point. -/
theorem IsGammaCover.eventually_mem_of_injective {X : Type*} {𝒰 : Set (Set X)}
    (h𝒰 : IsGammaCover 𝒰) {U : ℕ → Set X} (hU : ∀ n, U n ∈ 𝒰)
    (hi : Function.Injective U) (x : X) : ∀ᶠ n in atTop, x ∈ U n := by
  have hfin := (h𝒰.finite_missing x).preimage hi.injOn
  have h := hfin.eventually_cofinite_notMem
  simpa only [Nat.cofinite_eq_atTop, mem_preimage, mem_ofPred_eq, hU, true_and,
    not_not] using h

/-- An increasing family absorbs each of its finite subfamilies into one member. -/
theorem exists_bound_finite_subfamily {X : Type*} {U : ℕ → Set X}
    (hU : Monotone U) (F : Finset (Set X)) (hF : (↑F : Set (Set X)) ⊆ range U) :
    ∃ k, ⋃₀ (↑F : Set (Set X)) ⊆ U k := by
  classical
  have hex : ∀ V : F, ∃ n, U n = V.val := fun V ↦ hF V.property
  choose n hn using hex
  let k := Finset.univ.sup n
  refine ⟨k, ?_⟩
  rintro x ⟨V, hV, hx⟩
  apply hU (Finset.le_sup (f := n) (Finset.mem_univ (⟨V, hV⟩ : F)))
  exact hn ⟨V, hV⟩ ▸ hx

/-- Menger selections may be arranged to cover every point infinitely often. -/
theorem Menger.frequently_finite_selections {X : Type*} [TopologicalSpace X]
    (hX : Menger X) {𝒰 : ℕ → Set (Set X)} (h𝒰 : ∀ n, IsOpenCover (𝒰 n)) :
    ∃ F : ℕ → Finset (Set X), (∀ n, (↑(F n) : Set (Set X)) ⊆ 𝒰 n) ∧
      ∀ x, ∃ᶠ n in atTop, x ∈ ⋃₀ (↑(F n) : Set (Set X)) := by
  classical
  have he (k : ℕ) := hX (fun n ↦ 𝒰 (n + k)) (fun n ↦ h𝒰 (n + k))
  choose F hF hc using he
  let G (n : ℕ) := (Finset.range (n + 1)).biUnion (fun k ↦ F k (n - k))
  refine ⟨G, ?_, ?_⟩
  · intro n U hU
    obtain ⟨k, hk, hUk⟩ := Finset.mem_biUnion.mp hU
    have hkn := Nat.le_of_lt_succ (Finset.mem_range.mp hk)
    simpa only [Nat.sub_add_cancel hkn] using hF k (n - k) hUk
  · intro x
    rw [frequently_atTop]
    intro k
    obtain ⟨U, hU, hx⟩ := (hc k).covers x
    obtain ⟨n, hn⟩ := mem_iUnion.mp hU
    refine ⟨n + k, Nat.le_add_left _ _, U, ?_, hx⟩
    apply Finset.mem_biUnion.mpr
    refine ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le (Nat.le_add_left _ _)), ?_⟩
    simpa only [Nat.add_sub_cancel_right, Finset.mem_coe] using hn

end TopologyByExample.SelectionPrinciples
