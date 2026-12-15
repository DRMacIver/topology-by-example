/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerPlateauModel

/-!
# Internal high-splitting families on ω₁

Index the branches by the first singular cardinal. Bits are coded by
membership in a binary relation. A second relation lists the thresholds
admitted at each level, bounded by a finite number depending on the level.
The two requirements on families are small prefix sets and simultaneous
high splits on finite tuples.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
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

end TopologyByExample.Forcing.Singular
