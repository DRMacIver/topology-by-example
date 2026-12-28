/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.FanOrder.Join
public import TopologyByExample.Forcing.FanOrder.Prune

/-!
# Pure finite decision for ultrafilter Laver forcing

A node is bad if none of the finitely many possible colours can be made dense below a
condition with that stem. At a bad node, for each colour separately, a large set of
children fail to admit that colour by the joining lemma. Intersecting these sets and
pruning gives a subtree consisting entirely of bad nodes above the stem. This contradicts
density of decisions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFan

open TransitiveModel
open CreatureQSet (snoc_mem_model)

namespace System

variable {V : Set ZFSet.{u}} [TransitiveModel V] {F : System V} {s t T X x : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

private theorem avoid (hT : T ∈ F.poset.P) (ht : t ∈ T) (hd : Definable2 V R) (hx : x ∈ V)
    (h : ¬ F.Pure R T t x) : ∃ A ∈ F.fan t, ∀ k ∈ A, ¬ F.Pure R T (snoc t k) x := by
  let B := ZFSet.sep (fun k ↦ F.Pure R T (snoc t k) x) ZFSet.omega
  have htv := trans F.poset.P_mem hT
  have htv' := trans htv ht
  have hb : B ∈ V := sep_mem_of_definable
    (by zfdef [F.definable_pure hd, definable_snoc, snoc_mem_model]) omega_mem
  have hu := F.ultra _ ((F.mem_poset.mp hT).1.2.1 ht)
  rcases hu.ultra B ((mem_powersetIn omega_mem).mpr ⟨hb, ZFSet.sep_subset⟩) with hB | hB
  · exact (h (join hT ht hd hx hB fun _ hk ↦ (ZFSet.mem_sep.mp hk).2)).elim
  exact ⟨_, hB, fun _ hk hx ↦ (ZFSet.mem_sdiff.mp hk).2
    (ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sdiff.mp hk).1, hx⟩)⟩

/-- A finite choice can be made densely below an extension with unchanged stem. -/
theorem pure_finite (hT : T ∈ F.poset.P) (hs : F.Stem T s)
    (hd : Definable2 V R) (hX : X ∈ V) (hfin : X.toSet.Finite)
    (hdense : ∀ S, F.poset.Le S T → ∃ U, F.poset.Le U S ∧ ∃ x ∈ X, F.Often R U x) :
    ∃ x ∈ X, F.Pure R T s x := by
  let Bad (t : ZFSet.{u}) := ∀ x ∈ X, ¬ F.Pure R T t x
  have htv := trans F.poset.P_mem hT
  have hb : Definable1 V Bad := by
    unfold Bad
    zfdef [F.definable_pure hd]
  have hr : Definable2 V fun t k ↦ Bad t → Bad (snoc t k) := by
    zfdef [hb, definable_snoc, snoc_mem_model]
  have htree := (F.mem_poset.mp hT).1
  obtain ⟨S, hle, hss, hedge⟩ := hs.prune hT hr fun t ht _ ↦ by
    have hu := F.ultra _ (htree.2.1 ht)
    by_cases h : Bad t
    · obtain ⟨A, ha, h'⟩ := common hu hfin (R := fun x k ↦ ¬ F.Pure R T (snoc t k) x)
        fun x hx ↦ avoid hT ht hd (trans hX hx) (h x hx)
      exact ⟨_, ha, fun k hk _ _ x hx ↦ h' k hk x hx⟩
    exact ⟨_, hu.top, fun _ _ _ h' ↦ (h h').elim⟩
  by_contra h
  have h0 : Bad s := fun _ hx hp ↦ h ⟨_, hx, hp⟩
  obtain ⟨U, hus, x, hx, ho⟩ := hdense _ hle
  obtain ⟨u, hu⟩ := (F.mem_poset.mp hus.mem_left).2
  have hu' : Bad u := hss.induct hle.mem_left h0
    (fun _ ht hs h _ hk htk ↦ hedge _ ht hs _ hk htk h)
    ((F.le_iff.mp hus).2.2 hu.1) (hu.mono hus hss)
  exact hu' x hx ⟨U, hus.mem_left, hus.trans hle, hu, ho⟩

/-- For a downward closed colouring, ordinary density suffices. -/
theorem pure_finite_of_down (hT : T ∈ F.poset.P) (hs : F.Stem T s)
    (hd : Definable2 V R) (hX : X ∈ V) (hfin : X.toSet.Finite)
    (hdown : ∀ S U x, R S x → F.poset.Le U S → R U x)
    (hdense : ∀ S, F.poset.Le S T → ∃ U, F.poset.Le U S ∧ ∃ x ∈ X, R U x) :
    ∃ x ∈ X, F.Pure R T s x := by
  refine pure_finite hT hs hd hX hfin fun S h ↦ ?_
  obtain ⟨U, hu, x, hx, hr⟩ := hdense _ h
  exact ⟨_, hu, _, hx, fun P hp hpu ↦ ⟨P, hp, .refl hp, hdown _ _ _ hr hpu⟩⟩

end System

end TopologyByExample.Forcing.CaptureFan
