/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FSRandom.Stage
public import TopologyByExample.Forcing.RandomEscape.Relation
public import TopologyByExample.Forcing.RandomEscape.Strings

/-!
# The iteration and its changes of coordinates

Bundle the stage enumerations and their forcing specifications. For each
stage to be changed we use the same relation at every initial segment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel

/-- A presentation of the finite-support random iteration. -/
structure Book (M : CTM.{u}) where
  /-- The orders of the iterands. -/
  book : ZFSet.{u}
  /-- The enumerations of tree names. -/
  e : ZFSet.{u}
  book_mem : book ∈ M.carrier
  func : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book
  e_mem : e ∈ M.carrier
  enum : ZFSet.IsFunc (aleph2In M.carrier)
    (funsIn M.carrier (aleph1In M.carrier) (fsRndTreeNames M.carrier (aleph2In M.carrier))) e
  stage : ∀ i ∈ aleph2In M.carrier, FSRandomStageWith M.carrier i
    (fsIterLe M.carrier book i) (apply book i) (apply e i)
  good : ∀ i ∈ aleph2In M.carrier,
    FSStageGood M.carrier i (fsIterLe M.carrier book i) (apply book i)

variable {M : CTM.{u}} {α i d p q x y : ZFSet.{u}}

/-- An ordinal index up to and including the full iteration length. -/
abbrev Stage (M : CTM.{u}) (α : ZFSet.{u}) :=
  α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)

theorem Stage.mem (h : Stage M α) : α ∈ M.carrier :=
  trans (insert_mem aleph2In_mem aleph2In_mem) h

theorem Stage.ord (h : Stage M α) : α.IsOrdinal := by
  rcases ZFSet.mem_insert_iff.mp h with rfl | h
  · exact isOrdinal_aleph2In
  exact isOrdinal_aleph2In.mem h

theorem Stage.sub (h : Stage M α) : α ⊆ aleph2In M.carrier := by
  rcases ZFSet.mem_insert_iff.mp h with rfl | h
  · exact fun _ h ↦ h
  exact isOrdinal_aleph2In.isTransitive _ h

theorem Stage.earlier (h : Stage M α) (hi : i ∈ α) : Stage M i :=
  ZFSet.mem_insert_of_mem _ (h.sub hi)

/-- A single change of the iteration. -/
structure Change (M : CTM.{u}) extends Book M where
  /-- The coordinate whose bits are complemented. -/
  atStage : ZFSet.{u}
  index : atStage ∈ aleph2In M.carrier

namespace Change

variable (c : Change M)

/-- The relation on conditions. -/
abbrev rel := matching M.carrier c.e c.atStage flipGraph

/-- Conditions corresponding under the change of bits. -/
abbrev Links (p q : ZFSet.{u}) := ZFSet.pair p q ∈ c.rel

/-- Two labels corresponding in both directions. -/
def Twin (i x y : ZFSet.{u}) :=
  Label c.e c.atStage flipGraph c.rel i x y ∧ Label c.e c.atStage flipGraph c.rel i y x

theorem rel_mem : c.rel ∈ M.carrier :=
  matching_mem c.e_mem (trans aleph2In_mem c.index) flipGraph_mem

variable {c}

theorem Links.symm (h : c.Links p q) : c.Links q p := (matching_closed _ _ h).1

theorem Links.left (h : c.Links p q) : p ∈ fsDomain M.carrier (aleph2In M.carrier) :=
  (ZFSet.pair_mem_prod.mp (matching_subset h)).1

theorem Links.entry (h : c.Links p q) (hx : ZFSet.pair i x ∈ p) :
    ∃ y, ZFSet.pair i y ∈ q ∧ Label c.e c.atStage flipGraph c.rel i x y := by
  obtain ⟨y, _, hy, hl⟩ := (matching_closed _ _ h).2 _ _ hx
  exact ⟨y, hy, hl⟩

theorem Links.dom_eq (h : c.Links p q) : dom p = dom q := by
  have sub {u v : ZFSet.{u}} (hu : c.Links u v) : dom u ⊆ dom v := by
    intro i hi
    obtain ⟨x, hx⟩ := mem_dom.mp hi
    obtain ⟨y, hy, _⟩ := hu.entry hx
    exact mem_dom.mpr ⟨y, hy⟩
  exact ZFSet.ext fun _ ↦ ⟨fun hx ↦ sub h hx, fun hx ↦ sub h.symm hx⟩

theorem Links.stage (h : c.Links p q) (ha : Stage M α) (hp : p ∈ fsDomain M.carrier α) :
    q ∈ fsDomain M.carrier α := by
  have he := (mem_fsDomain_iff_dom_subset ha.mem aleph2In_mem ha.sub).mp hp
  exact (mem_fsDomain_iff_dom_subset ha.mem aleph2In_mem ha.sub).mpr
    ⟨h.symm.left, h.dom_eq ▸ he.2⟩

theorem Links.label (h : c.Links p q) (hx : ZFSet.pair i x ∈ p) (hy : ZFSet.pair i y ∈ q) :
    Label c.e c.atStage flipGraph c.rel i x y := by
  obtain ⟨z, hz, hl⟩ := h.entry hx
  exact ((mem_fsDomain aleph2In_mem).mp h.symm.left).2.2.1.2 i z y hz hy ▸ hl

theorem Links.twin (h : c.Links p q) (hx : ZFSet.pair i x ∈ p) (hy : ZFSet.pair i y ∈ q) :
    c.Twin i x y := ⟨h.label hx hy, h.symm.label hy hx⟩

theorem of_moves (hp : p ∈ fsDomain M.carrier (aleph2In M.carrier))
    (hq : q ∈ fsDomain M.carrier (aleph2In M.carrier))
    (h : Moves c.e c.atStage flipGraph c.rel p q)
    (h' : Moves c.e c.atStage flipGraph c.rel q p) : c.Links p q :=
  match_of_moves c.e_mem (trans aleph2In_mem c.index) flipGraph_mem hp hq h h'

end Change

end TopologyByExample.Forcing.RandomEscape
