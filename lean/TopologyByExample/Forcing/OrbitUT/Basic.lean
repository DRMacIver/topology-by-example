/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NSVTower.Definitions
public import TopologyByExample.Forcing.Universe.Properties

/-!
# A labelled tower in a transitive model

Two countable families of subsets of the integers serve all the gaps of one club.
One reads the bits of labels, the other picks out individual subintervals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.OrbitUT

open TransitiveModel

/-- Consecutive points of the club. -/
def Gap (D γ δ : ZFSet.{u}) : Prop :=
  γ ∈ D ∧ δ ∈ D ∧ γ ∈ δ ∧ ∀ ξ ∈ D, γ ∈ ξ → ξ ∉ δ

/-- On a trace of the tower the set `W` has, with finitely many exceptions, the
constant membership value `P`. -/
def Reads (A a b W : ZFSet.{u}) (P : Prop) : Prop :=
  ∃ k ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, k ⊆ m → m ∈ apply A b → m ∉ apply A a →
    (m ∈ W ↔ P)

/-- The trace of `(a,b]` is selected inside the gap from `γ` to `δ`. -/
def Selects (A γ δ a b W : ZFSet.{u}) : Prop :=
  Reads A a b W True ∧ Reads A γ a W False ∧ Reads A b δ W False

/-- A club on whose gaps the countable families `F` and `L` suffice for reading
the labels and selecting individual intervals. -/
def Tests (V : Set ZFSet.{u}) [TransitiveModel V] (A x D F L : ZFSet.{u}) : Prop :=
  (∀ n ∈ ZFSet.omega, ∃ H ∈ F, ∀ γ δ, Gap D γ δ →
    Reads A γ δ H (ZFSet.pair n (zfNat 1) ∈ apply x γ)) ∧
  ∀ γ δ, Gap D γ δ → ∀ a ∈ aleph1In V, ∀ b ∈ aleph1In V,
    γ ⊆ a → a ∈ b → b ⊆ δ → ∃ W ∈ L, Selects A γ δ a b W

/-- There is an increasing tower whose gaps can be labelled by a Q-set. -/
def LabelledIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∃ A ∈ V, IsIncOmega1TowerIn V A ∧
    ∃ x ∈ V, IsInjection (aleph1In V) (cantorRealsIn V) x ∧ IsQSetIn V (ran x) ∧
      ∀ C ∈ V, IsClubIn V C →
        ∃ D ∈ V, IsClubIn V D ∧ ∅ ∈ D ∧ D ⊆ insert ∅ C ∧
          ∃ F ∈ V, IsCountableIn V F ∧ (∀ H ∈ F, H ⊆ ZFSet.omega) ∧
            ∃ L ∈ V, IsCountableIn V L ∧ (∀ W ∈ L, W ⊆ ZFSet.omega) ∧ Tests V A x D F L

end TopologyByExample.Forcing.OrbitUT
