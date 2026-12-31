/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Principles.Coding
public import TopologyByExample.Forcing.ThinSets.Promises
public import TopologyByExample.Theorems.CompactFiniteDichotomy

/-!
# Coding the hypotheses of the P-ideal dichotomy

A code for the point set gives codes for subsets and families. In the
universe of sets the internal upper bound condition for countable
subfamilies is equivalent to the sequence formulation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing

open Set TransitiveModel ThinSets CoverGames

namespace UniverseCode

variable {α : Type} {X : ZFSet.{0}} (c : UniverseCode α X) {s t : Set α}

theorem subsetCode_empty : c.subsetCode ∅ = ∅ := by
  ext x
  simp [mem_subsetCode]

theorem subsetCode_insert (a : α) (s : Set α) :
    c.subsetCode (insert a s) = insert (c.enc a) (c.subsetCode s) := by
  ext x
  rw [c.mem_subsetCode, ZFSet.mem_insert_iff, c.mem_subsetCode]
  simp only [Set.mem_insert_iff, or_and_right, exists_or, exists_eq_left]
  rw [eq_comm (a := c.enc a)]

theorem subsetCode_union (s t : Set α) :
    c.subsetCode (s ∪ t) = c.subsetCode s ∪ c.subsetCode t := by
  ext x
  simp only [c.mem_subsetCode, ZFSet.mem_union, Set.mem_union, or_and_right, exists_or]

theorem subsetCode_inter (s t : Set α) :
    c.subsetCode (s ∩ t) = c.subsetCode s ∩ c.subsetCode t := by
  have h : c.subsetCode s ∩ c.subsetCode t ⊆ X :=
    fun _ hx ↦ c.subsetCode_subset s (ZFSet.mem_inter.mp hx).1
  rw [← c.subsetCode_preim h]
  congr 1
  ext a
  simp [enc_mem]

/-- Codes of finite subsets. -/
theorem mem_finSubsets : c.subsetCode s ∈ finSubsetsIn univ X ↔ s.Finite := by
  have he : {x | x ∈ c.subsetCode s} = c.enc '' s := Set.ext fun _ ↦ c.mem_subsetCode
  rw [mem_finSubsetsIn_iff (mem_univ X), and_iff_right (c.subsetCode_subset s), he]
  exact finite_image_iff c.inj.injOn

/-- Inclusion modulo finite sets of codes is ordinary inclusion modulo finite sets. -/
theorem almost_subsets :
    Almost (finSubsetsIn univ X) (c.subsetCode s) (c.subsetCode t) ↔ (s \ t).Finite := by
  constructor
  · rintro ⟨z, hz, h⟩
    obtain ⟨b, rfl⟩ := (c.pow.mem_iff z).mp (mem_powersetIn_univ.mpr
      (subset_of_mem_finSubsetsIn (mem_univ X) hz))
    exact (c.mem_finSubsets.mp hz).subset fun _ hx ↦ c.enc_mem.mp (by_contra fun hn ↦
      hx.2 (c.enc_mem.mp (h _ (c.enc_mem.mpr hx.1) hn)))
  · exact fun h ↦ ⟨_, c.mem_finSubsets.mpr h, c.all_subset_iff.mpr fun _ hx hn ↦
      c.enc_mem.mpr (by_contra fun ht ↦ hn (c.enc_mem.mpr ⟨hx, ht⟩))⟩

end UniverseCode

namespace PIdealDichotomyIn

variable {α : Type} {X : ZFSet.{0}} (c : UniverseCode α X) {I : Set (Set α)}

private theorem directed (h : IsPIdeal univ X (c.pow.subsetCode I)) : DirectedModFinite I := by
  intro D hd
  obtain ⟨B, hB, h⟩ := h.upper (mem_univ _) (c.pow.subsetCode_subset_iff.mpr
    (show range D ⊆ I from range_subset_iff.mpr hd))
    (c.pow.countable_iff.mpr (countable_range D))
  obtain ⟨b, hb, rfl⟩ := c.pow.mem_subsetCode.mp hB
  exact ⟨b, hb, fun n ↦ c.almost_subsets.mp (h _ (c.pow.enc_mem.mpr (mem_range_self n)))⟩

