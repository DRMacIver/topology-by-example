/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Theorems.CompactSequentiality
import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems

/-!
# Sequentiality of C-closed compacta and the size of compacta without convergent sequences

Countable compactness makes the union of closures of countable subsets a test for
countable tightness. This reduces the compact case of the Ismail–Nyikos question to
Balogh's sequentiality theorem. For Vaughan's cardinality question the general
tower-number lower bound suffices whenever the splitting number equals the tower number.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Cardinal Set Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CompactSequenceBounds

open CompactHausdorff

/-- A C-closed countably compact space has countable tightness. -/
public theorem countablyTight_of_cClosed {X : Type} [TopologicalSpace X]
    [CountablyCompactSpace X] (h : ∀ K : Set X, CountablyCompactSpace K → IsClosed K) :
    CountablyTightSpace X := by
  constructor
  intro A x hx
  let K := {y | ∃ B ⊆ A, B.Countable ∧ y ∈ closure B}
  have hA : A ⊆ K := fun a ha ↦
    ⟨{a}, singleton_subset_iff.mpr ha, countable_singleton _, subset_closure (mem_singleton _)⟩
  suffices IsClosed K from closure_minimal hA this hx
  apply h
  apply isCountablyCompact_iff_countablyCompactSpace.mp
  refine IsCountablyCompact.of_seq_clusterPt fun u hu ↦ ?_
  have aux (n : ℕ) : ∃ B ⊆ A, B.Countable ∧ (u n ∈ K → u n ∈ closure B) := by
    by_cases hn : u n ∈ K
    · obtain ⟨B, hb, hc, hm⟩ := hn
      exact ⟨B, hb, hc, fun _ ↦ hm⟩
    exact ⟨∅, empty_subset _, countable_empty, fun hm ↦ (hn hm).elim⟩
  choose B hb hc hm using aux
  have hu' : ∀ᶠ n in atTop, u n ∈ closure (⋃ m, B m) :=
    hu.mono fun n hn ↦ closure_mono (subset_iUnion B n) (hm n hn)
  obtain ⟨y, hy, hy'⟩ := isClosed_closure.isCountablyCompact.seq_clusterPt u hu'
  exact ⟨y, ⟨_, iUnion_subset hb, countable_iUnion hc, hy⟩, hy'⟩

/-- TBE-OP-0779 holds in the joint model of PFA and 𝔱 = 𝔠. -/
public theorem op0779 (h : SetTheory.PFA ∧ towerNumber = 𝔠) :
    EncyclopediaAndHandbook.IsmailNyikosCountablyCompactClosedEquivSequentialZfc := by
  intro X t hX hT hC
  have := countablyTight_of_cClosed hC
  exact sequential_of_pfa_tower h.1 h.2

/-- TBE-OP-1701 fails whenever 𝔰 = ℵ₁. -/
public theorem not_op1701 (h : CardinalCharacteristics.splittingNumber = ℵ₁) :
    ¬ Opit1SetTheoretic.VaughanCompactNoConvSeqCardLtTwoPowSplitting := by
  rintro ⟨X, t, hi, hc, ht, hn, hs⟩
  have hns : ¬ SeqCompactSpace X := fun _ ↦
    hn (seqCompact_infinite_hasNontrivialConvergentSequence hi.not_finite)
  have hb := two_pow_towerNumber_le_mk_of_compact_t2_not_seqCompact hns
  rw [lift_id] at hb
  rw [h] at hs
  exact hs.not_ge ((power_le_power_left two_ne_zero aleph_one_le_towerNumber).trans hb)

end TopologyByExample.OpenProblems.Resolved.CompactSequenceBounds
