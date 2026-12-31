/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftOrbit.Maximal
public import TopologyByExample.Theorems.ShiftOrbit.Copies
public import TopologyByExample.Spaces.ShiftOrbit.Arithmetic
public import TopologyByExample.Spaces.ShiftOrbit.Progressions
import TopologyByExample.Spaces.RealExtensions

/-!
# The extremally disconnected integer orbit

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ShiftOrbit

instance : Countable Space := point.surjective.countable

instance : Infinite Space := Infinite.of_injective _ point.injective

theorem homogeneous : HomogeneousSpace Space := action.homogeneous prescription

theorem nodec : NodecSpace Space := action.nodec prescription

theorem extremal : ExtremallyDisconnected Space := action.extremal prescription

theorem pi_weight : CountablePiWeight Space := action.pi_weight prescription

theorem no_isolated : ¬ HasIsolatedPoint Space := by
  have := labels_infinite
  exact action.no_isolated prescription

theorem no_group : ¬ AdmitsTopologicalGroupStructure Space := by
  have := labels_infinite
  exact action.no_group prescription

theorem submetrizable : SubmetrizableSpace Space :=
  RealExtension.submetrizableSpace_of_continuous_injective
    BooleanLuzin.continuous_project BooleanLuzin.project_injective

theorem profile :
    (CompletelyNormalSpace Space ∧ T2Space Space) ∧ CountablePiCharacter Space ∧
      ¬ EuclideanEmbeddable Space ∧ ¬ HasNontrivialConvergentSequence Space ∧
      HomogeneousSpace Space ∧ CompactlyAnalytic Space := by
  have := labels_countable
  have := labels_infinite
  exact action.profile prescription

/-- Every two nonempty open sets have cofinite difference set on
their integer labels. -/
theorem mixing {U V : Set Space} (ho : IsOpen U) (hn : U.Nonempty)
    (hv : IsOpen V) (hm : V.Nonempty) :
    ∀ᶠ k in cofinite, ∃ n, point n ∈ U ∧ point (k + n) ∈ V := by
  have h := action.mixing_lift prescription _ _ ho hn hv hm
  refine (Multiplicative.ofAdd.injective.tendsto_cofinite.eventually h).mono
    fun k ⟨x, hx, hx'⟩ ↦ ?_
  obtain ⟨n, rfl⟩ := point.surjective x
  exact ⟨n, hx, translation_point k n ▸ (show translation k (point n) ∈ V from hx')⟩

/-- Every nonempty open set is another copy of the orbit. -/
theorem open_copy {U : Set Space} (ho : IsOpen U) (hn : U.Nonempty) :
    Nonempty (U ≃ₜ Space) := by
  have := homogeneous
  exact Patches.open_copy no_isolated ho hn

/-- Arbitrary prescribed bijections between discrete sets extend,
including those between infinite discrete sets. -/
theorem extend_discrete {A B : Set Space} (da : IsDiscrete A) (db : IsDiscrete B) (f : A ≃ B) :
    ∃ e : Space ≃ₜ Space, ∀ x : A, e x = (f x).val := by
  have := homogeneous
  exact Patches.extend_discrete no_isolated nodec da db f

end TopologyByExample.ShiftOrbit