private theorem upper (he : ∅ ∈ I) (h : DirectedModFinite I) {A : ZFSet.{0}}
    (ha : A ⊆ c.pow.subsetCode I) (hc : IsCountableIn univ A) :
    ∃ b ∈ c.pow.subsetCode I, ∀ a ∈ A, Almost (finSubsetsIn univ X) a b := by
  have hs : A ⊆ powersetIn univ X := fun _ hx ↦ c.pow.subsetCode_subset I (ha hx)
  obtain ⟨a, rfl⟩ : ∃ a, c.pow.subsetCode a = A :=
    (c.pow.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hs)
  rcases a.eq_empty_or_nonempty with rfl | hn
  · rw [c.pow.subsetCode_empty]
    exact ⟨_, c.pow.enc_mem.mpr he, fun x hx ↦ (ZFSet.notMem_empty x hx).elim⟩
  obtain ⟨D, rfl⟩ := (c.pow.countable_iff.mp hc).exists_eq_range hn
  obtain ⟨b, hb, hs⟩ := h D (range_subset_iff.mp (c.pow.subsetCode_subset_iff.mp ha))
  refine ⟨_, c.pow.enc_mem.mpr hb, c.pow.all_subset_iff.mpr ?_⟩
  rintro _ ⟨n, rfl⟩
  exact c.almost_subsets.mpr (hs n)

/-- An encoded family is a P-ideal exactly when it satisfies the
hypotheses of the type-theoretic dichotomy. -/
theorem code_ideal :
    IsPIdeal univ X (c.pow.subsetCode I) ↔
      (∀ D : Set α, D.Finite → D ∈ I) ∧ (∀ D ∈ I, D.Countable) ∧
      (∀ A B : Set α, A ⊆ B → B ∈ I → A ∈ I) ∧
      (∀ A ∈ I, ∀ B ∈ I, A ∪ B ∈ I) ∧ DirectedModFinite I := by
  constructor
  · intro h
    refine ⟨fun D hd ↦ ?_, fun _ hd ↦ c.countable_iff.mp (h.countable (c.pow.enc_mem.mpr hd)),
      fun _ _ hs hb ↦ c.pow.enc_mem.mp
        (h.mono (mem_univ _) (c.subsetCode_subset_iff.mpr hs) (c.pow.enc_mem.mpr hb)),
      fun a ha b hb ↦ ?_, directed c h⟩
    · apply c.pow.enc_mem.mp
      change c.subsetCode D ∈ c.pow.subsetCode I
      induction D, hd using Set.Finite.induction_on with
      | empty => rw [c.subsetCode_empty]; exact h.empty
      | @insert x A _ _ ih =>
        rw [c.subsetCode_insert]
        exact h.adjoin (c.mem x) ih
    apply c.pow.enc_mem.mp
    change c.subsetCode (a ∪ b) ∈ c.pow.subsetCode I
    rw [c.subsetCode_union]
    exact h.add (c.pow.enc_mem.mpr ha) (c.pow.enc_mem.mpr hb)
  rintro ⟨hf, hc, hm, hu, hp⟩
  have he := hf _ finite_empty
  refine ⟨mem_univ _, mem_univ _, fun _ ha ↦ mem_powersetIn_univ.mp
    (c.pow.subsetCode_subset I ha), fun a ha ↦ ?_, ?_, ?_, ?_, ?_, fun _ _ ↦ upper c he hp⟩
  · obtain ⟨a, haI, rfl⟩ := c.pow.mem_subsetCode.mp ha
    exact c.countable_iff.mpr (hc a haI)
  · rw [← c.subsetCode_empty]
    exact c.pow.enc_mem.mpr he
  · intro x a hx ha
    obtain ⟨x, rfl⟩ := (c.mem_iff _).mp hx
    obtain ⟨a, haI, rfl⟩ := c.pow.mem_subsetCode.mp ha
    exact (c.subsetCode_insert x a) ▸ c.pow.enc_mem.mpr
      (show insert x a ∈ I from by
        rw [← singleton_union]
        exact hu _ (hf _ (finite_singleton x)) _ haI)
  · intro a b ha hb
    obtain ⟨a, haI, rfl⟩ := c.pow.mem_subsetCode.mp ha
    obtain ⟨b, hbI, rfl⟩ := c.pow.mem_subsetCode.mp hb
    exact (c.subsetCode_union a b) ▸ c.pow.enc_mem.mpr (hu a haI b hbI)
  · intro a b _ hs hb
    obtain ⟨b, hbI, rfl⟩ := c.pow.mem_subsetCode.mp hb
    have ha : a ⊆ X := fun _ hx ↦ c.subsetCode_subset b (hs hx)
    obtain ⟨a, rfl⟩ := (c.pow.mem_iff _).mp (mem_powersetIn_univ.mpr ha)
    exact c.pow.enc_mem.mpr (hm a b (c.subsetCode_subset_iff.mp hs) hbI)

end PIdealDichotomyIn

end TopologyByExample.Forcing
