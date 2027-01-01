/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestSystems.Acceleration
public import TopologyByExample.Forcing.ForestSystems.PartitionOrder
public import TopologyByExample.Forcing.ForestSystems.PartitionDecision
public import TopologyByExample.Forcing.PartitionTight.Fusion
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Finite predense families for the fusion orders

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel CccPrecaliber PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T R p q h E F a b x y : ZFSet.{u}} {j : ℕ}

variable {L : ZFSet.{u}}

/-- Every finite predense family can be indexed by its own members. The indices
are only used to package the family, and need not belong to a fixed submodel. -/
theorem exists_fusing_sysPoset (ht : IsThinTree V T R) (hne : ∃ x, x ∈ T)
    (hL : L ∈ V) (hord : ∀ (n : ℕ) q p, ZFSet.pair (zfNat n) (ZFSet.pair q p) ∈ L ↔
      q ∈ conds V T R ∧ p ∈ conds V T R ∧ Strong T R n q p) :
    ∃ K I, PartitionTight.Fusing V (sysPoset ht.mem ht.rel_mem) L K I := by
  let P := conds V T R
  let K := ZFSet.pairSep (fun t z ↦ ∃ q, z = ZFSet.pair t q) P (ZFSet.prod P P)
  refine ⟨K, P, fusing_of_strong ht.mem ht.rel_mem hL hord ?_ ?_⟩
  · intro D hDV hD hopen p hp hdense n
    obtain ⟨hpV, hps⟩ := (mem_conds ht.mem).mp hp
    obtain ⟨k, hk, hn⟩ := hps.exists_normFrom (3 ^ (n + 2)) (n + 1)
    obtain ⟨q, hq, hb, ha, hqn, H, hH, hHD, hpre⟩ :=
      exists_finite_predense_above_level ht hne hp n k hn hDV hD
        (fun d hd r hr hr' ↦ hopen d hd r (sysPoset_le.mpr ⟨hr, hD hd, hr'⟩))
        (fun r hr hr' ↦ by
          obtain ⟨d, hd, hdr⟩ := hdense r (sysPoset_le.mpr ⟨hr, hp, hr'⟩)
          exact ⟨d, hd, (sysPoset_le.mp hdr).2.2⟩)
    obtain ⟨hqV, hqs⟩ := (mem_conds ht.mem).mp hq
    obtain ⟨r, hrV, hrs, hrq, hag, hcov, hrn⟩ :=
      exists_acceleration ht.mem hpV hqV hps hqs hb ha hqn
    have hr := (mem_conds ht.mem).mpr ⟨hrV, hrs⟩
    have hpow : n ≤ 3 ^ (n + 2) := (Nat.le_add_right n 2).trans
      ((Nat.le_add_right _ _).trans (sum_three_pow (n + 2)))
    refine ⟨r, hr, ⟨k, hk, hrq.trans hb, hag, hcov, hn.mono hpow le_rfl, hrn⟩,
      {d | d ∈ H}, ((mem_fin (conds_mem ht.mem ht.rel_mem)).mp hH).2, ?_, ?_⟩
    · intro d hd
      have hdP := hD (hHD hd)
      exact ⟨hHD hd, d, hdP, pair_mem_sep₂.mpr
        ⟨hdP, ZFSet.pair_mem_prod.mpr ⟨hdP, hr⟩, r, rfl⟩⟩
    · intro s hs
      obtain ⟨hs, -, hsr⟩ := sysPoset_le.mp hs
      obtain ⟨d, hd, w, hw, hws, hwd⟩ := hpre s hs (hsr.trans hrq)
      exact ⟨d, hd, w, sysPoset_le.mpr ⟨hw, hs, hws⟩, sysPoset_le.mpr ⟨hw, hD (hHD hd), hwd⟩⟩
  · intro t d d' q hd hd'
    obtain ⟨_, _, _, h⟩ := pair_mem_sep₂.mp hd
    obtain ⟨_, _, _, h'⟩ := pair_mem_sep₂.mp hd'
    exact (ZFSet.pair_inj.mp h).1.trans (ZFSet.pair_inj.mp h').1.symm

assert_standard_axioms exists_fusing_sysPoset

end TopologyByExample.Forcing.CompactLSpaces
