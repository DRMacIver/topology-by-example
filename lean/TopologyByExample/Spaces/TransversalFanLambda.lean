/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanTrace

/-!
# Recovering a λ-set from countable compact tests

When countable subsets of a family of opens are detected by countable compacta
meeting their closures, the index set admits a coding as a λ-set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CompactTraceTests

open Set Cardinal Topology TopologicalSpace Function PsiPartitions

variable {I Y : Type}

theorem lambda_of_codes {c : I → Bits}
    (h : ∀ T : Set I, T.Countable → ∃ Z : Set Bits, IsGδ Z ∧ ∀ i, i ∈ T ↔ c i ∈ Z) :
    ∃ S : Set Bits, LambdaSet S ∧ #S = #I := by
  have hi : Injective c := by
    intro i j he
    obtain ⟨_, _, ht⟩ := h {j} (countable_singleton _)
    exact (ht i).mpr (he.symm ▸ (ht j).mp rfl)
  refine ⟨range c, ?_, mk_range_eq c hi⟩
  intro S hs
  let g : I → range c := fun i ↦ ⟨c i, mem_range_self i⟩
  have hg : Injective g := fun _ _ he ↦ hi (congrArg Subtype.val he)
  obtain ⟨Z, hz, ht⟩ := h _ (hs.preimage hg)
  have he : S = Subtype.val ⁻¹' Z := by
    ext ⟨_, i, rfl⟩
    exact ht i
  rw [he]
  exact hz.preimage continuous_subtypeVal

/-- Recover a λ-set by coding open subsets of a separable first countable space. -/
theorem lambda_of_closures [TopologicalSpace Y] [FirstCountableTopology Y]
    [SeparableSpace Y] [Nonempty Y] {V : I → Set Y} (ho : ∀ i, IsOpen (V i))
    (h : ∀ T : Set I, T.Countable → ∃ K : Set Y, K.Countable ∧ IsCompact K ∧
      ∀ i, i ∈ T ↔ (K ∩ closure (V i)).Nonempty) :
    ∃ S : Set Bits, LambdaSet S ∧ #S = #I := by
  obtain ⟨d, hd⟩ := exists_dense_seq Y
  refine lambda_of_codes (c := fun i ↦ record d (V i)) fun T ht ↦ ?_
  obtain ⟨K, hc, hk, hm⟩ := h T ht
  obtain ⟨Z, hz, hv⟩ := closure_test hd hc hk
  exact ⟨Z, hz, fun i ↦ (hm i).trans (hv _ (ho i)).symm⟩

end TopologyByExample.CompactTraceTests
