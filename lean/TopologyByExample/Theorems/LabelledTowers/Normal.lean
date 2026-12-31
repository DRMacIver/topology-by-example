/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orthogonal.Normal
public import TopologyByExample.Theorems.LabelledTowers.Basic
import TopologyByExample.Theorems.LabelledTowers.Slots

/-!
# Complete normality from a labelled tower

With large bounding number the gap labels and interval tests permit
simultaneous separation of all the natural-number traces needed in
one separation problem. The associated NSV compactum therefore refutes
countable tightness for separable completely normal compacta.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.OrdinalCombinatorics

open CardinalCharacteristics

/-- A labelled tower and large bounding number refute countable tightness for
separable completely normal compact Hausdorff spaces. -/
theorem ExistsLabelledTower.not_separableCompletelyNormalTightness (h : ExistsLabelledTower)
    (hb : ¬ boundingNumber = ℵ₁) : ¬ SeparableCompletelyNormalTightness := by
  obtain ⟨A, hA, x, hx, hs⟩ := h
  refine not_separableCompletelyNormalTightness_iff.mpr ⟨A, hA,
    GammaNSpace.completelyNormalSpace_gammaN_of_interval_separation hA ?_⟩
  intro C hc E F _ ξ he hf hi
  obtain ⟨D, hd, hz, hdc, H, U, hu⟩ := hs C hc
  exact LabelledTowers.separate hA hx (lt_of_le_of_ne aleph_one_le_boundingNumber (Ne.symm hb))
    hd hz hdc hu he hf hi

end TopologyByExample.OrdinalCombinatorics
