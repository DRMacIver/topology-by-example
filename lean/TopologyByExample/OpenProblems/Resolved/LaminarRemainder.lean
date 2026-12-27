/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Spaces.StoneCechRemainder
import TopologyByExample.Theorems.Compactness
import Mathlib.Tactic.TypeStar

/-!
# Excluding βℕ by sequential compactness of a remainder

In a Hausdorff space containing a copy of βℕ, every subspace containing all nonisolated
points contains a closed copy of the Stone–Čech remainder. This gives an obstruction
applicable to Petr Simon's compactification from *Divergent sequences in bicompacta* (1978).

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A Hausdorff space has no copy of βℕ if deleting some isolated points leaves
a sequentially compact subspace. -/
public theorem not_containsBetaNat_of_seqCompact_remainder {X : Type*} [TopologicalSpace X]
    [T2Space X] {R : Set X} (hR : SeqCompactSpace R)
    (ho : ∀ x ∉ R, IsOpen ({x} : Set X)) : ¬ ContainsBetaNat X := by
  intro h
  obtain ⟨f, hf⟩ := h.out
  have hmem (u : StoneCechRemainder) : f u.val ∈ R := by
    by_contra hu
    obtain ⟨n, hn⟩ := denseRange_pure.exists_mem_open
      ((ho _ hu).preimage hf.continuous) ⟨u.val, rfl⟩
    exact u.property ⟨n, hf.injective hn⟩
  let g : StoneCechRemainder → R := fun u ↦ ⟨f u.val, hmem u⟩
  have hg : Continuous g := (hf.continuous.comp continuous_subtypeVal).subtype_mk hmem
  have hi : Function.Injective g := fun _ _ he ↦
    Subtype.ext (hf.injective (congrArg Subtype.val he))
  exact StoneCechRemainder.not_seqCompactSpace (hg.isClosedEmbedding hi).seqCompactSpace

end TopologyByExample
