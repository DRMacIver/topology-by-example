/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactTraceSpread

/-!
# Cases determined by the ordinal carrier

A countable carrier permits independent labels. An uncountable
carrier prevents them. The ordinary topology has countable extent.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CompactTraces.OrdinalData

open Set Topology TopologicalSpace Filter Cardinal

variable (M : OrdinalData)

theorem small_labelled (h : ∃ A, M.patches.Carrier A ∧ A.Countable) :
    M.patches.Labelled := by
  obtain ⟨_, ha, hc⟩ := h
  exact M.patches.labelled_iff.mp (ha.diagonal_iff.mpr hc)

theorem small_misses (h : ∃ A, M.patches.Carrier A ∧ A.Countable) :
    ¬M.patches.Catches := by
  obtain ⟨_, ha, hc⟩ := h
  exact fun he ↦ ha.not_countable_of_countable_compl he hc

theorem large_unlabelled (h : ∃ A, M.patches.Carrier A ∧ ¬A.Countable) :
    ¬M.patches.Labelled := by
  obtain ⟨_, ha, hc⟩ := h
  exact fun he ↦ hc (ha.diagonal_iff.mp (M.patches.diagonal he))

theorem catches_of_ordinary (h : M.patches.Ordinary) : M.patches.Catches := by
  have := M.patches.countably_compact_iff.mpr h
  exact M.patches.extent_iff.mp
    (countableExtent_of_limitPointCompact limitPointCompact_of_countablyCompactSpace)

theorem real_size (hc : continuum.{0} = ℵ₁) : #M.patches.Space = 𝔠 :=
  M.patches.cardinality.trans hc.symm

theorem ch (h : #M.patches.Space = 𝔠) : continuum.{0} = ℵ₁ :=
  h.symm.trans M.patches.cardinality

theorem not_lindelof : ¬LindelofSpace M.Space := by
  intro h
  have := M.locally_countable
  exact aleph0_lt_aleph_one.not_ge (M.cardinality.symm.trans_le
    (mk_le_aleph0_iff.mpr LocallyCountableSpace.countable))

theorem nonempty : Nonempty M.Space := ⟨.added 0⟩

theorem nontrivial : Nontrivial M.Space :=
  ⟨.added 0, .added 1, fun h ↦ Nat.zero_ne_one (MooreTraces.Data.Space.added.inj h)⟩

theorem profile :
    T2Space M.Space ∧ FirstCountableTopology M.Space ∧ LocallyCompactSpace M.Space ∧
      SeparableSpace M.Space ∧ ScatteredSpace M.Space ∧ LocallyCountableSpace M.Space ∧
      PrespectralSpace M.Space ∧ ZeroDimensionalSpace M.Space :=
  ⟨inferInstance, inferInstance, inferInstance, inferInstance, M.scattered,
    M.locally_countable, M.compact_basis, M.clopen_basis⟩

end TopologyByExample.CompactTraces.OrdinalData
