/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Cardinals.FiniteProfileCheck
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Spaces.FinitePresentation22851dff
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.Pseudocircle
public import TopologyByExample.Theorems.SmallCardinalities

/-!
# `TopologyByExample.Cardinals.FiniteProfileTables`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.Sizes
section _Consolidated_001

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

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.FiniteProfileTables
section _Consolidated_002

/-!
# Specialization tables for finite space constructions

The disjoint sum and one-point extension tables are obtained from their
summands. In a finite one-point compactification the new point is clopen.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

open Set Topology
open scoped _root_.OnePoint

namespace Table

variable {I J X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- In the discrete topology only equal points specialize. -/
def discrete (X : Type) [TopologicalSpace X] [T1Space X] [DecidableEq X] : Table X X where
  point := Equiv.refl X
  rel x y := decide (x = y)
  spec x y := by simp [specializes_iff_eq]

/-- All points specialize to each other in the indiscrete topology. -/
def indiscrete (I : Type) : Table I (WithTopology I ⊤) where
  point := (WithTopology.equiv I ⊤).symm
  rel _ _ := true
  spec _ _ := by simp [specializes_iff_nhds, IndiscreteTopology.nhds_eq]

/-- The Sierpiński specialization relation is implication in reverse. -/
def sierpinski : Table Bool Prop where
  point := Equiv.propEquivBool.symm
  rel i j := !j || i
  spec i j := by
    change (i = true) ⤳ (j = true) ↔ _
    rw [Topology.IsUpper.specializes_iff]
    cases i <;> cases j <;> simp

/-- Points from distinct summands are incomparable. -/
def sum (t : Table I X) (u : Table J Y) : Table (I ⊕ J) (X ⊕ Y) where
  point := Equiv.sumCongr t.point u.point
  rel
    | .inl i, .inl j => t.rel i j
    | .inr i, .inr j => u.rel i j
    | _, _ => false
  spec i j := by
    cases i <;> cases j
    · exact IsEmbedding.inl.isInducing.specializes_iff.trans (t.spec _ _)
    · exact iff_of_false (fun h ↦ by
        have hm := h.mem_open isOpen_range_inr (mem_range_self _)
        obtain ⟨_, he⟩ := hm
        cases he) Bool.false_ne_true
    · exact iff_of_false (fun h ↦ by
        have hm := h.mem_open isOpen_range_inl (mem_range_self _)
        obtain ⟨_, he⟩ := hm
        cases he) Bool.false_ne_true
    · exact IsEmbedding.inr.isInducing.specializes_iff.trans (u.spec _ _)

/-- In an open extension, every old point specializes to the new point. -/
def openExtension (t : Table I X) : Table (Option I) (OpenExtension X) where
  point := Equiv.optionCongr t.point
  rel
    | _, none => true
    | none, some _ => false
    | some i, some j => t.rel i j
  spec i j := by
    cases j with
    | none => exact iff_of_true (OpenExtension.specializes_point _) rfl
    | some j =>
      cases i with
      | none => exact iff_of_false (fun h ↦ OpenExtension.some_ne_point _
          (OpenExtension.point_specializes_iff.mp h)) Bool.false_ne_true
      | some i => exact OpenExtension.some_specializes_some_iff.trans (t.spec i j)

/-- In a closed extension, the new point specializes to every old point. -/
def closedExtension (t : Table I X) : Table (Option I) (ClosedExtension X) where
  point := Equiv.optionCongr t.point
  rel
    | none, _ => true
    | some _, none => false
    | some i, some j => t.rel i j
  spec i j := by
    cases i with
    | none => exact iff_of_true (ClosedExtension.point_specializes _) rfl
    | some i =>
      cases j with
      | none => exact iff_of_false (ClosedExtension.not_some_specializes_point _) Bool.false_ne_true
      | some j =>
        exact ClosedExtension.isEmbedding_some.isInducing.specializes_iff.trans (t.spec i j)

/-- In a one-point compactification of a compact space, the new point is clopen. -/
def compactification (t : Table I X) [CompactSpace X] : Table (Option I) (OnePoint X) where
  point := Equiv.optionCongr t.point
  rel
    | none, none => true
    | some i, some j => t.rel i j
    | _, _ => false
  spec i j := by
    cases i <;> cases j
    · exact iff_of_true specializes_rfl rfl
    · exact iff_of_false OnePoint.not_specializes_infty_coe Bool.false_ne_true
    · have ho : IsOpen ({∞} : Set (OnePoint X)) := by
        rw [OnePoint.isOpen_iff_of_mem (mem_singleton _)]
        have he : ((↑) : X → OnePoint X) ⁻¹' {∞} = ∅ := by ext; simp
        rw [he, compl_empty]
        exact ⟨isClosed_univ, isCompact_univ⟩
      exact iff_of_false (ho.not_specializes (OnePoint.coe_ne_infty _) (mem_singleton _))
        Bool.false_ne_true
    · exact OnePoint.specializes_coe.trans (t.spec _ _)

end Table

end TopologyByExample.Cardinals.Unfloored

end
end _Consolidated_002
