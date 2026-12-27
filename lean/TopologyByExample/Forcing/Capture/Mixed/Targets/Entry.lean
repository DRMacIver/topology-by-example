/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Formula.Logic
public import TopologyByExample.Forcing.Capture.Mixed.Marks.Obstruction

/-!
# Uniform formulas for the promises

Present the pattern order as a pair of sets, so that its carrier
and relation can be variables in formulas. Every entry of a promise
has a prescribed form, and membership is downward closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel TreePoset CaptureFormula CaptureIteration
open CaptureCanonical (definable)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n o p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- The set of all nodes is a uniform term. -/
theorem nodeTerm : Term.{u} fun V _ _ ↦ nodes V := .const (fun _ _ ↦ nodes_mem) uniform_nodes

/-- Finite sets of nodes form a uniform term. -/
theorem finiteTerm : Term.{u} fun V _ _ ↦ fins V := .const (fun _ _ ↦ fins_mem) uniform_fins

/-- The labels and common heights used by the promise. -/
theorem uniform_within : Uniform.{u} fun _ _ ρ ↦ Within (ρ 0) (ρ 1) := by
  unfold Within
  uform

/-- The common height test is uniform. -/
theorem uniform_level : Uniform.{u} fun _ _ ρ ↦ Level (ρ 0) (ρ 1) :=
  .bounded (pure_level 0 1)

/-- Membership in the prescribed domain, and persistence under strengthening. -/
def Entry (V : Set ZFSet.{u}) [TransitiveModel V] (B L Z : ZFSet.{u}) :=
  (∀ z ∈ Z, ∃ p ∈ B, ∃ α ∈ aleph1In V, ∃ s ∈ fins V, z = ZFSet.pair p (ZFSet.pair α s)) ∧
    ∀ p ∈ B, ∀ q ∈ B, ZFSet.pair q p ∈ L → ∀ α ∈ aleph1In V, ∀ s ∈ fins V,
      Gives Z p α s → Gives Z q α s

/-- The entry requirements are uniform. -/
theorem uniform_entry : Uniform.{u} fun V _ ρ ↦ Entry V (ρ 0) (ρ 1) (ρ 2) := by
  unfold Entry Gives CaptureEvents.At
  uform [finiteTerm]

/-- The variable-order version of the code requirement. -/
theorem entry_iff (hz : Z ∈ V) : Entry V P.P P.le Z ↔ CaptureEvents.Code P (space V) Z := by
  constructor
  · rintro ⟨hs, hm⟩
    refine ⟨hz, fun z h ↦ ?_, ?_⟩
    · obtain ⟨_, hp, _, ha, _, ht, rfl⟩ := hs z h
      exact ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨ha, ht⟩⟩
    intro p q t hqp h
    obtain ⟨_, _, _, ha, _, ht, he⟩ := hs _ h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hm _ hqp.mem_right _ hqp.mem_left hqp _ ha _ ht h
  intro h
  refine ⟨fun z hz ↦ ?_, fun _ _ _ _ hqp _ _ _ _ hp ↦ h.down hqp hp⟩
  obtain ⟨_, hp, _, ht, rfl⟩ := ZFSet.mem_prod.mp (h.sub hz)
  obtain ⟨_, ha, _, hs, rfl⟩ := ZFSet.mem_prod.mp ht
  exact ⟨_, hp, _, ha, _, hs, rfl⟩

end TopologyByExample.Forcing.CaptureMarks
