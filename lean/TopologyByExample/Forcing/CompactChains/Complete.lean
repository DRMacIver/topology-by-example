/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Action
public import TopologyByExample.Forcing.CompactChains.Limit
import TopologyByExample.Forcing.TreePoset.Fusion

/-!
# Completing all the tasks of a chain

A run meets the earlier models and the dense sets of the last model,
if there is one. Every promise is treated, so the run has a common
extension reaching the entire chain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Chains

open PointProduct.Single (Total masters union_countable)
open FarRelationRows TransitiveModel TreePoset PPointLimit NoNewReals

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k I θ T p O b γ : ZFSet.{u}}
variable (S : PointSetting V R k I)

include S

/-- A condition reaching every task reaches every model. -/
theorem all_models (hT : IsChain V θ T) {q : ZFSet.{u}} (hq : q ∈ S.poset.P)
    (h : ∀ z ∈ ZFSet.sUnion T, ∃ r, Done S.poset.P S.poset.le T z r ∧ S.poset.Le q r) :
    q ∈ masters S.poset.P S.poset.le T := by
  refine ZFSet.mem_sep.mpr ⟨hq, fun K hK ↦ ?_⟩
  by_cases hk : K ∈ ZFSet.sUnion T
  · obtain ⟨r, hr, hl⟩ := h K hk
    exact (hr.1 hK).mono hl
  intro D hD hs hd
  obtain ⟨r, hr, hl⟩ := h D (ZFSet.mem_sUnion.mpr ⟨K, hK, hD⟩)
  obtain ⟨d, hd, hdu, hdr⟩ := hr.2 hs hd
  obtain ⟨L, hL, hdL⟩ := ZFSet.mem_sUnion.mp hdu
  refine ⟨d, hd, ?_, hl.trans hdr⟩
  rcases hT.total K hK L hL with h | rfl | h
  exacts [(hk (ZFSet.mem_sUnion.mpr ⟨L, hL, h⟩)).elim, hdL, hT.subset hL hK h hdL]

/-- Finish all the remaining tasks while adding points in one fixed set
which is good and already separated from a level. -/
theorem complete (hT : IsChain V θ T) (hF : NoFree V R) (hC : Close V R k I)
    (ha : Advances S T) (hp : Ready S.poset.P S.poset.le T p)
    (h0 : ∅ ∈ Model.height V (ZFSet.sUnion T)) (hO : O ∈ realsIn V)
    (hg : Good V R k I (Model.height V (ZFSet.sUnion T)) O)
    (hb : b ∈ realsIn V) (hOb : Far R O b)
    (hγ : γ ∈ aleph1In V) (hγb : Within V k I γ b) :
    ∃ q ∈ masters S.poset.P S.poset.le T, S.poset.Le q p ∧ Adds k q p O := by
  obtain ⟨F, hFV, -, s, v, hran, hs, hs₀, hstep, hv⟩ := exists_run (states_mem S hT.mem)
    (mem_states.mpr ⟨hp.1, hO, hp, hg⟩) (sUnion_mem hT.mem) (union_countable hT) hp.2.1
    (definable_action S hT.mem) fun _ hz _ hx ↦ exists_action S hT hF hC ha h0 hz hx
  have hc (n) : ∃ r W, s n = ZFSet.pair r W ∧ Ready S.poset.P S.poset.le T r ∧
      W ∈ realsIn V := by
    obtain ⟨r, -, W, hW, he, hr, -⟩ := ZFSet.mem_pairSep.mp (hs n)
    exact ⟨r, W, he, hr, hW⟩
  choose P U he hready hur using hc
  simp only [Action, he, fst_pair, snd_pair] at hstep
  obtain ⟨hp₀, hu₀⟩ := ZFSet.pair_inj.mp ((he 0).symm.trans hs₀)
  have hpc (n) := (hready n).1
  have hpu (n) := (hready n).2.1
  have hle {m n : ℕ} (hmn : m ≤ n) : S.poset.Le (P n) (P m) := by
    induction n, hmn using Nat.le_induction with
    | base => exact .refl (hpc _)
    | succ n _ ih => exact ForcingPoset.Le.trans (hstep n).1.2.2.1 ih
  have hsub {m n : ℕ} (hmn : m ≤ n) : U n ⊆ U m := by
    induction n, hmn using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ n _ ih => exact fun _ h ↦ ih ((hstep n).2.1 h)
  have hnew {m n : ℕ} (hmn : m ≤ n) : Adds k (P n) (P m) (U m) := by
    induction n, hmn using Nat.le_induction with
    | base => exact fun _ h h' ↦ (h' h).elim
    | succ n hmn ih =>
      exact add_trans ih fun ξ hξ hn ↦ S.up ((hstep n).1.2.2.2 ξ hξ hn) (hur m) (hsub hmn)
  have hsep : Separates V R k I P :=
    ⟨0, O, hO, b, hb, hOb, γ, hγ, hγb, fun _ h ↦ hu₀ ▸ hnew h⟩
  have hsat : Satisfies V k P := by
    intro n f hf
    obtain ⟨m, hnm, hvm⟩ := hv _ (((parts S hT (hpc n) (hpu n)).2.2 f hf).2) n
    have hk := (hstep m).2.2 (P n) (hpc n) f hf hvm (hle hnm.le)
    refine Often.mono hk fun _ _ _ hW ⟨ha, hb⟩ ↦ ⟨hW, fun j _ ξ hξ hn ↦ ?_⟩
    by_cases hm : ξ ∈ sup (P (m + 1))
    · exact ha ξ hm hn
    · have hi := le_max_left (m + 1) j
      have he' := (S.le_iff.mp (hle (le_max_right (m + 1) j))).2.2.1 hξ
      have hξ₁ := ((mem_ctbl aleph1In_mem).mp (mem_conds (hpc j)).1).2.1 hξ
      exact hb ξ hξ₁ ((S.le_iff.mp (hle hi)).2.2.2.2.1 ξ he' hm) (hnew hi ξ he' hm)
  let W := ZFSet.sep (fun q ↦ ∃ x ∈ ran F, q = fst x) S.poset.P
  have hr := ran_mem hFV
  have hW : W ∈ V := sep_mem_of_definable
    (by zfdef [definable_fst]) S.poset.P_mem
  have hrange (q) : q ∈ W ↔ ∃ n, q = P n := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, x, hx, rfl⟩
      obtain ⟨n, rfl⟩ := (hran _).mp hx
      exact ⟨n, by rw [he, fst_pair]⟩
    · rintro ⟨n, rfl⟩
      exact ⟨hpc n, _, (hran _).mpr ⟨n, rfl⟩, by rw [he, fst_pair]⟩
  obtain ⟨q, hq, hqs⟩ := exists_lower S hT hpc hpu (fun _ _ ↦ hle) hW hrange hsep hsat
  refine ⟨q, all_models S hT (hq 0).mem_left (fun z hz ↦ ?_), hp₀ ▸ hq 0, ?_⟩
  · obtain ⟨m, -, hm⟩ := hv z hz 0
    exact ⟨_, hm ▸ (hstep m).1.2.1, hq (m + 1)⟩
  · intro ξ hξ hn
    obtain ⟨m, hm⟩ := (hqs ξ).mp hξ
    exact hu₀ ▸ hnew (Nat.zero_le m) ξ hm (hp₀ ▸ hn)

end TopologyByExample.Forcing.CompactPoints.Chains
