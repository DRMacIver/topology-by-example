/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.InitialSegment
public import TopologyByExample.Forcing.Internal.Cube.Sentences

/-!
# Patterns on a binary matrix

Rows of the matrix are natural numbers and columns are subsets of the natural
numbers. Both rows and points of the ambient Cantor cube are tested on a prescribed
set of coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel

variable {F G x y z : ZFSet.{u}}

theorem Agrees.symm (h : Agrees F x y) : Agrees F y x := fun i hi ↦ (h i hi).symm

theorem Agrees.trans (h : Agrees F x y) (h' : Agrees F y z) : Agrees F x z :=
  fun i hi ↦ (h i hi).trans (h' i hi)

theorem Agrees.mono (h : Agrees F x y) (hs : G ⊆ F) : Agrees G x y :=
  fun i hi ↦ h i (hs hi)

theorem Agrees.union (h : Agrees F x y) (h' : Agrees G x y) : Agrees (F ∪ G) x y :=
  fun i hi ↦ (ZFSet.mem_union.mp hi).elim (h i) (h' i)

theorem Agrees.inter (F x : ZFSet.{u}) : Agrees F x (x ∩ F) :=
  fun _ hi ↦ (and_iff_left hi).symm.trans ZFSet.mem_inter.symm

theorem exists_difference (h : ¬ Agrees F x y) : ∃ i ∈ F, ¬ (i ∈ x ↔ i ∈ y) := by
  by_contra! hn
  exact h hn

namespace Binary

variable {n r t : ZFSet.{u}}

/-- Row `n` of the columns `r` has the prescribed bits of `x` on `F`. -/
def Reads (r n F x : ZFSet.{u}) : Prop := ∀ i ∈ F, n ∈ apply r i ↔ i ∈ x

derive_zf Reads

theorem Reads.mono (h : Reads r n F x) (hs : G ⊆ F) : Reads r n G x :=
  fun i hi ↦ h i (hs hi)

theorem Reads.trans (h : Reads r n F x) (h' : Agrees F x y) : Reads r n F y :=
  fun i hi ↦ (h i hi).trans (h' i hi)

theorem Reads.agrees (h : Reads r n F x) (h' : Reads r n F y) : Agrees F x y :=
  fun i hi ↦ (h i hi).symm.trans (h' i hi)

theorem Reads.congr (h : Reads r n F x) (he : ∀ i ∈ F, apply r i = apply t i) :
    Reads t n F x := fun i hi ↦ he i hi ▸ h i hi

theorem Reads.union (h : Reads r n F x) (h' : Reads r n G x) : Reads r n (F ∪ G) x :=
  fun i hi ↦ (ZFSet.mem_union.mp hi).elim (h i) (h' i)

end Binary

end TopologyByExample.Forcing.InternalCube
