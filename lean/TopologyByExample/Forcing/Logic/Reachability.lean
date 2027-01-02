/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Cartesian

/-!
# Inductive closure of a bounded transition relation

Call a pair reachable if it belongs to every internal relation containing
the initial state and closed under the transition. To analyse the last
step we form the relation of initial and successor pairs. This relation
is itself closed, so the two descriptions coincide. No external concept
of a finite run is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


namespace Iteration

variable (M : MembershipModel.{u})

/-- An invariant contains the initial state and is preserved by the transition. -/
def Invariant (w X a t g : M.Domain) : Prop :=
  (∀ i ∈ w, M.IsZero i → M.Edge g i a) ∧
    ∀ i ∈ w, ∀ j ∈ w, M.Next i j → ∀ x ∈ X, ∀ y ∈ X,
      M.Edge g i x → M.Triple t i x y → M.Edge g j y

derive_membership Invariant

/-- Membership in the least invariant, on the rectangle ω × X. -/
def Reach (w X a t i x : M.Domain) : Prop :=
  ∀ g, Invariant M w X a t g → M.Edge g i x

derive_membership Reach

/-- A state supplied by the initial condition or by one transition. -/
def StartOrStep (w X a t j y : M.Domain) : Prop :=
  (M.IsZero j ∧ y = a) ∨
    ∃ i ∈ w, M.Next i j ∧ ∃ x ∈ X, Reach M w X a t i x ∧ M.Triple t i x y

derive_membership StartOrStep

variable {M} {w X a t i j x y : M.Domain}

theorem initial (hi : i ∈ w) (hz : M.IsZero i) : Reach M w X a t i a :=
  fun _ h => h.1 i hi hz

theorem Reach.step (h : Reach M w X a t i x) (hi : i ∈ w) (hj : j ∈ w) (hs : M.Next i j)
    (hx : x ∈ X) (hy : y ∈ X) (ht : M.Triple t i x y) : Reach M w X a t j y :=
  fun g hg => hg.2 i hi j hj hs x hx y hy (h g hg) ht

theorem StartOrStep.reach (h : StartOrStep M w X a t j y) (hj : j ∈ w) (hy : y ∈ X) :
    Reach M w X a t j y := by
  rcases h with ⟨hz, rfl⟩ | ⟨i, hi, hs, x, hx, hr, ht⟩
  · exact initial hj hz
  · exact hr.step hi hj hs hx hy ht

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

theorem Reach.cases (h : Reach M w X a t j y) (ha : a ∈ X) :
    StartOrStep M w X a t j y := by
  have hd : M.RelDef (StartOrStep M w X a t) := by set_definable
  obtain ⟨g, hg⟩ := hd.code w X
  have inv : Invariant M w X a t g := by
    constructor
    · exact fun _ hi hz => hg.at_pair.mpr ⟨hi, ha, .inl ⟨hz, rfl⟩⟩
    · intro i hi k hk hs x hx z hz he ht
      have hr := (hg.at_pair.mp he).2.2.reach hi hx
      exact hg.at_pair.mpr ⟨hk, hz, .inr ⟨i, hi, hs, x, hx, hr, ht⟩⟩
  exact (hg.at_pair.mp (h g inv)).2.2

theorem Reach.at_zero (h : Reach M w X a t i x) (ha : a ∈ X) (hz : M.IsZero i) : x = a := by
  rcases h.cases ha with e | ⟨k, _, hs, _⟩
  · exact e.2
  · exact (hz k hs.mem).elim

theorem Reach.at_next (h : Reach M w X a t j y) (hw : M.Naturals w) (ha : a ∈ X)
    (hs : M.Next i j) :
    ∃ x ∈ X, Reach M w X a t i x ∧ M.Triple t i x y := by
  rcases h.cases ha with ⟨hz, _⟩ | ⟨k, hk, ht, r⟩
  · exact (hz i hs.mem).elim
  · exact hw.predecessor hk ht hs ▸ r

end Iteration

end TopologyByExample.Forcing.MembershipModel
