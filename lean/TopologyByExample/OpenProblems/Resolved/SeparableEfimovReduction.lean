/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A separable reduction of Efimov's problem

The closure of any countably infinite subset of an Efimov space is a separable
Efimov space. The two forbidden configurations would also occur in the ambient
space by composition with the inclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SeparableEfimovReduction

/-- A separable Efimov space exists exactly when Efimov's problem has a counterexample. -/
public theorem op1775_iff_not_op0001 :
    CompactaAndHomogeneity.EfimovSeparableZfc ↔ ¬ SetTheoreticFlagship.EfimovProblem := by
  constructor
  · rintro ⟨X, t, ⟨hi, hc, ht, hs, hb⟩, -⟩ h
    exact (h X hi hc ht).elim hs hb
  · intro h
    simp only [SetTheoreticFlagship.EfimovProblem, not_forall, not_or] at h
    obtain ⟨X, t, hi, hc, ht, hs, hb⟩ := h
    obtain ⟨s, -, hcount, hinf⟩ := (infinite_univ (α := X)).exists_subset_countable_infinite
    have : Countable s := hcount
    refine ⟨closure s, inferInstance, ⟨infinite_coe_iff.mpr (hinf.mono subset_closure),
      isCompact_iff_compactSpace.mp isClosed_closure.isCompact, inferInstance, ?_, ?_⟩, ?_⟩
    · rintro ⟨⟨f, x, hf, hx⟩⟩
      exact hs ⟨⟨Subtype.val ∘ f, x.val, Subtype.val_injective.comp hf,
        (continuous_subtypeVal.tendsto x).comp hx⟩⟩
    · rintro ⟨⟨f, hf⟩⟩
      exact hb ⟨⟨Subtype.val ∘ f, IsEmbedding.subtypeVal.comp hf⟩⟩
    · exact ((denseRange_inclusion_iff (subset_closure (s := s))).mpr subset_rfl).separableSpace
        (continuous_inclusion _)

assert_standard_axioms op1775_iff_not_op0001

end TopologyByExample.OpenProblems.Solutions.SeparableEfimovReduction
