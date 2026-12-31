/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Transfer.Plan

/-!
# Combining assignments of fixed sets

Disjoint families can be combined. Removing all models destined for one
cell sets its charge to zero and leaves the other charges unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Plan

variable {ι X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  {j : C(Y, X)} {k : C(Z, X)} {A : ι → C(I, X) → Prop} (P Q : Plan j A)

/-- Combine two families on the same space. -/
def combine (hd : ∀ a b, Disjoint (P.model a).locus (Q.model b).locus) : Plan j A where
  Key := P.Key ⊕ Q.Key
  model := Sum.elim P.model Q.model
  target := Sum.elim P.target Q.target
  separate := by
    rintro (a | a) (b | b) h
    · exact P.separate (fun he ↦ h (congrArg Sum.inl he))
    · exact hd a b
    · exact (hd b a).symm
    exact Q.separate (fun he ↦ h (congrArg Sum.inr he))
  accept := by
    rintro (a | b)
    · exact P.accept a
    exact Q.accept b

/-- Regard a family as models on a larger stage. -/
def map (u : C(Y, Z)) (hu : Function.Injective u) (h : ∀ y, k (u y) = j y) : Plan k A where
  Key := P.Key
  model a := (P.model a).map u
  target := P.target
  separate := by
    intro a b hab
    simp only [IntervalModel.locus_map]
    exact disjoint_image_of_injective hu (P.separate hab)
  accept := by
    intro a
    rw [show k.comp ((P.model a).map u).path = j.comp (P.model a).path from
      ContinuousMap.ext fun t ↦ h ((P.model a).path t)]
    exact P.accept a

variable [DecidableEq ι]

/-- Retain only models assigned to cells other than i. -/
def retain (i : ι) : Plan j A where
  Key := {a : P.Key // P.target a ≠ i}
  model a := P.model a.val
  target a := P.target a.val
  separate := fun _ _ h ↦ P.separate (Subtype.val_injective.ne h)
  accept a := P.accept a.val

theorem charge_combine (hd : ∀ a b, Disjoint (P.model a).locus (Q.model b).locus) (i : ι) :
    (P.combine Q hd).charge i = P.charge i + Q.charge i := by
  change (∑ a : P.Key ⊕ Q.Key, if Sum.elim P.target Q.target a = i then
    (Sum.elim P.model Q.model a).weight else 0) = _
  rw [Fintype.sum_sum_type]
  rfl

theorem charge_map (u : C(Y, Z)) (hu : Function.Injective u) (h : ∀ y, k (u y) = j y)
    (i : ι) : (P.map u hu h).charge i = P.charge i := rfl

theorem charge_retain (i l : ι) :
    (P.retain i).charge l = if l = i then 0 else P.charge l := by
  let p (a : P.Key) := P.target a = i
  by_cases h : l = i
  · subst l
    rw [ite_eq_left rfl]
    exact Finset.sum_eq_zero fun a _ ↦ ite_eq_right a.property
  rw [ite_eq_right h, charge, charge, ← Fintype.sum_subtype_add_sum_subtype p]
  have he : ∑ a : {a : P.Key // p a},
      (if P.target a = l then (P.model a).weight else 0) = 0 :=
    Finset.sum_eq_zero fun a _ ↦ ite_eq_right fun he ↦ h (he.symm.trans a.property)
  rw [he, zero_add]
  rfl

end TopologyByExample.FixedPointIndex.Plan
