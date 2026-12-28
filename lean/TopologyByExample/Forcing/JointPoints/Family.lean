/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Family
public import TopologyByExample.Forcing.FarRelationRows.Components
public import TopologyByExample.Forcing.FarRelationRows.GoodSets
public import TopologyByExample.Forcing.Definability.Operations

/-!
# Products of families of points omitting an ultrafilter

The indices are triples consisting of a relation of being far, a sequentially
compact family of ultrafilters and one more ultrafilter whose point is omitted.
A point of the product is a function choosing a real at each index. We use the
real as the label of a member of the corresponding family. Even if the set of
indices is large, the labels are fixed by isomorphisms of elementary submodels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel FarRelationRows

/-- The relation at an index. -/
def rel (i : ZFSet.{u}) := fst i

/-- The family at an index. -/
def fam (i : ZFSet.{u}) := fst (snd i)

/-- The ultrafilter whose point is omitted. -/
def omitted (i : ZFSet.{u}) := snd (snd i)

/-- Indices at which the family omits a point and the relation has no free sequence. -/
structure System (V : Set ZFSet.{u}) [TransitiveModel V] (I : ZFSet.{u}) : Prop where
  /-- The set of indices belongs to the model. -/
  mem : I ∈ V
  /-- Each index is the triple of its components. -/
  eq : ∀ i ∈ I, i = ZFSet.pair (rel i) (ZFSet.pair (fam i) (omitted i))
  /-- The relation consists of pairs of reals. -/
  sub_rel : ∀ i ∈ I, rel i ⊆ ZFSet.prod (realsIn V) (realsIn V)
  /-- The family is recorded on pairs of reals. -/
  sub_fam : ∀ i ∈ I, fam i ⊆ ZFSet.prod (realsIn V) (realsIn V)
  /-- The ultrafilter consists of reals. -/
  sub_omitted : ∀ i ∈ I, omitted i ⊆ realsIn V
  /-- The point is omitted. -/
  omits : ∀ i ∈ I, Omits V (rel i) (fam i) (omitted i)
  /-- There is no free sequence yet. -/
  noFree : ∀ i ∈ I, NoFree V (rel i)

/-- The product of the sets of labels. -/
def tuples (V : Set ZFSet.{u}) [TransitiveModel V] (I : ZFSet.{u}) :=
  funsIn V I (realsIn V)

/-- The selected ultrafilter at coordinate `i` contains `A`. -/
def Has (i x A : ZFSet.{u}) := In (fam i) (apply x i) A

/-- The point selected at coordinate `i` is inside the set `A`. -/
def Within (V : Set ZFSet.{u}) [TransitiveModel V] (i x A : ZFSet.{u}) :=
  Inside V (rel i) (fam i) (apply x i) A

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I i x y A B C : ZFSet.{u}}

theorem tuples_mem (hI : I ∈ V) : tuples V I ∈ V :=
  funsIn_mem hI realsIn_mem

theorem mem_tuples (hI : I ∈ V) : x ∈ tuples V I ↔ x ∈ V ∧ ZFSet.IsFunc I (realsIn V) x :=
  mem_funsIn hI realsIn_mem

theorem definable_has : Definable3 V Has := by
  exact .mem' (.pair (.apply (.var 1) (.var 0)) (.var 2)) (defTerm_fst (defTerm_snd (.var 0)))

theorem definable_within : Definable3 V (Within V) := by
  refine .bex' (.const realsIn_mem) (.and ?_ ?_)
  · exact definable_has.app (.var 1) (.var 2) (.var 0)
  · exact .mem' (.pair (defTerm_co (.var 3)) (.var 0)) (defTerm_fst (.var 1))

namespace System

variable (S : System V I)
include S

theorem far (hi : i ∈ I) : FarRel V (rel i) := (S.omits i hi).toFarRel

theorem val (hi : i ∈ I) (hx : x ∈ tuples V I) : apply x i ∈ realsIn V :=
  apply_mem_codomain ((mem_tuples S.mem).mp hx).2 hi

theorem has_mem (hi : i ∈ I) (h : Has i x A) : A ∈ realsIn V :=
  (ZFSet.pair_mem_prod.mp (S.sub_fam i hi h)).2

theorem ultra (hi : i ∈ I) (hx : x ∈ tuples V I) : IsUltra V (Has i x) :=
  isUltra_of_isUltraOn ((S.omits i hi).fam_ultra _ (S.val hi hx))
    fun _ ↦ ⟨fun h ↦ ⟨S.has_mem hi h, h⟩, And.right⟩

theorem ultra_omitted (hi : i ∈ I) : IsUltra V (· ∈ omitted i) :=
  isUltra_of_isUltraOn (S.omits i hi).set_ultra
    fun _ ↦ ⟨fun h ↦ ⟨S.sub_omitted i hi h, h⟩, And.right⟩

theorem has_of_within (hi : i ∈ I) (hx : x ∈ tuples V I) (hA : A ∈ realsIn V)
    (h : Within V i x A) : Has i x A := by
  obtain ⟨B, hB, hxB, hAB⟩ := h
  exact (S.ultra hi hx).up hxB hA ((S.far hi).subset hA hB hAB)

theorem within_inter (hi : i ∈ I) (hx : x ∈ tuples V I) (hA : A ∈ realsIn V)
    (hB : B ∈ realsIn V) (ha : Within V i x A) (hb : Within V i x B) :
    Within V i x (A ∩ B) := by
  obtain ⟨a, ha, hxa, hAa⟩ := ha
  obtain ⟨b, hb, hxb, hBb⟩ := hb
  have hab := inter_reals ha hb
  exact ⟨a ∩ b, hab, (S.ultra hi hx).inter hxa hxb, (S.far hi).co_inter hA hB hab
    ((S.far hi).mono_right (co_mem hA) hab ha (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hAa)
    ((S.far hi).mono_right (co_mem hB) hab hb (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hBb)⟩

/-- Shrink one coordinate, leaving a set of natural numbers between the two
neighbourhoods. -/
theorem smaller (hi : i ∈ I) (hA : A ∈ realsIn V) (h : Within V i x A) :
    ∃ B ∈ realsIn V, Far (rel i) (co A) B ∧ Within V i x B := by
  obtain ⟨a, ha, hxa, hAa⟩ := h
  obtain ⟨B, hB, hAB, hBa⟩ := (S.far hi).between (co_mem hA) ha hAa
  exact ⟨B, hB, hAB, a, ha, hxa, hBa⟩

end System

end TopologyByExample.Forcing.CompactPoints.Joint
