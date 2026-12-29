/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Closed.Run

/-!
# Choosing either bit above a countable chain

A relation between conditions and countable ordinals names a subset of
the first uncountable ordinal by taking all ordinals hit by the generic
filter. At the height of the model we require two lower bounds of the
same chain, one making a hit and the other preventing it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoinChains

open TransitiveModel PPointLimit NoNewReals

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The bit at the height of a countable elementary submodel remains
free below any chain of conditions in the submodel. -/
structure Bits (Q : ForcingPoset V) (R : ZFSet.{u}) : Prop where
  /-- The name is internal. -/
  mem : R ∈ V
  /-- A condition can assert membership of a countable ordinal. -/
  sub : R ⊆ ZFSet.prod Q.P (aleph1In V)
  /-- Two possible values after taking a lower bound. -/
  split : ∀ {θ K U}, Model V θ K → Q.P ∈ K → Q.le ∈ K → R ∈ K → U ∈ V →
    U ⊆ Q.P ∩ K → (∀ x ∈ U, ∀ y ∈ U, Q.Le x y ∨ Q.Le y x) →
      ∃ p ∈ Q.P, ∃ q ∈ Q.P, (∀ x ∈ U, Q.Le p x ∧ Q.Le q x) ∧
        ZFSet.pair p (Model.height V K) ∈ R ∧
        ∀ y ∈ Q.P, ZFSet.pair y (Model.height V K) ∈ R → ¬ Q.Compat q y

variable {Q : ForcingPoset V} {R θ K x : ZFSet.{u}}

/-- Meet all dense sets of the model along a chain through the given
condition, then take the two lower bounds. -/
theorem Bits.through (h : Bits Q R) (hK : Model V θ K) (hP : Q.P ∈ K) (hL : Q.le ∈ K)
    (hR : R ∈ K) (hx : x ∈ Q.P) (hxK : x ∈ K) :
    ∃ U ∈ V, U ⊆ Q.P ∩ K ∧ x ∈ U ∧ (∀ y ∈ U, Q.Le y x) ∧
      (∀ y ∈ U, ∀ z ∈ U, Q.Le y z ∨ Q.Le z y) ∧
      (∀ D ∈ K, D ⊆ Q.P → Q.IsDense D → ∃ y ∈ U, y ∈ D) ∧
      ∃ p ∈ Q.P, ∃ q ∈ Q.P, (∀ y ∈ U, Q.Le p y ∧ Q.Le q y) ∧
        ZFSet.pair p (Model.height V K) ∈ R ∧
        ∀ y ∈ Q.P, ZFSet.pair y (Model.height V K) ∈ R → ¬ Q.Compat q y := by
  have hp := Q.P_mem
  have hl := Q.le_mem
  have ho : Definable2 V Q.Le := by unfold ForcingPoset.Le; zfdef
  have hd : Definable2 V fun D y ↦ Q.IsDense D → y ∈ D := by
    unfold ForcingPoset.IsDense ForcingPoset.Le
    zfdef
  obtain ⟨U, hU, -, hu, hxu, hle, ht, hm⟩ := Closed.run (inter_mem hp hK.elem.1)
    (ZFSet.mem_inter.mpr ⟨hx, hxK⟩) hK.elem.1 hK.elem.2.1 hL ho hd
    (fun _ hy ↦ .refl (ZFSet.mem_inter.mp hy).1) (fun h h' ↦ h.trans h') fun D hD y hy ↦ by
      obtain ⟨hy', hyK⟩ := ZFSet.mem_inter.mp hy
      by_cases he : Q.IsDense D
      · obtain ⟨z, hzK, hzD, hz⟩ := Closed.dense_model hK hL hD he hy' hyK
        exact ⟨z, ZFSet.mem_inter.mpr ⟨hz.mem_left, hzK⟩, hz, fun _ ↦ hzD⟩
      exact ⟨y, hy, .refl hy', fun h ↦ (he h).elim⟩
  refine ⟨U, hU, hu, hxu, hle, ht, ?_, h.split hK hP hL hR hU hu ht⟩
  intro D hD _ hd
  obtain ⟨y, hy, h⟩ := hm D hD
  exact ⟨y, hy, h hd⟩

end TopologyByExample.Forcing.CoinChains
