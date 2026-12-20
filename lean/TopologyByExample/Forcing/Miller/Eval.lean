/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Stage

/-!
# Evaluation of the Miller iterand

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable (M : CTM.{u}) (P : ForcingPoset M.carrier) (ho : P.one = ∅)
  {G : Set ZFSet.{u}} (hG : IsGeneric P G)

include ho

theorem isName_millerStageQP : IsName P.P (millerStageQP M.carrier P.P P.le) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨τ, hτ, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ⟨τ, p, rfl, hp, isName_of_mem_laverNiceB P ho hτ⟩

theorem isName_millerStageQle : IsName P.P (millerStageQle M.carrier P.P P.le) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨σ, hs, τ, ht, p, hp, rfl, -⟩ := (mem_millerStageQle P.P_mem P.le_mem).mp hz
  exact ⟨_, p, rfl, hp, isName_opairName (ho ▸ P.one_mem_P)
    (isName_of_mem_laverNiceB P ho hs) (isName_of_mem_laverNiceB P ho ht)⟩

include hG

/-- Every Miller tree of the extension is represented in the pool. -/
theorem exists_niceName_miller {T : ZFSet.{u}} (hT : IsMillerTree (M.extend P hG).carrier T) :
    ∃ τ ∈ laverNiceB M.carrier P.P P.le, val G τ = T := by
  obtain ⟨σ, hm, hn, rfl⟩ := hT.1
  obtain ⟨τ, ht, hv⟩ := exists_laverNiceB_equiv M P ho hm hn
  refine ⟨τ, ht, (hv G hG).trans (ZFSet.ext fun _ ↦ ?_)⟩
  rw [ZFSet.mem_inter]
  exact ⟨And.left, fun hx ↦ ⟨hx, hT.2.1 hx⟩⟩

theorem millerForcesLe_iff_nice {σ τ : ZFSet.{u}} (hs : σ ∈ laverNiceB M.carrier P.P P.le)
    (ht : τ ∈ laverNiceB M.carrier P.P P.le) :
    (∃ p ∈ G, MillerForcesLe M.carrier P.P P.le p σ τ) ↔
      (millerPoset (M.extend P hG).carrier).Le (val G σ) (val G τ) :=
  millerForcesLe_iff M P ho hG ((mem_laverNiceB P.P_mem).mp hs).1
    ((mem_laverNiceB P.P_mem).mp ht).1 (isName_of_mem_laverNiceB P ho hs)
    (isName_of_mem_laverNiceB P ho ht)

theorem val_millerStageQP :
    val G (millerStageQP M.carrier P.P P.le) = millerP (M.extend P hG).carrier := by
  ext T
  rw [mem_val, mem_millerP]
  constructor
  · rintro ⟨τ, p, hp, hg, rfl⟩
    obtain ⟨σ, hs, q, -, he, hf⟩ := ZFSet.mem_pairSep.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (millerPoset_le_iff.mp ((millerForcesLe_iff_nice M P ho hG hs hs).mp
      ⟨p, hg, hf⟩)).1
  · intro h
    obtain ⟨τ, ht, rfl⟩ := exists_niceName_miller M P ho hG h
    obtain ⟨p, hg, hf⟩ := (millerForcesLe_iff_nice M P ho hG ht ht).mpr
      (millerPoset_le_iff.mpr ⟨h, h, fun _ hx ↦ hx⟩)
    exact ⟨τ, p, ZFSet.mem_pairSep.mpr ⟨τ, ht, p, hG.subset hg, rfl, hf⟩, hg, rfl⟩

theorem val_millerStageQle :
    val G (millerStageQle M.carrier P.P P.le) = millerLe (M.extend P hG).carrier := by
  have he : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  ext z
  rw [mem_val]
  constructor
  · rintro ⟨op, p, hp, hg, rfl⟩
    obtain ⟨σ, hs, τ, ht, q, -, h, hf⟩ := (mem_millerStageQle P.P_mem P.le_mem).mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    rw [val_opairName he]
    exact (millerForcesLe_iff_nice M P ho hG hs ht).mp ⟨p, hg, hf⟩
  · intro hz
    obtain ⟨-, S, T, rfl, -⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨hS, hT, -⟩ := mem_millerLe.mp hz
    obtain ⟨σ, hs, rfl⟩ := exists_niceName_miller M P ho hG hS
    obtain ⟨τ, ht, rfl⟩ := exists_niceName_miller M P ho hG hT
    obtain ⟨p, hg, hf⟩ := (millerForcesLe_iff_nice M P ho hG hs ht).mpr hz
    exact ⟨_, p, (mem_millerStageQle P.P_mem P.le_mem).mpr
      ⟨σ, hs, τ, ht, p, hG.subset hg, rfl, hf⟩, hg, val_opairName he⟩

end TopologyByExample.Forcing
