/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinFree.Countable.SuccessorTransfer
public import TopologyByExample.Forcing.SouslinFree.Countable.SuccessorTable
public import TopologyByExample.Forcing.SouslinFree.Countable.GuardStage
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Lifting the hitting and master properties through a successor stage

The positive membership table from the prefix still reads the same name.
Pulling back a successor table, finding a hit and inserting the resulting
condition witnesses the joint density requirement for this table.

On branches where the prescribed continuation can be used, the prefix
comparison and the iterand comparison together give the full comparison.

The argument adapts the proof for the hitting sets of the Laver model written by Codex
(OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RowHitting.Successor

open TransitiveModel PPointLimit
open LaverHitting (reads_later positive_mem pair_positive)
open LaverHitting.Successor (stage steps project insert_le)

variable {M : CTM.{u}} {κ γ : ZFSet.{u}} (spec : CSIterSpec M κ) (hγ : γ ∈ κ)
  (hγ1 : insert γ γ ∈ insert κ κ) {θ N q S T H E ε β p r : ZFSet.{u}}

theorem hit (h : Model M.carrier θ N)
    (hp : powersetIn M.carrier (P spec hγ1).P ∈ heredCardLtIn M.carrier θ)
    (hgn : γ ∈ N) (ha : (P spec hγ1).P ∈ N) (hl : (P spec hγ1).le ∈ N)
    (hb : (steps spec hγ).P ∈ N) (hh : H ∈ M.carrier) (hn : IsName (stage spec hγ).P H)
    (hE : Rows spec (ZFSet.mem_insert_of_mem κ hγ) N E)
    (hP : (stage spec hγ).P ∈ N) (hPl : (stage spec hγ).le ∈ N)
    (hε : ∀ K, IsGeneric (stage spec hγ) K → ∀ m ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega,
      ZFSet.pair m i ∈ val K ε ↔ ∃ c ∈ K, ZFSet.pair c (ZFSet.pair m i) ∈ E)
    (hpair : ZFSet.pair q S ∈ (steps spec hγ).P)
    (hg : ∀ K (hk : IsGeneric (stage spec hγ) K), q ∈ K →
      Good ((csIterStageQ M spec hγ).eval hk) (genericSubmodel (stage spec hγ) N K)
        (val K S) (val K T) (val K H) (val K ε)) :
    HitAt M (P spec hγ1) N E H (insert (ZFSet.pair γ S) q) := by
  have hsub : γ ⊆ insert γ γ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have ho : (stage spec hγ).one ∈ N :=
    elemSubmodel_empty_mem h.mem h.regular h.omega h.elem.2.2 ⟨_, ha⟩
  have hE' := hE.later hγ1 hsub
  refine Guard.hitAt ?_ h hp ha hl rfl hE.mem hE'.full hE'.sub (positive_mem (stage spec hγ) hh)
    (reads_later hsub hh hn)
  intro D hd hu v _ hv
  obtain ⟨F, hf, hs, hfu, hfi⟩ := pullback spec hγ hγ1 h hgn ha hb hd hE hu
  obtain ⟨hle, he⟩ := project spec hγ hγ1 hv hpair
  obtain ⟨u, σ, a, b, i, huv, hua, hif, hui⟩ :=
    transfer (csIterStageQ M spec hγ) h ho hb hP hPl hE.mem hε hf hs hfu hh hn hg hle
  have hv' := insert_le spec hγ hγ1 huv
  rw [he] at hv'
  have ha' := insert_le spec hγ hγ1 hua
  have hr := (csIter_succ_insert spec hγ hγ1 huv.mem_left).2.1
  have hl' := csIter_le_restrict_self spec (ZFSet.mem_insert_of_mem _ hγ) hγ1 hsub hv'.mem_left
  rw [hr] at hl'
  exact ⟨_, hv'.mem_left, hv', _, ha'.mem_right, _, hl'.mem_right, i,
    (pair_positive.mp hui).2.1, ha', hl', hfi a b i hif, hui⟩

theorem master (h : Model M.carrier θ N) (hgn : γ ∈ N) (hb : (steps spec hγ).P ∈ N)
    (hβ : β ∈ insert κ κ) (hbg : β ⊆ γ) (hp : p ∈ (P spec hγ1).P)
    (hm : Master (stage spec hγ) N β r (restrict p γ) q)
    (ht : γ ∈ dom p → T = apply p γ) (hpair : ZFSet.pair q S ∈ (steps spec hγ).P)
    (hgen : IsNGenericIn M.carrier (steps spec hγ) N (ZFSet.pair q S))
    (hg : ∀ K (hk : IsGeneric (stage spec hγ) K), q ∈ K →
      Good ((csIterStageQ M spec hγ).eval hk) (genericSubmodel (stage spec hγ) N K)
        (val K S) (val K T) (val K H) (val K ε)) :
    Master (P spec hγ1) N β r p (insert (ZFSet.pair γ S) q) := by
  have hi := ZFSet.mem_insert_of_mem κ hγ
  obtain ⟨-, hr, he⟩ := csIter_succ_insert spec hγ hγ1 hpair
  refine ⟨by rw [← restrict_restrict_of_subset hbg, hr, hm.1],
    csIter_succ_isNGeneric_of_twoStep spec h.mem h.regular h.omega hγ hγ1 h.elem hgn hb
      hpair hgen, fun v hv hve hvp ↦ ?_⟩
  have hvq := csIter_le_restrict spec hi hγ1 hve
  rw [hr] at hvq
  have hvβ := proj_le hi hvp (lift_le hi hbg (ForcingPoset.Le.refl (res_mem hβ hp))).mem_left
  have hvc := hm.2.2 _ hvq.mem_left hvq (by rwa [restrict_restrict_of_subset hbg])
  refine le_of_tail hv hp hvc ?_
  intro δ hd hn hδ _ K hk hvk
  have heq : δ = γ := (ZFSet.mem_insert_iff.mp hd).resolve_right hn
  subst δ
  obtain ⟨hdv, hlev⟩ := eval_le hve hd (mem_dom.mpr ⟨S, ZFSet.mem_insert _ _⟩) hk hvk
  rw [he] at hlev
  have hqk := hk.upward hvk hvq.mem_right hvq
  have hpk := hk.upward hvk hvc.mem_right hvc
  have hs := (hg K hk hqk).2.1
  rw [ht hδ] at hs
  refine ⟨hdv, hlev.trans (hs ?_)⟩
  let Q := csIterStageQ M spec hγ
  obtain ⟨ha, hf⟩ := ((mem_csIterP spec hγ1).mp hp).2.2.2.2 γ hd hδ
  rw [Q.eval_P hk]
  exact (truth_mem hk (trans Q.B_mem ha) Q.Q_P_mem (Q.B_names _ ha) Q.Q_P_name).mpr
    ⟨_, hpk, hf⟩

end TopologyByExample.Forcing.RowHitting.Successor
