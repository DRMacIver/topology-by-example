/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HeHeight
public import TopologyByExample.Theorems.ScottUniversalSequence
public import TopologyByExample.Theorems.ScottCompactAntichains

/-!
# The full sequence configuration in He's locally compact Scott dcpo

Choosing maximal points at natural heights gives a simple unbounded
sequence with every point as a limit. To obtain upper bounds of every
finite set of terms we use the countable π-base to choose another sequence.
This tests exactly what is lost on dropping first countability.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.ScottSequences

/-- All four conditions of the reduction hold, together with the large
compact antichains in each nonempty open set, for the same sequence. -/
theorem he_sequence :
    ∃ (x : HeDcpo) (p : ℕ → HeDcpo), ConfigurationAt x p ∧
      ∀ V, IsOpen V → V.Nonempty → ∀ᶠ n in atTop, LargeBelow V (p n) := by
  obtain ⟨q, -, -, -, -, hq⟩ := HeDcpo.universal_maximal
  have htop : ¬ ∃ z : HeDcpo, ∀ y, SpecLE y z :=
    fun ⟨z, hz⟩ ↦ hq ⟨z, fun n ↦ hz (q n)⟩
  have : IrreducibleSpace HeDcpo := ⟨inferInstance⟩
  obtain ⟨x, p, h⟩ := configuration_of_piWeight HeDcpo.countablePiWeight htop
  refine ⟨x, p, h, ?_⟩
  obtain ⟨-, -, hlim, hfin, -⟩ := h
  have hb : ¬ ∃ z, ∀ i, SpecLE (p i) z := by
    rintro ⟨z, hz⟩
    exact infinite_univ ((hfin z (notMem_empty _)).subset fun i _ ↦ hz i)
  exact fun _ hv hne ↦ eventually_large p hlim hb hv hne

end TopologyByExample.ScottSequences
