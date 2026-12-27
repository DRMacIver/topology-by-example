/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCoversSize
public import TopologyByExample.Theorems.DiscreteCoversPerfect
public import TopologyByExample.Theorems.WeaklySigmaDiscrete
public import TopologyByExample.Theorems.EverySubsetGDeltaOrder
public import TopologyByExample.Theorems.CantorCopies
import Mathlib.Tactic.TypeStar

/-!
# Discrete covers, Q-spaces and Cantor copies

Continuous injections suffice for obstructions from Cantor space,
including the case of powers of non-T₀ spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X]

/-- Cantor space has countable spread and is uncountable. -/
theorem SigmaDiscreteSpace.not_cantor : ¬ SigmaDiscreteSpace (ℕ → Bool) := by
  intro h
  have : CountableSpread (ℕ → Bool) := countableSpread_of_hereditarilyLindelof
  have : Countable (ℕ → Bool) := countable
  exact ContainsCantorSet.not_compactSetsCountable (X := ℕ → Bool)
    ⟨id, IsEmbedding.id⟩ CompactSetsCountable.of_countable

/-- No σ-discrete space contains a copy of Cantor space. -/
theorem SigmaDiscreteSpace.not_containsCantorSet [SigmaDiscreteSpace X] :
    ¬ ContainsCantorSet X := by
  rintro ⟨f, hf⟩
  exact not_cantor (of_injective hf.continuous hf.injective)

/-- All compact subsets of a Hausdorff Q-space are countable. -/
theorem EverySubsetGDelta.compactSetsCountable [T2Space X] (h : EverySubsetGDelta X) :
    CompactSetsCountable X := by
  intro K hk
  have := isCompact_iff_compactSpace.mp hk
  exact countable_coe_iff.mp (h.subtype K).countable

/-- Cantor space is an uncountable compact Hausdorff space. -/
theorem EverySubsetGDelta.not_cantor : ¬ EverySubsetGDelta (ℕ → Bool) :=
  fun h ↦ ContainsCantorSet.not_compactSetsCountable ⟨id, IsEmbedding.id⟩ h.compactSetsCountable

/-- No Q-space contains a copy of Cantor space. -/
theorem EverySubsetGDelta.not_containsCantorSet (h : EverySubsetGDelta X) :
    ¬ ContainsCantorSet X := by
  rintro ⟨f, hf⟩
  exact not_cantor (of_injective hf.continuous hf.injective h)

/-- A nontrivial countable power admits a continuous injection from Cantor space. -/
theorem exists_cantor_injection_power [Nontrivial X] :
    ∃ f : (ℕ → Bool) → ℕ → X, Continuous f ∧ Function.Injective f := by
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  let g : Bool → X := fun b ↦ Bool.rec x y b
  have hg : Function.Injective g := by
    rintro (_ | _) (_ | _) h
    · rfl
    · exact (hxy h).elim
    · exact (hxy h.symm).elim
    rfl
  have hc : Continuous g := continuous_of_discreteTopology
  exact ⟨fun s ↦ g ∘ s, continuous_pi fun i ↦ hc.comp (continuous_apply i),
    fun _ _ h ↦ funext fun i ↦ hg (congrFun h i)⟩

/-- A countable power is σ-discrete exactly when its factor has at most one point. -/
theorem SigmaDiscreteSpace.power_iff : SigmaDiscreteSpace (ℕ → X) ↔ Subsingleton X := by
  refine ⟨fun h ↦ ?_, fun _ ↦ of_countable⟩
  by_contra! hn
  obtain ⟨f, hf, hi⟩ := exists_cantor_injection_power (X := X)
  exact not_cantor (of_injective hf hi)

/-- A countable power is σ-closed-discrete exactly in the subsingleton case. -/
theorem SigmaClosedDiscreteSpace.power_iff :
    SigmaClosedDiscreteSpace (ℕ → X) ↔ Subsingleton X :=
  ⟨fun _ ↦ SigmaDiscreteSpace.power_iff.mp sigmaDiscrete, fun _ ↦ of_discrete⟩

/-- A countable power is weakly σ-discrete exactly in the subsingleton case. -/
theorem WeaklySigmaDiscreteSpace.power_iff :
    WeaklySigmaDiscreteSpace (ℕ → X) ↔ Subsingleton X := by
  refine ⟨fun _ ↦ SigmaDiscreteSpace.power_iff.mp sigmaDiscrete, fun _ ↦ ?_⟩
  have : SigmaClosedDiscreteSpace (ℕ → X) := SigmaClosedDiscreteSpace.of_discrete
  exact SigmaClosedDiscreteSpace.weaklySigmaDiscrete

/-- A countable power is a Q-space exactly in the subsingleton case. -/
theorem EverySubsetGDelta.power_iff : EverySubsetGDelta (ℕ → X) ↔ Subsingleton X := by
  constructor
  · intro h
    by_contra! hn
    obtain ⟨f, hf, hi⟩ := exists_cantor_injection_power (X := X)
    exact not_cantor (of_injective hf hi h)
  intro _
  have : SigmaClosedDiscreteSpace (ℕ → X) := SigmaClosedDiscreteSpace.of_discrete
  exact SigmaClosedDiscreteSpace.isGδ

end TopologyByExample
