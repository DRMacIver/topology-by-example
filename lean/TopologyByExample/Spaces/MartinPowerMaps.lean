/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerCodes
public import TopologyByExample.Spaces.SplitPowerLimit

/-!
# Matching with controlled homeomorphisms

Protect all tests of time below the current level on both the
forward and the inverse maps. Extra conditions distinguish
arbitrary moves from moves preserving a projection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open SplitPower

variable {Y L D E : Type} [TopologicalSpace Y]

/-- Agreement and the admissible moves on one compact space. -/
structure Gauge (Y L : Type) [TopologicalSpace Y] where
  /-- Binary tests on the compactum. -/
  tests : Tests Y L
  /-- When each test comes under protection. -/
  time : L → ℕ
  /-- Restrictions on a single homeomorphism. -/
  allowed : (Y ≃ₜ Y) → Prop
  start : allowed (.refl _)
  reverse : ∀ f, allowed f → allowed f.symm

namespace Gauge

variable (G : Gauge Y L)

/-- A move respecting the prescribed restrictions. -/
structure Move where
  /-- The homeomorphism used. -/
  map : Y ≃ₜ Y
  valid : G.allowed map

variable {G}

/-- The inverse move. -/
def Move.inv (f : G.Move) : G.Move := ⟨f.map.symm, G.reverse _ f.valid⟩

variable (G)

/-- The two maps have the same protected outputs on every input. -/
def Same (n : ℕ) (f g : Y ≃ₜ Y) : Prop :=
  ∀ j, G.time j < n → ∀ x, G.tests.read (f x) j = G.tests.read (g x) j

/-- Both the maps and their inverses agree on the protected tests. -/
def Agree (n : ℕ) (f g : G.Move) : Prop :=
  G.Same n f.map g.map ∧ G.Same n f.map.symm g.map.symm

variable {G} {n : ℕ} {f g k : G.Move}

theorem Agree.inv (h : G.Agree n f g) : G.Agree n f.inv g.inv :=
  ⟨h.2, h.1⟩

theorem Agree.symm (h : G.Agree n f g) : G.Agree n g f :=
  ⟨fun j hj x ↦ (h.1 j hj x).symm, fun j hj x ↦ (h.2 j hj x).symm⟩

theorem Agree.trans (h : G.Agree n f g) (h' : G.Agree n g k) : G.Agree n f k :=
  ⟨fun j hj x ↦ (h.1 j hj x).trans (h'.1 j hj x),
    fun j hj x ↦ (h.2 j hj x).trans (h'.2 j hj x)⟩

variable (G)

/-- A slot whose matched pairs assert exact images under the homeomorphism. -/
def slot (a b : D × E → Y) : Slot D E where
  State := G.Move
  start := ⟨_, G.start⟩
  hits f p := f.map (a p) = b p
  agree := G.Agree
  refl _ _ := ⟨fun _ _ _ ↦ rfl, fun _ _ _ ↦ rfl⟩
  symm := Agree.symm
  trans := Agree.trans
  mono h h' :=
    ⟨fun j hj ↦ h'.1 j (hj.trans_le h), fun j hj ↦ h'.2 j (hj.trans_le h)⟩
  zero _ _ := ⟨fun _ h ↦ (Nat.not_lt_zero _ h).elim, fun _ h ↦ (Nat.not_lt_zero _ h).elim⟩

end Gauge

end TopologyByExample.MartinPower
