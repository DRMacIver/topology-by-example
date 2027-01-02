/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Poset.Generic
public import TopologyByExample.Forcing.Cardinals.Injection
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Copies of a poset on a fixed set of labels

A map `d` from a set `W` onto the conditions of a poset gives a preorder on `W`. A filter on `W`
which meets the dense sets of the model gives a generic filter on the poset.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProductModel

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The relation `r` on `W` is the preorder given by the map `d` onto the poset `Q`. -/
structure Copy (Q : ForcingPoset V) (d W r : ZFSet.{u}) : Prop where
  /-- The map belongs to the model. -/
  mem : d ∈ V
  /-- The labels code conditions. -/
  func : ZFSet.IsFunc W Q.P d
  /-- Every condition has a label. -/
  surj : ∀ p ∈ Q.P, ∃ w ∈ W, apply d w = p
  /-- The order is that of the poset. -/
  rel : ∀ w ∈ W, ∀ w' ∈ W, ZFSet.pair w w' ∈ r ↔ Q.Le (apply d w) (apply d w')

namespace Copy

variable {Q : ForcingPoset V} {d W r p q w w' v : ZFSet.{u}} (h : Copy Q d W r)
include h

theorem value (hw : w ∈ W) : apply d w ∈ Q.P := apply_mem_codomain h.func hw

theorem refl (hw : w ∈ W) : ZFSet.pair w w ∈ r :=
  (h.rel w hw w hw).2 (.refl (h.value hw))

theorem top (hv : v ∈ W) (h1 : apply d v = Q.one) (hw : w ∈ W) : ZFSet.pair w v ∈ r :=
  (h.rel w hw v hv).2 (h1.symm ▸ Q.le_one _ (h.value hw))

theorem trans (hw : w ∈ W) (hw' : w' ∈ W) (hv : v ∈ W) (h1 : ZFSet.pair w w' ∈ r)
    (h2 : ZFSet.pair w' v ∈ r) : ZFSet.pair w v ∈ r :=
  (h.rel w hw v hv).2 (((h.rel w hw w' hw').1 h1).trans ((h.rel w' hw' v hv).1 h2))

/-- Labels of compatible conditions have a common lower bound. -/
theorem compat (hw : w ∈ W) (hw' : w' ∈ W) (hc : Q.Compat (apply d w) (apply d w')) :
    ∃ v ∈ W, ZFSet.pair v w ∈ r ∧ ZFSet.pair v w' ∈ r := by
  obtain ⟨s, hs, h1, h2⟩ := hc
  obtain ⟨v, hv, rfl⟩ := h.surj s hs
  exact ⟨v, hv, (h.rel v hv w hw).2 h1, (h.rel v hv w' hw').2 h2⟩

/-- **Generic filters on the labels.** A filter of labels which meets the dense sets of the model
gives a generic filter on the poset. -/
theorem generic {H : ZFSet.{u}} (hW : W ∈ V) (hH : H ⊆ W) (hu : ∀ w ∈ H, ∀ w' ∈ W,
      ZFSet.pair w w' ∈ r → w' ∈ H)
    (hd : ∀ w ∈ H, ∀ w' ∈ H, ∃ v ∈ H, ZFSet.pair v w ∈ r ∧ ZFSet.pair v w' ∈ r)
    (hm : ∀ D ∈ V, (∀ w ∈ W, ∃ v ∈ D, v ∈ W ∧ ZFSet.pair v w ∈ r) → ∃ v ∈ H, v ∈ D) :
    IsGeneric Q {p | ∃ w ∈ H, apply d w = p} := by
  have hdV := h.mem
  have meet (D : ZFSet.{u}) (hD : D ∈ V) (hs : Q.IsDense D) : ∃ w ∈ H, apply d w ∈ D := by
    let E := ZFSet.sep (fun w ↦ apply d w ∈ D) W
    have hE : E ∈ V := sep_mem_of_definable (by zfdef) hW
    obtain ⟨v, hv, hvE⟩ := hm E hE fun w hw ↦ by
      obtain ⟨q, hq, hqw⟩ := hs _ (h.value hw)
      obtain ⟨v, hv, rfl⟩ := h.surj q hqw.mem_left
      exact ⟨v, ZFSet.mem_sep.2 ⟨hv, hq⟩, hv, (h.rel v hv w hw).2 hqw⟩
    exact ⟨v, hv, (ZFSet.mem_sep.1 hvE).2⟩
  have up {w q : ZFSet.{u}} (hw : w ∈ H) (hq : Q.Le (apply d w) q) : ∃ v ∈ H, apply d v = q := by
    obtain ⟨v, hv, rfl⟩ := h.surj q hq.mem_right
    exact ⟨v, hu w hw v hv ((h.rel w (hH hw) v hv).2 hq), rfl⟩
  obtain ⟨w₀, hw₀, -⟩ := meet Q.P Q.P_mem fun p hp ↦ ⟨p, hp, .refl hp⟩
  refine ⟨⟨?_, up hw₀ (Q.le_one _ (h.value (hH hw₀))), ?_, ?_⟩, fun D hD hs ↦ ?_⟩
  · rintro _ ⟨w, hw, rfl⟩
    exact h.value (hH hw)
  · rintro _ q ⟨w, hw, rfl⟩ - hq
    exact up hw hq
  · rintro _ _ ⟨w, hw, rfl⟩ ⟨w', hw', rfl⟩
    obtain ⟨v, hv, h1, h2⟩ := hd w hw w' hw'
    exact ⟨_, ⟨v, hv, rfl⟩, (h.rel v (hH hv) w (hH hw)).1 h1, (h.rel v (hH hv) w' (hH hw')).1 h2⟩
  · obtain ⟨w, hw, hwD⟩ := meet D hD hs
    exact ⟨_, ⟨w, hw, rfl⟩, hwD⟩

end Copy

/-- Every map of a set onto the conditions gives a copy. -/
theorem exists_copy (Q : ForcingPoset V) {d W : ZFSet.{u}} (hd : d ∈ V) (hW : W ∈ V)
    (hf : ZFSet.IsFunc W Q.P d) (hs : ∀ p ∈ Q.P, ∃ w ∈ W, apply d w = p) :
    ∃ r ∈ V, r ⊆ ZFSet.prod W W ∧ Copy Q d W r := by
  have hl := Q.le_mem
  refine ⟨ZFSet.pairSep (fun w w' ↦ ZFSet.pair (apply d w) (apply d w') ∈ Q.le) W W,
    pairSep_mem (by zfdef) hW hW, fun z hz ↦ ?_, hd, hf, hs, fun w hw w' hw' ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.1 hz
    exact ZFSet.pair_mem_prod.2 ⟨ha, hb⟩
  · rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨a, -, b, -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 he
      exact h
    · exact fun h ↦ ⟨w, hw, w', hw', rfl, h⟩

end TopologyByExample.Forcing.ProductModel
