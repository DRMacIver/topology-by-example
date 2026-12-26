/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Stored
public import TopologyByExample.Forcing.CreatureQSet.Params
import all TopologyByExample.Forcing.CreatureQSet.Params

/-!
# Localization with parameters

At each coordinate the values of a test belong to a fixed finite alphabet.
We seek one slalom which eventually catches the sequence at every parameter.
The first coordinate from which it works can depend on the parameter.
We use the classes of widths and alphabet bounds for the finite creatures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y : ZFSet.{u}}

open PartitionForcing CreatureQSet
open Filter (atTop)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {X H U L I W Y J Z : ZFSet.{u}} {b c r : ℕ → ℕ}
  {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- A width in the ground model which grows at least as fast as some positive
power of the number of points. -/
structure Budget (M : Set ZFSet.{u}) [TransitiveModel M] (c : ℕ → ℕ) : Prop where
  /-- The function has a code in the ground model. -/
  code : ∃ γ, Width M c γ
  /-- Its values tend to infinity. -/
  grows : Grows c
  /-- A singleton fits at every position. -/
  one : ∀ j, 1 ≤ c j
  /-- Membership in the class. -/
  wide : Wide c

/-- The concrete width class uses the prescribed power bounds. -/
theorem widths_wide_iff : (widths M).Wide c ↔ Wide c := Iff.rfl

/-- Pass to a smaller budget. -/
theorem Budget.root (hc : Budget M c) :
    ∃ r, Budget M r ∧ ∀ n, r n ^ 4 ≤ c n := by
  obtain ⟨γ, hγ⟩ := hc.code
  obtain ⟨r, ρ, hr, hg, h₁, hw, hh⟩ := (widths M).root hγ hc.grows hc.one hc.wide
  exact ⟨r, ⟨⟨ρ, hr⟩, hg, h₁, hw⟩, hh⟩

/-- A bounded alphabet over a fixed set of values. -/
structure Alphabet (M : Set ZFSet.{u}) [TransitiveModel M] (Y H : ZFSet.{u}) : Prop where
  /-- The set of values belongs to the model. -/
  values : Y ∈ M
  /-- The relation giving the possible values belongs to the model. -/
  mem : H ∈ M
  /-- The first argument is the coordinate. -/
  sub : H ⊆ ZFSet.prod ZFSet.omega Y
  /-- The sizes of the sections have a common bound in the class. -/
  bound : BoundedIn (Bound M) H

/-- Every coordinate allows finitely many values. -/
theorem Alphabet.finite (h : Alphabet M Y H) (n : ℕ) : (slice H n).Finite := by
  obtain ⟨b, _, hb⟩ := h.bound
  exact Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (ENat.natCast_ne_top _) (hb n))

/-- A measurable family of sequences of subsets of the given alphabets. -/
structure Table (S B H : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) :
    Prop where
  /-- Membership in the sequence of sets is measurable. -/
  test : Ternary S B G
  /-- Every entry is one of the prescribed values. -/
  allowed : ∀ z ∈ S, ∀ i ∈ ZFSet.omega, ∀ x ∈ S, G z i x → row H i x

/-- The entries present for a parameter at a particular coordinate. -/
def entries (S : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (z : ZFSet.{u}) (n : ℕ) : Set ZFSet.{u} := {x | x ∈ S ∧ G z (zfNat n) x}

/-- The given slalom covers the entries eventually at each parameter. -/
def Catches (S : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (L : ZFSet.{u}) : Prop :=
  ∀ z ∈ S, ∀ᶠ n in atTop, entries S G z n ⊆ slice L n

/-- Localization on parameters for functions with bounded range at each coordinate.
The bounds and widths are given in the original model, and the slalom is chosen
in the current model. -/
def Localizes (M : Set ZFSet.{u}) [TransitiveModel M] (V : Set ZFSet.{u})
    (S B : ZFSet.{u}) : Prop :=
  ∀ c, Budget M c → ∀ Y H, Alphabet M Y H → ∀ G, Table S B H G →
    (∀ z ∈ S, ∀ i ∈ ZFSet.omega, ∃! x, x ∈ S ∧ G z i x) →
      ∃ L, Slim V Y c L ∧ Catches S G L

end Trace

end TopologyByExample.Forcing.Capture
