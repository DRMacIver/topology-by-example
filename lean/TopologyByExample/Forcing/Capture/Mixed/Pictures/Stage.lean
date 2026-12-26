/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Twins.Alignment
public import TopologyByExample.Forcing.NoNewReals.Complete

/-!
# A marking stage in a forcing extension

Consider a forcing adding no new countable subsets of old sets and
a name for the marking conditions. The pattern order and the target
family may depend on the generic. Fix an inner model and an outer
model, and one common trace on the inner model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset
open NoNewReals (Base Suits MeetsDense Agree names mem_names Ev EvR evR_iff pureDelta0_evR)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C D E F H I K L N Q R T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

/-- Data of a marking stage over a forcing which preserves countable sets. -/
structure Stage (P : ForcingPoset M.carrier) (C : ZFSet.{u}) where
  quiet : Quiet P
  name : IsName P.P C
  /-- Pattern forcing poset in each generic extension. -/
  pattern : ∀ G (hg : IsGeneric P G), ForcingPoset (M.extend _ hg).carrier
  /-- Target family in each generic extension. -/
  family : ∀ G, IsGeneric P G → ZFSet.{u}
  sound : ∀ G hg, Sound (pattern G hg) (family G hg)
  fixed : ∀ G hg, Quiet (pattern G hg)
  val_eq : ∀ G hg, val G C = conditions (pattern G hg) (family G hg)

/-- The ground set of codes for finite sets of paths. -/
def packets (V : Set ZFSet.{u}) [TransitiveModel V] (K : ZFSet.{u}) :=
  b3FinSubsetsIn V (ZFSet.prod K (binPairs V))

/-- The ground set of tables for simultaneous reservations. -/
def tablesIn (V : Set ZFSet.{u}) [TransitiveModel V] (K : ZFSet.{u}) :=
  powersetIn V (ZFSet.prod K (packets V K))

/-- Fixed submodels and a trace for one uniform extension problem. -/
structure Scope (P : ForcingPoset M.carrier) (C θ θ' K N g : ZFSet.{u})
    extends Stage P C where
  inner : Base P C θ K
  outer : Base P C θ' N
  included : K ∈ N
  tables : tablesIn M.carrier K ∈ N
  meets : MeetsDense P K g

/-- Ambient model of the displayed realization. -/
abbrev world (hg : Suits P K N g G) := (M.extend P hg.generic).carrier

namespace Scope

variable (S : Scope P C θ θ' K N g)

/-- The pattern forcing in the indicated realization. -/
abbrev pat (hg : Suits P K N g G) := S.pattern G hg.generic

/-- The targets in the indicated realization. -/
abbrev labels (hg : Suits P K N g G) := S.family G hg.generic

/-- The marking order in this realization. -/
abbrev order (hg : Suits P K N g G) := poset (S.pat hg) (S.sound _ hg.generic).mem

include S

/-- The inner model remains elementary. -/
theorem model (hg : Suits P K N g G) :
    Model (world hg) θ (genericSubmodel P K G) := by
  obtain ⟨q, hq, h⟩ := hg.first
  have H := S.inner
  exact NoNewReals.model_extend hg.generic (S.quiet _ hg.generic).aleph1 H.model H.P_mem
    H.le_mem H.pow h hq

/-- The outer model remains elementary. -/
theorem larger (hg : Suits P K N g G) :
    Model (world hg) θ' (genericSubmodel P N G) := by
  obtain ⟨q, hq, h⟩ := hg.second
  have H := S.outer
  exact NoNewReals.model_extend hg.generic (S.quiet _ hg.generic).aleph1 H.model H.P_mem
    H.le_mem H.pow h hq

/-- The height of the inner model does not change. -/
theorem height (hg : Suits P K N g G) :
    Model.height (world hg) (genericSubmodel P K G) = Model.height M.carrier K := by
  ext x
  constructor
  · intro h
    obtain ⟨hk, h'⟩ := ZFSet.mem_inter.mp h
    rw [(S.quiet _ hg.generic).aleph1] at h'
    exact ZFSet.mem_inter.mpr ⟨S.inner.ground hg.generic hg.first hk
      (S.inner.model.aleph1 S.inner.P_mem) h', h'⟩
  intro h
  obtain ⟨hk, h'⟩ := ZFSet.mem_inter.mp h
  exact ZFSet.mem_inter.mpr ⟨S.inner.sub hg.generic hk, by rwa [(S.quiet _ hg.generic).aleph1]⟩

/-- The conditions of the stage belong to the inner model. -/
theorem points (hg : Suits P K N g G) :
    conditions (S.pat hg) (S.labels hg) ∈ genericSubmodel P K G :=
  (mem_genericSubmodel_iff P hg.generic.one_mem).mpr
    ⟨C, S.inner.name_mem, S.name, S.val_eq _ hg.generic⟩

/-- The set of inner names belongs to the ground outer model. -/
theorem name_set : names P K ∈ N := NoNewReals.names_mem S.outer S.included

omit S in
/-- The value of an inner name belongs to the lifted inner model. -/
theorem value (hg : Suits P K N g G) (hx : x ∈ names P K) :
    val G x ∈ genericSubmodel P K G :=
  (mem_genericSubmodel_iff P hg.generic.one_mem).mpr
    ⟨x, (mem_names.mp hx).1, (mem_names.mp hx).2, rfl⟩

omit S in
/-- Every inner value is represented by an inner name. -/
theorem represented (hg : Suits P K N g G) (hx : x ∈ genericSubmodel P K G) :
    ∃ σ ∈ names P K, x = val G σ := by
  obtain ⟨σ, hk, hn, rfl⟩ := (mem_genericSubmodel_iff P hg.generic.one_mem).mp hx
  exact ⟨σ, mem_names.mpr ⟨hk, hn⟩, rfl⟩

end Scope

end TopologyByExample.Forcing.CaptureMarks
