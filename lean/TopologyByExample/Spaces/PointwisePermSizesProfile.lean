/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermInfinitary
public import TopologyByExample.Spaces.PointwisePermModels
public import TopologyByExample.Spaces.PointwisePermPolish
public import Mathlib.Analysis.Real.Cardinality

/-!
# Small and continuum-sized ground sets

Specialize the support bounds and completeness results to the
standard examples on countable sets and on sets of size continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Cardinal Cardinals

namespace Data

variable (d : Data)

theorem countable_cases (hi : Countable d.I) : d.Supported ∧ #d.I ≤ 𝔠 :=
  ⟨supported_of_countable hi, mk_le_aleph0.trans aleph0_le_continuum⟩

theorem continuum_cases (hi : #d.I = 𝔠) : ¬ Countable d.I ∧ #d.I ≤ 𝔠 :=
  ⟨fun _ ↦ aleph0_lt_continuum.not_ge (hi.symm.trans_le mk_le_aleph0), hi.le⟩

theorem sizes :
    (d.Finitary → #d.Space = #d.I) ∧
    (d.Supported → d.ContainsCountable → #d.Space = #d.I ^ ℵ₀) ∧
    (d.Full → #d.Space = 2 ^ #d.I) :=
  ⟨d.finitary_size, fun hs hc ↦ d.restricted_size hc hs, d.full_size⟩

theorem countable_finitary (h : d.Finitary) (hi : Countable d.I) :
    Countable d.Space :=
  mk_le_aleph0_iff.mp ((d.finitary_size h).trans_le mk_le_aleph0)

theorem size_supported (h : d.Supported) (hi : #d.I = 𝔠) : #d.Space = 𝔠 := by
  apply le_antisymm _ (hi.symm.trans_le d.space_lower)
  exact (d.supported_bound h).trans ((power_le_power_right hi.le).trans_eq continuum_power_aleph0)

theorem countable_full (h : d.Full) (hi : Countable d.I) : #d.Space = 𝔠 := by
  rw [d.full_size h, le_antisymm (mk_le_aleph0 (α := d.I)) (aleph0_le_mk _)]
  rfl

theorem continuum_full (h : d.Full) (hi : #d.I = 𝔠) : #d.Space = 2 ^ 𝔠 := by
  rw [d.full_size h, hi]

theorem full_not_tight (h : d.Full) (hi : ¬ Countable d.I) :
    ¬ CountablyTightSpace d.Space := by
  rw [← tightness_eq_aleph0_iff, d.full_tightness h]
  exact fun he ↦ hi (mk_le_aleph0_iff.mp he.le)

theorem countable_polish (h : d.Full) (hi : Countable d.I) :
    SeparableSpace d.Space ∧ IsCompletelyMetrizableSpace d.Space := by
  have := d.polish h hi
  exact ⟨inferInstance, inferInstance⟩

theorem not_cech (hi : ¬ Countable d.I) : ¬ CechCompleteSpace d.Space :=
  fun h ↦ hi (d.cech_iff.mp h).2

theorem finitary_not_cech (h : d.Finitary) : ¬ CechCompleteSpace d.Space := by
  intro hc
  have he := d.finitary_size h
  rw [d.full_size (d.cech_iff.mp hc).1] at he
  exact (Cardinal.cantor _).ne he.symm

end Data

end TopologyByExample.PointwisePerm
