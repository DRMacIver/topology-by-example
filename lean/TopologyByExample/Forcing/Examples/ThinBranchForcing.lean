/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.ThinBranchMarks
public import TopologyByExample.Forcing.Proper.Basic

/-!
# Reading a putative injection by its name

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.ThinBranch

variable {M : CTM.{0}} (p : ForcingPoset M.carrier) {G : Set ZFSet.{0}}
  {I D τ : ZFSet.{0}}

/-- The ground-model relation recording forced assignments to a checked pair. -/
theorem assignment_relation (hd : D ∈ M.carrier) (hi : I ∈ M.carrier)
    (ht : τ ∈ M.carrier) :
    ∃ Z ∈ M.carrier, ∀ q ∈ p.P, ∀ b ∈ D, ∀ i ∈ I, Assign Z q b i ↔
      ForcesMem p q (opairName p.one (check p.one b) (check p.one i)) τ := by
  let H (q x : ZFSet.{0}) := ∃ b ∈ D, ∃ i ∈ I, x = ZFSet.pair b i ∧
    ForcesMem p q (opairName p.one (check p.one b) (check p.one i)) τ
  have hdef : Definable2 M.carrier H :=
    DefinablePred.bex_const TransitiveModel.trans hd
      (DefinablePred.bex_const TransitiveModel.trans hi
        ((Delta0Pred.isPair TransitiveModel.trans nonempty 1 0 3).toDefinable.and
          ((definable3_forcesPairMem_public p ht).reindex
            (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n))))
  refine ⟨_, pairSep_mem hdef p.P_mem (prod_mem hd hi), ?_⟩
  intro q hq b hb i hi'
  unfold Assign
  rw [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨x, _, y, _, he, b', _, i', _, hey, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hey
    exact h
  exact fun h => ⟨q, hq, _, ZFSet.pair_mem_prod.mpr ⟨hb, hi'⟩, rfl, b, hb, i, hi', rfl, h⟩

theorem pair_truth (hG : IsGeneric p G) (ht : τ ∈ M.carrier) (hn : IsName p.P τ)
    {b i : ZFSet.{0}} (hb : b ∈ M.carrier) (hi : i ∈ M.carrier) :
    ZFSet.pair b i ∈ val G τ ↔
      ∃ q ∈ G, ForcesMem p q (opairName p.one (check p.one b) (check p.one i)) τ := by
  have h := truth_mem hG
    (opairName_mem p.one_mem (check_mem p.one_mem hb) (check_mem p.one_mem hi)) ht
    (isName_opairName p.one_mem_P (isName_check p.one_mem_P b) (isName_check p.one_mem_P i)) hn
  rw [val_opairName hG.one_mem, val_check hG.one_mem, val_check hG.one_mem] at h
  exact h

end TopologyByExample.Forcing.ThinBranch
