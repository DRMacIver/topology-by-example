/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderRows.Limit

/-!
# Total genericity for a countable chain of models

Induct on the rank of the chain, permitting a finite assignment of values.
The part of the assignment in a model suffices to find an extension in that
model which is total generic for the earlier models containing the current
condition. Apply ordinary total properness at a last model and fusion otherwise.

This file was written by Codex (OpenAI's AI model), adapting work by Claude (Anthropic's AI model),
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LadderPoset

open TransitiveModel PPointLimit NoNewReals

variable {V : Set ZFSet.{u}} [TransitiveModel V] {E L T p t θ : ZFSet.{u}}

/-- A condition generic for every member of a chain can be chosen to realise
any finite assignment consistent with the starting condition. -/
theorem System.exists_total_chain (S : System V E L) (hT : IsChain V θ T)
    (hP : ∀ N ∈ T, conds V (param (aleph1In V) E L) ∈ N)
    (hp : p ∈ conds V (param (aleph1In V) E L)) (hpT : ∀ N ∈ T, p ∈ N)
    (ht : Assignment V t) (hat : Respects p t) :
    ∃ q ∈ conds V (param (aleph1In V) E L), p ⊆ q ∧ t ⊆ q ∧
      ∀ N ∈ T, TotalOver (conds V (param (aleph1In V) E L)) N q := by
  induction hρ : ZFSet.rank T using WellFoundedLT.induction generalizing p t T with
  | ind ρ ih =>
  subst hρ
  let P := conds V (param (aleph1In V) E L)
  -- It suffices to avoid conflicts. Fill all remaining prescribed values at the end.
  suffices ∃ q ∈ P, p ⊆ q ∧ Respects q t ∧ ∀ N ∈ T, TotalOver P N q by
    obtain ⟨q, hq, hpq, hqt, hg⟩ := this
    obtain ⟨r, hr, hqr, htr⟩ := ht.extend S hq hqt
    exact ⟨r, hr, fun _ h ↦ hqr (hpq h), htr, fun N hN ↦ (hg N hN).mono hqr⟩
  by_cases hne : ∃ N, N ∈ T
  swap
  · exact ⟨p, hp, fun _ h ↦ h, hat, fun _ h ↦ (hne ⟨_, h⟩).elim⟩
  have step : Steps V E L T := by
    intro K hK p hp hpK s hs hps
    have hm := hT.model K hK
    let T' := ZFSet.sep (fun N ↦ p ∈ N) (T ∩ K)
    have hm' {N} : N ∈ T' ↔ (N ∈ T ∧ N ∈ K) ∧ p ∈ N := by
      rw [ZFSet.mem_sep, ZFSet.mem_inter]
    have hT' : IsChain V θ T' := (hT.below hK).containing (hm.trans hpK)
    have hT'K : T' ∈ K := hm.sep (hT.coherent K hK) (PureDelta0.mem 1 0) [p]
      (by simpa using hpK) fun _ _ ↦ Iff.rfl
    have hcut := hs.inter hm.elem.1
    have hcutK : s ∩ K ∈ K := hm.finite_mem hpK hcut.finite
      fun _ h ↦ (ZFSet.mem_inter.mp h).2
    obtain ⟨q, hq, hpq, hsq, hg⟩ := ih _ (lt_of_le_of_lt (ZFSet.rank_mono
      fun N hN ↦ (hm'.mp hN).1.2) (ZFSet.rank_lt_of_mem hK)) hT'
      (fun N hN ↦ hP N (hm'.mp hN).1.1) hp (fun N hN ↦ (hm'.mp hN).2) hcut
      (fun f y k h ↦ hps f y k (ZFSet.mem_inter.mp h).1) rfl
    obtain ⟨r, hrK, hr, hpr, hsr, hrT⟩ := hm.witness (hP K hK)
      (P := fun r ↦ p ⊆ r ∧ s ∩ K ⊆ r ∧ ∀ N ∈ T', TotalOver P N r)
      ((PureDelta0.subset 1 0).and ((PureDelta0.subset 2 0).and
        (.ball 3 (pureDelta0_totalOver 5 0 1)))) [p, s ∩ K, T', P]
      (by simp [hpK, hcutK, hT'K, P, hP K hK]) (fun _ _ ↦ Iff.rfl)
      ⟨q, hq, hpq, hsq, hg⟩
    exact ⟨r, hr, hrK, hpr, hsr,
      fun N hN hNK hpN ↦ hrT N (hm'.mpr ⟨⟨hN, hNK⟩, hpN⟩)⟩
  by_cases hno : ∀ N ∈ T, ∃ K ∈ T, N ∈ K
  · exact S.chain_limit hT hne hno hP hp hpT ht hat step
  push Not at hno
  obtain ⟨K, hK, hmax⟩ := hno
  have hm := hT.model K hK
  obtain ⟨r, hr, hrK, hpr, htr, hg⟩ := step K hK p hp (hpT K hK) t ht hat
  obtain ⟨q, hq, hqK, hrq, hqg⟩ := S.exists_lower_inside hm (hP K hK) hr hrK
  refine ⟨q, hq, fun _ h ↦ hrq (hpr h), ht.respects_of_cut hm hrK hqK
    (fun _ h ↦ hrq (htr h)), fun N hN ↦ ?_⟩
  rcases hT.total N hN K hK with h | rfl | h
  · exact (hg N hN h (hpT N hN)).mono hrq
  · exact hqg
  · exact (hmax N hN h).elim

/-- The ordinary ladder order is proper for nonempty countable chains of models. -/
theorem System.exists_chain_generic (S : System V E L) (hT : IsChain V θ T)
    (_hne : ∃ N, N ∈ T) (hP : ∀ N ∈ T, conds V (param (aleph1In V) E L) ∈ N)
    (hp : p ∈ conds V (param (aleph1In V) E L)) (hpT : ∀ N ∈ T, p ∈ N) :
    ∃ q, (ladderPoset V (param (aleph1In V) E L)).Le q p ∧ ∀ N ∈ T,
      IsNGenericIn V (ladderPoset V (param (aleph1In V) E L)) N q := by
  obtain ⟨q, hq, hpq, -, h⟩ := S.exists_total_chain hT hP hp hpT Assignment.empty
    (fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim)
  exact ⟨q, le_iff.mpr ⟨hq, hp, hpq⟩, fun N hN ↦ (h N hN).generic hq⟩

end TopologyByExample.Forcing.LadderPoset
