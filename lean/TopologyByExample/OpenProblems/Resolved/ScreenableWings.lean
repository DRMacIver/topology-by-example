/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
import TopologyByExample.Spaces.ScreenableWings.NonNormal
import TopologyByExample.Spaces.ScreenableWings.ParaLindelof

/-!
# Watson's problem on normality of regular screenable para-Lindelöf spaces

The negative answer is due to M. Kurosaki, A non-normal paralindelöf
screenable space, Topology Proceedings 65 (2025), 155–160. The proof
here uses the idea of splitting Navy's example, as sketched in
P. Nyikos, Some screenable anti-Dowker spaces, Example 2. The labels
and refinement argument are given explicitly.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set TopologyByExample.ScreenableWings

namespace TopologyByExample.OpenProblems.Solutions.ScreenableWings

private theorem para : IsParaLindelof Space := by
  intro A ho hc
  obtain ⟨T, ht, hr, he⟩ := para_lindelof A ho hc
  refine ⟨T, Subtype.val, ?_, fun i ↦ hr i i.property, sUnion_eq_iUnion.symm.trans he⟩
  intro p
  obtain ⟨U, hu, hp, h⟩ := ht p
  refine ⟨U, hu, hp, ?_⟩
  have h' := h.preimage (show Function.Injective (Subtype.val : T → Set Space) from
    Subtype.val_injective)
  apply h'.mono
  exact fun i hi ↦ ⟨i.property, hi⟩

/-- TBE-OP-4081. -/
theorem refuted : ¬ Opit1SetTheoretic.WatsonParaLindelofScreenableRegularNormal :=
  fun h ↦ not_normal (h Space inferInstance inferInstance para screenable)

end TopologyByExample.OpenProblems.Solutions.ScreenableWings
