/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Principles
public import TopologyByExample.Forcing.Internal.Comparison
public import TopologyByExample.Forcing.Symmetric.Forces

/-!
# Forcing rows of the universe table without Choice

A single bound on the ground power set works for all rows and all
conditions. Every letter except Hp has its old value. Hp must fail by
the finite-selection argument. The assertions are about the ground
forcing relation for hereditarily symmetric names.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Internal

namespace Internal.Comparison

variable {M W : Set ZFSet.{u}} [TransitiveZF M] [TransitiveZF W]

/-- The value predicted for a symmetric extension, computed in the ground. -/
def predicted (M : Set ZFSet.{u}) [TransitiveZF M] : Principle → Prop
  | .Hp => False
  | c => c.holds M

theorem reading (h : Comparison M W) (c : Principle) : c.holds W ↔ predicted M c := by
  cases c with
  | L => exact h.l
  | N => exact h.n
  | K => exact h.k
  | T => exact h.t
  | A => exact h.a
  | B => exact h.b
  | J => exact h.j
  | V => exact h.v
  | I => exact h.i
  | Hp => exact iff_false_intro h.not_hp
  | F => exact h.f
  | Mp => exact h.mp
  | Al => exact h.al
  | Tr => exact h.tr

theorem test (h : Comparison M W) (t : Test) : t.holds W ↔ t.matchesAt (predicted M) := by
  cases t with
  | yes c => exact h.reading c
  | no c => exact not_congr (h.reading c)

theorem row (h : Comparison M W) (r : Row) :
    r.holds W ↔ ∀ t ∈ r, t.matchesAt (predicted M) :=
  forall₂_congr fun t _ ↦ h.test t

end Internal.Comparison

namespace Symmetric.High

variable {M : CTM.{u}} {κ : InfiniteCardinalIn M.carrier} {p : ZFSet.{u}}

/-- A single sufficient size bound, independent of the row. -/
def LargeEnough (κ : InfiniteCardinalIn M.carrier) : Prop :=
  HasInjectionIn M.carrier (powersetIn M.carrier (piBound M.carrier)) κ.val

theorem exists_large (M : CTM.{u}) : ∃ κ : InfiniteCardinalIn M.carrier, LargeEnough κ :=
  InfiniteCardinalIn.exists_above (powersetIn_mem piBound_mem)

theorem comparison (hb : LargeEnough κ) {G : Set ZFSet.{u}} (hg : IsGeneric (forcing κ) G) :
    Comparison M.carrier (model κ hg).carrier :=
  Comparison.of_interval (Interval.protects_of_bound piBound_mem hb hg)

/-- A model comparison uniform in the generic gives a forcing equivalence. -/
theorem forces_iff_of_comparison (hb : LargeEnough κ) (hp : p ∈ (forcing κ).P)
    {Q : ZFProperty.{u}} (s : Statement Q) {R : Prop}
    (h : ∀ W [TransitiveZF W], Comparison M.carrier W → (Q W ↔ R)) :
    (system κ).Forces p s ↔ R :=
  System.forces_iff_of_uniform M hp fun _ hg _ ↦ h _ (comparison hb hg)

theorem forces_principle (hb : LargeEnough κ) (hp : p ∈ (forcing κ).P) (c : Principle) :
    (system κ).Forces p c.statement ↔ Comparison.predicted M.carrier c :=
  forces_iff_of_comparison hb hp c.statement fun _ _ h ↦ h.reading c

theorem forces_test (hb : LargeEnough κ) (hp : p ∈ (forcing κ).P) (t : Test) :
    (system κ).Forces p t.statement ↔ t.matchesAt (Comparison.predicted M.carrier) :=
  forces_iff_of_comparison hb hp t.statement fun _ _ h ↦ h.test t

/-- A row with any finite combination of signs is read in one extension. -/
theorem forces_row (hb : LargeEnough κ) (hp : p ∈ (forcing κ).P) (r : Row) :
    (system κ).Forces p r.statement ↔ ∀ t ∈ r, t.matchesAt (Comparison.predicted M.carrier) :=
  forces_iff_of_comparison hb hp r.statement fun _ _ h ↦ h.row r

/-- No size assumption is needed for the two choice principles or Hp. -/
theorem forces_choice_profile (κ : InfiniteCardinalIn M.carrier) :
    (system κ).Forces (forcing κ).one
      (DependentChoiceIn.statement.and (ChoiceIn.statement.not.and Hp.statement.not)) := by
  apply System.force_top M
  intro G hg
  exact ⟨(model κ hg).holds, no_choice κ hg, not_hp_of_not_choice (no_choice κ hg)⟩

end Symmetric.High

end TopologyByExample.Forcing
