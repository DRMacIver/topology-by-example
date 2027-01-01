/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.Extension
public import TopologyByExample.Forcing.Nonmeagre.Bounds

/-!
# Preserving tests for finite measures at one forcing step

We adapt the completion of tables in `FiniteHitting.Step` to a relation on
the natural numbers. A table for a set meeting every row has a possible
positive entry from each row below any condition in the generic filter.
Where this fails, give the condition all the natural numbers. This keeps
the table monotone and leaves its value on the generic filter unchanged.

For a level of the measure relation the completed table admits countably
many tests. A member of the early family meeting the good ones supplies
positive entries densely, so the generic filter witnesses a hit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Nonmeagre

open TransitiveModel IndependentSplitting RowHitting LevelHitting SummableLaver

variable {U V : Set ZFSet.{u}} [TransitiveModel U] [TransitiveModel V]
  {H : Set ZFSet.{u}} {Q : ForcingPoset U} {R F W e : ZFSet.{u}}

/-- A set meeting each row has a monotone decision table with entries from
each row possible below every condition. -/
theorem exists_setTable (he : IsGenExt U V Q.P Q.le H)
    (heU : e ∈ U) (hW : W ∈ V) (hw : MeetsSet e W) :
    ∃ D ∈ U, SetTable Q e D ∧ IsTable Q.P Q.le H ZFSet.omega W D := by
  obtain ⟨D, hD, ht⟩ := he.exists_table hW
  let P (p : ZFSet.{u}) := ∀ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega,
    ZFSet.pair m i ∈ e ∧ ∃ q ∈ Q.P, ZFSet.pair q p ∈ Q.le ∧ ZFSet.pair q i ∈ D
  let T := ZFSet.pairSep (fun p i ↦ ZFSet.pair p i ∈ D ∨ ¬P p) Q.P ZFSet.omega
  have hT : T ∈ U := by
    have hP := Q.P_mem
    have hl := Q.le_mem
    exact pairSep_mem (by unfold P; zfdef) hP omega_mem
  have mem {p i} : ZFSet.pair p i ∈ T ↔
      p ∈ Q.P ∧ i ∈ ZFSet.omega ∧ (ZFSet.pair p i ∈ D ∨ ¬P p) := pair_mem_pairSep
  have hgen (p) (hp : p ∈ H) : P p := by
    intro m hm
    obtain ⟨i, hi, hmi⟩ := hw.2 m hm
    obtain ⟨q, hq, hqi⟩ := (ht.mem_iff i (omega_subset_aleph1In (hw.1 hi))).mp hi
    obtain ⟨r, hr, hrp, hrq⟩ := he.directed p hp q hq
    exact ⟨i, hw.1 hi, hmi, r, he.subset _ hr, hrp,
      ht.mono q (he.subset _ hq) r (he.subset _ hr) i hrq hqi⟩
  refine ⟨T, hT, ?_, ?_, ?_⟩
  · intro p hp m hm
    by_cases h : P p
    · obtain ⟨i, hi, hmi, q, hq, hqp, hqi⟩ := h m hm
      exact ⟨i, hi, hmi, q, hq, hqp, mem.mpr ⟨hq, hi, .inl hqi⟩⟩
    · obtain ⟨i, hi, hmi⟩ := hw.2 m hm
      exact ⟨i, hw.1 hi, hmi, p, hp, Q.le_refl p hp, mem.mpr ⟨hp, hw.1 hi, .inr h⟩⟩
  · intro p hp q hq i hqp hpi
    obtain ⟨-, hi, h⟩ := mem.mp hpi
    refine mem.mpr ⟨hq, hi, h.imp (ht.mono p hp q hq i hqp) fun hn h' ↦ hn fun m hm ↦ ?_⟩
    obtain ⟨j, hj, hmj, r, hr, hrq, hrj⟩ := h' m hm
    exact ⟨j, hj, hmj, r, hr, Q.le_trans hrq hqp, hrj⟩
  · intro i hi
    rw [ht.mem_iff i (omega_subset_aleph1In hi)]
    exact exists_congr fun p ↦ and_congr_right fun hp ↦
      ⟨fun h ↦ mem.mpr ⟨he.subset p hp, hi, .inl h⟩,
        fun h ↦ (mem.mp h).2.2.resolve_right (not_not.mpr (hgen p hp))⟩

/-- The tests for a good set in the extension can be bounded in the previous model. -/
theorem Tested.step (h : Tested U R F) (he : IsGenExt U V Q.P Q.le H)
    (hr : R ⊆ hitFamily U) (hq : HasLevelTests U Q measureRows (hitFamily U)) :
    Tested V R F := by
  refine ⟨he.subset_model h.reals, he.subset_model h.enum, fun W hW hw ↦ ?_⟩
  obtain ⟨hs, b, hb, hm⟩ := hw
  have hL : level measureRows b ∈ U := by
    have hl := measureRows_mem (V := U)
    have hbU := trans (omega_mem (M := U)) hb
    exact sep_mem_of_definable (by zfdef) (prod_mem omega_mem omega_mem)
  have hw : MeetsSet (level measureRows b) W := by
    refine ⟨hs, fun m hm' ↦ ?_⟩
    obtain ⟨i, hi, hmi, hiW⟩ := hm m hm'
    exact ⟨i, hiW, pair_level.mpr ⟨⟨hm', hi⟩, hmi⟩⟩
  obtain ⟨D, hD, hd, ht⟩ := exists_setTable (Q := Q) he hL hW hw
  obtain ⟨T, hT, -, htest⟩ := hq b hb D hD hd
  obtain ⟨η, hη, hηT⟩ := h.uniform hT
  rw [he.aleph1_eq]
  refine ⟨η, hη, fun B hB hp ↦ ?_⟩
  have hBU := trans h.reals hB
  have hBω := ((mem_powersetIn omega_mem).mp (ZFSet.sep_subset (hr hB))).2
  have hall := htest B (hr hB) (fun n hn hgood ↦ by
    obtain ⟨c, hc, hg⟩ := hgood
    have hn' : Good (natSection T n) := by
      refine ⟨ZFSet.sep_subset, c, hc, fun m hm ↦ ?_⟩
      obtain ⟨i, hi, hmi, hni⟩ := hg m hm
      exact ⟨i, hi, hmi, mem_natSection.mpr ⟨hi, hni⟩⟩
    obtain ⟨i, hi, hiB⟩ := hηT n hn hn' B hB hp
    obtain ⟨hi, hni⟩ := mem_natSection.mp hi
    exact ⟨i, hi, hni, hiB⟩)
  obtain ⟨p, hp, i, hiB, hpi⟩ := he.meets_dense
    (Φ := fun p ↦ ∃ i ∈ B, ZFSet.pair p i ∈ D) (by zfdef) fun p hp ↦ by
      obtain ⟨q, hq, i, hi, hqi, r, hr, hrp, hrq⟩ := hall p hp
      exact ⟨r, hr, hrp, i, hi, ht.mono q hq r hr i hrq hqi⟩
  exact ⟨i, (ht.mem_iff i (hBω hiB)).mpr ⟨p, hp, hpi⟩, hiB⟩

end TopologyByExample.Forcing.Nonmeagre
