/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PinchedCylinders
public import TopologyByExample.Spaces.FranklinRajagopalanInitial
public import TopologyByExample.Spaces.TinyBundle004
public import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.Connectedness
import Mathlib.Tactic.TypeStar

/-!
# Examples of pinched cylinders

Enumerate the rational numbers to obtain a path-connected space that is not
locally connected. Over the Cantor set with a dense sequence the quotient is
connected but not path connected. Pinching over the natural points of the
initial Franklin–Rajagopalan space also yields a connected non-Lindelöf example.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.PinchedCylinder

/-- An enumeration of the rational numbers. -/
def rationals : ℕ → ℚ := (exists_surjective_nat ℚ).choose

/-- Every vertical line is marked in the rational example. -/
theorem surjective_rationals : Surjective rationals := (exists_surjective_nat ℚ).choose_spec

/-- The rationals are not locally connected, since they are totally disconnected and not discrete. -/
theorem not_locallyConnectedSpace_rat : ¬LocallyConnectedSpace ℚ :=
  not_locallyConnectedSpace_of_not_discreteTopology
    fun _ ↦ Rationals.not_weaklyLocallyCompactSpace inferInstance

/-- A separable totally disconnected space can be locally connected only if countable. -/
theorem not_locallyConnectedSpace_of_uncountable {X : Type*} [TopologicalSpace X]
    [Uncountable X] [SeparableSpace X] [TotallyDisconnectedSpace X] :
    ¬LocallyConnectedSpace X := by
  intro h
  have : DiscreteTopology X := discreteTopology_of_locallyConnectedSpace
  exact (not_countable_iff.mpr ‹Uncountable X›) (separableSpace_iff_countable.mp inferInstance)

/-- Cantor's diagonal argument rules out enumerating all binary sequences. -/
theorem uncountable_cantor : Uncountable (ℕ → Bool) := by
  rw [← not_countable_iff]
  intro h
  obtain ⟨d, hd⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨n, hn⟩ := hd (fun n ↦ !(d n n))
  have he : d n n = !(d n n) := congrFun hn n
  revert he
  cases d n n <;> decide

/-- The Cantor set is not locally connected. -/
theorem not_locallyConnectedSpace_cantor : ¬LocallyConnectedSpace (ℕ → Bool) := by
  have := uncountable_cantor
  exact not_locallyConnectedSpace_of_uncountable

open FranklinRajagopalanInitial

/-- The natural points remain dense on restricting to the first ω₁ levels. -/
theorem denseRange_natPoint : DenseRange natPoint := by
  change Dense (range natPoint)
  rw [isOpenEmbedding_val.isInducing.dense_iff, ← range_comp]
  exact fun x ↦ FranklinRajagopalan.dense_range_nat x

/-- The initial tower space is uncountable since it is not Lindelöf. -/
theorem uncountable_initial : Uncountable FranklinRajagopalanInitial := by
  rw [← not_countable_iff]
  exact fun _ ↦ FranklinRajagopalanInitial.not_lindelofSpace inferInstance

/-- The initial tower space is not locally connected. -/
theorem not_locallyConnectedSpace_initial : ¬LocallyConnectedSpace FranklinRajagopalanInitial := by
  have := uncountable_initial
  exact not_locallyConnectedSpace_of_uncountable

/-- The initial tower space is not σ-compact. -/
theorem not_sigmaCompactSpace_initial : ¬SigmaCompactSpace FranklinRajagopalanInitial :=
  fun _ ↦ FranklinRajagopalanInitial.not_lindelofSpace inferInstance

end TopologyByExample.PinchedCylinder
