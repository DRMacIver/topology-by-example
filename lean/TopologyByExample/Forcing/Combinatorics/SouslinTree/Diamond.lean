/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.DiamondCH
public import TopologyByExample.Forcing.Combinatorics.SouslinTree.Branches
public import TopologyByExample.Forcing.Combinatorics.SouslinTree.Sealing

/-!
# `♢` implies the existence of a Souslin tree

Jensen's theorem in a transitive model: the tree built by the recursion with a `♢` sequence is a
normal binary tree of height `ω₁` without uncountable antichains.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Inductive invariant on level `δ ∈ ω₁^M` of Jensen's Souslin tree. -/
private def SouslinLevelOk (M : Set ZFSet.{u}) [TransitiveModel M]
    (D c δ : ZFSet.{u}) : Prop :=
  let step := souslinLevelStep M D c
  wfRec step δ ⊆ binSeqsIn M ∧
  (∀ t ∈ wfRec step δ, ZFSet.IsFunc δ (zfNat.{u} 2) t) ∧
  IsCountableIn M (wfRec step δ) ∧
  (∀ t ∈ wfRec step δ, ∀ β ∈ δ, restrictBin t β ∈ wfRec step β) ∧
  (∀ β ∈ δ, ∀ t ∈ wfRec step β, ∃ s ∈ wfRec step δ, t ⊆ s)

