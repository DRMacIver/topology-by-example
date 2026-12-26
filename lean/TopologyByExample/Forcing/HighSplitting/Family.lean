/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Alephs

/-!
# Families of branches with high splits

The definition, in a transitive model, of a family of `ℵ_ω` branches of a tree of height `ω₁` with
an assignment of finite thresholds to the levels, such that among any uncountable set of finite
tuples of branches two tuples split simultaneously at high levels. The file defines the notions
which occur in it, with and without additional labels, and the conditions under which partial
assignments can be amalgamated.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

/-- At each level the admitted thresholds are bounded. -/
def BoundedColors (H C : ZFSet.{u}) : Prop :=
  ∀ i ∈ H, ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, ZFSet.pair i n ∈ C → n ∈ m

/-- The branches coded by distinct indices differ at some coordinate. -/
def Separated (A H R : ZFSet.{u}) : Prop :=
  ∀ a ∈ A, ∀ b ∈ A, (∀ i ∈ H, ZFSet.pair a i ∈ R ↔ ZFSet.pair b i ∈ R) → a = b

/-- A small family lists all initial segments below each level. -/
def SmallLevels (M : Set ZFSet.{u}) (A H R : ZFSet.{u}) : Prop :=
  ∀ β ∈ H, ∃ P ∈ M, HasInjectionIn M P H ∧
    ∀ a ∈ A, ∃ s ∈ P, ∀ i ∈ β, i ∈ s ↔ ZFSet.pair a i ∈ R

/-- If there is a first split, it occurs at a level supporting the threshold N. -/
def High (H R C N a b : ZFSet.{u}) : Prop :=
  ∀ i ∈ H, (∀ j ∈ i, ZFSet.pair a j ∈ R ↔ ZFSet.pair b j ∈ R) →
    ¬ (ZFSet.pair a i ∈ R ↔ ZFSet.pair b i ∈ R) → ZFSet.pair i N ∈ C

/-- A high split in every differing position. -/
def Match (H R C N n x y : ZFSet.{u}) : Prop :=
  ∀ i ∈ n, High H R C N (apply x i) (apply y i)

/-- Families of tuples without simultaneous high splits have size at most ℵ₁. -/
def Rich (M : Set ZFSet.{u}) (A H R C : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ N ∈ ZFSet.omega, ∀ S ∈ M,
    (∀ x ∈ S, ZFSet.IsFunc n A x) →
    (∀ x ∈ S, ∀ y ∈ S, Match H R C N n x y → x = y) →
    HasInjectionIn M S H

/-- A family of ℵ_ω branches with the required properties. -/
def ExistsFamilyIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  let A := alephOmegaIn M
  let H := aleph1In M
  ∃ R ∈ M, ∃ C ∈ M, BoundedColors H C ∧ Separated A H R ∧
    SmallLevels M A H R ∧ Rich M A H R C

/-- No distinct matching tuples with compatible labels. -/
def Bad (H R C P L N n S : ZFSet.{u}) : Prop :=
  ∀ x, ∀ q ∈ P, ZFSet.pair x q ∈ S →
  ∀ y, ∀ r ∈ P, ZFSet.pair y r ∈ S →
    (∃ t ∈ P, ZFSet.pair t q ∈ L ∧ ZFSet.pair t r ∈ L) →
    Match H R C N n x y → x = y

/-- Richness with auxiliary forcing labels. -/
def RichWith (M : Set ZFSet.{u}) [TransitiveModel M] (A H R C P L : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ N ∈ ZFSet.omega, ∀ S ∈ M,
    S ⊆ ZFSet.prod (TransitiveModel.funsIn M n A) P →
    Bad H R C P L N n S → HasInjectionIn M (dom S) H

/-- Two partial assignments agree wherever both are defined. -/
def Agree (p q : ZFSet.{u}) : Prop :=
  ∀ z b c, ZFSet.pair z b ∈ p → ZFSet.pair z c ∈ q → b = c

/-- The vertices of a tuple and the vertices whose bits have been specified. -/
def vertices (x p : ZFSet.{u}) : ZFSet.{u} := ran x ∪ dom (dom p)

/-- Control conditions needed for amalgamating the partial assignments. -/
structure Aligned (n x y p q : ZFSet.{u}) : Prop where
  agree : Agree p q
  left : ∀ i ∈ n, apply x i ≠ apply y i → apply x i ∉ vertices y q
  right : ∀ i ∈ n, apply x i ≠ apply y i → apply y i ∉ vertices x p
  pattern : ∀ i ∈ n, ∀ j ∈ n, apply x i = apply x j ↔ apply y i = apply y j
  bits : ∀ i ∈ n, ∀ γ b c, ZFSet.pair (ZFSet.pair (apply x i) γ) b ∈ p →
    ZFSet.pair (ZFSet.pair (apply y i) γ) c ∈ q → b = c

end TopologyByExample.Forcing.Singular
