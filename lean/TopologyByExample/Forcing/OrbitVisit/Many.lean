/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSplitting.Transfer
public import TopologyByExample.Forcing.MixedIteration.CccOrder
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# Catching second coordinates in a generic filter

Given an indexed family of pairs of conditions, choose a generic filter
for the second order containing second coordinates at unboundedly many
indices. An index is allowed to have several pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitVisit

open TransitiveModel

variable {M : CTM.{u}} {S f : ZFSet.{u}}

local notation "W" => aleph1In M.carrier

/-- The set of indices with a second coordinate in the filter is unbounded. -/
@[expose] def Hits (I f g : ZFSet.{u}) : Prop :=
  ∀ γ ∈ I, ∃ i ∈ I, γ ∈ i ∧ ∃ a ∈ I, ∃ b ∈ g, ZFSet.pair i (ZFSet.pair a b) ∈ f

private theorem generic_set {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
    (hz : P.one = ∅) (hg : IsGeneric P G) :
    Hechler.IsGenericSet M.carrier P.P P.le (genericSet P G) := by
  have mem {p} : p ∈ genericSet P G ↔ p ∈ G := mem_genericSet hg.subset
  refine ⟨fun _ hp ↦ hg.subset (mem.mp hp), mem.mpr (hz ▸ hg.one_mem), ?_, ?_, ?_⟩
  · intro p hp q h
    exact mem.mpr (hg.upward (mem.mp hp) (ForcingPoset.Le.mem_right h) h)
  · intro p hp q hq
    obtain ⟨r, hr, h₁, h₂⟩ := hg.directed (mem.mp hp) (mem.mp hq)
    exact ⟨r, mem.mpr hr, h₁, h₂⟩
  · intro D hd h
    obtain ⟨p, hp, hp'⟩ := hg.meets_dense _ hd h
    exact ⟨p, mem.mpr hp, hp'⟩

/-- Choose the filter over the model just before the fixed order is used. -/
theorem exists_many (hs : S ∈ M.carrier) (hp : Hechler.IsPre W S)
    (hc : Book.IsCccOrder M.carrier W S) (hf : f ∈ M.carrier)
    (hall : ∀ i ∈ W, ∃ a ∈ W, ∃ b ∈ W, ZFSet.pair i (ZFSet.pair a b) ∈ f) :
    ∃ g, Hechler.IsGenericSet M.carrier W S g ∧ Hits W f g := by
  let P : ForcingPoset M.carrier :=
    ⟨W, S, ∅, aleph1In_mem, hs, empty_mem _, hp.zero, hp.sub, hp.refl, hp.trans, hp.top⟩
  have hP : HasCCC M.carrier P := fun A ha h ↦ hc.ccc A ha h.1 h.2
  have hw := aleph1In_mem (M := M.carrier)
  let d := ZFSet.pairSep (fun i b ↦ ∃ a ∈ W, ZFSet.pair i (ZFSet.pair a b) ∈ f) W W
  have hd : d ∈ M.carrier := pairSep_mem (by zfdef) hw hw
  obtain ⟨G, hG, hu⟩ := Filling.exists_generic_unbounded M P hP hd (by
    intro γ hγ
    have hi := succ_mem_aleph1 hγ
    obtain ⟨a, ha, b, hb, h⟩ := hall _ hi
    exact ⟨_, hi, b, hb, ZFSet.mem_insert _ _, pair_mem_pairSep.mpr ⟨hi, hb, a, ha, h⟩⟩)
  refine ⟨_, generic_set rfl hG, ?_⟩
  intro γ hγ
  obtain ⟨i, hi, b, hb, hγi, h⟩ := hu γ hγ
  obtain ⟨-, -, a, ha, h'⟩ := pair_mem_pairSep.mp h
  exact ⟨i, hi, hγi, a, ha, b, (mem_genericSet hG.subset).mpr hb, h'⟩

end TopologyByExample.Forcing.OrbitVisit
