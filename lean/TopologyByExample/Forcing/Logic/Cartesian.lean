/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Graphs
public import TopologyByExample.Forcing.Logic.NaturalOrder

/-!
# Products and bounded relations of three variables

A relation on three sets can be coded by a single set of pairs of the
form ((i,x),y). A bound on each variable lets us build that code using
only the ordinary set operations and Separation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


/-- The formula for an object with no members. -/
abbrev IsZero.formula := ZFFormula.isEmpty

theorem IsZero.eval_formula (M : MembershipModel.{u}) (i : Nat) (ρ : Nat → M.Domain) :
    M.eval (formula i) ρ ↔ M.IsZero (ρ i) := eval_isEmpty _ _

/-- The formula for the successor of a von Neumann ordinal. -/
abbrev Next.formula := ZFFormula.isSucc

theorem Next.eval_formula (M : MembershipModel.{u}) (i j : Nat) (ρ : Nat → M.Domain) :
    M.eval (formula i j) ρ ↔ M.Next (ρ i) (ρ j) := eval_isSucc _ _ _

/-- A ternary relation coded using a nested ordered pair. -/
def Triple (M : MembershipModel.{u}) (t i x y : M.Domain) : Prop :=
  ∃ p, M.Ordered i x p ∧ M.Edge t p y

derive_membership Triple

/-- A definable relation of three variables, with the first two paired. -/
def TernaryDef (M : MembershipModel.{u}) (R : M.Domain → M.Domain → M.Domain → Prop) : Prop :=
  M.RelDef fun p y => ∃ i x, M.Ordered i x p ∧ R i x y

variable {i j k x y p w X Y Z t : M.Domain}

theorem Naturals.predecessor [M.Has .separation] (hw : M.Naturals w)
    (hi : i ∈ w) (hs : M.Next i k) (ht : M.Next j k) : i = j := by
  rcases hs.cases ht.mem with e | hji
  · exact e.symm
  rcases ht.cases hs.mem with e | hij
  · exact e
  exact (hw.irrefl hi (hw.transitive hi hji _ hij)).elim

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

theorem product_exists (X Y : M.Domain) : ∃ p, M.Product X Y p := by
  have hd : M.RelDef fun x y => x = x ∧ y = y := by set_definable
  obtain ⟨p, hp⟩ := hd.code X Y
  refine ⟨p, fun q => (hp q).trans ?_⟩
  constructor
  · rintro ⟨x, hx, y, hy, _, h⟩
    exact ⟨x, hx, y, hy, ordered_iff.mpr h⟩
  · rintro ⟨x, hx, y, hy, h⟩
    exact ⟨x, hx, y, hy, ⟨rfl, rfl⟩, ordered_iff.mp h⟩

/-- Cartesian product as a term. -/
def product (X Y : M.Domain) : M.Domain := Classical.choose (product_exists X Y)

theorem mem_product : p ∈ product X Y ↔ M.InProduct X Y p :=
  Classical.choose_spec (product_exists X Y) p

theorem pair_mem_product : M.pair x y ∈ product X Y ↔ x ∈ X ∧ y ∈ Y := by
  rw [mem_product]
  constructor
  · rintro ⟨u, hu, v, hv, e⟩
    obtain ⟨rfl, rfl⟩ := pair_injective (ordered_iff.mp e)
    exact ⟨hu, hv⟩
  · exact fun ⟨hx, hy⟩ => ⟨_, hx, _, hy, ordered_iff.mpr rfl⟩

theorem Maps.subset_product {A B C f : M.Domain}
    (h : M.Maps A B f) (ha : A ⊆ C) : f ⊆ product C B := by
  intro p hp
  obtain ⟨x, hx, y, hy, rfl⟩ := (maps_iff.mp h).proper p hp
  exact pair_mem_product.mpr ⟨ha _ hx, hy⟩

omit [M.Has .union] [M.Has .powerset] [M.Has .separation] in
theorem triple_iff : M.Triple t i x y ↔ M.Edge t (M.pair i x) y := by
  constructor
  · rintro ⟨q, hq, he⟩
    exact ordered_iff.mp hq ▸ he
  · exact fun h => ⟨_, ordered_iff.mpr rfl, h⟩

omit [M.Has .union] [M.Has .powerset] [M.Has .separation] in
theorem Codes.at_pair {R : M.Domain → M.Domain → Prop} (h : M.Codes X Y t R) :
    M.Edge t x y ↔ x ∈ X ∧ y ∈ Y ∧ R x y := edge_iff.trans (h.edge x y)

theorem TernaryDef.code {R : M.Domain → M.Domain → M.Domain → Prop}
    (h : M.TernaryDef R) (X Y Z : M.Domain) :
    ∃ t, ∀ i ∈ X, ∀ x ∈ Y, ∀ y ∈ Z, M.Triple t i x y ↔ R i x y := by
  unfold TernaryDef at h
  obtain ⟨t, ht⟩ := h.code (product X Y) Z
  refine ⟨t, fun i hi x hx y hy => ?_⟩
  rw [triple_iff, ht.at_pair]
  constructor
  · rintro ⟨_, _, j, z, e, hz⟩
    obtain ⟨rfl, rfl⟩ := pair_injective (ordered_iff.mp e)
    exact hz
  · exact fun hr => ⟨pair_mem_product.mpr ⟨hi, hx⟩, hy, i, x, ordered_iff.mpr rfl, hr⟩

end TopologyByExample.Forcing.MembershipModel
