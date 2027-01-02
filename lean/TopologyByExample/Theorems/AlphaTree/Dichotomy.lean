/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTree.Universal
public import TopologyByExample.Theorems.AlphaTree.Thinning
public import TopologyByExample.Theorems.AlphaAnalyticSupports
public import TopologyByExample.Theorems.AlphaFanTrace
public import Mathlib.Tactic.TFAE
import all TopologyByExample.Theorems.AlphaReflection

/-!
# The two obstructions for Polish families of tests

A fan records failure of α₄. In its absence the only remaining obstruction
is an injective tree on which convergence reads well-foundedness.
Here α₂, countable control, and analyticity of either kind of convergence
all coincide. The third gap has complete coanalytic convergence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology MeasureTheory TallIdeal

namespace TopologyByExample.Alpha

open Obstruction

variable {X P : Type*} [TopologicalSpace X] {x : X} {f : ℕ → X}
  [TopologicalSpace P] [PolishSpace P] {B : P → Set X}

/-- The two tiers on just one support. -/
theorem TestedBy.levels (hb : TestedBy x (range f) B)
    (ho : ∀ z ∈ range f, IsOpen {p | z ∈ B p}) :
    List.TFAE [SelectsOn .one x (range f), SelectsOn .half x (range f),
      SelectsOn .two x (range f), CountablyTested x (range f)] ∧
    (SelectsOn .three x (range f) ↔ SelectsOn .four x (range f)) := by
  constructor
  · tfae_have 1 → 2 := fun h ↦ h.weaken (by decide)
    tfae_have 2 → 3 := fun h ↦ h.weaken (by decide)
    tfae_have 3 → 4 := fun h ↦ h.countablyTested_of_tests (fun K hk ↦ by
      have : PolishSpace K := hk.polishSpace
      infer_instance) hb ho
    tfae_have 4 → 1 := CountablyTested.selectsOn
    tfae_finish
  exact ⟨fun h ↦ h.weaken (by decide),
    fun h ↦ h.three_of_analytic_codes (Or.inr (hb.analytic_compl_codes ho))⟩

/-- The precise tree obstruction under α₄. Both tests and entries may
have repeated names. -/
theorem TestedBy.tree_iff (hb : TestedBy x (range f) B)
    (ho : ∀ z ∈ range f, IsOpen {p | z ∈ B p}) (h : SelectsOn .four x (range f)) :
    (¬ SelectsOn .two x (range f)) ↔
      ∃ i : Edge → ℕ, Injective (f ∘ i) ∧ ReadsTrees x (f ∘ i) := by
  constructor
  · intro hn
    obtain ⟨T, ht⟩ := obstruction h hb ho fun hc ↦ hn (hc.selectsOn.weaken (by decide))
    exact ⟨T.index, ht, fun H ↦ T.converges_iff H ht hb⟩
  rintro ⟨i, hi, hr⟩
  exact hr.not_two hi (range_comp_subset_range _ _)

/-- Countable control is equivalent to excluding both the fan and the
well-foundedness tree. -/
theorem TestedBy.obstructions (hb : TestedBy x (range f) B)
    (ho : ∀ z ∈ range f, IsOpen {p | z ∈ B p}) :
    CountablyTested x (range f) ↔
      (¬ ∃ t : ℕ × ℕ → X, Injective t ∧ range t ⊆ range f ∧ FanTrace x t) ∧
      ¬ ∃ t : Edge → X, Injective t ∧ range t ⊆ range f ∧ ReadsTrees x t := by
  rw [← not_four_iff_fan, not_not]
  constructor
  · intro hc
    refine ⟨hc.selectsOn.weaken (by decide), ?_⟩
    rintro ⟨t, hi, hd, ht⟩
    exact ht.not_two hi hd (hc.selectsOn.weaken (by decide))
  rintro ⟨h, hn⟩
  apply ((hb.levels ho).1.out 3 4).mp
  by_contra h₂
  obtain ⟨i, hi, ht⟩ := (hb.tree_iff ho h).mp h₂
  exact hn ⟨f ∘ i, hi, range_comp_subset_range _ _, ht⟩

/-- On the α₄ side, even mere analyticity of convergence forces
countable control. This also identifies its Borel complexity from above. -/
theorem TestedBy.dichotomy (hb : TestedBy x (range f) B)
    (ho : ∀ z ∈ range f, IsOpen {p | z ∈ B p}) (h : SelectsOn .four x (range f)) :
    List.TFAE [SelectsOn .two x (range f), CountablyTested x (range f),
      ∃ C : ℕ → ℕ → Set (ℕ → Bool), (∀ i j, IsClosed (C i j)) ∧
        codes (convergingFamily x f) = ⋂ i, ⋃ j, C i j,
      AnalyticSet (codes (convergingFamily x f)),
      AnalyticSet (convergentSequences x f)] := by
  tfae_have 1 → 2 := ((hb.levels ho).1.out 3 4).mp
  tfae_have 2 → 3 := CountablyTested.convergingFamily_closed_representation
  tfae_have 3 → 4 := by
    rintro ⟨C, hc, he⟩
    rw [he]
    have : PolishSpace (ℕ → Bool) := {}
    exact AnalyticSet.iInter fun i ↦ AnalyticSet.iUnion fun j ↦ (hc i j).analyticSet
  tfae_have 4 ↔ 5 := (analytic_sequences_iff x f).symm
  tfae_have 5 → 1 := fun ha ↦ by
    by_contra hn
    obtain ⟨i, hi, ht⟩ := (hb.tree_iff ho h).mp hn
    exact (ht.not_analytic hi).2 ha
  tfae_finish

/-- At the third gap the two kinds of convergence are complete coanalytic.
Even the sequences realizing the reductions have distinct values. -/
theorem TestedBy.third_gap (hb : TestedBy x (range f) B)
    (ho : ∀ z ∈ range f, IsOpen {p | z ∈ B p}) (h : SelectsOn .four x (range f))
    (hn : ¬ SelectsOn .two x (range f)) {Y : Type*} [TopologicalSpace Y]
    [DiscreteTopology Y] [Countable Y] {A : Set (ℕ → Y)} (ha : AnalyticSet A) :
    AnalyticSet (codes (convergingFamily x f))ᶜ ∧ AnalyticSet (convergentSequences x f)ᶜ ∧
    ∃ (g : (ℕ → Y) → ℕ → Bool) (u : (ℕ → Y) → ℕ → ℕ),
      IsEmbedding g ∧ IsEmbedding u ∧ (∀ z, Injective (f ∘ u z)) ∧
      Aᶜ = g ⁻¹' codes (convergingFamily x f) ∧
      Aᶜ = u ⁻¹' convergentSequences x f := by
  obtain ⟨i, hi, ht⟩ := (hb.tree_iff ho h).mp hn
  exact ⟨hb.analytic_compl_codes ho, hb.analytic_compl_sequences ho, ht.universal hi ha⟩

end TopologyByExample.Alpha
