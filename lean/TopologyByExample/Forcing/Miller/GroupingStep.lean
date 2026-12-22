/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.GroupingPrune
public import TopologyByExample.Forcing.Miller.GroupingReal

/-!
# Grouping by record values of a Miller real

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel MillerGrouping

/-- The same infinite set of record values works for every ground family
admitting arbitrarily late intervals prescribed by each ground function. -/
theorem miller_records_grouping {M : Set ZFSet.{u}} [TransitiveModel M]
    {G : Set ZFSet.{u}} (hG : IsGeneric (millerPoset M) G)
    {E : ZFSet.{u}} (he : E ∈ M)
    (h : ∀ f ∈ omegaFunsIn M, ∃ a ∈ E, Intervals f a) :
    ∃ a ∈ E, AlmostSubset (records (val G (millerRealName M))) a := by
  let Q (T : ZFSet.{u}) := ∃ a ∈ E, ∃ k ∈ ZFSet.omega, ∀ t ∈ T, Good a k t
  have hd : Definable1 M Q :=
    DefinablePred.bex_const trans he (DefinablePred.bex_const trans omega_mem
      (DefinablePred.ball trans 2 (MillerGrouping.good_def 2 1 0)))
  have hdense : ∀ T ∈ (millerPoset M).P, (millerPoset M).Le T (millerPoset M).one →
      ∃ R ∈ (millerPoset M).P, (millerPoset M).Le R T ∧ Q R := by
    intro T ht _
    have hT := mem_millerP.mp ht
    obtain ⟨f, hf, hb⟩ := bound_function hT
    obtain ⟨a, ha, hi⟩ := h f hf
    obtain ⟨t, ht, _, hsp⟩ := hT.exists_split hT.2.2.1
    obtain ⟨k, hk, htk⟩ := exists_millerBounded (hT.2.1 ht)
    have hr := pruned_tree hT (trans he ha) hk hf hb hi ht hsp (good_of_bounded htk)
    exact ⟨_, mem_millerP.mpr hr, millerPoset_le_iff.mpr ⟨hr, hT, ZFSet.sep_subset⟩,
      a, ha, k, hk, fun _ ht ↦ good_prune hT ht⟩
  obtain ⟨T, ht, ⟨a, ha, k, hk, hg⟩, _⟩ := hG.meets_definable_denseBelow hG.one_mem hd hdense
  exact ⟨a, ha, records_almost hG ht hk hg⟩

end TopologyByExample.Forcing
