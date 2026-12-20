/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.Theorems.LeafBundle013
public import TopologyByExample.Theorems.Sapirovskii.Basic
public import TopologyByExample.Theorems.TowerUltrafilterPoints

/-!
# Local π-bases in the Stone–Čech remainder and reaping

Refine each member of the local π-base by a nonempty basic clopen. The corresponding
infinite sets cannot all be split, since the ultrafilter chooses a side of each partition.

This file was written by GPT-6.3 Astra (OpenAI's AI model) via Codex working under
the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.RemainderReaping

open Set Filter Sapirovskii TowerUltrafilter CardinalCharacteristics BetaNatAndUltrafilters
open scoped Cardinal

/-- The reaping number is a lower bound for the π-character of every point of ℕ*. -/
theorem lower (p : BetaNatRemainder) : reapingNumber ≤ topPiCharacterAt BetaNatRemainder p := by
  obtain ⟨P, hP, hc⟩ := exists_isLocalPiBase_mk_eq p
  have aux (V : P) : ∃ S : Set ℕ, S.Infinite ∧ basicClopen S ⊆ V.val := by
    obtain ⟨ho, q, hq⟩ := hP.1 V V.property
    obtain ⟨S, hs, hsub⟩ := exists_basicClopen_subset ho hq
    refine ⟨S, fun hf => ?_, hsub⟩
    exact Ultrafilter.compl_mem_iff_notMem.mp (q.property hf.compl_mem_cofinite) hs
  choose f hf hs using aux
  rw [← hc]
  apply le_trans (b := #(range f)) _ Cardinal.mk_range_le
  apply reapingNumber_le_of_witness
  refine ⟨by rintro _ ⟨V, rfl⟩; exact hf V, ?_⟩
  rintro ⟨S, -, hsplit⟩
  have bad (T : Set ℕ) (ht : T ∈ p.val) (hi : ∀ V, (f V \ T).Infinite) : False := by
    obtain ⟨V, hv, hvt⟩ := hP.2 _ (isOpen_basicClopen T) ht
    let v : P := ⟨V, hv⟩
    obtain ⟨q, hq⟩ := YokoyamaDeGrootDual.exists_freeUltra_mem_of_infinite (hi v)
    have hneg : Tᶜ ∈ q.val := mem_of_superset hq (sdiff_subset_compl _ _)
    have hmem : q ∈ basicClopen (f v) := mem_of_superset hq sdiff_subset
    exact Ultrafilter.compl_mem_iff_notMem.mp hneg (hvt (hs v hmem))
  rcases Ultrafilter.mem_or_compl_mem p.val S with h | h
  · exact bad S h fun V => (hsplit _ (mem_range_self V)).2
  · exact bad Sᶜ h fun V => by
      simpa [sdiff_eq] using (hsplit _ (mem_range_self V)).1

/-- Basic clopens provide the continuum upper bound. -/
theorem upper (p : BetaNatRemainder) : topPiCharacterAt BetaNatRemainder p ≤ 𝔠 := by
  let P := basicClopen '' {S | S ∈ p.val}
  have hp : IsLocalPiBase p P := by
    constructor
    · rintro _ ⟨S, hs, rfl⟩
      exact ⟨isOpen_basicClopen _, p, hs⟩
    · intro U hu h
      obtain ⟨S, hs, hsub⟩ := exists_basicClopen_subset hu h
      exact ⟨_, mem_image_of_mem _ hs, hsub⟩
  refine (topPiCharacterAt_le_mk hp).trans (Cardinal.mk_image_le.trans
    ((Cardinal.mk_subtype_le _).trans ?_))
  rw [Cardinal.mk_set, Cardinal.mk_nat, Cardinal.two_power_aleph0]

/-- Under CH every point has π-character ℵ₁, ruling out TBE-OP-1737. -/
theorem no_countable_cofinality (hc : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ¬ PiCharacterCountableCofinalityBetaNatRemainder := by
  rintro ⟨p, hp⟩
  have he := ((upper p).trans_eq hc).antisymm (aleph_one_le_reapingNumber.trans (lower p))
  rw [he, Cardinal.isRegular_aleph_one.cof_ord] at hp
  exact Cardinal.aleph0_lt_aleph_one.ne hp.symm

end TopologyByExample.OpenProblems.Resolved.RemainderReaping
