/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.OpenColouring.NoTower.Colouring
import all TopologyByExample.Forcing.OpenColouring.NoTower.Basic

/-!
# Countably many labels from the filter

Given a filter meeting both families of dense sets, choose for each index
the least simultaneous bound and the corresponding prefix of the code.
This gives a function from ω₁ to a countable set in the model.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
It was split by Codex (OpenAI's AI model) under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.NSVColouring

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The triple `((ξ, η), μ)` with index `α` in `seq` is such that some condition `(F₀, F₁)` in `G`
has `((ξ, η), k₀) ∈ F₀` with `k₀ ≤ K`, and some condition `(F₀, F₁)` in `G` has `((η, μ), k₁) ∈ F₁`
with `k₁ ≤ K`. -/
def LabelsBoundedBy (M : Set ZFSet.{u}) [TransitiveModel M]
    (seq G α K : ZFSet.{u}) : Prop :=
  ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
    ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
    (∃ p ∈ G, ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ k₀ ∈ insert K K,
      ZFSet.pair (ZFSet.pair ξ η) k₀ ∈ F₀) ∧
    (∃ p ∈ G, ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ k₁ ∈ insert K K,
      ZFSet.pair (ZFSet.pair η μ) k₁ ∈ F₁)

/-- The graph recording the least simultaneous bound and the finite prefix belongs to the model. -/
theorem labelGraph_mem {A seq G : ZFSet.{u}}
    (hAM : A ∈ M) (hATower : IsIncOmega1TowerIn M A)
    (hSeqM : seq ∈ M) (hGM : G ∈ M)
    (hSeqAll : ∀ α ∈ aleph1In M, ∀ t, ZFSet.pair α t ∈ seq → t ∈ triples M) :
    ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ K ∈ ZFSet.omega.{u},
      ∃ s ∈ finSeqs ZFSet.omega.{u}, pr = ZFSet.pair α (ZFSet.pair K s) ∧
      LabelsBoundedBy M seq G α K ∧ (∀ K' ∈ K, ¬ LabelsBoundedBy M seq G α K') ∧
      ∃ t ∈ ran seq, ZFSet.pair α t ∈ seq ∧ s = restrict (apply (codeMap M A) t) K)
      (ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}))) ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨hMapM, hMapInj, _⟩ := codeMap_mem_and_inj hAM hATower
  have hFS := finSeqs_mem_of_mem (M := M) hW
  have hHasKPD (αI KI w1I seqI GI : ℕ) : PureDelta0 _ :=
    PureDelta0.bex_ran seqI ((PureDelta0.pair_mem (αI + 1) 0 (seqI + 1)).and
      (PureDelta0.bex (w1I + 1) (PureDelta0.bex (w1I + 2) (PureDelta0.bex (w1I + 3)
        ((oca_nsv_isTrip_pd 3 2 1 0).and
         ((PureDelta0.bex (GI + 4) (PureDelta0.bex_pair 0 (PureDelta0.bex 1
           (PureDelta0.bex (w1I + 9) (((PureDelta0.mem 0 (KI + 9)).or (PureDelta0.eq 0
             (KI + 9))).and
             (oca_nsv_isTrip_pd 1 7 6 0)))))).and
          (PureDelta0.bex (GI + 4) (PureDelta0.bex_pair 0 (PureDelta0.bex 0
           (PureDelta0.bex (w1I + 9) (((PureDelta0.mem 0 (KI + 9)).or (PureDelta0.eq 0
             (KI + 9))).and
             (oca_nsv_isTrip_pd 1 6 5 0))))))))))))
  have hRaw : PureDelta0 _ :=
    PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
      ((PureDelta0.bex 3 (PureDelta0.bex 0
        ((PureDelta0.isPair 4 0 5).and (PureDelta0.isPair 3 2 0)))).and
       ((hHasKPD 2 1 4 7 8).and
        ((PureDelta0.ball 1 (hHasKPD 3 0 5 8 9).not).and
         (PureDelta0.bex_ran 7 ((PureDelta0.pair_mem 3 0 8).and
          (PureDelta0.bex_ran 10 ((PureDelta0.pair_mem 1 0 11).and
            ((PureDelta0.ball 2 ((PureDelta0.mem 0 1).and
              (PureDelta0.bex 4 (PureDelta0.bex 9 (PureDelta0.isPair 1 0 2))))).and
             (PureDelta0.ball 0 ((PureDelta0.bex 4 (PureDelta0.bex 9
              (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 3)))))))))))))
  have hD1 := hRaw.toDefinable1 (M := M)
    [aleph1In M, ZFSet.omega.{u}, finSeqs ZFSet.omega.{u}, seq, G, codeMap M A]
    (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
    (TransitiveModel.prod_mem h1M (TransitiveModel.prod_mem hW hFS))
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
    oca_nsv_isTrip_iff]
  have hHasKIff : ∀ α ∈ aleph1In M, ∀ K ∈ ZFSet.omega.{u},
      (∃ s ∈ ran seq, ZFSet.pair α s ∈ seq ∧ ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        s = ZFSet.pair (ZFSet.pair ξ η) μ ∧
        (∃ p ∈ G, ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ t ∈ F₀, ∃ k₀ ∈ ZFSet.omega.{u},
          (k₀ ∈ K ∨ k₀ = K) ∧ t = ZFSet.pair (ZFSet.pair ξ η) k₀) ∧
        (∃ p ∈ G, ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ t ∈ F₁, ∃ k₁ ∈ ZFSet.omega.{u},
          (k₁ ∈ K ∨ k₁ = K) ∧ t = ZFSet.pair (ZFSet.pair η μ) k₁)) ↔
      LabelsBoundedBy M seq G α K := fun α _ K hKW => by
    constructor
    · rintro ⟨s, _, hαs, ξ, hξ, η, hη, μ, hμ, hs,
        ⟨p0, hp0, F₀, F₁, hp0Eq, t0, ht0, k0, _, hk0, ht0Eq⟩,
        ⟨p1, hp1, G₀, G₁, hp1Eq, t1, ht1, k1, _, hk1, ht1Eq⟩⟩
      exact ⟨ξ, hξ, η, hη, μ, hμ, hs ▸ hαs,
        ⟨p0, hp0, F₀, F₁, hp0Eq, k0, ZFSet.mem_insert_iff.mpr hk0.symm, ht0Eq ▸ ht0⟩,
        ⟨p1, hp1, G₀, G₁, hp1Eq, k1, ZFSet.mem_insert_iff.mpr hk1.symm, ht1Eq ▸ ht1⟩⟩
    · rintro ⟨ξ, hξ, η, hη, μ, hμ, hαs, ⟨p0, hp0, F₀, F₁, hp0Eq, k0, hk0, ht0⟩,
        ⟨p1, hp1, G₀, G₁, hp1Eq, k1, hk1, ht1⟩⟩
      exact ⟨_, mem_ran.mpr ⟨α, hαs⟩, hαs, ξ, hξ, η, hη, μ, hμ, rfl,
        ⟨p0, hp0, F₀, F₁, hp0Eq, _, ht0, k0,
          isOrdinal_omega.isTransitive _ (isLimitOrdinal_omega.2.2 K hKW) hk0,
          (ZFSet.mem_insert_iff.mp hk0).symm, rfl⟩,
        ⟨p1, hp1, G₀, G₁, hp1Eq, _, ht1, k1,
          isOrdinal_omega.isTransitive _ (isLimitOrdinal_omega.2.2 K hKW) hk1,
          (ZFSet.mem_insert_iff.mp hk1).symm, rfl⟩⟩
  refine exists_congr fun α => and_congr_right fun hα1 =>
    exists_congr fun K => and_congr_right fun hKW =>
    exists_congr fun s => and_congr_right fun _ => and_congr ⟨?_, ?_⟩ ?_
  · rintro ⟨_, _, u, _, hp, rfl⟩; exact hp
  · intro hp
    exact ⟨{α, ZFSet.pair K s}, hp ▸ ZFSet.mem_pair.mpr (Or.inr rfl), ZFSet.pair K s,
      ZFSet.mem_pair.mpr (Or.inr rfl), hp, rfl⟩
  · rw [hHasKIff α hα1 K hKW]
    refine and_congr_right fun _ => and_congr
      (forall_congr' fun K' => imp_congr_right fun hK' =>
        not_congr (hHasKIff α hα1 K' (isOrdinal_omega.isTransitive _ hKW hK'))) ?_
    refine exists_congr fun t => and_congr_right fun _ => and_congr_right fun hαt => ?_
    have hPr := pair_apply_mem (isFunction_of_isFunc hMapInj.1)
      ((dom_eq_of_isFunc hMapInj.1).symm ▸ hSeqAll α hα1 t hαt)
    have hfFunc :=
        ((TransitiveModel.mem_funsIn hW hW).mp (ZFSet.pair_mem_prod.mp (hMapInj.1.1 hPr)).2).2
    constructor
    · rintro ⟨f, _, htf, h1, h2⟩
      have hfEq : f = apply (codeMap M A) t :=
        (isFunction_of_isFunc hMapInj.1).2 t f _ htf hPr
      subst hfEq; ext z; rw [mem_restrict]; constructor
      · intro hzs; obtain ⟨hzf, i, hiK, v, _, rfl⟩ := h1 z hzs; exact ⟨hzf, i, hiK, v, rfl⟩
      · rintro ⟨hzf, i, hiK, v, rfl⟩
        exact h2 _ hzf ⟨i, hiK, v, (ZFSet.pair_mem_prod.mp (hfFunc.1 hzf)).2, rfl⟩
    · rintro rfl
      exact ⟨apply (codeMap M A) t, mem_ran.mpr ⟨t, hPr⟩, hPr,
        fun z hz => by
          obtain ⟨hzf, i, hiK, v, rfl⟩ := mem_restrict.mp hz
          exact ⟨hzf, i, hiK, v, (ZFSet.pair_mem_prod.mp (hfFunc.1 hzf)).2, rfl⟩,
        fun z hzf ⟨i, hiK, v, _, hEq⟩ => mem_restrict.mpr ⟨hzf, i, hiK, v, hEq⟩⟩

