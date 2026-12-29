/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Chain
public import TopologyByExample.Forcing.NoNewReals.MixName

/-!
# Master conditions over chains of models

At a successor in a countable support iteration, the models in a chain
lift to models in the intermediate extension. Given a condition seen by
all of them, one name can be chosen for a stronger condition generic over
the whole chain. Only the existence argument depends on the iterand.

This file was written by Codex (OpenAI's AI model), adapting work by Claude (Anthropic's AI model),
working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel

/-- The two properties of a stage used in extending a condition over a chain.
Antisymmetry lets a model recognise the value of a locally determined name. -/
structure ChainProper {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) : Prop where
  antisymm : ∀ x y, Q.Le x y → Q.Le y x → x = y
  master : ∀ {θ T p}, IsChain V θ T → (∃ N, N ∈ T) → (∀ N ∈ T, Q.P ∈ N) →
    p ∈ Q.P → (∀ N ∈ T, p ∈ N) → ∃ q, Q.Le q p ∧ ∀ N ∈ T, IsNGenericIn V Q N q

/-- The bounded formula of the two-step iteration, with the carrier and order as arguments. -/
private def GenericCode (A L N x : ZFSet.{u}) : Prop :=
  x ∈ A ∧ ∀ D ∈ N, (D ⊆ A ∧ ∀ u ∈ A, ∃ d ∈ D, ZFSet.pair d u ∈ L) →
    ∀ v ∈ A, ZFSet.pair v x ∈ L →
      ∃ a ∈ D, a ∈ N ∧ ∃ w ∈ A, ZFSet.pair w v ∈ L ∧ ZFSet.pair w a ∈ L

private theorem genericCode_iff {V : Set ZFSet.{u}} [TransitiveModel V] (P : ForcingPoset V)
    {N x : ZFSet.{u}} : GenericCode P.P P.le N x ↔ IsNGenericIn V P N x := by
  refine and_congr_right fun _ ↦ ⟨?_, ?_⟩
  · intro h D hd hsub hden v hv
    obtain ⟨a, ha, ha', hc⟩ := h D hd ⟨hsub, hden⟩ v (ForcingPoset.Le.mem_left hv) hv
    exact ⟨a, ZFSet.mem_inter.mpr ⟨ha, ha'⟩, hc⟩
  rintro h D hd ⟨hsub, hden⟩ v _ hv
  obtain ⟨a, ha, hc⟩ := h D hd hsub hden v hv
  exact ⟨a, (ZFSet.mem_inter.mp ha).1, (ZFSet.mem_inter.mp ha).2, hc⟩

/-- Uniformly name a condition below the given entry that is generic over every
model in the family. The family itself may depend on the first generic. -/
theorem exists_master_name {M : CTM.{u}} {P : ForcingPoset M.carrier}
    (Q : ForcedPosetData M P) {Y e q : ZFSet.{u}} (hY : Y ∈ M.carrier)
    (hYn : IsName P.P Y) (he : e ∈ Q.B) (hq : q ∈ P.P)
    (h : ∀ G (hG : IsGeneric P G), q ∈ G → ∃ y, (Q.eval hG).Le y (val G e) ∧
      ∀ N ∈ val G Y, IsNGenericIn (M.extend P hG).carrier (Q.eval hG) N y) :
    ∃ σ ∈ Q.B, ForcesMem P q σ Q.qP ∧ ForcesMem P q (opairName P.one σ e) Q.qLe ∧
      ∀ G (hG : IsGeneric P G), q ∈ G → ∀ N ∈ val G Y,
        IsNGenericIn (M.extend P hG).carrier (Q.eval hG) N (val G σ) := by
  have hR : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      (∀ N ∈ ρ 3, GenericCode (ρ 1) (ρ 2) N (ρ 0)) ∧ ZFSet.pair (ρ 0) (ρ 4) ∈ ρ 2 :=
    (PureDelta0.ball 3 (pureDelta0_isNGeneric.reindex
      (fun | 0 => 2 | 1 => 3 | 2 => 0 | _ => 1))).and (PureDelta0.pair_mem 0 4 2)
  have hgiff {G} (hG : IsGeneric P G) {N x} :
      GenericCode (val G Q.qP) (val G Q.qLe) N x ↔
        IsNGenericIn (M.extend P hG).carrier (Q.eval hG) N x := by
    rw [← Q.eval_P hG, ← Q.eval_le hG]
    exact genericCode_iff _
  have heM := trans Q.B_mem he
  obtain ⟨σ, hσ, hσf, hσR⟩ := exists_mix_name Q hR [Q.qP, Q.qLe, Y, e]
    (by simp [Q.Q_P_mem, Q.Q_le_mem, hY, heM])
    (by simp [Q.Q_P_name, Q.Q_le_name, hYn, Q.B_names _ he]) hq fun G hG hqG ↦ by
      obtain ⟨y, hle, hg⟩ := h G hG hqG
      refine ⟨y, hle.mem_left, fun N hN ↦ (hgiff hG).mpr (hg N hN), ?_⟩
      rwa [ForcingPoset.Le, Q.eval_le hG] at hle
  refine ⟨σ, hσ, hσf, ?_, fun G hG hqG N hN ↦
    (hgiff hG).mp ((hσR G hG hqG).1 N hN)⟩
  refine (forcesMem_iff_forall_generic M P hq (opairName_mem P.one_mem
    (trans Q.B_mem hσ) heM) Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names _ hσ)
      (Q.B_names _ he)) Q.Q_le_name).mpr fun G hG hqG ↦ ?_
  rw [val_opairName hG.one_mem]
  exact (hσR G hG hqG).2

end TopologyByExample.Forcing.NoNewReals
