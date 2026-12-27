/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.Amplify
public import TopologyByExample.Theorems.WeakPPoints.Distinguish

/-!
# Independent matrices of step families

For infinite regular κ, all finite requirements on up to κ⁺ labels and
κ colours admit a matrix with 2^κ independent rows, as in Baker and Kunen's
Theorem 4.5. Finite incidence tables treat all the rows simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

/-- The independent step-family matrix theorem for infinite regular cardinals. -/
theorem independent_matrix {κ : Cardinal.{0}} {X I L C : Type} (hr : κ.IsRegular)
    (hi : #I ≤ 2 ^ κ) (hx : #X = κ) (hl : #L ≤ succ κ) (hc : #C ≤ κ) (H : Hat L C) :
    ∃ A : Matrix I X L C, A.Independent κ H := by
  have hκ := hr.aleph0_le
  obtain ⟨f, hf⟩ := distinguish hκ hi
  obtain ⟨g, hg⟩ := distinguish hκ (hl.trans (succ_le_iff.mpr (cantor κ)))
  obtain ⟨A, ha⟩ := realize hr (Rows.mk_code_le hκ hc) hl (Rows.compatible H g)
    (Rows.compatible_empty H g) (Rows.compatible_mono H g)
  have ht : (Rows.matrix f g A).Independent κ H := ⟨Rows.large hf hg ha, Rows.small f ha⟩
  obtain ⟨e⟩ := Cardinal.eq.mp (hx.trans (Rows.mk_points hκ hc).symm)
  exact ⟨_, ht.reindex e⟩

end TopologyByExample.WeakPPoints
