/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Disconnectedness
import all TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Countably compact spaces smaller than the tower number

Thin the indices of a sequence to avoid one neighbourhood at each point.
Below the tower number a single infinite set almost avoids all of them,
contradicting countable compactness. No separation axiom is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Cardinal Topology

namespace TopologyByExample

/-- A countably compact space of cardinality less than the tower number is
sequentially compact, with no separation assumption. -/
theorem seqCompactSpace_of_countablyCompactSpace_of_mk_lt_towerNumber
    {X : Type} [TopologicalSpace X] [CountablyCompactSpace X] (h : #X < towerNumber) :
    SeqCompactSpace X := by
  classical
  refine ⟨fun x _ ↦ ?_⟩
  by_contra! hcon
  let ι : Type := (#X).ord.ToType
  have hi : #ι = #X := Cardinal.mk_ord_toType _
  obtain ⟨e⟩ := Cardinal.eq.1 hi
  let P (i : ι) (B : Set ℕ) := ∃ U ∈ 𝓝 (e i), ∀ n ∈ B, x n ∉ U
  have step : ∀ (i : ι) (A : Set ℕ), A.Infinite →
      ∃ B ⊆ A, B.Infinite ∧ (A \ B).Infinite ∧ P i B := by
    intro i A hA
    obtain ⟨U, ho, he, hu⟩ : ∃ U, IsOpen U ∧ e i ∈ U ∧ {n | n ∈ A ∧ x n ∉ U}.Infinite := by
      by_contra! hu
      obtain ⟨φ, hφ, ht⟩ := exists_strictMono_tendsto_of_finite hA hu
      exact hcon (e i) (mem_univ _) φ hφ ht
    obtain ⟨B, hb, hbi, hd⟩ := exists_infinite_subset_infinite_sdiff hu
    have hdiff : (A \ B).Infinite := by
      apply hd.mono
      exact fun _ hn ↦ ⟨hn.1.1, hn.2⟩
    exact ⟨B, fun _ hn ↦ (hb hn).1, hbi, hdiff, U, ho.mem_nhds he,
      fun _ hn ↦ (hb hn).2⟩
  obtain ⟨Y, hy, hY⟩ := CardinalCharacteristics.exists_pseudoIntersection_of_step
    (hi.trans_lt h) P step
  obtain ⟨φ, hφ, hφY⟩ := extraction_of_frequently_atTop (Nat.frequently_atTop_iff_infinite.2 hy)
  obtain ⟨a, _, ha⟩ := isCountablyCompact_iff_seq_clusterPt.1
    (isCountablyCompact_univ_iff.2 ‹CountablyCompactSpace X›)
    (x ∘ φ) (Eventually.of_forall fun _ ↦ mem_univ _)
  obtain ⟨i, rfl⟩ := e.surjective a
  obtain ⟨B, ⟨U, hu, hb⟩, hYB⟩ := hY i
  have hf : ∀ᶠ n in atTop, n ∉ Y \ B := by
    rw [← Nat.cofinite_eq_atTop]
    exact (show (Y \ B).Finite from hYB).compl_mem_cofinite
  apply (mapClusterPt_iff_frequently.1 ha U hu)
  filter_upwards [hφ.tendsto_atTop.eventually hf] with n hn
  exact hb _ (Classical.byContradiction fun hnb ↦ hn ⟨hφY n, hnb⟩)

/-- Every infinite countably compact sequentially discrete space has at least
as many points as the tower number. -/
theorem towerNumber_le_mk_of_countablyCompactSpace_of_sequentiallyDiscreteSpace
    {X : Type} [TopologicalSpace X] [CountablyCompactSpace X] [SequentiallyDiscreteSpace X]
    [Infinite X] : towerNumber ≤ #X := by
  by_contra! h
  have := seqCompactSpace_of_countablyCompactSpace_of_mk_lt_towerNumber h
  have : Finite X := SequentiallyDiscreteSpace.finite
  exact _root_.not_finite X

end TopologyByExample
