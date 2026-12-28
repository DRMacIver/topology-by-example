/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Masters.Prune
public import TopologyByExample.Forcing.Capture.Mixed.Pictures.Packets
public import TopologyByExample.Forcing.Capture.Mixed.Pictures.Transfer
public import TopologyByExample.Forcing.Capture.Mixed.Twins.Paths
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Model.Elements

/-!
# Transfer of finite reservations

A possible realization may have extra nodes at the inner height.
Their restrictions to all smaller levels live in the inner model,
so the same functions are branches in every other realization.
Finite protections against such paths are invariant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset
open NoNewReals (Base Suits MeetsDense Agree names mem_names Ev EvR evR_iff pureDelta0_evR)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {B C F H K N : ZFSet.{u}}
  {a b c d g s t u x y γ θ θ' τ σ : ZFSet.{u}}
  {G G' : Set ZFSet.{u}}

namespace Scope

variable (S : Scope P C θ θ' K N g)

include S

/-- The pool of possible paths at the inner height. -/
abbrev paths (hg : Suits P K N g G) :=
  branches (world hg) (S.labels hg) (genericSubmodel P K G)

/-- This pool belongs to the extension. -/
theorem paths_mem (hg : Suits P K N g G) : S.paths hg ∈ world hg :=
  branches_mem (S.sound _ hg.generic).mem (S.model hg)

variable (hg : Suits P K N g G) (hg' : Suits P K N g G')
include hg hg'

/-- A labelled node at the critical height gives a path in the other picture. -/
theorem path (hσ : σ ∈ names P K) (hp : val G σ ∈ (S.order hg).P)
    (hτ : τ ∈ names P K) (ht : val G τ ∈ S.labels hg)
    (hx : x ∈ val G τ) (hl : Lev (ZFSet.pair (val G τ) x) (Model.height M.carrier K)) :
    ZFSet.pair (val G' τ) x ∈ S.paths hg' := by
  have ht' := (S.target_iff hg hg' hσ hp hτ).mp ht
  have ht₀ := (S.sound _ hg.generic).trees ht
  have hbp : x ∈ binPairs (world hg') := by
    have hA {V : Set ZFSet.{u}} [TransitiveModel V] :
        ZFSet.prod (aleph1In V) (zfNat.{u} 2) ∈ V := prod_mem aleph1In_mem (zfNat_mem 2)
    obtain ⟨h, h'⟩ := (mem_powersetIn hA).mp (old_sequence (S.quiet _ hg.generic) ht₀ hx)
    refine (mem_powersetIn hA).mpr ⟨(S.quiet _ hg'.generic).sub h, ?_⟩
    rwa [(S.quiet _ hg'.generic).aleph1]
  rw [← S.height hg] at hl
  obtain ⟨_, _, he, -, hf, hd, hb⟩ := isBranch_of_node (S.model hg).height_mem
    (pair_mem_nodes.mpr ⟨ht₀, hx⟩) hl
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  refine mem_branches.mpr ⟨_, ht', value hg' hτ, _, hbp, rfl, _, _, rfl,
    (S.sound _ hg'.generic).trees ht', hf, hd.trans ((S.height hg).trans (S.height hg').symm), ?_⟩
  rw [S.height hg', ← S.height hg]
  intro γ hγ
  obtain ⟨y, hy, hyd, hyx⟩ := hb _ hγ
  have hyk := level_subset (S.model hg) ht₀ (value hg hτ) hy
    (hyd.symm ▸ (ZFSet.mem_inter.mp hγ).1)
  have hy₀ := S.inner.ground hg.generic hg.first hyk S.inner.pairs
    (old_sequence (S.quiet _ hg.generic) ht₀ hy)
  exact ⟨_, (S.tree_iff hg hg' hτ hy₀).mp hy, hyd, hyx⟩

/-- A packet avoiding all marks in one picture also avoids them in the other. -/
theorem clear (hσ : σ ∈ names P K) (hp : val G σ ∈ (S.order hg).P)
    (hb : B ∈ codes P K) (he : Ev G B s) (he' : Ev G' B t)
    (hc : Clear (val G σ) s) : Clear (val G' σ) t := by
  have hp' := (S.condition_iff hg hg' hσ).mp hp
  obtain ⟨a, F, ha⟩ := unpack hp
  obtain ⟨b, H, hb'⟩ := unpack hp'
  have hk := value hg' hσ
  rw [hb'] at hp' hk ⊢
  rw [ha, clear_pack] at hc
  apply clear_pack.mpr
  intro d hd c hcb hle
  obtain ⟨τ, x, hx, rfl⟩ := (he' _).mp hd
  have hτ := (ZFSet.pair_mem_prod.mp (S.code_sub hb hx)).1
  obtain ⟨_, y, rfl, _, _, h, rfl, hyx⟩ := hle
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  have hm := (pack_mem (S.sound _ hg'.generic).mem).mp hp'
  have hy := (S.node hg' (hm.nodes hcb) (hm.model_marks (S.model hg') hk hcb)).2
  have hh := S.marked_iff hg hg' hσ hτ hy
  rw [ha, hb', marked_pack, marked_pack] at hh
  exact hc _ ((he _).mpr ⟨_, _, hx, rfl⟩) _ (hh.mpr hcb) (nodeLe_pair.mpr ⟨rfl, hyx⟩)

/-- Realize a critical packet as finite protected paths in the other picture. -/
theorem guard (hσ : σ ∈ names P K) (hp : val G σ ∈ (S.order hg).P)
    (hb : B ∈ codes P K) (he : Ev G B s) (hw : Within (S.labels hg) s)
    (hl : Level s (Model.height M.carrier K)) (hc : Clear (val G σ) s) :
    ∃ t ∈ finSubsetsIn (world hg') (S.paths hg'), Ev G' B t ∧ Clear (val G' σ) t := by
  obtain ⟨t, he', hf⟩ := S.decode hg' hb
  refine ⟨_, (mem_finSubsetsIn_iff (S.paths_mem hg')).mpr ⟨?_, hf⟩,
    he', S.clear hg hg' hσ hp hb he he' hc⟩
  intro d hd
  obtain ⟨τ, x, hx, rfl⟩ := (he' _).mp hd
  have hs := (he _).mpr ⟨_, _, hx, rfl⟩
  obtain ⟨_, ht, _, hx', h⟩ := hw _ hs
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  exact S.path hg hg' hσ hp (ZFSet.pair_mem_prod.mp (S.code_sub hb hx)).1 ht hx' (hl _ hs)

end Scope

end TopologyByExample.Forcing.CaptureMarks
