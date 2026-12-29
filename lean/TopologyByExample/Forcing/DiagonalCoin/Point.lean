/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiagonalCoin.Labels
public import TopologyByExample.Forcing.CantorSpace.Category
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# The Cohen real from the labelled filter

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.DiagonalQ.Coin

open TransitiveModel OrbitTree Hechler

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]
  {c e π H i n : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V ZFSet.omega

variable (h : Labels V rndBinSeqs c e) (hsub : V ⊆ N)
  (hh : Hechler.IsGenericSet N (aleph1In V) (OrbitTree.order (aleph1In V) e) H)

include h hsub hh

theorem meets {Q : ZFSet.{u} → Prop} (hQ : Definable1 N Q)
    (hd : ∀ s ∈ rndBinSeqs, ∃ t ∈ rndBinSeqs, s ⊆ t ∧ Q t) :
    ∃ i ∈ H, Q (apply e i) := by
  let D := ZFSet.sep (fun i ↦ Q (apply e i)) W
  have he := hsub h.decoding
  have hD : D ∈ N := sep_mem_of_definable (by zfdef [hQ]) (hsub aleph1In_mem)
  obtain ⟨i, hi, hi'⟩ := hh.meets D hD (by
    intro i hi
    obtain ⟨t, ht, hit, hqt⟩ := hd _ (apply_mem_codomain h.func hi)
    refine ⟨_, ZFSet.mem_sep.mpr ⟨h.code_mem ht, ?_⟩,
      pair_order.mpr ⟨h.code_mem ht, hi, ?_⟩⟩
    · rwa [h.dec t ht]
    rwa [h.dec t ht])
  exact ⟨i, hi, (ZFSet.mem_sep.mp hi').2⟩

theorem above (hn : n ∈ ZFSet.omega) : ∃ i ∈ H, n ∈ dom (apply e i) := by
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  have hn' := trans (M := N) omega_mem hn
  refine meets h hsub hh (Q := fun t ↦ zfNat m ∈ dom t) (by zfdef) fun s hs ↦ ?_
  obtain ⟨t, ht, hst, hle, -⟩ := extend_const_mem_rndBinSeqs hs
    (show zfNat.{u} 1 ∈ zfNat 2 from zfNat_mem_iff.mpr (by decide)) (m + 1)
  exact ⟨t, ht, hst, hle (zfNat_mem_iff.mpr (Nat.lt_succ_self _))⟩

/-- The union of the strings in the filter. -/
@[expose] def point (e H : ZFSet.{u}) :=
  ZFSet.pairSep (fun n b ↦ ∃ i ∈ H, ZFSet.pair n b ∈ apply e i) ZFSet.omega (zfNat 2)

omit h hsub hh in
theorem point_mem (he : e ∈ N) (hh : H ∈ N) : point e H ∈ N :=
  pairSep_mem (by zfdef) omega_mem (zfNat_mem 2)

omit hsub [TransitiveModel N] in
theorem segment (hi : i ∈ H) : apply e i ⊆ point e H := by
  intro z hz
  obtain ⟨l, hl, hf⟩ := mem_finSeqs.mp (apply_mem_codomain h.func (hh.sub hi))
  obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
  exact pair_mem_pairSep.mpr
    ⟨isOrdinal_omega.isTransitive _ hl hn, hb, i, hi, hz⟩

theorem point_func : ZFSet.IsFunc ZFSet.omega (zfNat 2) (point e H) := by
  constructor
  · intro z hz
    obtain ⟨n, hn, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hb⟩
  intro n hn
  obtain ⟨i, hi, hi'⟩ := above h hsub hh hn
  obtain ⟨b, hb⟩ := mem_dom.mp hi'
  refine ⟨b, segment h hh hi hb, fun b' hb' ↦ ?_⟩
  obtain ⟨-, -, j, hj, hbj⟩ := pair_mem_pairSep.mp hb'
  obtain ⟨k, hk, hki, hkj⟩ := hh.dir i hi j hj
  have hf := isFunction_of_isFunc (h.binary (apply_mem_codomain h.func (hh.sub hk)))
  exact (apply_eq_of_mem hf ((pair_order.mp hkj).2.2 hbj)).symm.trans
    (apply_eq_of_mem hf ((pair_order.mp hki).2.2 hb))

theorem escapes {x : ZFSet.{u}} (hT : x ∈ N) (ht : IsNowhereDenseTree x) :
    ¬ InTreeBody (point e H) x := by
  obtain ⟨i, hi, hix⟩ := meets h hsub hh (Q := fun t ↦ t ∉ x) (by zfdef) ht.2
  exact fun h' ↦ hix (h' _ (apply_mem_codomain h.func (hh.sub hi)) (segment h hh hi))

end TopologyByExample.Forcing.DiagonalQ.Coin
