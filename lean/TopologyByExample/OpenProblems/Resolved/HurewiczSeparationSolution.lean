/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SelectionAndReals
import TopologyByExample.Theorems.TsabanSelection.BorelCounterexample

/-!
# TBE-OP-0395. No σ-compact hull in a Borel superset

Use the finite-row Fσδ counterexample, which also has Hurewicz finite powers.
The argument requires no hypothesis on cardinal characteristics.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set

namespace TopologyByExample.OpenProblems.SelectionAndReals

/-- The Borel separation assertion fails even with an Fσδ superset. -/
public theorem not_hurewiczSubsetOfBorelSeparatedBySigmaCompact :
    ¬HurewiczSubsetOfBorelSeparatedBySigmaCompact := by
  obtain ⟨H, B, hh, _, hs, ⟨C, hc, hb⟩, _, hn⟩ :=
    ScaleSets.exists_real_hurewicz_no_sigmaCompact_between
  intro h
  have hx : IsHurewiczSpace H := by
    intro U hu
    obtain ⟨F, hf, hg⟩ := hh U (fun i ↦ (hu i).1) (fun i ↦ (hu i).2)
    exact ⟨fun i ↦ F i, fun i ↦ ⟨(F i).finite_toSet, hf i⟩, hg⟩
  have he := h H B
  obtain ⟨K, hk, hH, hB⟩ := he (by
    intro S ho hcompl hu
    have hmem (i n) : C i n ∈ S := by
      simpa only [compl_compl] using
        hcompl _ (ho _ (hc i n).isClosed.isOpen_compl)
    have hh' := hcompl _ (hu _ fun i ↦ hcompl _ (hu _ (hmem i)))
    rw [hb]
    rw [compl_iUnion] at hh'
    simpa only [compl_compl] using hh') hs hx
  exact hn ⟨_, ⟨K, hk, rfl⟩, hH, hB⟩

end TopologyByExample.OpenProblems.SelectionAndReals