private theorem souslin_succ_level_ok {D c δ β₀ : ZFSet.{u}}
    (hδ1 : δ ∈ aleph1In M) (hβ₀δ : β₀ ∈ δ) (hδeq : δ = insert β₀ β₀)
    (hLevM : ∀ α ∈ aleph1In M, wfRec (souslinLevelStep M D c) α ∈ M)
    (hPrevβ : SouslinLevelOk M D c β₀) : SouslinLevelOk M D c δ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  let step := souslinLevelStep M D c
  have hδM : δ ∈ M := hTrans aleph1In_mem hδ1
  have hβ₀1 := isOrdinal_aleph1In.isTransitive.mem_trans hβ₀δ hδ1
  have hβ₀M : β₀ ∈ M := hTrans aleph1In_mem hβ₀1
  have h0 : δ ≠ ∅ := fun h => ZFSet.notMem_empty _ (h ▸ hβ₀δ)
  have h1' : ∃ β ∈ δ, δ = insert β β := ⟨β₀, hβ₀δ, hδeq⟩
  have hStepEq : ∀ s, s ∈ wfRec step δ ↔
      ∃ t ∈ wfRec step β₀, ∃ b ∈ zfNat.{u} 2, s = insert (ZFSet.pair β₀ b) t := by
    intro s; rw [wfRec_eq]; dsimp only [step, souslinLevelStep]
    simp only [h0, h1', ↓reduceIte, ZFSet.mem_sep]; constructor
    · rintro ⟨_, β, hβδ, hβeq, L, _, hβL, t, htL, b, hb, rfl⟩
      have hβuniq : β = β₀ := by
        rcases ZFSet.mem_insert_iff.mp (hδeq ▸ hβδ) with h | h
        · exact h
        · rcases ZFSet.mem_insert_iff.mp (hβeq ▸ hβ₀δ) with h' | h'
          · exact h'.symm
          · exact (ZFSet.mem_asymm h h').elim
      subst hβuniq
      obtain ⟨β', _, hp⟩ := mem_wfRecGraph.mp hβL
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨t, htL, b, hb, rfl⟩
    · rintro ⟨t, ht, b, hb, rfl⟩
      have htF := hPrevβ.2.1 t ht
      have hsF := insert_bin_isFunc (isOrdinal_aleph1In.mem hβ₀1) htF hb
      have hsM := TransitiveModel.insert_mem
        (TransitiveModel.pair_mem hβ₀M (hTrans h2M hb)) (hTrans (hLevM β₀ hβ₀1) ht)
      have hsB : insert (ZFSet.pair β₀ b) t ∈ binSeqsIn M := ZFSet.mem_sep.mpr
        ⟨(TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem aleph1In_mem h2M)).mpr
          ⟨hsM, fun z hz =>
            let ⟨γ, hγ, c', hc', heq⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
            heq ▸ ZFSet.pair_mem_prod.mpr
              ⟨isOrdinal_aleph1In.isTransitive.mem_trans hγ (hδeq ▸ hδ1), hc'⟩⟩,
         δ, hδ1, hδeq ▸ hsF⟩
      exact ⟨hsB, β₀, hβ₀δ, hδeq, wfRec step β₀,
        (TransitiveModel.mem_powersetIn binSeqsIn_mem).mpr ⟨hLevM β₀ hβ₀1, hPrevβ.1⟩,
        mem_wfRecGraph.mpr ⟨β₀, hβ₀δ, rfl⟩, t, ht, b, hb, rfl⟩
  have hSubB : wfRec step δ ⊆ binSeqsIn M := by
    rw [wfRec_eq]; dsimp only [step, souslinLevelStep]; simp only [h0, h1', ↓reduceIte]
    exact ZFSet.sep_subset
  have hCntδ : IsCountableIn M (wfRec step δ) := by
    let domP := ZFSet.prod (wfRec step β₀) (zfNat.{u} 2)
    have hdomPM : domP ∈ M := TransitiveModel.prod_mem (hLevM β₀ hβ₀1) h2M
    have hdomPCnt : IsCountableIn M domP := by
      have h2cnt : IsCountableIn M (zfNat.{u} 2) :=
        hasInjectionIn_of_subset h2M (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2))
      exact hasInjectionIn_trans hdomPM (TransitiveModel.prod_mem hW hW) hW
        (hasInjectionIn_prod_map (hLevM β₀ hβ₀1) h2M hW hW hPrevβ.2.2.1 h2cnt)
        hasInjectionIn_omega_prod_omega
    let surj := ZFSet.sep (fun pr => ∃ t ∈ wfRec step β₀, ∃ b ∈ zfNat.{u} 2,
        ∃ s ∈ wfRec step δ, pr = ZFSet.pair (ZFSet.pair t b) s ∧
          s = insert (ZFSet.pair β₀ b) t) (ZFSet.prod domP (wfRec step δ))
    have hsurjM : surj ∈ M := by
      have hP0 : Definable1 M (fun pr => ∃ t ∈ wfRec step β₀, ∃ b ∈ zfNat.{u} 2,
          ∃ s ∈ wfRec step δ, (∃ tb ∈ domP, tb = ZFSet.pair t b ∧ pr = ZFSet.pair tb s) ∧
            (∃ p ∈ ZFSet.prod δ (zfNat.{u} 2),
              (∃ β' ∈ δ, β' = β₀ ∧ p = ZFSet.pair β' b) ∧
              (∀ z ∈ s, z = p ∨ z ∈ t) ∧ p ∈ s ∧ (∀ z ∈ t, z ∈ s))) :=
        (Delta0Pred.bex_const hTrans (hLevM β₀ hβ₀1) (Delta0Pred.bex_const hTrans h2M
          (Delta0Pred.bex_const hTrans (hLevM δ hδ1)
            ((Delta0Pred.bex_const hTrans hdomPM
              ((Delta0Pred.isPair hTrans hNe 3 2 0).and
                (Delta0Pred.isPair hTrans hNe 0 1 4))).and
             (Delta0Pred.bex_const hTrans (TransitiveModel.prod_mem hδM h2M)
               (((Delta0Pred.bex_const hTrans hδM
                  ((Delta0Pred.eq_const hβ₀M 0).and
                    (Delta0Pred.isPair hTrans hNe 0 3 1))).and
                 ((Delta0Pred.ball hTrans 1
                   ((Delta0Pred.eq hNe 0 1).or (Delta0Pred.mem hNe 0 4))).and
                  ((Delta0Pred.mem hNe 0 1).and
                    (Delta0Pred.ball hTrans 3 (Delta0Pred.mem hNe 0 2))))))))))).toDefinable
      have hP : Definable1 M (fun pr => ∃ t ∈ wfRec step β₀, ∃ b ∈ zfNat.{u} 2,
          ∃ s ∈ wfRec step δ, pr = ZFSet.pair (ZFSet.pair t b) s ∧
            s = insert (ZFSet.pair β₀ b) t) :=
        hP0.of_iff fun _ _ => exists_congr fun t => and_congr_right fun ht =>
          exists_congr fun b => and_congr_right fun hb =>
            exists_congr fun s => and_congr_right fun _ => and_congr
              ⟨fun ⟨tb, _, htb, hp⟩ => htb ▸ hp,
               fun hp => ⟨ZFSet.pair t b, ZFSet.pair_mem_prod.mpr ⟨ht, hb⟩, rfl, hp⟩⟩
              ⟨fun ⟨p, _, ⟨β', _, hβ', hp⟩, h1, h2, h3⟩ => ZFSet.ext fun z => by
                rw [hβ'] at hp; rw [ZFSet.mem_insert_iff]
                exact ⟨fun hz => hp ▸ h1 z hz, fun hz => hz.elim (fun h => h ▸ hp ▸ h2) (h3 z)⟩,
               fun hs => ⟨ZFSet.pair β₀ b, ZFSet.pair_mem_prod.mpr ⟨hβ₀δ, hb⟩,
                 ⟨β₀, hβ₀δ, rfl, rfl⟩,
                 fun z hz => ZFSet.mem_insert_iff.mp (hs ▸ hz),
                 by rw [hs]; exact ZFSet.mem_insert _ _,
                 fun z hz => by rw [hs]; exact ZFSet.mem_insert_of_mem _ hz⟩⟩
      exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hdomPM (hLevM δ hδ1))
    refine isCountableIn_of_hasSurjectionIn (hLevM δ hδ1) hdomPM
      ⟨surj, hsurjM, ⟨ZFSet.sep_subset, fun z hz => ?_⟩, fun s hs => ?_⟩ hdomPCnt
    · obtain ⟨t, ht, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
      have hsM : insert (ZFSet.pair β₀ b) t ∈ wfRec step δ := (hStepEq _).mpr ⟨t, ht, b, hb, rfl⟩
      refine ⟨insert (ZFSet.pair β₀ b) t, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hsM⟩, t, ht, b, hb, _, hsM, rfl, rfl⟩, fun s' hs' => ?_⟩
      obtain ⟨_, t', _, b', _, s'', _, hp, hs''⟩ := ZFSet.mem_sep.mp hs'
      obtain ⟨hp1, hp2⟩ := ZFSet.pair_inj.mp hp; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      exact hp2.symm ▸ hs''
    · obtain ⟨t, ht, b, hb, rfl⟩ := (hStepEq s).mp hs
      exact ⟨ZFSet.pair t b, ZFSet.pair_mem_prod.mpr ⟨ht, hb⟩, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hb⟩, hs⟩,
          t, ht, b, hb, _, hs, rfl, rfl⟩⟩
  refine ⟨hSubB, fun s hs => ?_, hCntδ, fun s hs η hη => ?_, fun η hη t ht => ?_⟩
  · obtain ⟨t, ht, b, hb, rfl⟩ := (hStepEq s).mp hs
    exact hδeq ▸ insert_bin_isFunc (isOrdinal_aleph1In.mem hβ₀1) (hPrevβ.2.1 t ht) hb
  · obtain ⟨t, ht, b, hb, rfl⟩ := (hStepEq s).mp hs
    have htF := hPrevβ.2.1 t ht
    have hsF := insert_bin_isFunc (isOrdinal_aleph1In.mem hβ₀1) htF hb
    rcases ZFSet.mem_insert_iff.mp (hδeq ▸ hη) with rfl | hηβ₀
    · rw [restrictBin_of_subset htF hsF (fun _ h => ZFSet.mem_insert_of_mem _ h)]; exact ht
    · have hEq : restrictBin (insert (ZFSet.pair β₀ b) t) η = restrictBin t η := by
        have hrF := restrictBin_isFunc ((isOrdinal_aleph1In.mem hβ₀1).isTransitive _ hηβ₀) htF
        exact restrictBin_of_subset hrF hsF
          (fun z hz => ZFSet.mem_insert_of_mem _ (restrictBin_subset _ _ hz))
      rw [hEq]; exact hPrevβ.2.2.2.1 t ht η hηβ₀
  · have h02 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := by
      change zfNat.{u} 0 ∈ zfNat.{u} 2; exact zfNat_mem_iff.mpr (by omega)
    rcases ZFSet.mem_insert_iff.mp (hδeq ▸ hη) with rfl | hηβ₀
    · exact ⟨insert (ZFSet.pair η ∅) t, (hStepEq _).mpr ⟨t, ht, ∅, h02, rfl⟩,
        fun _ h => ZFSet.mem_insert_of_mem _ h⟩
    · obtain ⟨u, hu, htu⟩ := hPrevβ.2.2.2.2 η hηβ₀ t ht
      exact ⟨insert (ZFSet.pair β₀ ∅) u, (hStepEq _).mpr ⟨u, hu, ∅, h02, rfl⟩,
        fun z hz => ZFSet.mem_insert_of_mem _ (htu hz)⟩

private theorem souslin_limit_level_ok {D c δ : ZFSet.{u}}
    (hDM : D ∈ M) (hcM : c ∈ M) (hcInj : IsInjection (binSeqsIn M) (aleph1In M) c)
    (hGM_mem : wfRecGraph (souslinLevelStep M D c) (aleph1In M) ∈ M)
    (hLevM : ∀ α ∈ aleph1In M, wfRec (souslinLevelStep M D c) α ∈ M)
    (hδ1 : δ ∈ aleph1In M) (h0 : δ ≠ ∅) (h1 : ¬ ∃ β ∈ δ, δ = insert β β)
    (hPrev : ∀ β ∈ δ, SouslinLevelOk M D c β) : SouslinLevelOk M D c δ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let step := souslinLevelStep M D c
  let G := wfRecGraph step (aleph1In M)
  have hδOrd := isOrdinal_aleph1In.mem hδ1
  have hδM : δ ∈ M := hTrans aleph1In_mem hδ1
  have hδLim : IsLimitOrdinal δ := by
    refine ⟨hδOrd, h0, fun β hβ => ?_⟩
    rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ (hδOrd.mem hβ)) hδOrd with
      hlt | heq | hgt
    · exact hlt
    · exact (h1 ⟨β, hβ, heq.symm⟩).elim
    · rcases ZFSet.mem_insert_iff.mp hgt with rfl | hlt'
      · exact (ZFSet.mem_irrefl _ hβ).elim
      · exact (ZFSet.mem_asymm hβ hlt').elim
  let r := wfRecGraph step δ
  have hrM : r ∈ M := by
    have heq : r = restrict G δ := by
      ext z; dsimp only [r, G]; rw [mem_wfRecGraph, mem_restrict]; constructor
      · rintro ⟨β, hβ, rfl⟩
        exact ⟨mem_wfRecGraph.mpr ⟨β, isOrdinal_aleph1In.isTransitive.mem_trans hβ hδ1, rfl⟩,
          β, hβ, wfRec step β, rfl⟩
      · rintro ⟨hG, β, hβ, w, rfl⟩
        obtain ⟨β', _, hp⟩ := mem_wfRecGraph.mp hG; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact ⟨β, hβ, rfl⟩
    rw [heq]; exact restrict_mem hGM_mem hδM
  let Tsub := souslinLevelsBelow M δ r
  let A := souslinGuessedSet M D c δ r
  have hTsubM : Tsub ∈ M := souslinLevelsBelow_mem hδM hrM
  have hTsubMem : ∀ t, t ∈ Tsub ↔ ∃ β ∈ δ, t ∈ wfRec step β := by
    intro t; dsimp only [Tsub, souslinLevelsBelow]; rw [ZFSet.mem_sep]; constructor
    · rintro ⟨_, β, hβ, L, _, hβL, htL⟩
      obtain ⟨β', _, hp⟩ := mem_wfRecGraph.mp hβL; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨β, hβ, htL⟩
    · rintro ⟨β, hβ, ht⟩
      have hβ1 := isOrdinal_aleph1In.isTransitive.mem_trans hβ hδ1
      exact ⟨(hPrev β hβ).1 ht, β, hβ, wfRec step β,
        (TransitiveModel.mem_powersetIn binSeqsIn_mem).mpr ⟨hLevM β hβ1, (hPrev β hβ).1⟩,
        mem_wfRecGraph.mpr ⟨β, hβ, rfl⟩, ht⟩
  have hTsubCnt : IsCountableIn M Tsub := by
    have hTsubEq : Tsub = ZFSet.sUnion (ran r) := by
      ext t; rw [hTsubMem, ZFSet.mem_sUnion]; constructor
      · rintro ⟨β, hβ, ht⟩
        exact ⟨wfRec step β, mem_ran.mpr ⟨β, mem_wfRecGraph.mpr ⟨β, hβ, rfl⟩⟩, ht⟩
      · rintro ⟨L, hL, htL⟩
        obtain ⟨β, hβL⟩ := mem_ran.mp hL; obtain ⟨β', hβ'δ, hp⟩ := mem_wfRecGraph.mp hβL
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨β, hβ'δ, htL⟩
    rw [hTsubEq]
    have hranCnt : IsCountableIn M (ran r) := by
      have hrFn : IsFunction r :=
        ⟨fun z hz => let ⟨β, _, h⟩ := mem_wfRecGraph.mp hz; h ▸ ⟨β, _, rfl⟩,
         fun a b₁ b₂ h1 h2 => by
           obtain ⟨_, _, h1⟩ := mem_wfRecGraph.mp h1; obtain ⟨_, _, h2⟩ := mem_wfRecGraph.mp h2
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2; rfl⟩
      refine isCountableIn_of_hasSurjectionIn (ran_mem hrM) hδM
        ⟨r, hrM, ⟨fun z hz => ?_, fun β hβ => ?_⟩, fun L hL => ?_⟩
        (isCountableIn_of_mem_aleph1In hδ1)
      · obtain ⟨β, hβ, rfl⟩ := mem_wfRecGraph.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hβ, mem_ran.mpr ⟨β, mem_wfRecGraph.mpr ⟨β, hβ, rfl⟩⟩⟩
      · exact ⟨wfRec step β, mem_wfRecGraph.mpr ⟨β, hβ, rfl⟩,
          fun y hy => hrFn.2 β y (wfRec step β) hy (mem_wfRecGraph.mpr ⟨β, hβ, rfl⟩)⟩
      · obtain ⟨β, hβL⟩ := mem_ran.mp hL; obtain ⟨β', hβ'δ, hp⟩ := mem_wfRecGraph.mp hβL
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨β, hβ'δ, hβL⟩
    refine isCountableIn_sUnion_of_isCountableIn (ran_mem hrM) hranCnt fun L hL => ?_
    obtain ⟨β, hβL⟩ := mem_ran.mp hL; obtain ⟨β', hβ'δ, hp⟩ := mem_wfRecGraph.mp hβL
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hPrev β hβ'δ).2.2.1
  have hTsubH : ∀ u ∈ Tsub, dom u ∈ δ := fun u hu => by
    obtain ⟨β, hβ, huβ⟩ := (hTsubMem u).mp hu
    rwa [dom_eq_of_isFunc ((hPrev β hβ).2.1 u huβ)]
  have hTsubDown : ∀ u ∈ Tsub, ∀ β ∈ dom u, restrictBin u β ∈ Tsub := fun u hu β hβ => by
    obtain ⟨η, hη, huη⟩ := (hTsubMem u).mp hu
    have hβη : β ∈ η := (dom_eq_of_isFunc ((hPrev η hη).2.1 u huη)) ▸ hβ
    exact (hTsubMem _).mpr ⟨β, hδOrd.isTransitive.mem_trans hβη hη,
      (hPrev η hη).2.2.2.1 u huη β hβη⟩
  have hTsubNorm : ∀ u ∈ Tsub, ∀ β ∈ δ, dom u ⊆ β → ∃ v ∈ Tsub, dom v = β ∧ u ⊆ v :=
    fun u hu β hβ hsub => by
      obtain ⟨η, hη, huη⟩ := (hTsubMem u).mp hu
      have hηeq : dom u = η := dom_eq_of_isFunc ((hPrev η hη).2.1 u huη)
      rcases ZFSet.IsOrdinal.mem_trichotomous (hδOrd.mem hη) (hδOrd.mem hβ) with hlt | rfl | hgt
      · obtain ⟨v, hvβ, huv⟩ := (hPrev β hβ).2.2.2.2 η hlt u huη
        exact ⟨v, (hTsubMem v).mpr ⟨β, hβ, hvβ⟩,
          dom_eq_of_isFunc ((hPrev β hβ).2.1 v hvβ), huv⟩
      · exact ⟨u, hu, hηeq, fun _ h => h⟩
      · exact (ZFSet.mem_irrefl β (hsub (hηeq ▸ hgt))).elim
  have hLimStep : ∀ s, s ∈ wfRec step δ ↔
      s ∈ binSeqsIn M ∧ ∃ t ∈ Tsub, SealedBranch M δ Tsub A t s ∧
        ∀ s' ∈ binSeqsIn M, SealedBranch M δ Tsub A t s' →
          ∀ ξ' ∈ aleph1In M, ZFSet.pair s' ξ' ∈ c →
            ∀ ξ ∈ aleph1In M, ZFSet.pair s ξ ∈ c → ξ' ∉ ξ := by
    intro s; rw [wfRec_eq]; dsimp only [step, souslinLevelStep]
    simp only [h0, h1, ↓reduceIte, ZFSet.mem_sep]; exact Iff.rfl
  have hBestEx : ∀ t ∈ Tsub, ∃ s ∈ wfRec step δ, SealedBranch M δ Tsub A t s ∧
      ∀ s' ∈ binSeqsIn M, SealedBranch M δ Tsub A t s' →
        ∀ ξ' ∈ aleph1In M, ZFSet.pair s' ξ' ∈ c →
          ∀ ξ ∈ aleph1In M, ZFSet.pair s ξ ∈ c → ξ' ∉ ξ := fun t ht => by
    obtain ⟨s₀, hs₀B, hs₀G⟩ := exists_sealedBranch_at_limit hδ1 hδLim hTsubM ZFSet.sep_subset
      hTsubH hTsubDown hTsubNorm hcM hcInj ht
    let R : Set Ordinal.{u} :=
      { d | ∃ s ∈ binSeqsIn M, SealedBranch M δ Tsub A t s ∧ d = (apply c s).rank }
    have hRne : R.Nonempty := ⟨(apply c s₀).rank, s₀, hs₀B, hs₀G, rfl⟩
    obtain ⟨s₁, hs₁B, hs₁G, hs₁r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
    have hmin : ∀ s' ∈ binSeqsIn M, SealedBranch M δ Tsub A t s' →
        ∀ ξ' ∈ aleph1In M, ZFSet.pair s' ξ' ∈ c →
          ∀ ξ ∈ aleph1In M, ZFSet.pair s₁ ξ ∈ c → ξ' ∉ ξ :=
      fun s' hs'B hs'G ξ' _ h1' ξ _ h1 hlt => by
        have hξ'eq := apply_eq_of_mem (isFunction_of_isFunc hcInj.1) h1'
        have hξeq := apply_eq_of_mem (isFunction_of_isFunc hcInj.1) h1
        exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
          ⟨s', hs'B, hs'G, rfl⟩ (hs₁r ▸ hξ'eq ▸ hξeq ▸ ZFSet.rank_lt_of_mem hlt)
    exact ⟨s₁, (hLimStep s₁).mpr ⟨hs₁B, t, ht, hs₁G, hmin⟩, hs₁G, hmin⟩
  have hCntδ : IsCountableIn M (wfRec step δ) := by
    let surj := ZFSet.sep (fun pr => ∃ t ∈ Tsub, ∃ s ∈ wfRec step δ,
        pr = ZFSet.pair t s ∧ SealedBranch M δ Tsub A t s ∧
        ∀ s' ∈ binSeqsIn M, SealedBranch M δ Tsub A t s' →
          ∀ ξ' ∈ aleph1In M, ZFSet.pair s' ξ' ∈ c →
            ∀ ξ ∈ aleph1In M, ZFSet.pair s ξ ∈ c → ξ' ∉ ξ) (ZFSet.prod Tsub (wfRec step δ))
    have hsurjM : surj ∈ M := by
      have hAM := souslinGuessedSet_mem hDM hcM hδM hrM
      have hGB0 : Delta0Pred M (fun ρ => SealedBranch M δ Tsub A (ρ 0) (ρ 1)) :=
        (((delta0Pred_sealedBranch.spec hδM).spec hTsubM).spec hAM).of_iff fun _ _ => by
          dsimp only [A]; simp only [envCons_zero, envCons_succ]
      have hP : Definable1 M (fun pr => ∃ t ∈ Tsub, ∃ s ∈ wfRec step δ,
          pr = ZFSet.pair t s ∧ SealedBranch M δ Tsub A t s ∧
          ∀ s' ∈ binSeqsIn M, SealedBranch M δ Tsub A t s' →
            ∀ ξ' ∈ aleph1In M, ZFSet.pair s' ξ' ∈ c →
              ∀ ξ ∈ aleph1In M, ZFSet.pair s ξ ∈ c → ξ' ∉ ξ) :=
        (Delta0Pred.bex_const hTrans hTsubM (Delta0Pred.bex_const hTrans (hLevM δ hδ1)
          ((Delta0Pred.isPair hTrans hNe 1 0 2).and
            ((hGB0.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
              (Delta0Pred.ball_const hTrans binSeqsIn_mem
                ((hGB0.reindex (fun | 0 => 2 | 1 => 0 | n => n)).imp
                  (Delta0Pred.ball_const hTrans aleph1In_mem
                    ((Delta0Pred.pair_mem_const hTrans hNe hcM 1 0).imp
                      (Delta0Pred.ball_const hTrans aleph1In_mem
                        ((Delta0Pred.pair_mem_const hTrans hNe hcM 3 0).imp
                          (Delta0Pred.mem hNe 1 0).not)))))))))).toDefinable
      exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hTsubM (hLevM δ hδ1))
    refine isCountableIn_of_hasSurjectionIn (hLevM δ hδ1) hTsubM
      ⟨surj, hsurjM, ⟨ZFSet.sep_subset, fun t ht => ?_⟩, fun s hs => ?_⟩ hTsubCnt
    · obtain ⟨s, hs, hsG, hsmin⟩ := hBestEx t ht
      refine ⟨s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hs⟩,
          t, ht, s, hs, rfl, hsG, hsmin⟩, fun s' hs' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, hs'G, hs'min⟩ := ZFSet.mem_sep.mp hs'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨ξ1, hm1, _⟩ := hcInj.1.2 s' hs'G.1; obtain ⟨ξ2, hm2, _⟩ := hcInj.1.2 s hsG.1
      have hξ1 := (ZFSet.pair_mem_prod.mp (hcInj.1.1 hm1)).2
      have hξ2 := (ZFSet.pair_mem_prod.mp (hcInj.1.1 hm2)).2
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hξ1)
          (isOrdinal_aleph1In.mem hξ2) with hlt | heq | hgt
      · exact (hsmin s' hs'G.1 hs'G ξ1 hξ1 hm1 ξ2 hξ2 hm2 hlt).elim
      · exact hcInj.2 s' hs'G.1 s hsG.1 ξ2 hξ2 (heq ▸ hm1) hm2
      · exact (hs'min s hsG.1 hsG ξ2 hξ2 hm2 ξ1 hξ1 hm1 hgt).elim
    · obtain ⟨_, t, ht, hsG, hsmin⟩ := (hLimStep s).mp hs
      exact ⟨t, ht, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hs⟩, t, ht, s, hs, rfl, hsG, hsmin⟩⟩
  refine ⟨fun s hs => ((hLimStep s).mp hs).1,
    fun s hs => ((hLimStep s).mp hs).2.choose_spec.2.1.2.1,
    hCntδ, fun s hs β hβ => ?_, fun β hβ t ht => ?_⟩
  · obtain ⟨_, _, _, hsG, _⟩ := (hLimStep s).mp hs
    obtain ⟨γ, hγ, hmem⟩ := (hTsubMem _).mp (hsG.2.2.2.1 β hβ)
    have hγeq : γ = β := (dom_eq_of_isFunc ((hPrev γ hγ).2.1 _ hmem)).symm.trans
      (dom_eq_of_isFunc (restrictBin_isFunc (hδOrd.isTransitive _ hβ) hsG.2.1))
    exact hγeq ▸ hmem
  · obtain ⟨s, hs, hsG, _⟩ := hBestEx t ((hTsubMem t).mpr ⟨β, hβ, ht⟩)
    exact ⟨s, hs, hsG.2.2.1⟩

/-- Every antichain of the diamond-constructed Souslin tree is countable in `M`. -/
private theorem souslin_antichain_countable {D c T A : ZFSet.{u}}
    (hDFunc : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M (aleph1In M)) D)
    (hDstat : ∀ X ∈ TransitiveModel.powersetIn M (aleph1In M),
      IsStationaryIn M (ZFSet.sep (fun α => apply D α = X ∩ α) (aleph1In M)))
    (hcM : c ∈ M) (hcInj : IsInjection (binSeqsIn M) (aleph1In M) c)
    (hTM : T ∈ M) (hTB : T ⊆ binSeqsIn M)
    (hTmem : ∀ t, t ∈ T ↔ ∃ α ∈ aleph1In M, t ∈ wfRec (souslinLevelStep M D c) α)
    (hLevM : ∀ α ∈ aleph1In M, wfRec (souslinLevelStep M D c) α ∈ M)
    (hLevProps : ∀ α ∈ aleph1In M, SouslinLevelOk M D c α)
    (hTltCnt : ∀ α ∈ aleph1In M, IsCountableIn M (ZFSet.sep (fun t => dom t ∈ α) T))
    (hAM : A ∈ M) (hAT : A ⊆ T) (hAanti : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → ¬ (x ⊆ y)) :
    IsCountableIn M A := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  let step := souslinLevelStep M D c
  obtain ⟨A', hA'M, hAA', hA'Max⟩ :=
    exists_maxAntichain_extending hTM hTB hcM hcInj hAM hAT hAanti
  obtain ⟨hCM, hCClub⟩ := exists_sealing_club hTM hTB hTltCnt hcM hcInj hA'M hA'Max
  let C := ZFSet.sep (fun lam => IsLimitOrdinal lam ∧
    (∀ t ∈ T, dom t ∈ lam → apply c t ∈ lam) ∧
    (∀ t ∈ T, dom t ∈ lam → ∃ a ∈ A', dom a ∈ lam ∧ (a ⊆ t ∨ t ⊆ a))) (aleph1In M)
  let X := ZFSet.sep (fun ξ => ∃ a ∈ A', ZFSet.pair a ξ ∈ c) (aleph1In M)
  have hXM : X ∈ M := by
    have hP : Definable1 M (fun ξ => ∃ a ∈ A', ZFSet.pair a ξ ∈ c) :=
      (Delta0Pred.bex_const hTrans hA'M
        (Delta0Pred.pair_mem_const hTrans hNe hcM 0 1)).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP aleph1In_mem
  have hXP : X ∈ TransitiveModel.powersetIn M (aleph1In M) :=
    (TransitiveModel.mem_powersetIn aleph1In_mem).mpr ⟨hXM, ZFSet.sep_subset⟩
  obtain ⟨lam, hlamS, hlamC⟩ := (hDstat X hXP).2 C hCM hCClub
  have hDlam : apply D lam = X ∩ lam := (ZFSet.mem_sep.mp hlamS).2
  obtain ⟨hlam1, hlamLim, hcCl, hA'Cl⟩ := ZFSet.mem_sep.mp hlamC
  have hA'sub : A' ⊆ ZFSet.sep (fun t => dom t ∈ lam) T := by
    intro u huA'
    have huT := hA'Max.1 huA'
    obtain ⟨α, hα1, huα⟩ := (hTmem u).mp huT
    have hdomU : dom u = α := dom_eq_of_isFunc ((hLevProps α hα1).2.1 u huα)
    refine ZFSet.mem_sep.mpr ⟨huT, ?_⟩
    by_contra hnotlt
    have hsLev : restrictBin u lam ∈ wfRec step lam := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα1)
          (isOrdinal_aleph1In.mem hlam1) with hlt | rfl | hgt
      · exact (hnotlt (hdomU.symm ▸ hlt)).elim
      · rw [restrictBin_eq_self ((hLevProps α hα1).2.1 u huα)]; exact huα
      · exact (hLevProps α hα1).2.2.2.1 u huα lam hgt
    have hne0 : lam ≠ ∅ := hlamLim.2.1
    have hnotS : ¬ ∃ β ∈ lam, lam = insert β β := fun ⟨β, hβ, heq⟩ =>
      ZFSet.mem_irrefl lam (heq ▸ hlamLim.2.2 β hβ)
    rw [wfRec_eq] at hsLev; dsimp only [step, souslinLevelStep] at hsLev
    simp only [hne0, hnotS, ↓reduceIte] at hsLev
    obtain ⟨_, _, _, hsG, _⟩ := ZFSet.mem_sep.mp hsLev
    let r := wfRecGraph step lam
    let Tsub := souslinLevelsBelow M lam r
    let Alam := souslinGuessedSet M D c lam r
    have hTsubIff : ∀ t, t ∈ Tsub ↔ t ∈ T ∧ dom t ∈ lam := by
      intro t; dsimp only [Tsub, souslinLevelsBelow]; rw [ZFSet.mem_sep]; constructor
      · rintro ⟨_, β, hβ, L, _, hβL, htL⟩
        obtain ⟨β', _, hp⟩ := mem_wfRecGraph.mp hβL; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        have hβ1 := isOrdinal_aleph1In.isTransitive.mem_trans hβ hlam1
        exact ⟨(hTmem t).mpr ⟨β, hβ1, htL⟩,
          (dom_eq_of_isFunc ((hLevProps β hβ1).2.1 t htL)).symm ▸ hβ⟩
      · rintro ⟨htT, hdt⟩
        obtain ⟨β, hβ1, htβ⟩ := (hTmem t).mp htT
        have hβlam : β ∈ lam := (dom_eq_of_isFunc ((hLevProps β hβ1).2.1 t htβ)) ▸ hdt
        exact ⟨hTB htT, β, hβlam, wfRec step β,
          (TransitiveModel.mem_powersetIn binSeqsIn_mem).mpr ⟨hLevM β hβ1, (hLevProps β hβ1).1⟩,
          mem_wfRecGraph.mpr ⟨β, hβlam, rfl⟩, htβ⟩
    have hAlamIff : ∀ t, t ∈ Alam ↔ t ∈ A' ∧ dom t ∈ lam := by
      intro t; dsimp only [Alam, souslinGuessedSet]; rw [ZFSet.mem_sep]; constructor
      · rintro ⟨htB, htTsub, ξ, _, htξ, a, _, hlamA, hξa⟩
        obtain ⟨_, hdt⟩ := (hTsubIff t).mp htTsub
        have haeq : a = X ∩ lam :=
          (apply_eq_of_mem (isFunction_of_isFunc hDFunc) hlamA).symm.trans hDlam
        obtain ⟨hξ1, u', hu'A', hu'ξ⟩ := ZFSet.mem_sep.mp (ZFSet.mem_inter.mp (haeq ▸ hξa)).1
        have hteq : t = u' := hcInj.2 t htB u' (hTB (hA'Max.1 hu'A')) ξ hξ1 htξ hu'ξ
        exact ⟨hteq ▸ hu'A', hdt⟩
      · rintro ⟨htA', hdt⟩
        have htT := hA'Max.1 htA'
        have hctMem : ZFSet.pair t (apply c t) ∈ c := pair_apply_mem
          (isFunction_of_isFunc hcInj.1) ((dom_eq_of_isFunc hcInj.1).symm ▸ hTB htT)
        have hctX : apply c t ∈ X :=
          ZFSet.mem_sep.mpr ⟨apply_mem_codomain hcInj.1 (hTB htT), t, htA', hctMem⟩
        exact ⟨hTB htT, (hTsubIff t).mpr ⟨htT, hdt⟩, apply c t,
          apply_mem_codomain hcInj.1 (hTB htT), hctMem, apply D lam,
          apply_mem_codomain hDFunc hlam1,
          pair_apply_mem (isFunction_of_isFunc hDFunc) ((dom_eq_of_isFunc hDFunc).symm ▸ hlam1),
          hDlam.symm ▸ ZFSet.mem_inter.mpr ⟨hctX, hcCl t htT hdt⟩⟩
    have hMaxAlam : IsMaxAntichainIn Tsub Alam := by
      refine ⟨fun t ht => let ⟨htA', hdt⟩ := (hAlamIff t).mp ht;
          (hTsubIff t).mpr ⟨hA'Max.1 htA', hdt⟩,
        fun x hx y hy hne => hA'Max.2.1 x ((hAlamIff x).mp hx).1 y ((hAlamIff y).mp hy).1 hne,
        fun t ht => ?_⟩
      obtain ⟨htT, hdt⟩ := (hTsubIff t).mp ht
      obtain ⟨a, haA', hda, hcmp⟩ := hA'Cl t htT hdt
      exact ⟨a, (hAlamIff a).mpr ⟨haA', hda⟩, hcmp⟩
    obtain ⟨a, haAlam, has⟩ := hsG.2.2.2.2 hMaxAlam
    obtain ⟨haA', hda⟩ := (hAlamIff a).mp haAlam
    exact hA'Max.2.1 a haA' u huA' (fun h => hnotlt (h ▸ hda))
      (fun p hp => restrictBin_subset u lam (has hp))
  have hTltM : ZFSet.sep (fun t => dom t ∈ lam) T ∈ M := by
    have hEq : ZFSet.sep (fun t => dom t ∈ lam) T =
        ZFSet.sep (fun t => ∃ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) t) T := by
      ext t; simp only [ZFSet.mem_sep]; apply and_congr_right; intro ht
      obtain ⟨_, γ, _, htF⟩ := ZFSet.mem_sep.mp (hTB ht)
      exact ⟨fun h => ⟨γ, (dom_eq_of_isFunc htF) ▸ h, htF⟩,
        fun ⟨β, hβ, hF⟩ => (dom_eq_of_isFunc hF).symm ▸ hβ⟩
    rw [hEq]
    have hP : Definable1 M (fun t => ∃ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) t) :=
      (Delta0Pred.bex_const hTrans (hTrans aleph1In_mem hlam1)
        (delta0Pred_isFunc h2M)).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP hTM
  exact isCountableIn_of_hasInjectionIn hAM hTltM
    (hasInjectionIn_of_subset hAM fun x hx => hA'sub (hAA' hx)) (hTltCnt lam hlam1)

/-- **Jensen's theorem inside `M`**: `♢` implies the existence of a normal binary Souslin tree of
height `ω₁^M` inside `M`. -/
theorem diamondIn_implies_existsBinarySouslinTreeIn (hD : DiamondIn M) :
    ExistsBinarySouslinTreeIn M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have hCH := diamondIn_implies_chIn hD
  obtain ⟨D, hDM, hDFunc, _, hDstat⟩ := hD
  obtain ⟨c, hcM, hcInj⟩ := hasInjectionIn_binSeqsIn_aleph1 hCH
  let step := souslinLevelStep M D c
  let G := wfRecGraph step (aleph1In M)
  have hGM : ∀ α ∈ M, ∀ r ∈ M, step α r ∈ M := fun _ hα _ hr => souslinLevelStep_mem hDM hcM hα hr
  have hGM_mem : G ∈ M := by
    obtain ⟨f, hfM, haf, hdom⟩ :=
      exists_wfRecApprox_mem hGM (definable3_souslinLevelStep hDM hcM) aleph1In_mem
    have heq : G = restrict f (aleph1In M) := by
      ext z; dsimp only [G]; rw [mem_wfRecGraph, mem_restrict]
      constructor
      · rintro ⟨α, hα, rfl⟩
        have hαd := haf.2.1.mem_trans hα hdom
        exact ⟨haf.apply_eq hαd ▸ pair_apply_mem haf.1 hαd, α, hα, wfRec step α, rfl⟩
      · rintro ⟨hzf, α, hα, w, rfl⟩
        have hαd := haf.2.1.mem_trans hα hdom
        exact ⟨α, hα, ((apply_eq_of_mem haf.1 hzf).symm.trans (haf.apply_eq hαd)) ▸ rfl⟩
    rw [heq]; exact restrict_mem hfM aleph1In_mem
  have hLevM : ∀ α ∈ aleph1In M, wfRec step α ∈ M := fun α hα =>
    hTrans (ran_mem hGM_mem) (mem_ran.mpr ⟨α, mem_wfRecGraph.mpr ⟨α, hα, rfl⟩⟩)
  have hLevProps : ∀ α ∈ aleph1In M, SouslinLevelOk M D c α := fun α hα => by
    have hAcc : ∀ γ : Ordinal.{u}, ∀ δ ∈ aleph1In M, δ.rank = γ → SouslinLevelOk M D c δ := fun γ =>
      WellFounded.induction
        (C := fun γ => ∀ δ ∈ aleph1In M, δ.rank = γ → SouslinLevelOk M D c δ)
        (wellFounded_lt (α := Ordinal.{u})) γ fun γ ih δ hδ1 hδr => by
          have hPrev : ∀ β ∈ δ, SouslinLevelOk M D c β := fun β hβ =>
            ih β.rank (hδr ▸ ZFSet.rank_lt_of_mem hβ) β
              (isOrdinal_aleph1In.isTransitive.mem_trans hβ hδ1) rfl
          by_cases h0 : δ = ∅
          · subst h0
            have h0B : (∅ : ZFSet.{u}) ∈ binSeqsIn M := ZFSet.mem_sep.mpr
              ⟨(TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem aleph1In_mem h2M)).mpr
                ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _⟩,
               ∅, omega_subset_aleph1In ZFSet.omega_zero,
               ⟨ZFSet.empty_subset _, fun x hx => (ZFSet.notMem_empty _ hx).elim⟩⟩
            dsimp only [SouslinLevelOk]
            rw [wfRec_eq]; dsimp only [souslinLevelStep]; simp only [↓reduceIte]
            refine ⟨fun t ht => (ZFSet.mem_singleton.mp ht) ▸ h0B,
              fun t ht => by
                rw [ZFSet.mem_singleton.mp ht]
                exact ⟨ZFSet.empty_subset _, fun x hx => (ZFSet.notMem_empty _ hx).elim⟩,
              isCountableIn_singleton (TransitiveModel.empty_mem M),
              fun _ _ β hβ => (ZFSet.notMem_empty _ hβ).elim,
              fun β hβ => (ZFSet.notMem_empty _ hβ).elim⟩
          · by_cases h1 : ∃ β ∈ δ, δ = insert β β
            · obtain ⟨β₀, hβ₀δ, hδeq⟩ := h1
              exact souslin_succ_level_ok hδ1 hβ₀δ hδeq hLevM (hPrev β₀ hβ₀δ)
            · exact souslin_limit_level_ok hDM hcM hcInj hGM_mem hLevM hδ1 h0 h1 hPrev
    exact hAcc α.rank α hα rfl
  let T := ZFSet.sUnion (ran G)
  have hTM : T ∈ M := TransitiveModel.sUnion_mem (ran_mem hGM_mem)
  have hTmem : ∀ t, t ∈ T ↔ ∃ α ∈ aleph1In M, t ∈ wfRec step α := by
    intro t; rw [ZFSet.mem_sUnion]; constructor
    · rintro ⟨L, hL, htL⟩
      obtain ⟨α, hαL⟩ := mem_ran.mp hL; obtain ⟨α', hα'1, hp⟩ := mem_wfRecGraph.mp hαL
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨α, hα'1, htL⟩
    · rintro ⟨α, hα1, ht⟩
      exact ⟨wfRec step α, mem_ran.mpr ⟨α, mem_wfRecGraph.mpr ⟨α, hα1, rfl⟩⟩, ht⟩
  have hTB : T ⊆ binSeqsIn M := fun t ht =>
    let ⟨α, hα1, htα⟩ := (hTmem t).mp ht; (hLevProps α hα1).1 htα
  have hTltCnt : ∀ α ∈ aleph1In M, IsCountableIn M (ZFSet.sep (fun t => dom t ∈ α) T) := by
    intro α hα1
    have hαM : α ∈ M := hTrans aleph1In_mem hα1
    let rα := restrict G α
    have hrαM : rα ∈ M := restrict_mem hGM_mem hαM
    have hEq : ZFSet.sep (fun t => dom t ∈ α) T = ZFSet.sUnion (ran rα) := by
      ext t; rw [ZFSet.mem_sep]; constructor
      · rintro ⟨htT, hdtα⟩
        obtain ⟨β, hβ1, htβ⟩ := (hTmem t).mp htT
        have hβα : β ∈ α := (dom_eq_of_isFunc ((hLevProps β hβ1).2.1 t htβ)) ▸ hdtα
        exact ZFSet.mem_sUnion.mpr ⟨wfRec step β, mem_ran.mpr ⟨β, mem_restrict.mpr
          ⟨mem_wfRecGraph.mpr ⟨β, hβ1, rfl⟩, β, hβα, wfRec step β, rfl⟩⟩, htβ⟩
      · intro h; obtain ⟨L, hL, htL⟩ := ZFSet.mem_sUnion.mp h
        obtain ⟨β, hβL⟩ := mem_ran.mp hL; obtain ⟨hG, β', hβ'α, w, hp⟩ := mem_restrict.mp hβL
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; obtain ⟨β'', hβ''1, hp'⟩ := mem_wfRecGraph.mp hG
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        exact ⟨(hTmem t).mpr ⟨β, hβ''1, htL⟩,
          (dom_eq_of_isFunc ((hLevProps β hβ''1).2.1 t htL)).symm ▸ hβ'α⟩
    rw [hEq]
    have hranCnt : IsCountableIn M (ran rα) := by
      have hrFn : IsFunction rα :=
        ⟨fun z hz => let ⟨_, β, _, w, h⟩ := mem_restrict.mp hz; h ▸ ⟨β, w, rfl⟩,
         fun a b₁ b₂ h1 h2 => by
           obtain ⟨h1G, _⟩ := mem_restrict.mp h1; obtain ⟨h2G, _⟩ := mem_restrict.mp h2
           obtain ⟨_, _, hp1⟩ := mem_wfRecGraph.mp h1G; obtain ⟨_, _, hp2⟩ := mem_wfRecGraph.mp h2G
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
           rfl⟩
      refine isCountableIn_of_hasSurjectionIn (ran_mem hrαM) hαM
        ⟨rα, hrαM, ⟨fun z hz => ?_, fun β hβ => ?_⟩, fun L hL => ?_⟩
        (isCountableIn_of_mem_aleph1In hα1)
      · obtain ⟨_, β, hβα, _, rfl⟩ := mem_restrict.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hβα, mem_ran.mpr ⟨β, hz⟩⟩
      · have hβ1 := isOrdinal_aleph1In.isTransitive.mem_trans hβ hα1
        have hm := mem_restrict.mpr ⟨mem_wfRecGraph.mpr ⟨β, hβ1, rfl⟩, β, hβ, wfRec step β, rfl⟩
        exact ⟨wfRec step β, hm, fun y hy => hrFn.2 β y (wfRec step β) hy hm⟩
      · obtain ⟨β, hβL⟩ := mem_ran.mp hL; obtain ⟨_, β', hβ'α, _, hp⟩ := mem_restrict.mp hβL
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨β, hβ'α, hβL⟩
    refine isCountableIn_sUnion_of_isCountableIn (ran_mem hrαM) hranCnt fun L hL => ?_
    obtain ⟨β, hβL⟩ := mem_ran.mp hL; obtain ⟨hG, _, _, _, hp⟩ := mem_restrict.mp hβL
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; obtain ⟨β', hβ'1, hp'⟩ := mem_wfRecGraph.mp hG
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'; exact (hLevProps β hβ'1).2.2.1
  refine ⟨T, hTM, fun t ht => ?_, ?_, fun t ht β hβ => ?_, fun t ht b hb => ?_,
    fun t ht β hβ hsub => ?_, fun A hAM hAT hAanti =>
      souslin_antichain_countable hDFunc hDstat hcM hcInj hTM hTB hTmem hLevM hLevProps hTltCnt
        hAM hAT hAanti⟩
  · obtain ⟨α, hα1, htα⟩ := (hTmem t).mp ht; exact ⟨α, hα1, (hLevProps α hα1).2.1 t htα⟩
  · intro h0
    have h0in0 : (∅ : ZFSet.{u}) ∈ wfRec step ∅ := by
      rw [wfRec_eq]; dsimp only [step, souslinLevelStep]
      simp only [↓reduceIte, ZFSet.mem_singleton]
    exact ZFSet.notMem_empty ∅
      (h0 ▸ (hTmem ∅).mpr ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, h0in0⟩)
  · obtain ⟨α, hα1, htα⟩ := (hTmem t).mp ht
    have hβα : β ∈ α := (dom_eq_of_isFunc ((hLevProps α hα1).2.1 t htα)) ▸ hβ
    exact (hTmem _).mpr ⟨β, isOrdinal_aleph1In.isTransitive.mem_trans hβα hα1,
      (hLevProps α hα1).2.2.2.1 t htα β hβα⟩
  · obtain ⟨α, hα1, htα⟩ := (hTmem t).mp ht
    rw [dom_eq_of_isFunc ((hLevProps α hα1).2.1 t htα)]
    have hs1 : insert α α ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 α hα1
    refine (hTmem _).mpr ⟨insert α α, hs1, ?_⟩
    rw [wfRec_eq]; dsimp only [step, souslinLevelStep]
    have hne : insert α α ≠ (∅ : ZFSet.{u}) := fun h =>
      ZFSet.notMem_empty _ (h ▸ ZFSet.mem_insert _ _)
    have hex : ∃ β ∈ insert α α, insert α α = insert β β := ⟨α, ZFSet.mem_insert _ _, rfl⟩
    simp only [hne, hex, ↓reduceIte]
    have hsF := insert_bin_isFunc (isOrdinal_aleph1In.mem hα1) ((hLevProps α hα1).2.1 t htα) hb
    have hsM := TransitiveModel.insert_mem
      (TransitiveModel.pair_mem (hTrans aleph1In_mem hα1) (hTrans h2M hb))
      (hTrans (hLevM α hα1) htα)
    have hsB : insert (ZFSet.pair α b) t ∈ binSeqsIn M := ZFSet.mem_sep.mpr
      ⟨(TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem aleph1In_mem h2M)).mpr
        ⟨hsM, fun z hz =>
          let ⟨γ, hγ, c', hc', heq⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
          heq ▸ ZFSet.pair_mem_prod.mpr
            ⟨isOrdinal_aleph1In.isTransitive.mem_trans hγ hs1, hc'⟩⟩,
       insert α α, hs1, hsF⟩
    exact ZFSet.mem_sep.mpr ⟨hsB, α, ZFSet.mem_insert _ _, rfl, wfRec step α,
      (TransitiveModel.mem_powersetIn binSeqsIn_mem).mpr ⟨hLevM α hα1, (hLevProps α hα1).1⟩,
      mem_wfRecGraph.mpr ⟨α, ZFSet.mem_insert _ _, rfl⟩, t, htα, b, hb, rfl⟩
  · obtain ⟨α, hα1, htα⟩ := (hTmem t).mp ht
    have hdomEq : dom t = α := dom_eq_of_isFunc ((hLevProps α hα1).2.1 t htα)
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα1)
        (isOrdinal_aleph1In.mem hβ) with hlt | rfl | hgt
    · obtain ⟨s, hsβ, hts⟩ := (hLevProps β hβ).2.2.2.2 α hlt t htα
      exact ⟨s, (hTmem s).mpr ⟨β, hβ, hsβ⟩, dom_eq_of_isFunc ((hLevProps β hβ).2.1 s hsβ), hts⟩
    · exact ⟨t, ht, hdomEq, fun _ h => h⟩
    · exact (ZFSet.mem_irrefl β (hsub (hdomEq ▸ hgt))).elim

end TopologyByExample.Forcing
