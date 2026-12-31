/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.JournalFollowUps
public import TopologyByExample.Theorems.AlphaTwoLargeRules
import TopologyByExample.Theorems.AlphaProductsCompactTight
import TopologyByExample.Theorems.SparseTwin088
import TopologyByExample.Theorems.SparseTwin021

/-!
# TBE-OP-11239 when the tower number exceeds ℵ₁

Every countably compact group of countable tightness is then ω-bounded.
The regular ω-bounded product theorem gives countable tightness of the
square.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LargeTower


open Cardinal CardinalCharacteristics

/-- The positive side of Shakhmatov's countable tightness question. -/
theorem op11239 (h : towerNumber ≠ ℵ₁) :
    JournalFollowUps.CountablyCompactCountablyTightGroupSquare := by
  intro G g t hg ht hc hG
  have : AdmitsTopologicalGroupStructure G := ⟨g, hg⟩
  have : CompletelyRegularSpace G := completelyRegularSpace_of_admitsGroup
  have : CountablyTightSpace G := by
    refine ⟨fun A x hx ↦ ?_⟩
    obtain ⟨B, hB, hm, hBx⟩ := Sapirovskii.isTightnessLE_topTightness A x hx
    exact ⟨B, hB, le_aleph0_iff_set_countable.mp (hm.trans hG), hBx⟩
  have : CountablyTightSpace (G × G) :=
    Alpha.CompactProducts.tight_bounded (Alpha.LargeTower.omega h)
  exact csInf_le (OrderBot.bddBelow _) Sapirovskii.isTightnessLE_aleph0

end TopologyByExample.OpenProblems.Resolved.LargeTower
