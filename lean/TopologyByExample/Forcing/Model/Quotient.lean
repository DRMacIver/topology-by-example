/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Image
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Quotient sets in a model of ZF

Use the image of the class map to get the quotient. A total relation on
representatives descends to a function on classes as soon as it respects
equivalence. In the opposite direction take the full relation. Neither
operation selects representatives.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.QuotientSet

open TransitiveModel

/-- Elements of X related to x. -/
def block (X : ZFSet.{u}) (r : ZFSet.{u} → ZFSet.{u} → Prop) (x : ZFSet.{u}) :=
  ZFSet.sep (fun y ↦ r y x) X

/-- The set of blocks of the given relation on X. -/
def space (X : ZFSet.{u}) (r : ZFSet.{u} → ZFSet.{u} → Prop) :=
  imageOf X (block X r)

variable {M : Set ZFSet.{u}} [TransitiveZF M] {X x y U V F f : ZFSet.{u}}
  {r : ZFSet.{u} → ZFSet.{u} → Prop}

theorem mem_block : y ∈ block X r x ↔ y ∈ X ∧ r y x := ZFSet.mem_sep

theorem mem_space : U ∈ space X r ↔ ∃ x ∈ X, U = block X r x := mem_imageOf

theorem proj (hx : x ∈ X) : block X r x ∈ space X r :=
  mem_space.mpr ⟨x, hx, rfl⟩

theorem space_mem (hX : X ∈ M) (hd : Definable2 M r) : space X r ∈ M := by
  unfold space block
  apply DefTerm.const_mem
  zfdef [hd]

variable (e : Equivalence r)
include e

theorem mem_self (hx : x ∈ X) : x ∈ block X r x := mem_block.mpr ⟨hx, e.refl _⟩

theorem block_eq (h : r x y) : block X r x = block X r y := by
  ext a
  rw [mem_block, mem_block]
  exact and_congr_right fun _ ↦ ⟨fun k ↦ e.trans k h, fun k ↦ e.trans k (e.symm h)⟩

theorem block_eq_iff (hx : x ∈ X) : block X r x = block X r y ↔ r x y :=
  ⟨fun h ↦ (mem_block.mp (h ▸ mem_self e hx : x ∈ block X r y)).2, block_eq e⟩

/-- Any member presents the whole class. -/
theorem present (hu : U ∈ space X r) (hx : x ∈ U) : x ∈ X ∧ U = block X r x := by
  obtain ⟨a, _, rfl⟩ := mem_space.mp hu
  obtain ⟨hx, h⟩ := mem_block.mp hx
  exact ⟨hx, (block_eq e h).symm⟩

/-- The square on representatives and classes commutes. -/
def Represents (X : ZFSet.{u}) (r : ZFSet.{u} → ZFSet.{u} → Prop) (F f : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, ∀ y ∈ X, ZFSet.pair x y ∈ F → apply f (block X r x) = block X r y

/-- Produce the actual function on classes inside the model. -/
theorem descend (hq : space X r ∈ M) (hF : F ∈ M)
    (ht : ∀ x ∈ X, ∃ y ∈ X, ZFSet.pair x y ∈ F)
    (hu : ∀ x ∈ X, ∀ y ∈ X, ∀ a ∈ X, ∀ b ∈ X,
      ZFSet.pair x a ∈ F → ZFSet.pair y b ∈ F → r x y → r a b) :
    ∃ f ∈ M, ZFSet.IsFunc (space X r) (space X r) f ∧ Represents X r F f := by
  let P (U V : ZFSet.{u}) := ∃ x ∈ U, ∃ a ∈ V, ZFSet.pair x a ∈ F
  have uniq : ∀ U ∈ space X r, ∀ V ∈ space X r, ∀ W ∈ space X r,
      P U V → P U W → V = W := by
    rintro U hU V hV W hW ⟨x, hx, a, ha, hxa⟩ ⟨y, hy, b, hb, hyb⟩
    obtain ⟨hx, hx'⟩ := present e hU hx
    obtain ⟨hy, hy'⟩ := present e hU hy
    obtain ⟨ha, hv⟩ := present e hV ha
    obtain ⟨hb, hw⟩ := present e hW hb
    rw [hv, hw]
    exact block_eq e (hu x hx y hy a ha b hb hxa hyb
      ((block_eq_iff e hx).mp (hx'.symm.trans hy')))
  obtain ⟨f, hf, hfn, h⟩ := exists_graph_of_definable hq hq (P := P) (by unfold P; zfdef)
    (fun U hU ↦ by
      obtain ⟨x, hx, rfl⟩ := mem_space.mp hU
      obtain ⟨a, ha, hxa⟩ := ht _ hx
      exact ⟨_, proj ha, x, mem_self e hx, a, mem_self e ha, hxa⟩) uniq
  exact ⟨f, hf, hfn, fun x hx a ha hxa ↦ uniq _ (proj hx) _
    (apply_mem_codomain hfn (proj hx)) _ (proj ha) (h _ (proj hx))
    ⟨x, mem_self e hx, a, mem_self e ha, hxa⟩⟩

/-- The pullback of a graph along the quotient map on both coordinates. -/
def pullback (X : ZFSet.{u}) (r : ZFSet.{u} → ZFSet.{u} → Prop) (f : ZFSet.{u}) :=
  ZFSet.pairSep (fun x y ↦ apply f (block X r x) = block X r y) X X

omit e in
theorem pullback_mem (hX : X ∈ M) (hd : Definable2 M r) (hf : f ∈ M) :
    pullback X r f ∈ M := by
  unfold pullback block
  exact pairSep_mem (by zfdef [hd]) hX hX

omit e in
theorem mem_pullback : ZFSet.pair x y ∈ pullback X r f ↔
    x ∈ X ∧ y ∈ X ∧ apply f (block X r x) = block X r y :=
  pair_mem_pairSep

omit e in
theorem pullback_subset : pullback X r f ⊆ ZFSet.prod X X := by
  intro z hz
  obtain ⟨x, hx, y, hy, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩

omit e in
theorem pullback_total (hf : ZFSet.IsFunc (space X r) (space X r) f) :
    ∀ x ∈ X, ∃ y ∈ X, ZFSet.pair x y ∈ pullback X r f := by
  intro x hx
  obtain ⟨y, hy, h⟩ := mem_space.mp (apply_mem_codomain hf (proj hx))
  exact ⟨y, hy, mem_pullback.mpr ⟨hx, hy, h⟩⟩

end TopologyByExample.Forcing.QuotientSet
