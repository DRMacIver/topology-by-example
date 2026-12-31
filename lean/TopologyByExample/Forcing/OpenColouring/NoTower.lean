/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.OpenColouring.NoTower.Basic
import TopologyByExample.Forcing.Combinatorics.DeltaSystem
import TopologyByExample.Forcing.OpenColouring.NoTower.Club
import TopologyByExample.Forcing.OpenColouring.NoTower.CountableCover
import TopologyByExample.Forcing.OpenColouring.NoTower.Dense
import TopologyByExample.Forcing.OpenColouring.NoTower.Labels
import TopologyByExample.Forcing.OpenColouring.NoTower.Sequence
import TopologyByExample.Forcing.OpenColouring.NoTower.Suborder

/-!
# There is no NSV tower under open colouring and Martin's axiom

A transitive model of ZFC which satisfies the open colouring axiom for sets of size `ℵ₁` and
Martin's axiom for `ℵ₁` dense sets has no NSV tower. This is a theorem of Nyikos, Soukup and
Veličković.

`Triples` and `Colouring` give an open graph on codes for increasing triples of indices.
`CountableCover` rules out a countable cover by independent sets. In the other alternative,
`Fibres`, `Sequence` and `Club` thin an uncountable clique to separated triples. `Suborder`
and `Dense` allow us to apply Martin's axiom. Two triples must have the same label from
`Labels`, contradicting the edge between them.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
It was split by Codex (OpenAI's AI model) under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula NSVColouring

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Assume `MA(ℵ₁)` in `M`, and let `A` be an increasing `ω₁`-tower in `M` all of whose posets for
clubs are ccc. Then `ran (codeMap M A)` has no uncountable `K₀`-homogeneous subset in `M`. -/
private theorem no_uncountable_clique {A H : ZFSet.{u}}
    (hMA : MartinAxiomAleph1In M) (hAM : A ∈ M) (hATower : IsIncOmega1TowerIn M A)
    (hACCC : ∀ C, (hCM : C ∈ M) → IsClubIn M C → HasCCC M (nsvPoset M A C hAM hCM))
    (hHM : H ∈ M) (hHSub : H ⊆ ran (codeMap M A)) (hHUnc : ¬ IsCountableIn M H)
    (hHHom : ∀ x ∈ H, ∀ y ∈ H, x ≠ y → OCAOpenPair colouringBasis.{u} x y) : False := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨_, _, hMapApply⟩ := codeMap_mem_and_inj hAM hATower
  let T_H := ZFSet.sep (fun t => ∃ f ∈ H, ZFSet.pair t f ∈ codeMap M A) (triples M)
  let seq := wfRecGraph (seqStep M T_H) (aleph1In M)
  obtain ⟨hSeqM, hSeqFn, hSeqApply, hSeqProp, hSeqCoords, hSeqLe⟩ :=
    exists_separated_sequence hAM hATower hHM hHSub hHUnc hHHom
  have hSeqDom : ∀ α ∈ aleph1In M, ZFSet.pair α (apply seq α) ∈ seq := fun α hα =>
    hSeqApply α hα ▸ mem_wfRecGraph.mpr ⟨α, hα, rfl⟩
  have hSeqInc : ∀ α ∈ aleph1In M, ∀ β ∈ α, ∀ ξβ ηβ μβ ξα ηα μα,
      apply seq β = ZFSet.pair (ZFSet.pair ξβ ηβ) μβ →
      apply seq α = ZFSet.pair (ZFSet.pair ξα ηα) μα → μβ ∈ ξα :=
        fun α hα β hβα _ _ _ _ _ _ hβ hα' =>
    (hSeqProp α hα).2 β hβα _ _ _ _ _ _
      ((hSeqApply β (isOrdinal_aleph1In.isTransitive _ hα hβα)).symm.trans hβ)
      ((hSeqApply α hα).symm.trans hα')
  have hSeqCoords' : ∀ α ∈ aleph1In M, ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
      apply seq α = ZFSet.pair (ZFSet.pair ξ η) μ ∧ ξ ∈ η ∧ η ∈ μ := fun α hα =>
    let ⟨ξ, hξ, η, hη, μ, hμ, hEq, h1, h2, _⟩ := hSeqCoords α hα
    ⟨ξ, hξ, η, hη, μ, hμ, hEq, h1, h2⟩
  let C := ZFSet.sep (fun lam => lam ≠ ∅ ∧ ∀ β ∈ lam, ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
      ∀ μ ∈ aleph1In M, ZFSet.pair β (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq → μ ∈ lam) (aleph1In M)
  obtain ⟨hCM, hCClub, hNoClubHit⟩ :=
    exists_avoiding_club hSeqM hSeqFn hSeqDom hSeqInc hSeqCoords' hSeqLe
  let S₀ := ZFSet.sep (fun t => ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
        t = ZFSet.pair (ZFSet.pair ξ η) k) (nsvTriplesIn M C)
  let S₁ := ZFSet.sep (fun t => ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
        t = ZFSet.pair (ZFSet.pair η μ) k) (nsvTriplesIn M C)
  let P_full := nsvPoset M A C hAM hCM
  let QP := ZFSet.sep (fun p => ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ F₀ ⊆ S₀ ∧ F₁ ⊆ S₁) P_full.P
  let Qle := ZFSet.sep (fun pr => pr ∈ P_full.le) (ZFSet.prod QP QP)
  obtain ⟨hQPM, hQleM, hQInj⟩ := subposet_mem hCM hSeqM hAM
  have hOneQP : P_full.one ∈ QP := ZFSet.mem_sep.mpr ⟨P_full.one_mem_P, ∅, ∅, rfl,
    fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  let Q : ForcingPoset M :=
    { P := QP, le := Qle, one := P_full.one, P_mem := hQPM, le_mem := hQleM,
      one_mem := P_full.one_mem, le_subset := ZFSet.sep_subset, one_mem_P := hOneQP,
      le_refl := fun p hp => ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, P_full.le_refl p (ZFSet.sep_subset hp)⟩,
      le_trans := fun _ _ _ hpq hqr => ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hpq)).1,
          (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hqr)).2⟩,
         P_full.le_trans (ZFSet.mem_sep.mp hpq).2 (ZFSet.mem_sep.mp hqr).2⟩,
      le_one := fun p hp => ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hOneQP⟩, P_full.le_one p (ZFSet.sep_subset hp)⟩ }
  have hQCCC : HasCCC M Q := subposet_ccc hAM hCM (hACCC C hCM hCClub) rfl rfl
  let D₀ (α : ZFSet.{u}) := ZFSet.sep (fun p =>
      ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧ ZFSet.pair (ZFSet.pair ξ η) k ∈ F₀) QP
  let D₁ (α : ZFSet.{u}) := ZFSet.sep (fun p =>
      ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ k ∈ ZFSet.omega.{u},
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧ ZFSet.pair (ZFSet.pair η μ) k ∈ F₁) QP
  let 𝒟 := ZFSet.sep (fun D => ∃ α ∈ aleph1In M, D = D₀ α) (TransitiveModel.powersetIn M QP) ∪
           ZFSet.sep (fun D => ∃ α ∈ aleph1In M, D = D₁ α) (TransitiveModel.powersetIn M QP)
  obtain ⟨hD₀Mem, hD₁Mem, h𝒟M, h𝒟Inj⟩ := dense_family hQPM hSeqM
  have h𝒟Dense : ∀ D ∈ 𝒟, Q.IsDense D := fun D hD => by
    rcases ZFSet.mem_union.mp hD with h | h
    · obtain ⟨_, α, hα1, rfl⟩ := ZFSet.mem_sep.mp h
      exact firstPair_dense hAM hATower hCM hSeqFn hSeqDom hSeqInc hSeqCoords' hNoClubHit
        rfl rfl hα1
    · obtain ⟨_, α, hα1, rfl⟩ := ZFSet.mem_sep.mp h
      exact lastPair_dense hAM hATower hCM hCClub.1 hSeqFn hSeqDom hSeqInc hSeqCoords'
        hNoClubHit rfl rfl hα1
  obtain ⟨G, hGM, hGSub, _, _, hGDir, hGMeet⟩ := hMA Q hQCCC hQInj 𝒟 h𝒟M h𝒟Inj h𝒟Dense
  let Φ := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ K ∈ ZFSet.omega.{u},
      ∃ s ∈ finSeqs ZFSet.omega.{u}, pr = ZFSet.pair α (ZFSet.pair K s) ∧
      LabelsBoundedBy M seq G α K ∧ (∀ K' ∈ K, ¬ LabelsBoundedBy M seq G α K') ∧
      ∃ t ∈ ran seq, ZFSet.pair α t ∈ seq ∧ s = restrict (apply (codeMap M A) t) K)
    (ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u})))
  have hSeqAll : ∀ α ∈ aleph1In M, ∀ t, ZFSet.pair α t ∈ seq → t ∈ triples M :=
      fun α hα t hαt => by
    obtain ⟨_, _, hEq⟩ := mem_wfRecGraph.mp hαt
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact (ZFSet.mem_sep.mp (hSeqProp α hα).1).1
  have hΦM : Φ ∈ M := labelGraph_mem hAM hATower hSeqM hGM hSeqAll
  have hΦFunc : ZFSet.IsFunc (aleph1In M) (ZFSet.prod ZFSet.omega.{u}
      (finSeqs ZFSet.omega.{u})) Φ :=
    labelGraph_isFunc hAM hATower hSeqFn hSeqAll
      (fun α hα1 => hGMeet (D₀ α) (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sep.mpr
        ⟨(TransitiveModel.mem_powersetIn hQPM).mpr ⟨hD₀Mem α hα1, ZFSet.sep_subset⟩, α, hα1,
          rfl⟩))))
      (fun α hα1 => hGMeet (D₁ α) (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
        ⟨(TransitiveModel.mem_powersetIn hQPM).mpr ⟨hD₁Mem α hα1, ZFSet.sep_subset⟩, α, hα1,
          rfl⟩))))
  obtain ⟨Ks, _, hFibUnc⟩ := pigeonhole_uncountable_to_countable h1M
    (TransitiveModel.prod_mem hW (finSeqs_mem_of_mem hW)) hΦM not_isCountableIn_aleph1In
    (isCountableIn_prod hW (finSeqs_mem_of_mem hW) isCountableIn_omega
      (hasInjectionIn_finSeqs_card hW (isCardinalIn_alephNatIn 0) (fun _ h => h)
        (finSeqs_mem_of_mem hW))) hΦFunc
  have hEx2 : ∃ α ∈ ZFSet.sep (fun α => ZFSet.pair α Ks ∈ Φ) (aleph1In M),
      ∃ β ∈ ZFSet.sep (fun α => ZFSet.pair α Ks ∈ Φ) (aleph1In M), α ≠ β := by
    by_contra hNo; push Not at hNo; apply hFibUnc
    by_cases hE : ZFSet.sep (fun α => ZFSet.pair α Ks ∈ Φ) (aleph1In M) = ∅
    · rw [hE]; exact isCountableIn_empty
    · obtain ⟨α₀, hα₀⟩ : ∃ α₀, α₀ ∈ ZFSet.sep (fun α => ZFSet.pair α Ks ∈ Φ) (aleph1In M) := by
        by_contra h; push Not at h
        exact hE (ZFSet.ext fun z => ⟨fun hz => (h z hz).elim, fun hz =>
            (ZFSet.notMem_empty _ hz).elim⟩)
      have hEqSing : ZFSet.sep (fun α => ZFSet.pair α Ks ∈ Φ) (aleph1In M) = {α₀} := by
        ext z; rw [ZFSet.mem_singleton]; exact ⟨fun hz => hNo z hz α₀ hα₀, fun hz => hz ▸ hα₀⟩
      rw [hEqSing]
      exact isCountableIn_of_isFiniteIn (TransitiveModel.singleton_mem (hT h1M
          (ZFSet.mem_sep.mp hα₀).1))
        (isFiniteIn_insert (hT h1M (ZFSet.mem_sep.mp hα₀).1)
          (TransitiveModel.empty_mem M) isFiniteIn_empty)
  obtain ⟨α, hαF, β, hβF, hαneβ⟩ := hEx2
  obtain ⟨hα1, hαΦ⟩ := ZFSet.mem_sep.mp hαF
  obtain ⟨hβ1, hβΦ⟩ := ZFSet.mem_sep.mp hβF
  obtain ⟨_, _, _, K, hKW, s, _, hEq1, hHasα, _, tα, _, hαt, hs1⟩ := ZFSet.mem_sep.mp hαΦ
  obtain ⟨_, _, _, _, _, _, _, hEq2, hHasβ, _, tβ, _, hβt, hs2⟩ := ZFSet.mem_sep.mp hβΦ
  obtain ⟨rfl, hKs1⟩ := ZFSet.pair_inj.mp hEq1
  obtain ⟨rfl, hKs2⟩ := ZFSet.pair_inj.mp hEq2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hKs1.symm.trans hKs2)
  obtain ⟨ξα, hξα1, ηα, hηα1, μα, hμα1, hαEq, h1α, h2α, hCodeαH⟩ := hSeqCoords α hα1
  obtain ⟨ξβ, hξβ1, ηβ, hηβ1, μβ, hμβ1, hβEq, h1β, h2β, hCodeβH⟩ := hSeqCoords β hβ1
  have htαEq : tα = ZFSet.pair (ZFSet.pair ξα ηα) μα := (apply_eq_of_mem hSeqFn hαt).symm.trans hαEq
  have htβEq : tβ = ZFSet.pair (ZFSet.pair ξβ ηβ) μβ := (apply_eq_of_mem hSeqFn hβt).symm.trans hβEq
  have hPrefEq : restrict (tripleCode A ξα ηα μα) K =
      restrict (tripleCode A ξβ ηβ μβ) K := by
    rw [← hMapApply ξα hξα1 ηα hηα1 μα hμα1 h1α h2α, ← hMapApply ξβ hξβ1 ηβ hηβ1 μβ hμβ1 h1β h2β,
      ← htαEq, ← htβEq, ← hs1, ← hs2]
  have hCodeNe : tripleCode A ξα ηα μα ≠ tripleCode A ξβ ηβ μβ := fun hEq => by
    obtain ⟨rfl, rfl, rfl⟩ := tripleCode_inj hAM hATower hξα1 hηα1 hμα1 h1α h2α
      hξβ1 hηβ1 hμβ1 h1β h2β hEq
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα1)
        (isOrdinal_aleph1In.mem hβ1) with hlt | heq | hgt
    · exact ZFSet.mem_irrefl μα ((isOrdinal_aleph1In.mem hμα1).isTransitive _ h2α
        ((isOrdinal_aleph1In.mem hηα1).isTransitive _ h1α
          (hSeqInc β hβ1 α hlt ξα ηα μα ξα ηα μα hαEq hβEq)))
    · exact hαneβ heq
    · exact ZFSet.mem_irrefl μα ((isOrdinal_aleph1In.mem hμα1).isTransitive _ h2α
        ((isOrdinal_aleph1In.mem hηα1).isTransitive _ h1α
          (hSeqInc α hα1 β hgt ξα ηα μα ξα ηα μα hβEq hαEq)))
  have hKill : ∀ {a b ξa ηa μa ξb ηb μb : ZFSet.{u}},
      ξa ∈ aleph1In M → ηa ∈ aleph1In M → μa ∈ aleph1In M →
      ξb ∈ aleph1In M → ηb ∈ aleph1In M → μb ∈ aleph1In M →
      apply seq a = ZFSet.pair (ZFSet.pair ξa ηa) μa →
      apply seq b = ZFSet.pair (ZFSet.pair ξb ηb) μb →
      LabelsBoundedBy M seq G a K → LabelsBoundedBy M seq G b K →
      restrict (tripleCode A ξa ηa μa) K = restrict (tripleCode A ξb ηb μb) K →
      ¬ DirectedEdge (tripleCode A ξa ηa μa) (tripleCode A ξb ηb μb) := by
    intro a b ξa ηa μa ξb ηb μb hξa1 hηa1 hμa1 hξb1 hηb1 hμb1 haEq hbEq hHa hHb hPr
      ⟨⟨n, hnW, hn2, hn1⟩, _⟩
    have hSa := tripleCode_mem_and_spec hAM hξa1 hηa1 hμa1
    have hSb := tripleCode_mem_and_spec hAM hξb1 hηb1 hμb1
    have hFa := ((TransitiveModel.mem_funsIn hW hW).mp hSa.1).2
    have hFb := ((TransitiveModel.mem_funsIn hW hW).mp hSb.1).2
    by_cases hnK : n ∈ K
    · have hInb : ZFSet.pair n (zfNat.{u} 2) ∈ tripleCode A ξb ηb μb :=
        (mem_restrict.mp (hPr ▸ mem_restrict.mpr ⟨hn2, n, hnK, zfNat 2, rfl⟩)).1
      have := zfNat_injective ((isFunction_of_isFunc hFb).2 n _ _ hInb hn1); omega
    · obtain ⟨_, _, _, _, _, _, haP, ⟨p0, hp0G, F₀, F₁, hp0Eq, k0, hk0K, ht0F⟩, _⟩ := hHa
      obtain ⟨_, _, _, _, _, _, hbP, _, ⟨p1, hp1G, G₀, G₁, hp1Eq, k1, hk1K, ht1G⟩⟩ := hHb
      obtain ⟨h0a, _⟩ := ZFSet.pair_inj.mp ((apply_eq_of_mem hSeqFn haP).symm.trans haEq)
      obtain ⟨hξaEq, hηaEq⟩ := ZFSet.pair_inj.mp h0a
      obtain ⟨h0b, hμbEq⟩ := ZFSet.pair_inj.mp ((apply_eq_of_mem hSeqFn hbP).symm.trans hbEq)
      obtain ⟨_, hηbEq⟩ := ZFSet.pair_inj.mp h0b
      rw [hξaEq, hηaEq] at ht0F; rw [hηbEq, hμbEq] at ht1G
      obtain ⟨r, hrG, hrp0, hrp1⟩ := hGDir p0 hp0G p1 hp1G
      have hrP : r ∈ P_full.P := ZFSet.sep_subset (show r ∈ QP from hGSub hrG)
      obtain ⟨H₀, _, H₁, _, hrEq, hDisjH⟩ := (mem_nsvPoset_P hAM hCM).mp hrP
      have hle0 := (nsvPoset_le_iff hAM hCM (hrEq ▸ hrP) (hp0Eq ▸
          ZFSet.sep_subset (show p0 ∈ QP from hGSub hp0G))).mp
        (hrEq ▸ hp0Eq ▸ (ZFSet.mem_sep.mp hrp0).2)
      have hle1 := (nsvPoset_le_iff hAM hCM (hrEq ▸ hrP) (hp1Eq ▸
          ZFSet.sep_subset (show p1 ∈ QP from hGSub hp1G))).mp
        (hrEq ▸ hp1Eq ▸ (ZFSet.mem_sep.mp hrp1).2)
      have hNotk : ∀ k ∈ insert K K, n ∉ k := fun k hk h => hnK
        ((ZFSet.mem_insert_iff.mp hk).elim (fun e => e ▸ h)
          (fun h' => (isOrdinal_omega.mem hKW).isTransitive _ h' h))
      have hnV := (hSa.2 n hnW).2.2.1.mp (apply_eq_of_mem (isFunction_of_isFunc hFa) hn2)
      have hnW' := (hSb.2 n hnW).2.1.mp (apply_eq_of_mem (isFunction_of_isFunc hFb) hn1)
      exact hDisjH _ (hle0.1 ht0F) _ (hle1.2 ht1G) ξa ηa k0 rfl ηb μb k1 rfl n
        (nsvBasicSet_mem_iff.mpr ⟨hnV.2.1, hnV.2.2, hNotk k0 hk0K⟩)
        (nsvBasicSet_mem_iff.mpr ⟨hnW'.1, hnW'.2, hNotk k1 hk1K⟩)
  rcases (openPair_colouringBasis_iff (tripleCode_mem_and_spec hAM hξα1 hηα1 hμα1).1
      (tripleCode_mem_and_spec hAM hξβ1 hηβ1 hμβ1).1).mp (hHHom _ hCodeαH _ hCodeβH
        hCodeNe) with hE | hE
  · exact hKill hξα1 hηα1 hμα1 hξβ1 hηβ1 hμβ1 hαEq hβEq hHasα hHasβ hPrefEq hE
  · exact hKill hξβ1 hηβ1 hμβ1 hξα1 hηα1 hμα1 hβEq hαEq hHasβ hHasα hPrefEq.symm hE

