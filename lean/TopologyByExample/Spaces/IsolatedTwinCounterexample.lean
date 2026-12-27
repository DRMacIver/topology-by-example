/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IsolatedTwinExamples
public import TopologyByExample.Spaces.IsolatedTwinZero
public import TopologyByExample.Spaces.IsolatedTwinCompression
public import TopologyByExample.Spaces.IsolatedTwinExpansions
public import TopologyByExample.Spaces.IsolatedTwinSeparation

/-!
# A countable extent space with zero-set diagonal

Isolated upper points obstruct a coarser metric topology without
spoiling the zero-set condition on the diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedTwins

open Set Filter TopologicalSpace Cardinal

theorem Data.not_square (D : Data) (h : ¬D.extra.Countable) :
    ¬∀ A : Set (D.Space × D.Space), ¬A.Countable → ∃ x, AccPt x (𝓟 A) := by
  intro he
  obtain ⟨S, hc, hd, hs⟩ := D.square_discrete
  exact h (le_aleph0_iff_set_countable.mp
    (hs.symm.trans_le (countableExtent_iff.mp he S hc.1 hd).le_aleph0))

/-- The open example keeping both points at every reserved code. -/
abbrev allBefore := before full_sub

theorem counterexample :
    T35Space allBefore.Space ∧ FirstCountableTopology allBefore.Space ∧
      LocallyCompactSpace allBefore.Space ∧ CountablyParacompactSpace allBefore.Space ∧
      UltranormalSpace allBefore.Space ∧
      (∀ A : Set allBefore.Space, ¬A.Countable → ∃ x, AccPt x (𝓟 A)) ∧
      (∃ f : C(allBefore.Space × allBefore.Space, ℝ),
        diagonal allBefore.Space = {z | f z = 0}) ∧ ¬SubmetrizableSpace allBefore.Space := by
  have := allBefore.clopen_basis
  have hs : allBefore.Selective := before_selective full_sub
  refine ⟨inferInstance, inferInstance, allBefore.locally_compact (before_open full_sub),
    allBefore.countably_paracompact hs, allBefore.ultranormal hs, allBefore.extent hs,
    allBefore.zero_diagonal, fun h ↦ ?_⟩
  exact aleph0_lt_continuum.not_ge
    (reserve_size.symm.trans_le ((allBefore.submetrizable_iff hs).mp h).le_aleph0)

end TopologyByExample.IsolatedTwins
