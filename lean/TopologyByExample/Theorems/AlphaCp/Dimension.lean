/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCp.Meagre
public import TopologyByExample.Theorems.AlphaCp.Profiles
import TopologyByExample.Theorems.DimensionPairs
import all TopologyByExample.Theorems.AlphaReflection
import Mathlib.Tactic.NormNum
import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# What real-valued functions add to Boolean-valued functions

At each of the five levels, passing the Boolean test and having a
strongly zero-dimensional domain are together necessary and sufficient
for the real test. Meagreness of real images supplies the dimension
condition even for the weakest α-property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample

open Alpha PointwiseFunctionSpace SelectionPrinciples

variable {X : Type*} [TopologicalSpace X]

namespace SelectionPrinciples

/-- A wQN space is strongly zero-dimensional, with no separation
axioms assumed on the space. -/
theorem wQN.stronglyZero (h : wQN X) : StronglyZeroDimensionalSpace X := by
  have : CountablePiWeight ℝ := CountablePiWeight.of_second
  apply StronglyZeroDimensionalSpace.of_interval_omission
  intro f hf hs
  exact not_isMeagre_of_isOpen isOpen_Ioo (nonempty_Ioo.mpr (show (0 : ℝ) < 5 by norm_num))
    ((h.meagre_image hf).mono (Ioo_subset_Icc_self.trans hs))

/-- A Boolean test for quasinormality. -/
theorem qn_iff_bool :
    QN X ↔ StronglyZeroDimensionalSpace X ∧ Space .one (PointwiseFunctionSpace X Bool) :=
  ⟨fun h ↦ ⟨h.weak.stronglyZero, one_of_qn h⟩,
    fun ⟨_, ha⟩ ↦ one_iff_qn.mp (one_of_strong ha)⟩

/-- A Boolean test for quasinormality on subsequences. -/
theorem wqn_iff_bool :
    wQN X ↔ StronglyZeroDimensionalSpace X ∧ Space .two (PointwiseFunctionSpace X Bool) := by
  refine ⟨fun h ↦ ⟨h.stronglyZero, two_of_wqn h⟩, ?_⟩
  rintro ⟨hx, ha⟩
  have := three_four (two_three ha)
  exact two_iff_wqn.mp (two_of_strong (Y := Bool))

end SelectionPrinciples

namespace PointwiseFunctionSpace

/-- For each α-property, the only extra requirement imposed by
real-valued functions beyond Boolean ones is strong zero-dimensionality. -/
theorem real_iff_bool (k : Kind) :
    Space k (PointwiseFunctionSpace X ℝ) ↔
      StronglyZeroDimensionalSpace X ∧ Space k (PointwiseFunctionSpace X Bool) := by
  have hp : ¬ TotallyPathDisconnectedSpace ℝ := by
    rw [totallyPathDisconnectedSpace_iff]
    exact fun h ↦ zero_ne_one (h 0 1 (PathConnectedSpace.joined _ _))
  obtain ⟨h₁, h₂⟩ := alpha_profile (X := X) (.inl hp)
  constructor
  · intro ha
    have hf : Space .four (PointwiseFunctionSpace X ℝ) := ha.weaken (by cases k <;> decide)
    exact ⟨wQN.stronglyZero ((h₂.out 3 5).mp hf), alpha_bool (Y := ℝ)⟩
  rintro ⟨hx, ha⟩
  have hf : Space .four (PointwiseFunctionSpace X Bool) := ha.weaken (by cases k <;> decide)
  have hw : wQN X := wqn_iff_bool.mpr ⟨hx, two_bool_of_four⟩
  cases k
  · exact one_of_strong ha
  · exact (h₁.out 1 2).mp (one_of_strong (one_bool_of_half (Y := Bool)))
  · exact (h₂.out 1 5).mpr hw
  · exact (h₂.out 2 5).mpr hw
  · exact (h₂.out 3 5).mpr hw

end PointwiseFunctionSpace

end TopologyByExample
