/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactTraceConsequences
public import TopologyByExample.Spaces.CompactTraceTower
public import TopologyByExample.Spaces.CompactTraceUniqueness
public import TopologyByExample.Spaces.CompactTraceDiamond
public import TopologyByExample.Theorems.CompactTraceMcArthur

/-!
# Examples of ordinal trace extensions

The initial Franklin–Rajagopalan space, ordinary sparse extensions,
and the labelled diamond assignment illustrate the distinct tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CompactTraces

open Set Topology Cardinal OrdinalPatches
open scoped TopologyByExample

/-- An extension from the labels of the initial Franklin–Rajagopalan space. -/
def reconstructed : OrdinalData := initial_extension.choose

theorem reconstructed_usual : reconstructed.patches = usual :=
  initial_extension.choose_spec.1

theorem reconstructed_ordinary : reconstructed.patches.Ordinary :=
  reconstructed_usual ▸ usual_ordinary

theorem reconstructed_hits (h : 𝔱 = ℵ₁) : reconstructed.Hitting :=
  initial_extension.choose_spec.2.2.mpr h

theorem large_usual {M : OrdinalData} (he : M.patches = usual) :
    ∃ A, M.patches.Carrier A ∧ ¬A.Countable :=
  ⟨univ, he ▸ usual_carrier, not_countable_univ⟩

theorem OrdinalData.no_hits (M : OrdinalData) (h : 𝔱 ≠ ℵ₁) : ¬M.Hitting :=
  fun he ↦ h (M.tower he)

theorem OrdinalData.hitting_test (M : OrdinalData) (h : M.Hitting) :
    (NormalSpace M.Space ↔ M.patches.Ordinary) ∧
      (CountablyParacompactSpace M.Space ↔ M.patches.Ordinary) ∧
      (CountablyCompactSpace M.Space ↔ M.patches.Ordinary) := by
  have he := M.countably_compact_iff
  rw [and_iff_left h] at he
  exact ⟨normal_test M h, countably_paracompact_test M h, he⟩

end TopologyByExample.CompactTraces
