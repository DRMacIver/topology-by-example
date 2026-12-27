/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.NormCover
public import TopologyByExample.Theorems.ConnectedCuts.CutMap
public import Mathlib.Topology.ContinuousMap.Algebra
public import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Compactness.Lindelof

/-!
# Locally compact domains and the norm obstruction

Continuous functions from a locally compact second-countable Hausdorff
space into a Polish space form a Polish space in the compact-open
topology. For binary potentials the cut is a continuous homomorphism,
so its image cannot lie between the two subgroups in the norm test.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

variable {X : Type*} [TopologicalSpace X]

theorem compactOpen_polish [LocallyCompactSpace X] [SecondCountableTopology X] [T2Space X]
    {Y : Type*} [TopologicalSpace Y] [PolishSpace Y] : PolishSpace C(X, Y) := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable Y
  infer_instance

/-- The cut on the additive group of continuous potentials. -/
def cutHom (p q : Coordinate → X) : C(X, Scalar) →+ Bits where
  toFun f := delta p q f
  map_zero' := funext fun _ ↦ zero_add _
  map_add' := fun _ _ ↦ funext fun _ ↦ add_add_add_comm _ _ _ _

theorem cutHom_continuous (p q : Coordinate → X) : Continuous (cutHom p q) := by
  apply continuous_pi
  intro i
  change Continuous (fun f : C(X, Scalar) ↦ f (p i) + f (q i))
  have ha : Continuous (fun x : Scalar × Scalar ↦ x.1 + x.2) :=
    continuous_of_discreteTopology
  exact ha.comp ((continuous_eval_const (p i)).prodMk (continuous_eval_const (q i)))

theorem range_cutHom (p q : Coordinate → X) : range (cutHom p q) = cutSet p q := by
  ext g
  exact ⟨fun ⟨f, h⟩ ↦ ⟨f, f.continuous, h⟩, fun ⟨f, hf, h⟩ ↦ ⟨⟨f, hf⟩, h⟩⟩

theorem locallyCompact_obstruction [LocallyCompactSpace X]
    [SecondCountableTopology X] [T2Space X] {p q : Coordinate → X}
    (h : (subgroup : Set Bits) ⊆ cutSet p q) : ¬ cutSet p q ⊆ covered := by
  have : PolishSpace C(X, Scalar) := compactOpen_polish
  rw [← range_cutHom] at h ⊢
  exact not_range_covered _ (cutHom_continuous p q) h

end TopologyByExample.ConnectedCuts.Boolean
