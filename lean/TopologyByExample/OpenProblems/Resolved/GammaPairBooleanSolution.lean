/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GammaPairBoolean
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.RecentProgress2

/-!
# Two CH consequences of the countable Boolean group

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions

/-- TBE-OP-0872 under CH, by constructing the countably infinite Boolean
group independently of the separable group in the hypothesis. -/
theorem TbeOp0872.of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Opit2Ch18To37.MooreTodorcevicSeparableFrechetImpliesBooleanCountableFrechet := by
  intro _
  obtain ⟨G, g, t, hc, hi, he, hg, ht, hf, hn⟩ :=
    TopologyByExample.GammaPair.exists_boolean hCH
  exact ⟨G, g, t, hc, hi, he, hg, ht, hf, fun _ ↦ hn inferInstance⟩

/-- TBE-OP-1996 under CH. Continuous multiplication and regularity follow
from the Hausdorff group structure. -/
theorem TbeOp1996.of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    RecentProgress2.ArhangelskiiZfcCountableRegularFrechetParatopologicalNonFirstCountable := by
  obtain ⟨G, g, t, hc, _, _, hg, ht, hf, hn⟩ :=
    TopologyByExample.GammaPair.exists_boolean hCH
  exact ⟨G, g, t, hc, continuous_mul, inferInstance, inferInstance, hf, hn⟩

end TopologyByExample.OpenProblems.Solutions
