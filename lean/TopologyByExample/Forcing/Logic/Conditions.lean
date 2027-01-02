/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Structure

/-!
# Conditions and names for first-order forcing

The only order convention is that `P.le q p` means q strengthens p.
Names may be restricted, as in symmetric forcing. The atomic values
are regular open sets of conditions satisfying the equality rules.
There is no assumption about a generic, mixing of names, a ground
theory, or which set-theoretic axioms are forced.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

/-- A nonempty preorder of conditions, with stronger conditions below weaker ones. -/
structure ForcingOrder where
  /-- Conditions of the forcing notion. -/
  Condition : Type u
  /-- A condition exists. -/
  nonempty : Nonempty Condition
  /-- Strengthening. -/
  le : Condition → Condition → Prop
  /-- Each condition strengthens itself. -/
  refl : ∀ p, le p p
  /-- Strengthenings compose. -/
  trans : ∀ {r q p}, le r q → le q p → le r p

namespace ForcingOrder

variable (P : ForcingOrder.{u})

/-- Every strengthening can be strengthened further to satisfy `D`. -/
def DenseBelow (p : P.Condition) (D : P.Condition → Prop) : Prop :=
  ∀ q, P.le q p → ∃ r, P.le r q ∧ D r

/-- A forcing value, represented by membership in a regular open set. -/
structure Regular (D : P.Condition → Prop) : Prop where
  /-- Membership persists under strengthening. -/
  mono : ∀ {p q}, D p → P.le q p → D q
  /-- It suffices to establish membership densely. -/
  of_dense : ∀ {p}, P.DenseBelow p D → D p

variable {P} {p q : P.Condition} {D E : P.Condition → Prop}

theorem DenseBelow.mono (h : P.DenseBelow p D) (hle : P.le q p) : P.DenseBelow q D :=
  fun r hr => h r (P.trans hr hle)

theorem DenseBelow.exists (h : P.DenseBelow p D) : ∃ q, P.le q p ∧ D q :=
  h p (P.refl p)

theorem DenseBelow.map (h : P.DenseBelow p D) (hd : ∀ q, P.le q p → D q → E q) :
    P.DenseBelow p E := by
  intro q hq
  obtain ⟨r, hr, h⟩ := h q hq
  exact ⟨r, hr, hd r (P.trans hr hq) h⟩

theorem DenseBelow.bind (h : P.DenseBelow p D)
    (hd : ∀ q, P.le q p → D q → P.DenseBelow q E) : P.DenseBelow p E := by
  intro q hq
  obtain ⟨r, hr, h⟩ := h q hq
  obtain ⟨s, hs, he⟩ := (hd r (P.trans hr hq) h).exists
  exact ⟨s, P.trans hs hr, he⟩

theorem regular_dense (P : ForcingOrder.{u}) (D : P.Condition → Prop) :
    P.Regular (fun p => P.DenseBelow p D) :=
  ⟨fun h hle => h.mono hle, fun h => h.bind (fun _ _ hd => hd)⟩

theorem Regular.neg (hD : P.Regular D) :
    P.Regular (fun p => ∀ q, P.le q p → ¬ D q) := by
  constructor
  · exact fun h hle r hr => h r (P.trans hr hle)
  intro p h q hq hd
  obtain ⟨r, hr, hn⟩ := h q hq
  exact hn r (P.refl r) (hD.mono hd hr)

theorem Regular.and (h : P.Regular D) (k : P.Regular E) :
    P.Regular (fun p => D p ∧ E p) :=
  ⟨fun a hle => ⟨h.mono a.1 hle, k.mono a.2 hle⟩,
    fun hd => ⟨h.of_dense (hd.map fun _ _ a => a.1), k.of_dense (hd.map fun _ _ a => a.2)⟩⟩

end ForcingOrder

/-- Atomic forcing for membership and equality on a specified domain of names. -/
structure NameModel (P : ForcingOrder.{u}) where
  /-- The names over which quantifiers range. -/
  Name : Type v
  /-- The domain must be inhabited even in the absence of any set-theoretic axioms. -/
  nonempty : Nonempty Name
  /-- Forced equality. -/
  eq : P.Condition → Name → Name → Prop
  /-- Forced membership. -/
  mem : P.Condition → Name → Name → Prop
  /-- Equality is a forcing value. -/
  regular_eq : ∀ x y, P.Regular (fun p => eq p x y)
  /-- Membership is a forcing value. -/
  regular_mem : ∀ x y, P.Regular (fun p => mem p x y)
  /-- Reflexivity at each condition. -/
  eq_refl : ∀ p x, eq p x x
  /-- Symmetry at each condition. -/
  eq_symm : ∀ {p x y}, eq p x y → eq p y x
  /-- Transitivity at each condition. -/
  eq_trans : ∀ {p x y z}, eq p x y → eq p y z → eq p x z
  /-- Substitution in both arguments of membership. -/
  subst_mem : ∀ {p x y a b}, eq p x y → eq p a b → mem p x a → mem p y b

end TopologyByExample.Forcing
