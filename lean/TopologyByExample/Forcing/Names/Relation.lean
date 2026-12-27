/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Names.Valuation

/-!
# The name given by a relation

A definable relation between the elements of a set of the ground model and conditions gives a name.
Its value for a generic filter consists of the elements which are related to a condition in the
filter.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {Q : ForcingPoset M} {Z : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A definable relation between elements of the ground model and conditions gives a name. -/
theorem exists_name_of_relation (hZ : Z ∈ M) (hR : Definable2 M R) :
    ∃ ν ∈ M, IsName Q.P ν ∧ ∀ A, IsGeneric Q A → ∀ z, z ∈ val A ν ↔
      z ∈ Z ∧ ∃ p ∈ A, R z p := by
  let o := Q.one
  have ho : o ∈ M := Q.one_mem
  have hP := Q.P_mem
  have hc := dom_mem (check_mem ho hZ)
  have h3 := definable2_check ho
  have hd : Definable2 M fun c q ↦ ∃ z ∈ Z, c = check o z ∧ R z q :=
    DefinablePred.bex_const trans hZ ((h3.reindex (fun | 0 => 0 | _ => 1)).and
      (hR.reindex (fun | 0 => 0 | _ => 2)))
  have hm {w : ZFSet.{u}} : w ∈ ZFSet.pairSep (fun c q ↦ ∃ z ∈ Z, c = check o z ∧ R z q)
      (dom (check o Z)) Q.P ↔ ∃ z ∈ Z, ∃ q ∈ Q.P, w = ZFSet.pair (check o z) q ∧ R z q := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨_, -, q, hq, rfl, z, hz, rfl, h⟩
      exact ⟨z, hz, q, hq, rfl, h⟩
    · rintro ⟨z, hz, q, hq, rfl, h⟩
      exact ⟨_, mem_dom.mpr ⟨o, mem_check.mpr ⟨z, hz, rfl⟩⟩, q, hq, rfl, z, hz, rfl, h⟩
  refine ⟨_, pairSep_mem hd hc hP, isName_iff.mpr fun w hw ↦ ?_, fun A hA z ↦ ?_⟩
  · obtain ⟨z, -, q, hq, rfl, -⟩ := hm.mp hw
    exact ⟨_, _, rfl, hq, isName_check Q.one_mem_P z⟩
  · rw [mem_val]
    constructor
    · rintro ⟨c, q, h, hq, rfl⟩
      obtain ⟨z, hz, q', -, he, hr⟩ := hm.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rw [val_check hA.one_mem]
      exact ⟨hz, q, hq, hr⟩
    · rintro ⟨hz, q, hq, hr⟩
      exact ⟨_, q, hm.mpr ⟨z, hz, q, hA.subset hq, rfl, hr⟩, hq, val_check hA.one_mem z⟩

end TopologyByExample.Forcing
