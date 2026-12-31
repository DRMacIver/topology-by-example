/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderRows.Commitments
public import TopologyByExample.Forcing.NoNewReals.TreeChain

/-!
# The ladder poset over a chain with no last model

A partial construction in the union of the models is already generic for
all models it does not belong to. The next step can thus be performed in
a single later model, reserving finitely many values at the limit ladder.

This file was written by Codex (OpenAI's AI model), adapting work by Claude (Anthropic's AI model),
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LadderPoset

open TransitiveModel PPointLimit NoNewReals

variable {V : Set ZFSet.{u}} [TransitiveModel V] {E L T p t θ : ZFSet.{u}}

private theorem definable_respects (ht : t ∈ V) : Definable1 V (fun p ↦ Respects p t) :=
  ((PureDelta0.ball_pair_mem 1 (.ball_pair 0
    ((pureDelta0_def 6 4 3 1).imp (pureDelta0_cell_mem 3 1 0 4)))).toDefinable1
      (M := V) [t, ZFSet.omega] (by simp [ht, omega_mem])).of_iff fun _ _ ↦
        ⟨fun h f y k hz ↦ h f _ hz y k rfl, fun h f c hc y k he ↦ by
          subst he
          exact h _ _ _ hc⟩

/-- In each model one can meet the earlier models containing the starting
condition and respect a prescribed finite assignment. -/
@[expose] def Steps (V : Set ZFSet.{u}) [TransitiveModel V] (E L T : ZFSet.{u}) : Prop :=
  let P := conds V (param (aleph1In V) E L)
  ∀ K ∈ T, ∀ p ∈ P, p ∈ K → ∀ s, Assignment V s → Respects p s →
    ∃ q ∈ P, q ∈ K ∧ p ⊆ q ∧ s ∩ K ⊆ q ∧
      ∀ N ∈ T, N ∈ K → p ∈ N → TotalOver P N q

