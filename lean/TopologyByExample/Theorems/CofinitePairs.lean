/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.SizeTwoGapResolutions

/-!
# Permutations, covers and sizes of cofinite spaces

Keeping the complements of previous selections in the next open set makes the
complements pairwise disjoint. Each finite set then meets only finitely many of them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal

namespace TopologyByExample.HasCofiniteTopology

variable {X : Type*} [TopologicalSpace X] [HasCofiniteTopology X]

/-- A pair of transpositions suffices to match two ordered pairs. -/
theorem stronglyTwo : StronglyTwoHomogeneousSpace X where
  out a b c d hab hcd := by
    classical
    let e := Equiv.swap a c
    have h : c ≠ e b := fun he ↦ hab (e.injective ((Equiv.swap_apply_left a c).trans he))
    refine ⟨homeomorph (e.trans (Equiv.swap (e b) d)), ?_, Equiv.swap_apply_left _ _⟩
    change Equiv.swap (e b) d (e a) = c
    rw [show e a = c from Equiv.swap_apply_left a c]
    exact Equiv.swap_apply_of_ne_of_ne h hcd

/-- Transposing points within an open set fixes its complement. -/
theorem stronglyLocal : StronglyLocallyHomogeneousSpace X where
  out _ W hW hx := by
    classical
    refine ⟨W, hW, hx, Subset.rfl, fun a ha b hb ↦ ?_⟩
    exact ⟨homeomorph (Equiv.swap a b), Equiv.swap_apply_left a b,
      fun z hz ↦ Equiv.swap_apply_of_ne_of_ne (fun h ↦ hz (h ▸ ha)) (fun h ↦ hz (h ▸ hb))⟩

open CoverGames

private theorem select_omega (U : ℕ → Set (Set X)) (hu : ∀ n, Legal .omega (U n)) :
    ∃ f : ℕ → Set X, (∀ n, f n ∈ U n) ∧ ∀ s : Set X, s.Finite → ∃ n, s ⊆ f n := by
  classical
  have he : Nonempty X := by
    by_contra! h
    obtain ⟨u, hu'⟩ := (hu 0).1
    exact (hu 0).2.2.1 (by intro eq; cases eq)
      ((Set.eq_univ_of_forall fun x ↦ isEmptyElim x : u = Set.univ) ▸ hu')
  obtain ⟨x⟩ := he
  have aux (n : ℕ) (t : {t : Set X // t.Finite}) :
      ∃ u ∈ U n, (insert x t.val ⊆ u) ∧ uᶜ.Finite := by
    obtain ⟨u, h, hs⟩ := (hu n).2.2.2 _ (t.property.insert x)
    exact ⟨u, h, hs, (out u).mp ((hu n).2.1 u h) ⟨x, hs (mem_insert _ _)⟩⟩
  choose g hg hs hf using aux
  let T : ℕ → {s : Set X // s.Finite} :=
    Nat.rec ⟨∅, finite_empty⟩ fun n t ↦ ⟨t.val ∪ (g n t)ᶜ, t.property.union (hf n t)⟩
  let f := fun n ↦ g n (T n)
  have hm : Monotone (fun n ↦ (T n).val) :=
    monotone_nat_of_le_succ fun _ ↦ subset_union_left
  refine ⟨f, fun n ↦ hg n _, fun s hfin ↦ ?_⟩
  by_contra! h
  choose p hp hn using fun n ↦ not_subset.mp (h n)
  have inj : Function.Injective p := by
    apply Function.Injective.of_lt_imp_ne
    intro m n hmn eq
    have hmem : p m ∈ (T (m+1)).val := Or.inr (hn m)
    exact hn n (hs n _ (Or.inr (eq ▸ hm hmn hmem)))
  exact hfin.not_infinite (Set.infinite_range_of_injective inj |>.mono (range_subset_iff.mpr hp))

/-- Cofinite spaces satisfy single selection for open ω-covers. -/
theorem omegaRothberger : Wins .omega .one .sequence X := by
  classical
  choose! f hf hcov using select_omega (X := X)
  refine ⟨fun U n ↦ {f U n}, ?_, ?_⟩
  · intro U V n h
    rw [show U = V from funext fun i ↦ h i trivial]
  · intro U h
    refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hf U h n), _, rfl⟩, fun s hs ↦ ?_⟩
    obtain ⟨n, hn⟩ := hcov U h s hs
    exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, hn⟩

/-- The power set of the real line is larger than the continuum. -/
theorem continuum_le_power : 𝔠 ≤ #(Set ℝ) := by
  rw [mk_set, mk_real]
  exact (cantor _).le

/-- Its power set still has size at least continuum. -/
theorem continuum_le_doublePower : 𝔠 ≤ #(Set (Set ℝ)) := by
  rw [mk_set]
  exact continuum_le_power.trans (cantor _).le

/-- The cofinite power set of the real line has size two to the continuum. -/
theorem power_card : #(_root_.CofiniteTopology (Set ℝ)) = 2 ^ 𝔠 := by
  rw [← mk_congr (_root_.CofiniteTopology.of (X := Set ℝ)), mk_set, mk_real]

/-- The cofinite double power set of the real line is strictly larger. -/
theorem doublePower_card : ¬#(_root_.CofiniteTopology (Set (Set ℝ))) ≤ 2 ^ 𝔠 := by
  rw [← mk_congr (_root_.CofiniteTopology.of (X := Set (Set ℝ)))]
  exact SizeTwoGapResolutions.superContinuum_not_cardinalityAtMostTwoToContinuum

/-- The indiscrete power set of the reals is nontrivial. -/
theorem indiscrete_nontrivial : Nontrivial (WithTopology (Set ℝ) ⊤) :=
  (WithTopology.equiv (Set ℝ) ⊤).symm.injective.nontrivial

/-- The indiscrete power set of the real line has size two to the continuum. -/
theorem indiscrete_card : #(WithTopology (Set ℝ) ⊤) = 2 ^ 𝔠 := by
  rw [mk_congr (WithTopology.equiv (Set ℝ) ⊤), mk_set, mk_real]

end TopologyByExample.HasCofiniteTopology
