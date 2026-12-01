/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MisraAttachmentTopology

/-!
# Iterated all-pairs attachment of Misra's E₀

This is the explicit all-pairs alternative, not the sparse attachment pattern printed in
Misra's Example 5.3.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Topology

namespace TopologyByExample.MisraAllPairs
open MisraAttachment

/-- Start with E₀ and attach a fresh E₀ along every ordered pair at each subsequent stage. -/
def Stage : ℕ → Type
  | 0 => MisraE0
  | n + 1 => Space (allPairs (X := Stage n))

/-- The successive quotient topologies. -/
@[instance_reducible] def stageTopology : (n : ℕ) → TopologicalSpace (Stage n)
  | 0 => inferInstanceAs (TopologicalSpace MisraE0)
  | n + 1 => by
    let : TopologicalSpace (Stage n) := stageTopology n
    exact inferInstanceAs (TopologicalSpace (Space (allPairs (X := Stage n))))

instance (n : ℕ) : TopologicalSpace (Stage n) := stageTopology n

/-- The closed embedding of one stage into the next. -/
def step (n : ℕ) : Stage n → Stage (n + 1) := base allPairs

/-- Each bonding map is a closed embedding. -/
theorem isClosedEmbedding_step (n : ℕ) : IsClosedEmbedding (step n) :=
  isClosedEmbedding_base allPairs

instance (n : ℕ) : T2Space (Stage n) := by
  induction n with
  | zero => exact inferInstanceAs (T2Space MisraE0)
  | succ n ih =>
    let := ih
    exact inferInstanceAs (T2Space (Space (allPairs (X := Stage n))))

instance (n : ℕ) : PSpace (Stage n) := by
  induction n with
  | zero => exact inferInstanceAs (PSpace MisraE0)
  | succ n ih =>
    let := ih
    exact inferInstanceAs (PSpace (Space (allPairs (X := Stage n))))

/-- The relation identifying each point with its image in the next stage. -/
inductive Rel : (Σ n, Stage n) → (Σ n, Stage n) → Prop
  | next (n : ℕ) (x : Stage n) : Rel ⟨n, x⟩ ⟨n + 1, step n x⟩

/-- The countable direct limit with its quotient topology. -/
def Limit := Quot Rel

instance : TopologicalSpace Limit := inferInstanceAs (TopologicalSpace (Quot Rel))

instance : PSpace Limit := PSpace.of_isQuotientMap (isQuotientMap_quot_mk (r := Rel))

/-- The canonical map from a finite stage to the limit. -/
def toLimit (n : ℕ) (x : Stage n) : Limit := Quot.mk _ ⟨n, x⟩

/-- Each canonical map to the limit is continuous. -/
theorem continuous_toLimit (n : ℕ) : Continuous (toLimit n) :=
  continuous_quot_mk.comp continuous_sigmaMk

/-- The canonical maps agree along the bonding maps. -/
theorem toLimit_step (n : ℕ) (x : Stage n) :
    toLimit n x = toLimit (n + 1) (step n x) := Quot.sound (Rel.next n x)

/-- A continuous map on the next stage is constant on the preceding stage. -/
theorem apply_step_eq {Y : Type*} [TopologicalSpace Y] [FirstCountableTopology Y] [T1Space Y]
    (n : ℕ) {f : Stage (n + 1) → Y} (hf : Continuous f) (x y : Stage n) :
    f (step n x) = f (step n y) := apply_base_eq_allPairs hf x y

/-- A compatible distinguished point in every finite stage. -/
def point : (n : ℕ) → Stage n
  | 0 => MisraE0.apex false
  | n + 1 => step n (point n)

instance : Nonempty Limit := ⟨toLimit 0 (point 0)⟩

/-- All distinguished points have the same image in the limit. -/
theorem toLimit_point (n : ℕ) : toLimit n (point n) = toLimit 0 (point 0) := by
  induction n with
  | zero => rfl
  | succ n ih => exact (toLimit_step n (point n)).symm.trans ih

/-- Continuous maps from the limit to first-countable T₁ spaces are constant on each stage. -/
theorem apply_toLimit_eq {Y : Type*} [TopologicalSpace Y] [FirstCountableTopology Y]
    [T1Space Y] {f : Limit → Y} (hf : Continuous f) (n : ℕ) (x y : Stage n) :
    f (toLimit n x) = f (toLimit n y) := by
  rw [toLimit_step n x, toLimit_step n y]
  exact apply_step_eq n (hf.comp (continuous_toLimit (n + 1))) x y

/-- Every continuous map from the limit to a first-countable T₁ space is constant. -/
theorem apply_eq {Y : Type*} [TopologicalSpace Y] [FirstCountableTopology Y]
    [T1Space Y] {f : Limit → Y} (hf : Continuous f) (x y : Limit) : f x = f y := by
  have hp : ∀ z : Limit, f z = f (toLimit 0 (point 0)) := by
    intro z
    induction z using Quot.inductionOn with
    | h p =>
      rcases p with ⟨n, z⟩
      exact (apply_toLimit_eq hf n z (point n)).trans (congrArg f (toLimit_point n))
  exact (hp x).trans (hp y).symm

instance : StronglyConnectedSpace Limit where
  apply_eq_apply f x y := apply_eq f.continuous x y

instance : ConnectedSpace Limit where
  toNonempty := inferInstance
  toPreconnectedSpace := inferInstance

/-- A set-theoretic map back to the initial stage, with all fresh points sent to its apex. -/
def collapseToZero : (n : ℕ) → Stage n → Stage 0
  | 0 => id
  | n + 1 => fun x ↦ (oldLabel allPairs x).elim (point 0) (collapseToZero n)

/-- The set-theoretic collapse agrees along each bonding map. -/
theorem collapseToZero_step (n : ℕ) (x : Stage n) :
    collapseToZero (n + 1) (step n x) = collapseToZero n x := rfl

/-- The compatible collapse descends to a set-theoretic retraction of the limit. -/
def retractZero : Limit → Stage 0 :=
  Quot.lift (fun p : Σ n, Stage n ↦ collapseToZero p.1 p.2) (by
    intro a b h
    cases h
    rfl)

/-- The initial stage is not collapsed by the direct-limit equivalence relation. -/
theorem toLimit_zero_injective : Function.Injective (toLimit 0) := by
  intro x y h
  exact congrArg retractZero h

instance : Nontrivial Limit := by
  refine ⟨⟨toLimit 0 (MisraE0.apex false), toLimit 0 (MisraE0.apex true), ?_⟩⟩
  intro h
  have h' := toLimit_zero_injective h
  cases h'

end TopologyByExample.MisraAllPairs
