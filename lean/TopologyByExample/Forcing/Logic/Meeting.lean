/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcingFilter
public import TopologyByExample.Forcing.Logic.Enumeration

/-!
# Filters meeting countably many dense sets

A sequence of dense sets in the metatheory suffices. The order
can have any size. A countable domain of names gives a schedule
of all first-order witness requirements by renaming variables.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

namespace ForcingOrder

/-- The Rasiowa–Sikorski argument, scheduled by the external natural numbers. -/
theorem meeting (P : ForcingOrder.{u}) (D : Nat → P.Condition → Prop)
    (hd : ∀ n p, P.DenseBelow p (D n)) (p : P.Condition) :
    ∃ F : P.Filter, F.contains p ∧ ∀ n, F.Meets (D n) := by
  let next := fun n q => Classical.choose (hd n q).exists
  have step (n q) : P.le (next n q) q ∧ D n (next n q) :=
    Classical.choose_spec (hd n q).exists
  let f : Nat → P.Condition := Nat.rec p next
  have le (i j : Nat) (h : i ≤ j) : P.le (f j) (f i) := by
    induction h with
    | refl => exact P.refl _
    | @step j _ ih => exact P.trans (step j (f j)).1 ih
  let F : P.Filter := {
    contains := fun q => ∃ n, P.le (f n) q
    nonempty := ⟨p, 0, P.refl p⟩
    upward := fun ⟨n, h⟩ hq => ⟨n, P.trans h hq⟩
    directed := fun ⟨i, hi⟩ ⟨j, hj⟩ =>
      ⟨f (max i j), ⟨_, P.refl _⟩, P.trans (le i _ (Nat.le_max_left i j)) hi,
        P.trans (le j _ (Nat.le_max_right i j)) hj⟩
  }
  exact ⟨F, ⟨0, P.refl p⟩, fun n => ⟨f (n + 1), ⟨n + 1, P.refl _⟩, (step n (f n)).2⟩⟩

end ForcingOrder

namespace NameModel

open MembershipModel

variable {P : ForcingOrder.{u}} {S : NameModel.{u,v} P}
  {p q r : P.Condition} {φ ψ : ZFFormula} {ρ σ : Nat → S.Name}
  {F : P.Filter}

/-- Each condition belongs to some adequate filter. -/
def EnoughGenerics (S : NameModel P) : Prop :=
  ∀ p, ∃ F : P.Filter, F.contains p ∧ S.Generic F

theorem witness_reindex (f : Nat → Nat) :
    S.WitnessSet (φ.reindex (liftMap f)) ρ p ↔ S.WitnessSet φ (ρ ∘ f) p := by
  refine or_congr (force_reindex (φ := .not (.ex φ)) f) (exists_congr fun x => ?_)
  have e : cons x ρ ∘ liftMap f = cons x (ρ ∘ f) := by
    funext n
    cases n <;> rfl
  exact (force_reindex (liftMap f)).trans (by rw [e])

/-- A single enumeration of names suffices even for formulas with parameters. -/
theorem enough_of_enumeration (a : Nat → S.Name) (ha : ∀ x, ∃ i, a i = x) :
    S.EnoughGenerics := by
  intro p
  obtain ⟨F, hp, hs⟩ := P.meeting (fun n => S.WitnessSet (enumerate n) a)
    (fun n => S.witness_dense _ _) p
  refine ⟨F, hp, fun φ ρ => ?_⟩
  let f : Nat → Nat := fun i => Classical.choose (ha (ρ i))
  have e : a ∘ f = ρ := funext fun i => Classical.choose_spec (ha (ρ i))
  obtain ⟨n, hn⟩ := enumerated (φ.reindex (liftMap f))
  obtain ⟨q, hq, h⟩ := hs n
  rw [hn, witness_reindex, e] at h
  exact ⟨q, hq, h⟩

end NameModel

end TopologyByExample.Forcing
