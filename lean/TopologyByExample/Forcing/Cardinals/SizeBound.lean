/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountableGeneration
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Size bounds for families in a transitive model

For both finite and countable sets, the bound passes through partial
surjections. This formulation also handles projections, images and
subsets without choosing preimages. The two examples work in ZF.
There is no assumption about unions indexed by an infinite set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A definable size bound stable under adjoining single points, binary
unions and images of partial functions. -/
structure SizeBound (M : Set ZFSet.{u}) where
  /-- The sets satisfying this size bound. -/
  small : ZFSet.{u} → Prop
  definable : Definable1 M small
  empty : small ∅
  insert : ∀ ⦃x a⦄, x ∈ M → a ∈ M → small a → small (Insert.insert x a)
  union : ∀ ⦃a b⦄, a ∈ M → b ∈ M → small a → small b → small (a ∪ b)
  transfer : ∀ ⦃X Y⦄, X ∈ M → Y ∈ M → small Y →
    ∀ {R : ZFSet.{u} → ZFSet.{u} → Prop}, Definable2 M R →
      (∀ x ∈ X, ∃ y ∈ Y, R x y) →
      (∀ x ∈ X, ∀ x' ∈ X, ∀ y ∈ Y, R x y → R x' y → x = x') → small X

namespace SizeBound

variable {M : Set ZFSet.{u}} [TransitiveZF M] {a b : ZFSet.{u}}

/-- A finite bound inside the model. -/
def finite (M : Set ZFSet.{u}) [TransitiveZF M] : SizeBound M where
  small := IsFiniteIn M
  definable := definable1_isFiniteIn
  empty := isFiniteIn_empty
  insert _ _ := isFiniteIn_insert
  union _ _ := isFiniteIn_union
  transfer X Y hx _ hs R _ ht hu := by
    refine isFiniteIn_of_finite hx (finite_of_relation hs.finite
      (fun y x ↦ x ∈ X ∧ R x y) ?_ fun x h ↦ ?_)
    · exact fun y hy x x' h k ↦ hu x h.1 x' k.1 y hy h.2 k.2
    obtain ⟨y, hy, he⟩ := ht x h
    exact ⟨y, hy, h, he⟩

/-- An internally countable bound. Picking the least preimage in a
given countable ordering does not require countable choice. -/
def countable (M : Set ZFSet.{u}) [TransitiveZF M] : SizeBound M where
  small := IsCountableIn M
  definable := definable1_isCountableIn
  empty := isCountableIn_empty
  insert _ _ := isCountableIn_insert
  union _ _ := isCountableIn_union
  transfer _ _ hx hy hs _ hd ht hu :=
    isCountableIn_of_hasInjectionIn hx hy ((hs.wellOrderable hy).injection hx hy hd ht hu) hs

variable (B : SizeBound M)

/-- All internal subsets satisfying a bound. -/
def subsets (a : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep B.small (powersetIn M a)

theorem mem_subsets (ha : a ∈ M) : b ∈ B.subsets a ↔ b ∈ M ∧ b ⊆ a ∧ B.small b := by
  rw [subsets, ZFSet.mem_sep, mem_powersetIn ha, and_assoc]

theorem subsets_mem (ha : a ∈ M) : B.subsets a ∈ M :=
  sep_mem_of_definable B.definable (powersetIn_mem ha)

theorem of_subset (ha : a ∈ M) (hb : b ∈ M) (hs : a ⊆ b) (hc : B.small b) :
    B.small a :=
  B.transfer ha hb hc (R := Eq) (by zfdef) (fun x h ↦ ⟨x, hs h, rfl⟩)
    fun _ _ _ _ _ _ h k ↦ h.trans k.symm

theorem fresh (ha : a ∈ M) (hb : b ∈ M) (hl : ¬ B.small a) (hc : B.small b) :
    ∃ x ∈ a, x ∉ b := by
  by_contra! h
  exact hl (B.of_subset ha hb (fun x hx ↦ h x hx) hc)

theorem dom (ha : a ∈ M) (hc : B.small a) : B.small (Forcing.dom a) := by
  have hr := ran_mem ha
  refine B.transfer (dom_mem ha) ha hc
    (R := fun x z ↦ ∃ y ∈ ran a, z = ZFSet.pair x y) (by zfdef) ?_ ?_
  · intro x hx
    obtain ⟨y, h⟩ := mem_dom.mp hx
    exact ⟨_, h, y, mem_ran.mpr ⟨x, h⟩, rfl⟩
  rintro _ _ _ _ _ _ ⟨_, _, rfl⟩ ⟨_, _, he⟩
  exact (ZFSet.pair_inj.mp he).1

theorem ran (ha : a ∈ M) (hc : B.small a) : B.small (Forcing.ran a) := by
  have hd := dom_mem ha
  refine B.transfer (ran_mem ha) ha hc
    (R := fun y z ↦ ∃ x ∈ Forcing.dom a, z = ZFSet.pair x y) (by zfdef) ?_ ?_
  · intro y hy
    obtain ⟨x, h⟩ := mem_ran.mp hy
    exact ⟨_, h, x, mem_dom.mpr ⟨y, h⟩, rfl⟩
  rintro _ _ _ _ _ _ ⟨_, _, rfl⟩ ⟨_, _, he⟩
  exact (ZFSet.pair_inj.mp he).2

end SizeBound

end TopologyByExample.Forcing
