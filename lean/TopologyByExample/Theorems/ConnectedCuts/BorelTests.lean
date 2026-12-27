/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.ClosedFlags
public import TopologyByExample.Theorems.ConnectedCuts.WellFoundedCodes

/-!
# Borel families and the individual partition tests

The flag tests are closed predicates. Requiring a point to have
survived a countable family of earlier tests and checking that it lies
on exactly one side of the next partition are Borel predicates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Components

open MeasureTheory DescriptiveSetTheory

variable {X Z W : Type*} [TopologicalSpace X] [TopologicalSpace Z] [TopologicalSpace W]

/-- A family of subspaces whose joint membership relation is Borel. -/
def BorelFamily (Y : Z → Set X) : Prop :=
  MeasurableSet[borel (Z × X)] {p | p.2 ∈ Y p.1}

theorem BorelFamily.comp {Y : Z → Set X} (h : BorelFamily Y) {f : W → Z}
    (hf : Continuous f) : BorelFamily (Y ∘ f) :=
  borel_preimage (f := fun p : W × X ↦ (f p.1, p.2)) h
    ((hf.comp continuous_fst).prodMk continuous_snd)

theorem BorelFamily.at_point {Y : Z → Set X} (h : BorelFamily Y) {x : Z → X}
    (hx : Continuous x) : MeasurableSet[borel Z] {z | x z ∈ Y z} :=
  borel_preimage (f := fun z ↦ (z, x z)) h (continuous_id.prodMk hx)

variable [SecondCountableTopology X] {Y : Z → Set X} {c : Z → Code X}

theorem earlier_borel (hc : Continuous c) (i j : ℕ) :
    MeasurableSet[borel Z] {z | earlier (c z) i j} :=
  borel_closed ((isClosed_discrete ({true} : Set Bool)).preimage
    ((continuous_apply j).comp ((continuous_apply i).comp (continuous_fst.comp hc))))

theorem left_borel {x : Z → X} (hc : Continuous c) (hx : Continuous x) (i : ℕ) :
    MeasurableSet[borel Z] {z | x z ∈ (sides (c z) i).1} :=
  borel_closed (closedOf_joint
    ((continuous_apply i).comp (continuous_fst.comp (continuous_snd.comp hc))) hx)

theorem right_borel {x : Z → X} (hc : Continuous c) (hx : Continuous x) (i : ℕ) :
    MeasurableSet[borel Z] {z | x z ∈ (sides (c z) i).2} :=
  borel_closed (closedOf_joint
    ((continuous_apply i).comp (continuous_snd.comp (continuous_snd.comp hc))) hx)

theorem before_borel (hY : BorelFamily Y) (hc : Continuous c) (i : ℕ) :
    BorelFamily (fun z ↦ before (Y z) (earlier (c z)) (sides (c z)) i) := by
  have hk : MeasurableSet[borel (Z × X)] {p : Z × X |
      ∀ j, earlier (c p.1) j i → p.2 ∈ (sides (c p.1) j).1} := by
    refine borel_forall fun j ↦ ?_
    exact (earlier_borel (hc.comp continuous_fst) j i).imp
      (left_borel (hc.comp continuous_fst) continuous_snd j)
  exact MeasurableSet.inter hY hk

theorem partition_borel (hY : BorelFamily Y) (hc : Continuous c) (i : ℕ) :
    MeasurableSet[borel (Z × X)] {p : Z × X |
      p.2 ∈ before (Y p.1) (earlier (c p.1)) (sides (c p.1)) i →
      (p.2 ∈ (sides (c p.1) i).1 ↔ p.2 ∉ (sides (c p.1) i).2)} := by
  have h := before_borel hY hc i
  exact MeasurableSet.imp h ((left_borel (hc.comp continuous_fst) continuous_snd i).iff
    (right_borel (hc.comp continuous_fst) continuous_snd i).compl)

end Components

end TopologyByExample.ConnectedCuts