/-- Meeting all the dense sets makes the graph a function on ω₁. -/
theorem labelGraph_isFunc {A seq G QP : ZFSet.{u}}
    (hAM : A ∈ M) (hATower : IsIncOmega1TowerIn M A) (hSeqFn : IsFunction seq)
    (hSeqAll : ∀ α ∈ aleph1In M, ∀ t, ZFSet.pair α t ∈ seq → t ∈ triples M)
    (hGMeet0 : ∀ α ∈ aleph1In M, ∃ p ∈ G, p ∈ ZFSet.sep (fun p => ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧
      ∃ k ∈ ZFSet.omega.{u}, ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧ ZFSet.pair (ZFSet.pair ξ η) k ∈ F₀) QP)
    (hGMeet1 : ∀ α ∈ aleph1In M, ∃ p ∈ G, p ∈ ZFSet.sep (fun p => ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧
      ∃ k ∈ ZFSet.omega.{u}, ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        ZFSet.pair α (ZFSet.pair (ZFSet.pair ξ η) μ) ∈ seq ∧
          ZFSet.pair (ZFSet.pair η μ) k ∈ F₁) QP) :
    ZFSet.IsFunc (aleph1In M) (ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}))
      (ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ K ∈ ZFSet.omega.{u},
        ∃ s ∈ finSeqs ZFSet.omega.{u}, pr = ZFSet.pair α (ZFSet.pair K s) ∧
        LabelsBoundedBy M seq G α K ∧ (∀ K' ∈ K, ¬ LabelsBoundedBy M seq G α K') ∧
        ∃ t ∈ ran seq, ZFSet.pair α t ∈ seq ∧ s = restrict (apply (codeMap M A) t) K)
        (ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u})))) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨_, hMapInj, _⟩ := codeMap_mem_and_inj hAM hATower
  refine ⟨ZFSet.sep_subset, fun α hα1 => ?_⟩
  obtain ⟨p0, hp0G, hp0D0⟩ := hGMeet0 α hα1
  obtain ⟨p1, hp1G, hp1D1⟩ := hGMeet1 α hα1
  obtain ⟨_, F₀, F₁, hp0Eq, k0, hk0W, ξ, hξ1, η, hη1, μ, hμ1, hαPair, ht0F⟩ :=
      ZFSet.mem_sep.mp hp0D0
  obtain ⟨_, G₀, G₁, hp1Eq, k1, hk1W, _, _, _, _, _, _, hαPair', ht1G⟩ := ZFSet.mem_sep.mp hp1D1
  obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (hSeqFn.2 α _ _ hαPair hαPair')
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
  obtain ⟨K0, hK0W, hk0K0, hk1K0⟩ := oca_omega_max hk0W hk1W
  have hHasK0 : LabelsBoundedBy M seq G α K0 := ⟨ξ, hξ1, η, hη1, μ, hμ1, hαPair,
    ⟨p0, hp0G, F₀, F₁, hp0Eq, k0, ZFSet.mem_insert_iff.mpr hk0K0.symm, ht0F⟩,
    ⟨p1, hp1G, G₀, G₁, hp1Eq, k1, ZFSet.mem_insert_iff.mpr hk1K0.symm, ht1G⟩⟩
  let S : Set Ordinal.{u} :=
    { rk | ∃ K ∈ ZFSet.omega.{u}, rk = K.rank ∧ LabelsBoundedBy M seq G α K }
  obtain ⟨K, hKW, hKr, hHasK⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
    ⟨K0.rank, K0, hK0W, rfl, hHasK0⟩
  have hKMin : ∀ K' ∈ K, ¬ LabelsBoundedBy M seq G α K' := fun K' hK' h' =>
    WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
      ⟨K', isOrdinal_omega.isTransitive _ hKW hK', rfl, h'⟩ (hKr ▸ ZFSet.rank_lt_of_mem hK')
  let t := ZFSet.pair (ZFSet.pair ξ η) μ
  have hfFunc := ((TransitiveModel.mem_funsIn hW hW).mp (ZFSet.pair_mem_prod.mp (hMapInj.1.1
    (pair_apply_mem (isFunction_of_isFunc hMapInj.1)
      ((dom_eq_of_isFunc hMapInj.1).symm ▸ hSeqAll α hα1 t hαPair)))).2).2
  let s := restrict (apply (codeMap M A) t) K
  have hsIn : s ∈ finSeqs ZFSet.omega.{u} := mem_finSeqs.mpr ⟨K, hKW,
    ⟨fun _ hpr => by
       obtain ⟨hp', i, hi, v, rfl⟩ := mem_restrict.mp hpr
       exact ZFSet.pair_mem_prod.mpr ⟨hi, (ZFSet.pair_mem_prod.mp (hfFunc.1 hp')).2⟩,
     fun i hi => let ⟨v, hiv, hu⟩ := hfFunc.2 i (isOrdinal_omega.isTransitive _ hKW hi)
       ⟨v, mem_restrict.mpr ⟨hiv, i, hi, v, rfl⟩, fun v' hv' => hu v' (mem_restrict.mp hv').1⟩⟩⟩
  refine ⟨ZFSet.pair K s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα1,
    ZFSet.pair_mem_prod.mpr ⟨hKW, hsIn⟩⟩, α, hα1, K, hKW, s, hsIn, rfl, hHasK, hKMin,
    t, mem_ran.mpr ⟨α, hαPair⟩, hαPair, rfl⟩, fun u hu => ?_⟩
  obtain ⟨_, _, _, K', hK'W, s', _, hEq, hHas', hMin', t', _, hαt', hs'Eq⟩ := ZFSet.mem_sep.mp hu
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  have hKEq : K' = K := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hK'W)
        (isOrdinal_omega.mem hKW) with hlt | heq | hgt
    · exact (hKMin K' hlt hHas').elim
    · exact heq
    · exact (hMin' K hgt hHasK).elim
  subst hKEq; have htEq : t' = t := hSeqFn.2 α t' t hαt' hαPair; subst htEq; rw [hs'Eq]

end TopologyByExample.Forcing.NSVColouring
