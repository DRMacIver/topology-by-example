/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Colours

/-!
# Control of a promise by a single restriction on a subcone

A colour is a restriction at the height of the first submodel. It
covers a row if it forbids all points forbidden by that row inside the
two models. New points in a fixed set Y may be reserved for the end.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Table

variable (D : Table V) {p q t a b z f u x y d g v r i : ZFSet.{u}}

variable {K L h Y Z θ : ZFSet.{u}}

/-- At the start of an inspection the row has to admit both the entries
already selected and the optional extra entries. -/
def Permits (K L h Y p a y : ZFSet.{u}) : Prop :=
  (∀ e ∈ K ∪ L, Entry L h e p → e ∈ y → e ∈ a) ∧ Avoid a Y y

/-- The earlier entries are precisely those in the merged condition. -/
theorem permits_iff (C : Limits D.forcing θ K L h Z) (hp : p ∈ side D.forcing K) :
    Permits K L h Y p a y ↔ Avoid a (both h p) y ∧ Avoid a Y y := by
  have hk := (ZFSet.mem_inter.mp hp).1
  refine and_congr_left fun _ ↦ ⟨fun H e he ↦ H e (C.frame.within hp he) ?_, ?_⟩
  · rcases ZFSet.mem_union.mp he with h | h
    · exact .inl h
    exact .inr ⟨_, C.iso.image hk, C.iso.pair_mem hk, h⟩
  rintro H e - (he | ⟨v, -, hv, he⟩)
  · exact H e (ZFSet.mem_union.mpr (.inl he))
  apply H e
  apply ZFSet.mem_union.mpr
  exact .inr ((C.iso.pair_mem_iff.mp hv).2.symm ▸ he)

/-- A successful row with a specified covering restriction. -/
def Colour (K L h Y p f a z d : ZFSet.{u}) : Prop :=
  ∃ y ∈ D.toScheme.sets, ZFSet.pair d y ∈ f ∧ Permits K L h Y p a y ∧
    ∀ e ∈ K ∪ L, e ∈ y → e ∈ z

/-- On this cone a single restriction protects the given ticket. -/
def Secure (K L h Z Y p x t : ZFSet.{u}) : Prop :=
  x ∈ D.X ∨ ∃ b ∈ D.T, ∃ u ∈ D.U, ∃ f ∈ D.families, ∃ a ∈ D.toScheme.sets,
    x = D.ticket b u f a ∧ D.toScheme.Legal u f ∧ ∃ z ∈ Z,
      ∀ r ∈ D.T, t ⊆ r → b ⊆ r → ∃ d ∈ D.T, r ⊆ d ∧ D.Colour K L h Y p f a z d

/-- The hypotheses for obtaining protection on a subcone. -/
structure Supply (θ K L h Z Y : ZFSet.{u}) : Prop where
  /-- The family of restrictions. -/
  limits : Limits D.forcing θ K L h Z
  /-- Souslinity of the reading tree. -/
  souslin : IsBinarySouslinTreeIn V D.T
  /-- Countability of the colours. -/
  count : IsCountableIn V Z
  /-- The reserved entries belong to the model. -/
  mem : Y ∈ V
  /-- Every ticket on either side has arbitrarily late successful rows,
  each of which admits a colour. -/
  rows : ∀ p ∈ side D.forcing K, ∀ b u f a, D.ticket b u f a ∈ both h p →
    b ∈ D.T ∧ u ∈ D.U ∧ f ∈ D.families ∧ a ∈ D.toScheme.sets ∧ D.toScheme.Legal u f ∧
      ∀ r ∈ D.T, b ⊆ r → ∃ d ∈ D.T, r ⊆ d ∧ ∃ z ∈ Z, D.Colour K L h Y p f a z d

namespace Supply

variable {D} (H : D.Supply θ K L h Z Y)

include H

/-- Definability of the inspection on candidate rows. -/
theorem colour_def (hp : p ∈ side D.forcing K) (hf : f ∈ D.families)
    (ha : a ∈ D.toScheme.sets) : Definable2 V (D.Colour K L h Y p f a) := by
  have hk := H.limits.iso.left.1
  have hl := H.limits.iso.right.1
  have hh := H.limits.iso.map_mem
  have hu := union_mem hk hl
  have hy := H.mem
  have hs := D.toScheme.sets_mem
  have hv := trans hs ha
  have hp' := trans hk (ZFSet.mem_inter.mp hp).1
  have hf' := trans D.families_mem hf
  have he : Definable2 V (Entry L h) := by unfold Entry; zfdef
  unfold Colour Permits Avoid
  zfdef [he]

/-- A single colour works throughout some subcone. -/
theorem dense (hp : p ∈ side D.forcing K) (hx : x ∈ both h p) (ht : t ∈ D.T) :
    ∃ y ∈ D.T, t ⊆ y ∧ D.Secure K L h Z Y p x y := by
  obtain ⟨hk, hc⟩ := ZFSet.mem_inter.mp hp
  have C := H.limits
  have hi : apply h p ∈ D.forcing.poset.P := C.fixed ▸ (C.iso.mem_iff hk C.left).mp hc
  have had : ∃ q, D.Admit x q := by
    rcases ZFSet.mem_union.mp hx with h | h
    · exact ⟨_, (D.forcing.mem_conds.mp hc).2.2.2 _ h⟩
    exact ⟨_, (D.forcing.mem_conds.mp hi).2.2.2 _ h⟩
  obtain ⟨q, hq⟩ := had
  rcases hq with ⟨hx, -⟩ | ⟨b, -, u, -, f, -, a, -, rfl, -⟩
  · exact ⟨t, ht, fun _ h ↦ h, .inl hx⟩
  obtain ⟨hb, hu, hf, ha, hl, hr⟩ := H.rows _ hp b u f a hx
  obtain ⟨y, hy, hty, hz⟩ := cone_colour D.tree H.souslin C.mem H.count C.start
    (H.colour_def hp hf ha) hr t ht
  exact ⟨y, hy, hty, .inr ⟨b, hb, u, hu, f, hf, a, ha, rfl, hl, hz⟩⟩

end Supply

end Table

end TopologyByExample.Forcing.TreePromises
