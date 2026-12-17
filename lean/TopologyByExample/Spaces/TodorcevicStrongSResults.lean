/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TodorcevicStrongS

/-!
# Stated construction results for the strong S-space

The ordinal-code and compact-clopen-basis statements collect the exact
conclusions used in the construction's mathematical exposition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TodorcevicStrongS

/-- The concrete codes are injective and have countable levels of restrictions. -/
theorem ordinalCode_properties :
    (∀ b, InjOn (ordinalCode b) (Iio b)) ∧
      ∀ a, (range fun b : Ici a ↦ codeRestriction a b.val).Countable :=
  ⟨ordinalCode_injOn, countable_codeRestrictions⟩

/-- The actual basic neighbourhoods are countable compact clopen sets and form a local basis. -/
theorem compact_clopen_basis
    (hb : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    (∀ b : TodorcevicStrongSSpace, (𝓝 b).HasBasis (fun _ : ℕ ↦ True)
      (Space.basic chosenScale chosenScale b)) ∧
    ∀ b : TodorcevicStrongSSpace, ∀ n : ℕ,
      (Space.basic chosenScale chosenScale b n).Countable ∧
      IsCompact (Space.basic chosenScale chosenScale b n) ∧
      IsClopen (Space.basic chosenScale chosenScale b n) := by
  have hi := injective_of_eventually_increasing _ (chosenScale_spec hb).2.1
  exact ⟨Space.hasBasis_nhds _ _, fun b n ↦
    ⟨(countable_recursiveSet chosenScale chosenScale b).mono inter_subset_left,
      Space.isCompact_basic _ _ hi b n, Space.isClopen_basic _ _ hi b n⟩⟩

end TopologyByExample.TodorcevicStrongS
