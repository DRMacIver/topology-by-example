/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Interpret

/-!
# Operations on columns

A constant event tests a ground subset. Restriction by an open set of
conditions makes a test conditional on a bit of the generic. For the
complement use conditions with no witness below them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureEvents

open TransitiveModel CaptureVertices CaptureTraces

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {I X T A B C D E F H K x y z p q r t m α β : ZFSet.{u}}
variable {P : ForcingPoset V} {G : Set ZFSet.{u}}

/-- A downward closed subset of the poset. -/
structure Region (P : ForcingPoset V) (D : ZFSet.{u}) : Prop where
  /-- The region belongs to the model. -/
  mem : D ∈ V
  /-- The elements are conditions. -/
  sub : D ⊆ P.P
  /-- Closure under strengthening. -/
  down : ∀ ⦃p q⦄, P.Le q p → p ∈ D → q ∈ D

/-- Conditions below the given condition. -/
def cone (P : ForcingPoset V) (p : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun q ↦ P.Le q p) P.P

/-- A cone is a region. -/
theorem region_cone (hp : p ∈ P.P) : Region P (cone P p) := by
  have hv := trans P.P_mem hp
  exact ⟨sep_mem_of_definable (by zfdef [definable_le P]) P.P_mem, ZFSet.sep_subset,
    fun _ _ h he ↦ ZFSet.mem_sep.mpr ⟨h.mem_left, h.trans (ZFSet.mem_sep.mp he).2⟩⟩

/-- The region corresponding to a column of a code. -/
def column (P : ForcingPoset V) (E t : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ At E p t) P.P

/-- A column is a region. -/
theorem region_column (he : Code P T E) (ht : t ∈ V) : Region P (column P E t) := by
  have hv := he.mem
  exact ⟨sep_mem_of_definable (by zfdef [def_at]) P.P_mem, ZFSet.sep_subset,
    fun _ _ h ha ↦ ZFSet.mem_sep.mpr ⟨h.mem_left, he.down h (ZFSet.mem_sep.mp ha).2⟩⟩

/-- Restricting a code to a given region. -/
def mask (D T E : ZFSet.{u}) := ZFSet.prod D T ∩ E

/-- Membership in the restriction. -/
theorem at_mask (he : Code P T E) : At (mask D T E) p t ↔ p ∈ D ∧ At E p t := by
  rw [At, mask, ZFSet.mem_inter, ZFSet.pair_mem_prod]
  exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, (he.parts h.2).2⟩, h.2⟩⟩

/-- A restricted code holds exactly when the filter meets the region and the code holds. -/
theorem happens_mask (hg : IsFilter P G) (hd : Region P D) (he : Code P T E) :
    Happens (mask D T E) G t ↔ (∃ p ∈ G, p ∈ D) ∧ Happens E G t := by
  constructor
  · rintro ⟨p, hp, h⟩
    obtain ⟨hd, ha⟩ := (at_mask he).mp h
    exact ⟨⟨_, hp, hd⟩, _, hp, ha⟩
  · rintro ⟨⟨p, hp, h⟩, hh⟩
    obtain ⟨q, hq, hle, ha⟩ := he.meet hg hp hh
    exact ⟨_, hq, (at_mask he).mpr ⟨hd.down hle h, ha⟩⟩

/-- The open code for the complement of a relation. -/
def opposite (P : ForcingPoset V) (T E : ZFSet.{u}) :=
  ZFSet.pairSep (Refutes P E) P.P T

/-- Membership in the complement code. -/
theorem at_opposite : At (opposite P T E) p t ↔ p ∈ P.P ∧ t ∈ T ∧ Refutes P E p t :=
  Filling.pair_mem_pairSep

/-- Complements have the correct interpretation. -/
theorem happens_opposite (ht : T ∈ V) (he : Code P T E) (hg : IsGeneric P G) (hx : t ∈ T) :
    Happens (opposite P T E) G t ↔ ¬ Happens E G t := by
  constructor
  · rintro ⟨p, hp, h⟩
    exact (at_opposite.mp h).2.2.false he hg.toIsFilter hp
  · intro hn
    obtain ⟨p, hp, h | h⟩ := decide he.mem (trans ht hx) hg
    · exact (hn ⟨_, hp, h⟩).elim
    exact ⟨_, hp, at_opposite.mpr ⟨hg.subset hp, hx, h⟩⟩

/-- Constants are codes. -/
theorem const_code (P : ForcingPoset V) (ha : A ∈ V) (hs : A ⊆ T) :
    Code P T (ZFSet.prod P.P A) := by
  refine ⟨prod_mem P.P_mem ha, ?_, fun p q t h he ↦ ?_⟩
  · intro x hx
    obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hs ht⟩
  exact ZFSet.pair_mem_prod.mpr ⟨h.mem_left, (ZFSet.pair_mem_prod.mp he).2⟩

/-- Constants are interpreted as themselves. -/
theorem happens_const (hg : IsFilter P G) : Happens (ZFSet.prod P.P A) G t ↔ t ∈ A :=
  ⟨fun ⟨_, _, h⟩ ↦ (ZFSet.pair_mem_prod.mp h).2,
    fun h ↦ ⟨_, hg.one_mem, ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, h⟩⟩⟩

/-- Restriction produces a code. -/
theorem mask_code (ht : T ∈ V) (hd : Region P D) (he : Code P T E) :
    Code P T (mask D T E) := by
  refine ⟨inter_mem (prod_mem hd.mem ht) he.mem, fun _ h ↦ he.sub (ZFSet.mem_inter.mp h).2,
    fun p q t h ha ↦ ?_⟩
  rw [at_mask he] at ha ⊢
  exact ⟨hd.down h ha.1, he.down h ha.2⟩

/-- Complement produces a code. -/
theorem opposite_code (P : ForcingPoset V) (ht : T ∈ V) (he : E ∈ V) :
    Code P T (opposite P T E) :=
  .of_pred ht (by zfdef [def_refutes P]) fun _ _ _ _ h _ _ ha ↦ ha.mono h

end TopologyByExample.Forcing.CaptureEvents
