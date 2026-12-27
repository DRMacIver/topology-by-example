/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Domains

/-!
# The initial restrictions on images

Every point incomparable with an old point projects to an allowed
initial image of that point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores

open MapSearch Arc

/-- The initial image restrictions are implied by incomparability. -/
def permits : Bool :=
  natAll (fun x ↦ natAll (fun y ↦
      MapSearch.bit (blk 125 (state 0) x) (blk 7 labels y) ||
        MapSearch.bit (ambient.row (x + 40)) y || MapSearch.bit (ambient.row y) (x + 40))
      ambient.n) base.n

set_option maxRecDepth 6000 in
-- Compare the initial domains with the projected incomparable pairs.
private theorem permits_ok : permits = true := by decide +kernel

theorem project_allows {g : base.Space → ambient.Space}
    (hi : ∀ x, ¬old x ≤ g x ∧ ¬g x ≤ old x) :
    diagram.Allows (state 0) (assign (tag ∘ g)) := by
  apply allows
  intro x
  have e := natAll_sound (natAll_sound permits_ok x.val x.lt) (g x).val (g x).lt
  simp only [MapSearch.bit_eq, Bool.or_eq_true] at e
  rcases e with (h | h) | h
  · exact h
  · exact ((hi x).2 (Code.le_iff_testBit.mpr h)).elim
  exact ((hi x).1 (Code.le_iff_testBit.mpr h)).elim

end TopologyByExample.FinitePoset.HigmanCores
