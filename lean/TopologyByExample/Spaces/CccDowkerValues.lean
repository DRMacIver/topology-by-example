/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CccDowker
public import TopologyByExample.Theorems.Independence.EnvelopeTags

/-!
# Continuum comparisons for the ccc Dowker space

Both cardinality and density are aleph two. The countable chain
condition therefore does not force small density in this example.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

namespace CccDowker

attribute [local instance] coreSize coreUltra

theorem not_extremallyDisconnected : ¬ ExtremallyDisconnected Space :=
  CccEnvelope.not_extremallyDisconnected (Y := Core)

theorem sizes : #Space = ℵ_ 2 ∧ Cardinals.density Space = ℵ_ 2 := ⟨cardinality, density⟩

private theorem gap : (ℵ₁ : Cardinal.{0}) < ℵ_ 2 :=
  aleph_lt_aleph.mpr one_lt_two

private theorem bound (h : continuum.{0} ≠ ℵ₁) : ℵ_ 2 ≤ continuum.{0} := by
  have ht := Order.succ_le_of_lt (lt_of_le_of_ne aleph_one_le_continuum (Ne.symm h))
  rwa [Cardinal.succ_aleph, one_add_one_eq_two] at ht

theorem not_aleph_one : #Space ≠ ℵ₁ :=
  (gap.trans_eq cardinality.symm).ne'

theorem at_most_c (h : continuum.{0} ≠ ℵ₁) : #Space ≤ 𝔠 := cardinality.le.trans (bound h)

theorem not_at_most_c (h : continuum.{0} = ℵ₁) : ¬ #Space ≤ 𝔠 := by
  rw [cardinality, h]
  exact gap.not_ge

theorem density_at_most_c (h : continuum.{0} ≠ ℵ₁) : Cardinals.density Space ≤ 𝔠 :=
  density.le.trans (bound h)

theorem not_density_at_most_c (h : continuum.{0} = ℵ₁) : ¬ Cardinals.density Space ≤ 𝔠 := by
  rw [density, h]
  exact gap.not_ge

theorem continuum_size (h : continuum.{0} = ℵ_ 2) : #Space = 𝔠 := cardinality.trans h.symm

theorem not_continuum_size (h : continuum.{0} ≠ ℵ_ 2) : #Space ≠ 𝔠 :=
  fun he ↦ h (he.symm.trans cardinality)

theorem below_continuum (h : ℵ_ 2 < continuum.{0}) : #Space < 𝔠 :=
  cardinality.trans_lt h

theorem not_below_continuum (h : ¬ ℵ_ 2 < continuum.{0}) : ¬ #Space < 𝔠 := by
  rwa [cardinality]

end CccDowker

end TopologyByExample.Independence
