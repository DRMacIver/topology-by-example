/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Label.Basic

/-!
# Surjections of pointed sets of labels

The projections give two distinct label sets a common refinement.
A covering map can introduce equivalent conditions by repeating labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open TransitiveModel

namespace GroundLabels

variable {M : Set ZFSet.{u}} {L J : GroundLabels M}

/-- A coded surjection respecting the distinguished weakest labels. -/
structure Cover (L J : GroundLabels M) where
  /-- Graph of the map. -/
  graph : ZFSet.{u}
  /-- The graph belongs to the model. -/
  mem : graph ∈ M
  /-- The graph is total and single valued on the labels. -/
  func : ZFSet.IsFunc L.X J.X graph
  /-- The weakest label maps to the weakest. -/
  weakest : apply graph L.one = J.one
  /-- Every label is represented. -/
  onto : ∀ y ∈ J.X, ∃ x ∈ L.X, apply graph x = y

namespace Cover

variable (e : Cover L J)

/-- The surjection on the type of labels. -/
def send (x : L.Label) : J.Label :=
  ⟨apply e.graph (L.val x), apply_mem_codomain e.func (L.val_mem x)⟩

theorem send_zero : e.send 0 = 0 :=
  Subtype.ext e.weakest

theorem pair_send (x : L.Label) :
    ZFSet.pair (L.val x) (J.val (e.send x)) ∈ e.graph := by
  obtain ⟨y, hy, _⟩ := e.func.2 _ (L.val_mem x)
  change ZFSet.pair _ (apply _ _) ∈ _
  rwa [apply_eq_of_mem (isFunction_of_isFunc e.func) hy]

end Cover

variable [TransitiveModel M]

/-- Product labels with their distinguished pair. -/
def prod (L J : GroundLabels M) : GroundLabels M :=
  ⟨ZFSet.prod L.X J.X, ZFSet.pair L.one J.one, prod_mem L.mem J.mem,
    ZFSet.pair_mem_prod.mpr ⟨L.one_mem, J.one_mem⟩⟩

/-- Package a definable functional relation into a cover. -/
def Cover.ofRelation (R : ZFSet.{u} → ZFSet.{u} → Prop) (hd : Definable2 M R)
    (ht : ∀ x ∈ L.X, ∃ y ∈ J.X, R x y) (hu : ∀ x ∈ L.X, ∀ y z, R x y → R x z → y = z)
    (h0 : R L.one J.one) (hs : ∀ y ∈ J.X, ∃ x ∈ L.X, R x y) : Cover L J := by
  let f := ZFSet.pairSep R L.X J.X
  have h : ZFSet.IsFunc L.X J.X f := by
    constructor
    · intro w hw
      obtain ⟨_, ha, _, hb, rfl, _⟩ := ZFSet.mem_pairSep.mp hw
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    · intro x hx
      obtain ⟨y, hy, hxy⟩ := ht x hx
      refine ⟨y, ZFSet.mem_pairSep.mpr ⟨_, hx, _, hy, rfl, hxy⟩, ?_⟩
      intro z hz
      obtain ⟨_, _, _, _, he, h'⟩ := ZFSet.mem_pairSep.mp hz
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact hu _ hx _ _ h' hxy
  have he : ∀ x ∈ L.X, ∀ y ∈ J.X, R x y → apply f x = y :=
    fun x hx y hy hxy => apply_eq_of_mem (isFunction_of_isFunc h)
      (ZFSet.mem_pairSep.mpr ⟨_, hx, _, hy, rfl, hxy⟩)
  refine ⟨f, pairSep_mem hd L.mem J.mem, h, he _ L.one_mem _ J.one_mem h0, ?_⟩
  intro y hy
  obtain ⟨x, hx, hxy⟩ := hs y hy
  exact ⟨x, hx, he x hx y hy hxy⟩

/-- Forget the right label. -/
def fst (L J : GroundLabels M) : Cover (L.prod J) L :=
  Cover.ofRelation (fun t x => ∃ y ∈ J.X, t = ZFSet.pair x y)
    (Delta0Pred.bex_const trans J.mem (Delta0Pred.isPair trans nonempty 2 0 1)).toDefinable
    (by
      intro t ht
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp ht
      exact ⟨x, hx, y, hy, rfl⟩)
    (by
      rintro _ _ _ _ ⟨_, _, rfl⟩ ⟨_, _, h⟩
      exact (ZFSet.pair_inj.mp h).1)
    ⟨_, J.one_mem, rfl⟩
    (fun _ hx => ⟨_, ZFSet.pair_mem_prod.mpr ⟨hx, J.one_mem⟩, _, J.one_mem, rfl⟩)

/-- Forget the left label. -/
def snd (L J : GroundLabels M) : Cover (L.prod J) J :=
  Cover.ofRelation (fun t y => ∃ x ∈ L.X, t = ZFSet.pair x y)
    (Delta0Pred.bex_const trans L.mem (Delta0Pred.isPair trans nonempty 0 2 1)).toDefinable
    (by
      intro t ht
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp ht
      exact ⟨y, hy, x, hx, rfl⟩)
    (by
      rintro _ _ _ _ ⟨_, _, rfl⟩ ⟨_, _, h⟩
      exact (ZFSet.pair_inj.mp h).2)
    ⟨_, L.one_mem, rfl⟩
    (fun _ hy => ⟨_, ZFSet.pair_mem_prod.mpr ⟨L.one_mem, hy⟩, _, L.one_mem, rfl⟩)

end GroundLabels

end TopologyByExample.Forcing