/-- If `OCA(ℵ₁)` and `MA(ℵ₁)` hold in a transitive model `M`, then `M` has no NSV tower
(Nyikos–Soukup–Veličković 1995, Theorem 1.1). -/
theorem ocaAleph1In_and_maAleph1In_implies_not_existsNSVTowerIn
    (hOCA : OCAAleph1In M) (hMA : MartinAxiomAleph1In M) : ¬ ExistsNSVTowerIn M := by
  rintro ⟨A, hAM, hATower, hACCC⟩
  obtain ⟨hMapM, hMapInj, _⟩ := codeMap_mem_and_inj hAM hATower
  let X := ran (codeMap M A)
  have hXM : X ∈ M := ran_mem hMapM
  have hXSub : X ⊆ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u} := fun f hf => by
    obtain ⟨t, htf⟩ := mem_ran.mp hf
    exact (ZFSet.pair_mem_prod.mp (hMapInj.1.1 htf)).2
  have hXInj : HasInjectionIn M X (aleph1In M) :=
    hasInjectionIn_trans hXM triples_mem aleph1In_mem
      (hasInjectionIn_of_hasSurjectionIn hXM triples_mem
        ⟨codeMap M A, hMapM,
          ⟨fun pr hpr => by
            obtain ⟨t, ht, f, _, rfl⟩ := ZFSet.mem_prod.mp (hMapInj.1.1 hpr)
            exact ZFSet.pair_mem_prod.mpr ⟨ht, mem_ran.mpr ⟨t, hpr⟩⟩, hMapInj.1.2⟩,
          fun f hf => let ⟨t, htf⟩ := mem_ran.mp hf
            ⟨t, (ZFSet.pair_mem_prod.mp (hMapInj.1.1 htf)).1, htf⟩⟩)
      hasInjectionIn_triples_aleph1
  rcases hOCA X hXM hXSub hXInj colouringBasis.{u} colouringBasis_mem ZFSet.sep_subset
      colouringBasis_symm with ⟨H, hHM, hHSub, hHUnc, hHHom⟩ | hSig
  · exact no_uncountable_clique hMA hAM hATower hACCC hHM hHSub hHUnc hHHom
  · exact no_countable_cover hAM hATower hSig

end

end TopologyByExample.Forcing
