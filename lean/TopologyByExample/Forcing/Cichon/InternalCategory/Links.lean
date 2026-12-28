/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
public import TopologyByExample.Forcing.Cichon.Families.Small
public import TopologyByExample.Forcing.Cichon.InternalCategory.Recode

/-!
# The block map on internal points

Every Baire real is linked to a Cantor real, and every binary real with
arbitrarily many blocks has a unique preimage. An internal matching
selects corresponding small families in either direction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.Cantor

open ZFSet BooleanCategory Cylinder

/-- An internal Baire graph and a binary graph agree on encoded prefixes. -/
abbrev Links : ZFSet.{u} → ZFSet.{u} → Prop := Along id encode

variable {N : Set ZFSet.{u}} [TransitiveModel N] {f g y D K : ZFSet.{u}}

theorem links_exists (hc : chart id encode ∈ N) (hf : f ∈ omegaFunsIn N) :
    ∃ y ∈ cantorRealsIn N, Links f y := by
  obtain ⟨hm, hf⟩ := mem_omegaFunsIn.mp hf
  obtain ⟨hg, he⟩ := (unbounded_natural hf).representation natural binary hf
  exact ⟨_, mem_cantorRealsIn.mpr ⟨recode_mem hc hm, hg⟩, he⟩

theorem Unbounded.decode (hu : Unbounded encode y) (hc : chart encode id ∈ N)
    (hy : y ∈ cantorRealsIn N) : ∃ f ∈ omegaFunsIn N, Links f y := by
  obtain ⟨hm, hy⟩ := mem_cantorRealsIn.mp hy
  obtain ⟨hf, he⟩ := hu.representation binary natural hy
  exact ⟨_, mem_omegaFunsIn.mpr ⟨recode_mem hc hm, hf⟩, fun s => (he s).symm⟩

theorem links_unique (hf : f ∈ omegaFunsIn N) (hg : g ∈ omegaFunsIn N)
    (h : Links f y) (k : Links g y) : f = g := by
  obtain ⟨x, hx⟩ := readsReal_of_func (mem_omegaFunsIn.mp hf).2
  obtain ⟨z, hz⟩ := readsReal_of_func (mem_omegaFunsIn.mp hg).2
  have he : z = x := by
    funext n
    have hi := (begins_iff hx _).mpr (begins_initial x (n + 1))
    have hj := (begins_iff hz _).mp ((k _).mpr ((h _).mp hi))
    have hn : n < (initial x (n + 1)).length := by rw [initial_length]; exact Nat.lt_succ_self _
    exact (hj n hn).trans (begins_initial x _ n hn).symm
  subst z
  exact hx.eq hz (mem_omegaFunsIn.mp hf).2 (mem_omegaFunsIn.mp hg).2

theorem image (hc : chart id encode ∈ N) (hK : K ∈ N)
    (hs : Small N K D) (hd : D ⊆ omegaFunsIn N) :
    ∃ Y, Small N K Y ∧ Y ⊆ cantorRealsIn N ∧ Matched D Y Links :=
  hs.matching hK cantorRealsIn_mem (along_definable hc) fun _ hf => links_exists hc (hd hf)

/-- Choose the unique preimage when it exists, and allow any value otherwise. -/
def Lift (N : Set ZFSet.{u}) [TransitiveModel N] (y f : ZFSet.{u}) : Prop :=
  ∀ g ∈ omegaFunsIn N, Links g y → g = f

theorem preimage (hc : chart id encode ∈ N) (hK : K ∈ N) (hs : Small N K D) :
    ∃ F, Small N K F ∧ F ⊆ omegaFunsIn N ∧ Matched D F (Lift N) := by
  have ht := TransitiveModel.trans (M := N)
  have hn := TransitiveModel.nonempty (M := N)
  have hl := along_definable hc
  have hp : Definable2 N (Lift N) := DefinablePred.ball_const ht omegaFunsIn_mem
    (hl.imp (DefinablePred.eq hn 0 2))
  refine hs.matching hK omegaFunsIn_mem hp fun y _ => ?_
  by_cases h : ∃ f ∈ omegaFunsIn N, Links f y
  · obtain ⟨f, hf, he⟩ := h
    exact ⟨f, hf, fun _ hg hz => links_unique hg hf hz he⟩
  · exact ⟨_, id_mem_omegaFunsIn, fun g hg he => (h ⟨g, hg, he⟩).elim⟩

end TopologyByExample.Forcing.Reflection.Cantor
