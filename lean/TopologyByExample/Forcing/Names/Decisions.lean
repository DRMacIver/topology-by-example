/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Extension.Model
import TopologyByExample.Forcing.Names.Pools

/-!
# Decisions about membership

Membership of ground-model elements in a set of a generic extension is decided by a relation in the
ground model between conditions and elements (`exists_decisions`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

/-- Membership of the elements of `Z` in a set of a generic extension is decided by a relation
between conditions and elements of `Z` which belongs to the ground model. -/
theorem exists_decisions (M : CTM.{u}) (P : ForcingPoset M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) {Y Z : ZFSet.{u}} (hY : Y ∈ (M.extend P hG).carrier)
    (hZ : Z ∈ M.carrier) :
    ∃ E ∈ M.carrier,
      (∀ p q z, P.Le q p → ZFSet.pair p z ∈ E → ZFSet.pair q z ∈ E) ∧
      ∀ z ∈ Z, z ∈ Y ↔ ∃ p ∈ G, ZFSet.pair p z ∈ E := by
  obtain ⟨σ, hσ, hσn, rfl⟩ := hY
  let R (p z : ZFSet.{u}) := z ∈ Z ∧ ForcesMem P p (check P.one z) σ
  have hR : Definable2 M.carrier R :=
    (((definable3_forcesMem_check M P hZ).reindex
      (fun | 0 => 1 | 1 => 0 | n => n)).spec hσ).of_iff fun _ _ ↦ Iff.rfl
  have hmem (p z : ZFSet.{u}) :
      ZFSet.pair p z ∈ ZFSet.pairSep R P.P Z ↔ p ∈ P.P ∧ z ∈ Z ∧ R p z := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hb, h⟩, fun ⟨ha, hb, h⟩ ↦ ⟨p, ha, z, hb, rfl, h⟩⟩
  refine ⟨ZFSet.pairSep R P.P Z, pairSep_mem hR P.P_mem hZ, fun p q z hqp h ↦ ?_,
    fun z hz ↦ ?_⟩
  · obtain ⟨-, hz, -, h⟩ := (hmem p z).mp h
    exact (hmem q z).mpr ⟨hqp.mem_left, hz, hz, h.mono hqp⟩
  · have ht := truth_mem hG (check_mem P.one_mem (M.model.trans hZ hz)) hσ
      (isName_check P.one_mem_P z) hσn
    rw [val_check hG.one_mem] at ht
    exact ht.trans ⟨fun ⟨p, hp, h⟩ ↦ ⟨p, hp, (hmem p z).mpr ⟨hG.subset hp, hz, hz, h⟩⟩,
      fun ⟨p, hp, h⟩ ↦ ⟨p, hp, ((hmem p z).mp h).2.2.2⟩⟩

end TopologyByExample.Forcing