/-- Fusion at a limit of model heights. -/
theorem System.chain_limit (S : System V E L) (hT : IsChain V θ T)
    (hne : ∃ N, N ∈ T) (hno : ∀ N ∈ T, ∃ K ∈ T, N ∈ K)
    (hP : ∀ N ∈ T, conds V (param (aleph1In V) E L) ∈ N)
    (hp : p ∈ conds V (param (aleph1In V) E L)) (hpT : ∀ N ∈ T, p ∈ N)
    (ht : Assignment V t) (hat : Respects p t) (step : Steps V E L T) :
    ∃ q ∈ conds V (param (aleph1In V) E L), p ⊆ q ∧ Respects q t ∧
      ∀ N ∈ T, TotalOver (conds V (param (aleph1In V) E L)) N q := by
  let U := ZFSet.sUnion T
  let δ := U ∩ aleph1In V
  let P := conds V (param (aleph1In V) E L)
  have hTV := hT.mem
  have hPV : P ∈ V := conds_mem
  have hU : U ∈ V := sUnion_mem hTV
  have hUc : IsCountableIn V U := isCountableIn_sUnion_of_isCountableIn hTV hT.countable
    fun N hN ↦ (hT.model N hN).elem.2.1
  have hδ : δ ∈ aleph1In V := union_height_mem hT
  have hTU : T ⊆ U := fun N hN ↦ ZFSet.mem_sUnion.mpr (hno N hN)
  have hKδ {K} (hK : K ∈ T) : Model.height V K ∈ δ := by
    obtain ⟨N, hN, hKN⟩ := hno K hK
    have hm := hT.model N hN
    have hh : Model.height V K ∈ N := hm.sep hKN (PureDelta0.mem 0 1)
      [aleph1In V] (by simpa using hm.aleph1 hKN) fun _ _ ↦ Iff.rfl
    exact ZFSet.mem_inter.mpr ⟨ZFSet.mem_sUnion.mpr ⟨N, hN, hh⟩, (hT.model K hK).height_mem⟩
  let B := ZFSet.sep (fun r ↦ Respects r t ∧ ∀ N ∈ T, r ∈ N ∨ TotalOver P N r) (P ∩ U)
  have hB : B ∈ V := by
    have hr := definable_respects ht.mem
    exact sep_mem_of_definable (by unfold TotalOver; zfdef [hr]) (inter_mem hPV hU)
  obtain ⟨N₀, hN₀⟩ := hne
  have hpU : p ∈ U := ZFSet.mem_sUnion.mpr ⟨_, hN₀, hpT _ hN₀⟩
  have hpB : p ∈ B := ZFSet.mem_sep.mpr
    ⟨ZFSet.mem_inter.mpr ⟨hp, hpU⟩, hat, fun N hN ↦ .inl (hpT N hN)⟩
  have hBP : B ⊆ P := fun _ h ↦ (ZFSet.mem_inter.mp (ZFSet.mem_sep.mp h).1).1
  let H (N r : ZFSet.{u}) := N ∈ T → TotalOver P N r
  have hH : Definable2 V H := by unfold H TotalOver; zfdef
  obtain ⟨q, hq, -, hpq, hcells, hg⟩ := S.exists_limit hU hUc hδ ht hB hpB hpU hBP
    (fun r hr ↦ by
      obtain ⟨K, hK, hrK⟩ := ZFSet.mem_sUnion.mp (ZFSet.mem_inter.mp (ZFSet.mem_sep.mp hr).1).2
      obtain ⟨hs, hf, β, hβ, hl⟩ := S.inside (hT.model K hK) (hBP hr) hrK
      exact ⟨fun _ h ↦ ZFSet.mem_sUnion.mpr ⟨K, hK, hs h⟩,
        fun f y k h ↦ ZFSet.mem_sUnion.mpr ⟨_, hK, hf f y k h⟩, β,
        (isOrdinal_aleph1In.mem hδ).isTransitive _ (hKδ hK) hβ, hl⟩)
    hH (fun f hf hc d hd ↦ by
      obtain ⟨N, hN, hfN⟩ := ZFSet.mem_sUnion.mp hf
      obtain ⟨M, hM, hdM⟩ := ZFSet.mem_sUnion.mp (ZFSet.mem_inter.mp hd).1
      obtain ⟨K, hK, hNK, hMK⟩ := hT.exists_common hno hN hM
      obtain ⟨D, hD, hs, hd, hdef⟩ := dense_def S (hT.model K hK) (hP K hK)
        (hT.subset hN hK hNK hfN) hc (ZFSet.mem_inter.mpr
          ⟨hT.subset hM hK hMK hdM, (ZFSet.mem_inter.mp hd).2⟩)
      refine ⟨K, hTU hK, fun r _ h y hy ↦ ?_⟩
      obtain ⟨a, ha, -, har⟩ := (h hK).meets hD hs hd
      obtain ⟨k, hk, hk'⟩ := hdef a ha y hy
      exact ⟨k, hk, har hk'⟩)
    (fun N _ r hr F hFU hFf hc ↦ by
      by_cases hN : N ∈ T
      swap
      · refine ⟨r, hr, fun _ h ↦ h, fun h ↦ (hN h).elim, ?_⟩
        rintro _ f _ n _ y _ k _ _ _ h ⟨k', hk', hr⟩
        exact (h ⟨k', hk', ZFSet.mem_union.mpr (.inl hr)⟩).elim
      obtain ⟨hr', hrt, hgen⟩ := ZFSet.mem_sep.mp hr
      obtain ⟨hrP, hrU⟩ := ZFSet.mem_inter.mp hr'
      obtain ⟨M, hM, hrM⟩ := ZFSet.mem_sUnion.mp hrU
      obtain ⟨K, hK, hNK, hMK⟩ := hT.exists_common hno hN hM
      have hF : F ∈ V := trans (finSubsetsIn_mem hU)
        ((mem_finSubsetsIn_iff hU).mpr ⟨hFU, hFf⟩)
      obtain ⟨s, hs, hrs, hs'⟩ := S.commit (hKδ hK) ht hrt hF hFf hc
      obtain ⟨q, hq, hqK, hrq, hqs, hg⟩ := step K hK r hrP (hT.subset hM hK hMK hrM) s hs hrs
      obtain ⟨hqsub, -, β, hβ, hl⟩ := S.inside (hT.model K hK) hq hqK
      have hlow : Low (Model.height V K) q := fun f c h y k he ↦
        (isOrdinal_aleph1In.mem (hT.model K hK).height_mem).isTransitive _ hβ (hl f c h y k he)
      obtain ⟨hqt, hk⟩ := hs' q hlow (hs.respects_of_cut (hT.model K hK) hqK hqsub hqs)
      have hall (A) (hA : A ∈ T) (hAK : A ∈ K) : TotalOver P A q :=
        (hgen A hA).elim (hg A hA hAK) fun h ↦ h.mono hrq
      refine ⟨q, ZFSet.mem_sep.mpr ⟨ZFSet.mem_inter.mpr ⟨hq, ZFSet.mem_sUnion.mpr
        ⟨_, hK, hqK⟩⟩, hqt, fun A hA ↦ ?_⟩, hrq, fun _ ↦ hall N hN hNK, hk⟩
      rcases hT.total A hA K hK with h | rfl | h
      exacts [.inr (hall A hA h), .inl hqK, .inl (hT.subset hK hA h hqK)])
  refine ⟨q, hq, hpq, ?_, fun N hN ↦ ?_⟩
  · rintro f y k hz ⟨k', hk', hk⟩
    obtain ⟨r, hr, hrq, h⟩ := hcells _ hk
    exact hrq ((ZFSet.mem_sep.mp hr).2.1 f y k hz ⟨k', hk', h⟩)
  · obtain ⟨r, -, hrq, h⟩ := hg _ (hTU hN)
    exact (h hN).mono hrq

end TopologyByExample.Forcing.LadderPoset
