/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverBlocks.Universe

/-!
# Interpreting small catching families

A set of pairs of numbers represents a countable list of tests on
the numbers coding blocks. Both closure under admissible unions and
the tests therefore have their ordinary interpretations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.LaverBlocks

open TransitiveModel UniverseCode MillerBridge Schreier Set Cardinal IndexedRows

variable {D : ZFSet.{0}} (h : Blocks D) (c : Block → ℕ)

private theorem sequence_iff (X : ZFSet.{0}) :
    Sequence ZFSet.omega ZFSet.omega (rows D ((family h).graph nat c)) X ↔
      ∀ n m, ∃ a, c a ∈ nat.rel nat X n ∧ Schreier.Above a m := by
  refine nat.all_iff.trans (forall_congr' fun n ↦ nat.all_iff.trans (forall_congr' fun m ↦ ?_))
  rw [nat.ex_iff]
  constructor
  · rintro ⟨i, hi, hx⟩
    obtain ⟨-, -, a, ha, hai, he⟩ := mem_rows.mp hi
    obtain ⟨b, rfl⟩ := ((family h).mem_iff a).mp ha
    obtain rfl := ((family h).pair_mem_graph nat).mp hai
    exact ⟨b, hx, (above_iff h b m).mp he⟩
  rintro ⟨a, hx, he⟩
  exact ⟨c a, mem_rows.mpr ⟨nat.mem _, nat.mem _, _, (family h).mem a,
    ((family h).pair_mem_graph nat).mpr rfl, (above_iff h a m).mpr he⟩, hx⟩

private theorem meets_iff (X : ZFSet.{0}) (B : Set ℕ) :
    RowHitting.MeetsAll ZFSet.omega X (R.enc B) ↔ ∀ n, ∃ i ∈ nat.rel nat X n, i ∈ B :=
  nat.all_iff.trans (forall_congr' fun _ ↦ nat.ex_iff.trans
    (exists_congr fun _ ↦ and_congr Iff.rfl nat.enc_mem))

theorem catches_iff_graph (F : Set (Set ℕ)) :
    CatchesRows U ZFSet.omega ZFSet.omega (rows D ((family h).graph nat c)) (R.subsetCode F) ↔
      Catches c F :=
  nat.all_rel_iff nat fun X ↦ imp_congr (sequence_iff h c X)
    (R.ex_subset_iff.trans (exists_congr fun B ↦ and_congr_right fun _ ↦ meets_iff X B))

private theorem select_iff :
    (∀ F ∈ U, (∀ B ∈ F, B ⊆ ZFSet.omega) →
      (∀ B ∈ F, Joins D (decode D ((family h).graph nat c) B)) →
        CatchesRows U ZFSet.omega ZFSet.omega (rows D ((family h).graph nat c)) F →
          ∃ E ∈ U, E ⊆ F ∧ HasInjectionIn U E (aleph1In U) ∧
            CatchesRows U ZFSet.omega ZFSet.omega (rows D ((family h).graph nat c)) E) ↔
    ∀ F : Set (Set ℕ), (∀ B ∈ F, Closed c B) → Catches c F →
      ∃ E ⊆ F, #E ≤ ℵ₁ ∧ Catches c E := by
  have hj (F : Set (Set ℕ)) :
      (∀ B ∈ R.subsetCode F, Joins D (decode D ((family h).graph nat c) B)) ↔
        ∀ B ∈ F, Closed c B :=
    R.all_subset_iff.trans (forall_congr' fun B ↦ imp_congr_right fun _ ↦ closed_iff_graph h c B)
  constructor
  · intro hs F hF hc
    have hw (B) (hb : B ∈ R.subsetCode F) : B ⊆ ZFSet.omega :=
      mem_powersetIn_univ.mp (R.subsetCode_subset F hb)
    obtain ⟨E, _, he, hi, ht⟩ := hs _ (mem_univ _) hw ((hj F).mpr hF)
      ((catches_iff_graph h c F).mpr hc)
    have hsub : E ⊆ powersetIn U ZFSet.omega := fun _ hx ↦ R.subsetCode_subset F (he hx)
    obtain ⟨E, rfl⟩ := (R.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hsub)
    exact ⟨E, R.subsetCode_subset_iff.mp he, R.small_iff.mp hi,
      (catches_iff_graph h c E).mp ht⟩
  intro hs F _ hw hF hc
  have hsub : F ⊆ powersetIn U ZFSet.omega := fun B hb ↦ mem_powersetIn_univ.mpr (hw B hb)
  obtain ⟨F, rfl⟩ := (R.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hsub)
  obtain ⟨E, he, hi, ht⟩ := hs F ((hj F).mp hF) ((catches_iff_graph h c F).mp hc)
  exact ⟨_, mem_univ _, R.subsetCode_subset_iff.mpr he, R.small_iff.mpr hi,
    (catches_iff_graph h c E).mpr ht⟩

/-- The abstract principle and its interpretation by coded finite blocks agree. -/
theorem small_univ_iff : LaverBlocks.Small U ↔ Schreier.Small := by
  constructor
  · rintro ⟨D, _, h, C, _, hi, hs⟩
    obtain ⟨c, rfl⟩ := (((family h).maps nat).mem_iff C).mp
      ((mem_funsIn (mem_univ _) (mem_univ _)).mpr ⟨mem_univ _, hi.1⟩)
    exact ⟨c, (code_injection h c).mp hi, (select_iff h c).mp hs⟩
  rintro ⟨c, hi, hs⟩
  obtain ⟨D, hd, h⟩ := exists_blocks U
  exact ⟨D, hd, h, _, mem_univ _, (code_injection h c).mpr hi, (select_iff h c).mpr hs⟩

end TopologyByExample.Forcing.LaverBlocks
