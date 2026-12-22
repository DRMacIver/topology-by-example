/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Spaces.FinitePresentation22851dff
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.Pseudocircle
public import TopologyByExample.Spaces.SharedPeak
public import TopologyByExample.Theorems.SmallCardinalities

/-!
# Cardinalities of finite examples

These counts use the actual cardinality of the underlying type, including
when taking products, sums or one-point extensions of finite spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.Sizes

open FinitePoset.Pi1Cert.Examples

/-- The finite presentation example has 93 points. -/
theorem finitePresentation : #(sample22851dffSpaceCode.Space) = 93 := by
  rw [← Nat.cast_card, sample22851dffSpace_card]
  norm_num

/-- The crown has two points on each of two levels. -/
theorem fourPointCrown : #FourPointCrown = 4 := by
  let e : FourPointCrown ≃ Bool × Bool :=
    ⟨fun x ↦ (x.top, x.side), fun p ↦ ⟨p.1, p.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [mk_congr e, mk_prod, lift_id, mk_bool]
  norm_num

/-- The closed extension of the indiscrete triple has four points. -/
theorem indiscreteThreeClosedExtension : #(ClosedExtension (WithTopology (Fin 3) ⊤)) = 4 := by
  rw [ClosedExtension, mk_option, SmallCardinalities.triple]
  norm_num

/-- The open extension of the indiscrete triple has four points. -/
theorem indiscreteThreeOpenExtension : #(OpenExtension (WithTopology (Fin 3) ⊤)) = 4 := by
  rw [OpenExtension, mk_option, SmallCardinalities.triple]
  norm_num

/-- The open extension of the singleton has two points. -/
theorem onePointOpenExtension : #(OpenExtension Unit) = 2 := by
  rw [OpenExtension, mk_option, mk_unit]
  norm_num

/-- The one-point compactification of the Sierpiński space has three points. -/
theorem onePointSierpinski : #(OnePoint Prop) = 3 :=
  SmallCardinalities.option_three mk_Prop

/-- The pseudocircle has four points. -/
theorem pseudocircle : #Pseudocircle = 4 := by
  rw [mk_fintype, show Fintype.card Pseudocircle = 4 by decide]
  norm_num

/-- The five-point shared-peak crown has five points. -/
theorem sharedPeakTwo : #SharedPeak.Two = 5 := by
  let e : SharedPeak.Two ≃ Fin 5 :=
    { toFun
        | .base false => 0
        | .base true => 1
        | .leaf false => 2
        | .leaf true => 3
        | .peak => 4
      invFun
        | ⟨0, _⟩ => .base false
        | ⟨1, _⟩ => .base true
        | ⟨2, _⟩ => .leaf false
        | ⟨3, _⟩ => .leaf true
        | ⟨4, _⟩ => .peak
      left_inv := by intro x; rcases x with b | b | _ <;> first | (cases b <;> rfl) | rfl
      right_inv := by intro i; fin_cases i <;> rfl }
  rw [mk_congr e, mk_fin]
  norm_num

/-- The Sierpiński cube has eight points. -/
theorem sierpinskiCube : #SierpinskiCube = 8 := by
  classical
  rw [SierpinskiCube, mk_fintype, Fintype.card_fun, Fintype.card_prop, Fintype.card_fin]
  norm_num

/-- The Sierpiński square has four points. -/
theorem sierpinskiSquare : #(Prop × Prop) = 4 := by
  rw [mk_prod, lift_id, mk_Prop]
  norm_num

/-- The disjoint sum of two indiscrete pairs has four points. -/
theorem twoIndiscretePairs : #(WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤) = 4 := by
  rw [mk_sum, lift_id, SmallCardinalities.pair]
  norm_num

end TopologyByExample.Cardinals.Sizes
