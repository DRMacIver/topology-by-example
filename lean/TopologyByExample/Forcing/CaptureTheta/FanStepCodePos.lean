/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FanStepNames
public import TopologyByExample.Forcing.CaptureTheta.TupleFan

/-!
# Positive Cantor-code hitting for the Laver-fan step

Given a `ReadTupleTower M X` and a coherent sequence of ultrafilter-family names
`U : ℕ → ZFSet`, this file supplies:
1. `exists_generic_of_mem_quotient`: any condition `r ∈ quotientCarrier P Q g G₀`
   extends to a `Q`-generic filter `G₁` over `M` projecting to `G₀`.
2. `fan_tree_lift`: a Laver tree `S ∈ F₀.poset.P` lifts to `F₁.poset.P` whenever
   `F₁.fan` agrees with `F₀.fan` on `P(ω)^{W₀}`.
3. `fan_branch_eq_of_emb`: the generic branch of `fanSnd` is preserved along
   any `fanProd_complete_embed_spec` complete embedding.
4. `preimage_eq_projImage`: `strongCompleteEmbed` preimages match `projImage`.
5. `CodeEvalAt` + `codeEvalAt_uniform` + `exists_eval_of_codeEvalAt`: uniform
   forcing predicate witnessing a deterministic well-founded code with prescribed
   rank function `r_ev`, bound `α`, and root rank `β₀`.
6. `exists_generic_hitting_code`: for any `q' ∈ evalRO (FP n) (PosCode ...)`,
   there is an `FP (n + k)`-generic `H₁_raw` containing `emb q'` in which
   `evalCodeOn M[H₁_raw] k (val (emb.preimage H₁_raw) C_fp) (dropFirst n k z_{n+k})`
   holds.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureWide
open CaptureBorelStep CaptureIteration CaptureGuides CaptureEvents CaptureFan
open TreePoset CaptureFormula

variable {M : CTM.{u}} {X : ZFSet.{u}}

/-! ### 1. Generic lifting through a forcing projection -/

/-- Any condition `r ∈ quotientCarrier P Q g G₀` lies in a `Q`-generic filter
`G₁` over `M` with `projImage P g G₁ = G₀`. -/
theorem exists_generic_of_mem_quotient {P Q : ForcingPoset M.carrier} {g r : ZFSet.{u}}
    (hπ : HasProjection P Q g) {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric P G₀)
    (hr : r ∈ quotientCarrier P Q g G₀) :
    ∃ G₁ : Set ZFSet.{u}, ∃ _ : IsGeneric Q G₁,
      r ∈ G₁ ∧ projImage P g G₁ = G₀ := by
  let N := M.extend P hG₀
  let QP := quotientPoset P Q g hπ hG₀
  have hsub : M.carrier ⊆ N.carrier := subset_genericExtension P hG₀.one_mem
  have hgm := hsub hπ.mem
  have hPm := hsub P.P_mem
  have hPlm := hsub P.le_mem
  have hQm := hsub Q.P_mem
  have hQlm := hsub Q.le_mem
  have hGm := genericSet_mem_genericExtension P hG₀.toIsFilter
  have hQCm := quotientCarrier_mem P Q g hπ hG₀
  obtain ⟨K, hK, hrK⟩ := exists_generic N QP hr
  have hK_sub_Q : ∀ q ∈ K, q ∈ Q.P := fun q hq ↦
    ((mem_quotientCarrier (hπ := hπ) hG₀).mp (hK.subset hq)).1
  have hK_g_G₀ : ∀ q ∈ K, apply g q ∈ G₀ := fun q hq ↦
    ((mem_quotientCarrier (hπ := hπ) hG₀).mp (hK.subset hq)).2
  have hfilt : IsFilter Q K := by
    refine ⟨hK_sub_Q, ?_, ?_, ?_⟩
    · have h1 : Q.one ∈ QP.P := (mem_quotientCarrier (hπ := hπ) hG₀).mpr
        ⟨Q.one_mem_P, by rw [hπ.map_one]; exact hG₀.one_mem⟩
      exact hK.upward hrK h1 (QP.le_one r hr)
    · intro q₁ q₂ hq₁ hq₂ hle
      have hq₂Q : q₂ ∈ QP.P := (mem_quotientCarrier (hπ := hπ) hG₀).mpr
        ⟨hq₂, hG₀.upward (hK_g_G₀ q₁ hq₁) (apply_mem_codomain hπ.func hq₂)
          (hπ.mono q₁ (hK_sub_Q q₁ hq₁) q₂ hq₂ hle)⟩
      exact hK.upward hq₁ hq₂Q
        ((quotientPoset_le (hπ := hπ) hG₀).mpr ⟨hle, hK.subset hq₁, hq₂Q⟩)
    · intro q₁ q₂ hq₁ hq₂
      obtain ⟨u, huK, hu₁, hu₂⟩ := hK.directed hq₁ hq₂
      exact ⟨u, huK, ((quotientPoset_le (hπ := hπ) hG₀).mp hu₁).1,
        ((quotientPoset_le (hπ := hπ) hG₀).mp hu₂).1⟩
  have hgen : IsGeneric Q K := by
    refine ⟨hfilt, fun D hDm hDd ↦ ?_⟩
    let D' := ZFSet.sep (fun q ↦ q ∈ D) QP.P
    have hD'm : D' ∈ N.carrier :=
      have _ := hsub hDm
      sep_mem_of_definable (by zfdef) hQCm
    have hD'd : QP.IsDense D' := fun q hq ↦ by
      obtain ⟨hqQ, hqg⟩ := (mem_quotientCarrier (hπ := hπ) hG₀).mp hq
      let E := ZFSet.sep (fun p ↦ ¬ P.Compat p (apply g q) ∨
        ∃ d ∈ D, d ∈ Q.P ∧ Q.Le d q ∧ P.Le p (apply g d)) P.P
      have hEm : E ∈ M.carrier := by
        have hgm' := hπ.mem; have hPm' := P.P_mem; have hPlm' := P.le_mem
        have hQm' := Q.P_mem; have hQlm' := Q.le_mem
        have hgqm := TransitiveModel.trans P.P_mem (apply_mem_codomain hπ.func hqQ)
        have hqm := TransitiveModel.trans Q.P_mem hqQ
        have hcomp : Definable1 M.carrier fun p ↦ P.Compat p (apply g q) := by
          have h : Definable1 M.carrier fun p ↦
              ∃ u ∈ P.P, P.Le u p ∧ P.Le u (apply g q) := by
            zfdef [CapturePatterns.le_def P]
          exact h
        have hdef : Definable1 M.carrier fun p ↦
            ¬ P.Compat p (apply g q) ∨
              ∃ d ∈ D, d ∈ Q.P ∧ Q.Le d q ∧
                ∃ gd ∈ P.P, ZFSet.pair d gd ∈ g ∧ P.Le p gd := by
          zfdef [hcomp, CapturePatterns.le_def Q, CapturePatterns.le_def P]
        have heq : E = ZFSet.sep (fun p ↦
            ¬ P.Compat p (apply g q) ∨
              ∃ d ∈ D, d ∈ Q.P ∧ Q.Le d q ∧
                ∃ gd ∈ P.P, ZFSet.pair d gd ∈ g ∧ P.Le p gd) P.P := by
          ext p; simp only [E, ZFSet.mem_sep]
          refine and_congr_right fun _ ↦ or_congr_right
            (exists_congr fun d ↦ and_congr_right fun _ ↦
              and_congr_right fun hdQ ↦ and_congr_right fun _ ↦ ?_)
          exact ⟨fun hle ↦ ⟨apply g d, apply_mem_codomain hπ.func hdQ,
              graph hπ.func hdQ, hle⟩,
            fun ⟨gd, _, hdg, hle⟩ ↦
              (apply_eq_of_mem (isFunction_of_isFunc hπ.func) hdg).symm ▸ hle⟩
        rw [heq]; exact sep_mem_of_definable hdef P.P_mem
      have hEd : P.IsDense E := fun p hp ↦ by
        by_cases hc : P.Compat p (apply g q)
        · obtain ⟨u, hu, hup, huq⟩ := hc
          obtain ⟨q', hq'Q, hq'q, hgq'u⟩ := hπ.lift q hqQ u hu huq
          obtain ⟨d, hdD, hdq'⟩ := hDd q' hq'Q
          have hdQ := hdq'.mem_left
          exact ⟨apply g d, ZFSet.mem_sep.mpr ⟨apply_mem_codomain hπ.func hdQ,
            .inr ⟨d, hdD, hdQ, hdq'.trans hq'q,
              P.le_refl _ (apply_mem_codomain hπ.func hdQ)⟩⟩,
            (hπ.mono d hdQ q' hq'Q hdq').trans (hgq'u.trans hup)⟩
        · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inl hc⟩, P.le_refl p hp⟩
      obtain ⟨p, hpG, hpE⟩ := hG₀.meets_dense E hEm hEd
      rcases (ZFSet.mem_sep.mp hpE).2 with hnc | ⟨d, hdD, hdQ, hdq, hpgd⟩
      · obtain ⟨u, huG, hup, huq⟩ := hG₀.directed hpG hqg
        exact (hnc ⟨u, hG₀.subset huG, hup, huq⟩).elim
      · have hdQC : d ∈ QP.P := (mem_quotientCarrier (hπ := hπ) hG₀).mpr
          ⟨hdQ, hG₀.upward hpG (apply_mem_codomain hπ.func hdQ) hpgd⟩
        exact ⟨d, ZFSet.mem_sep.mpr ⟨hdQC, hdD⟩,
          (quotientPoset_le (hπ := hπ) hG₀).mpr ⟨hdq, hdQC, hq⟩⟩
    obtain ⟨d, hdK, hdD'⟩ := hK.meets_dense D' hD'm hD'd
    exact ⟨d, hdK, (ZFSet.mem_sep.mp hdD').2⟩
  refine ⟨K, hgen, hrK, Set.ext fun p ↦ ?_⟩
  constructor
  · rintro ⟨hp, q, hqK, hqp⟩
    exact hG₀.upward (hK_g_G₀ q hqK) hp hqp
  · intro hpG
    have hpP := hG₀.subset hpG
    let D_p := ZFSet.sep (fun q ↦ P.Le (apply g q) p) QP.P
    have hDpm : D_p ∈ N.carrier := by
      have hPmN := hsub P.P_mem; have hlmN := hsub P.le_mem
      have hgN := hsub hπ.mem; have hpN := hsub (TransitiveModel.trans P.P_mem hpP)
      have hdef : Definable1 N.carrier fun q ↦
          ∃ gq ∈ P.P, ZFSet.pair q gq ∈ g ∧ ZFSet.pair gq p ∈ P.le := by zfdef
      have heq : D_p = ZFSet.sep (fun q ↦
          ∃ gq ∈ P.P, ZFSet.pair q gq ∈ g ∧ P.Le gq p) QP.P := by
        ext q; simp only [D_p, ZFSet.mem_sep]
        refine and_congr_right fun hq ↦ ?_
        have hqQ := ((mem_quotientCarrier (hπ := hπ) hG₀).mp hq).1
        exact ⟨fun hle ↦ ⟨apply g q, apply_mem_codomain hπ.func hqQ,
            graph hπ.func hqQ, hle⟩,
          fun ⟨gq, _, hqg, hle⟩ ↦
            (apply_eq_of_mem (isFunction_of_isFunc hπ.func) hqg).symm ▸ hle⟩
      rw [heq]; exact sep_mem_of_definable hdef hQCm
    have hDpd : QP.IsDense D_p := fun q hq ↦ by
      obtain ⟨hqQ, hqg⟩ := (mem_quotientCarrier (hπ := hπ) hG₀).mp hq
      let E_p := ZFSet.sep (fun u ↦
        ¬ P.Compat u (apply g q) ∨ ¬ P.Compat u p ∨
        ∃ r ∈ Q.P, Q.Le r q ∧ P.Le (apply g r) p ∧ P.Le u (apply g r)) P.P
      have hEpm : E_p ∈ M.carrier := by
        have hPm := P.P_mem; have hQm := Q.P_mem
        have hPlm := P.le_mem; have hQlm := Q.le_mem; have hgm := hπ.mem
        have hgqm := TransitiveModel.trans hPm (apply_mem_codomain hπ.func hqQ)
        have hpm := TransitiveModel.trans hPm hpP
        have hqm := TransitiveModel.trans hQm hqQ
        have hcomp1 : Definable1 M.carrier fun u ↦ P.Compat u (apply g q) := by
          have h : Definable1 M.carrier fun u ↦
              ∃ w ∈ P.P, P.Le w u ∧ P.Le w (apply g q) := by
            zfdef [CapturePatterns.le_def P]
          exact h
        have hcomp2 : Definable1 M.carrier fun u ↦ P.Compat u p := by
          have h : Definable1 M.carrier fun u ↦
              ∃ w ∈ P.P, P.Le w u ∧ P.Le w p := by
            zfdef [CapturePatterns.le_def P]
          exact h
        have hdef : Definable1 M.carrier fun u ↦
            ¬ P.Compat u (apply g q) ∨ ¬ P.Compat u p ∨
            ∃ r ∈ Q.P, Q.Le r q ∧ ∃ gr ∈ P.P, ZFSet.pair r gr ∈ g ∧
              P.Le gr p ∧ P.Le u gr := by
          zfdef [hcomp1, hcomp2, CapturePatterns.le_def P, CapturePatterns.le_def Q]
        have heq : E_p = ZFSet.sep (fun u ↦
            ¬ P.Compat u (apply g q) ∨ ¬ P.Compat u p ∨
            ∃ r ∈ Q.P, Q.Le r q ∧ ∃ gr ∈ P.P, ZFSet.pair r gr ∈ g ∧
              P.Le gr p ∧ P.Le u gr) P.P := by
          ext u; simp only [E_p, ZFSet.mem_sep]
          refine and_congr_right fun _ ↦ or_congr_right (or_congr_right
            (exists_congr fun r ↦ and_congr_right fun hr ↦ and_congr_right fun _ ↦ ?_))
          exact ⟨fun ⟨h1, h2⟩ ↦ ⟨apply g r, apply_mem_codomain hπ.func hr,
              graph hπ.func hr, h1, h2⟩,
            fun ⟨gr, _, hrg, h1, h2⟩ ↦
              (apply_eq_of_mem (isFunction_of_isFunc hπ.func) hrg).symm ▸ ⟨h1, h2⟩⟩
        rw [heq]; exact sep_mem_of_definable hdef hPm
      have hEpd : P.IsDense E_p := fun v hv ↦ by
        by_cases hc1 : P.Compat v (apply g q)
        · obtain ⟨w, hw, hwv, hwq⟩ := hc1
          by_cases hc2 : P.Compat w p
          · obtain ⟨z, hz, hzw, hzp⟩ := hc2
            obtain ⟨r, hrQ, hrq, hgrz⟩ := hπ.lift q hqQ z hz (hzw.trans hwq)
            have hgrP := apply_mem_codomain hπ.func hrQ
            exact ⟨apply g r, ZFSet.mem_sep.mpr ⟨hgrP, .inr (.inr
              ⟨r, hrQ, hrq, hgrz.trans hzp, P.le_refl _ hgrP⟩)⟩,
              hgrz.trans (hzw.trans hwv)⟩
          · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inr (.inl hc2)⟩, hwv⟩
        · exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, .inl hc1⟩, P.le_refl v hv⟩
      obtain ⟨u, huG, huE⟩ := hG₀.meets_dense E_p hEpm hEpd
      rcases (ZFSet.mem_sep.mp huE).2 with hnc1 | hnc2 | ⟨r, hrQ, hrq, hgrp, hugr⟩
      · obtain ⟨w, hwG, hwu, hwq⟩ := hG₀.directed huG hqg
        exact (hnc1 ⟨w, hG₀.subset hwG, hwu, hwq⟩).elim
      · obtain ⟨w, hwG, hwu, hwp⟩ := hG₀.directed huG hpG
        exact (hnc2 ⟨w, hG₀.subset hwG, hwu, hwp⟩).elim
      · have hrQC : r ∈ QP.P := (mem_quotientCarrier (hπ := hπ) hG₀).mpr
          ⟨hrQ, hG₀.upward huG (apply_mem_codomain hπ.func hrQ) hugr⟩
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hrQC, hgrp⟩,
          (quotientPoset_le (hπ := hπ) hG₀).mpr ⟨hrq, hrQC, hq⟩⟩
    obtain ⟨q, hqK, hqD⟩ := hK.meets_dense D_p hDpm hDpd
    exact ⟨hpP, q, hqK, (ZFSet.mem_sep.mp hqD).2⟩

/-! ### 2. Lifting a Laver tree across an ultrafilter extension -/

/-- A Laver tree `T ∈ F₀.poset.P` with stem `s` stays in `F₁.poset.P` with
the same stem whenever `W₀ ⊆ W₁` and `F₁.fan` extends `F₀.fan` on `P(ω)^{W₀}`. -/
theorem fan_tree_lift {W₀ W₁ : Set ZFSet.{u}} [TransitiveModel W₀] [TransitiveModel W₁]
    {F₀ : CaptureFan.System W₀} {F₁ : CaptureFan.System W₁}
    (hW₀W₁ : W₀ ⊆ W₁)
    (hext : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ A ∈ powersetIn W₀ ZFSet.omega.{u},
      A ∈ F₀.fan t → A ∈ F₁.fan t)
    {T s : ZFSet.{u}} (hTP : T ∈ F₀.poset.P) (hstem : F₀.Stem T s) :
    T ∈ F₁.poset.P ∧ F₁.Stem T s := by
  obtain ⟨hTL, _⟩ := F₀.mem_poset.mp hTP
  have hstem₁ : F₁.Stem T s := by
    refine ⟨hstem.1, hstem.2.1, fun t ht hst ↦ ?_⟩
    have ht_seq : t ∈ finSeqs ZFSet.omega.{u} := hTL.2.1 ht
    have hlab_p : CreatureQSet.lab T t ∈ powersetIn W₀ ZFSet.omega.{u} :=
      (mem_powersetIn omega_mem).mpr
        ⟨CreatureQSet.lab_mem hTL.1
          (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) ht_seq),
         ZFSet.sep_subset⟩
    exact hext t ht_seq _ hlab_p (hstem.2.2 t ht hst)
  have hTL₁ : IsLaverTree W₁ T :=
    ⟨hW₀W₁ hTL.1, hTL.2.1, hTL.2.2.1, ⟨s, hstem₁.laver hTL.2.1⟩⟩
  exact ⟨F₁.mem_poset.mpr ⟨hTL₁, s, hstem₁⟩, hstem₁⟩

/-! ### 3. Branch preservation & `preimage_eq_projImage` -/

/-- For any `fanProd_complete_embed_spec` complete embedding `emb`, the
generic branch of `fanSnd` of `emb.preimage G_Q` equals the generic branch
of `fanSnd` of `G_Q`. -/
theorem fan_branch_eq_of_emb
    {P Q : ForcingPoset M.carrier} {U_P U_Q : ZFSet.{u}}
    (i : CompleteEmbedding P Q)
    {hUP : Name P U_P} {hUQ : Name Q U_Q}
    {hfP : ∀ G, ∀ hG : IsGeneric P G, IsFamily (M.extend P hG).carrier (val G U_P)}
    {hfQ : ∀ G, ∀ hG : IsGeneric Q G, IsFamily (M.extend Q hG).carrier (val G U_Q)}
    (e : CompleteEmbedding (fanProdPoset P U_P hUP hfP) (fanProdPoset Q U_Q hUQ hfQ))
    (he : e.fn = fanEmbedFn i U_P U_Q)
    {G_Q : Set ZFSet.{u}} (hGQ : IsGeneric (fanProdPoset Q U_Q hUQ hfQ) G_Q) :
    branch (fanSnd Q U_Q hUQ hfQ G_Q hGQ) =
      branch (fanSnd P U_P hUP hfP (e.preimage G_Q) (e.preimage_isGeneric hGQ)) := by
  let hK_Q := fanProd_snd_generic hGQ
  let hK_P := fanProd_snd_generic (e.preimage_isGeneric hGQ)
  have hsub : branch (fanSnd P U_P hUP hfP (e.preimage G_Q) (e.preimage_isGeneric hGQ)) ⊆
      branch (fanSnd Q U_Q hUQ hfQ G_Q hGQ) := by
    intro z hz
    have hzp := (System.isFunc_branch hK_P).1 hz
    obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp hzp
    obtain ⟨T₀, hT₀, s, hstem, hzs⟩ := (System.pair_mem_branch hK_P).mp hz
    have hT₀_mem := hT₀
    obtain ⟨-, p, hpGP, s', hs', τ, hτ, hc_mem, hT₀_sub⟩ := hT₀
    obtain ⟨_, _, _, _, _, _, heq, hfor⟩ := mem_fanCarrier.mp
      ((e.preimage_isGeneric hGQ).subset hc_mem)
    obtain ⟨rfl, hr⟩ := ZFSet.pair_inj.mp heq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr
    have hT₀_pos := hK_P.subset hT₀_mem
    have hfc₀ := fanCond_of_forced (hUn := hUP) (hs := hs') (hτ := hτ) hfor
      (fanProd_fst_generic (e.preimage_isGeneric hGQ)) hpGP
    have hs_sub : s ⊆ s' := hfc₀.2.2.mono
      ((familySystem (hUP.value _) (hfP _ _)).le_iff.mpr
        ⟨hfc₀.2.1, hT₀_pos, hT₀_sub⟩) hstem
    have hmem_Q : ZFSet.pair (apply i.fn p) (ZFSet.pair s' (mapNiceName i τ)) ∈ G_Q := by
      have hm := hc_mem.2
      rwa [fanEmbedFn_apply i e he ((e.preimage_isGeneric hGQ).subset hc_mem)] at hm
    have hm_τ := mapNiceName_mem i (name_of_mem_nicePool hτ).mem
    have hfor_Q : fanCondReq.Forced M.carrier Q.P Q.le (apply i.fn p) U_Q
        (check Q.one s') (check Q.one ∅) (mapNiceName i τ) := by
      obtain ⟨_, _, _, _, _, _, he', hf⟩ := mem_fanCarrier.mp (hGQ.subset hmem_Q)
      obtain ⟨rfl, hr'⟩ := ZFSet.pair_inj.mp he'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr'
      exact hf
    have hpGQ : apply i.fn p ∈ fanFst Q G_Q :=
      ⟨i.apply_mem_P hpGP.1, s', hs', _, hm_τ, hmem_Q⟩
    have hfc := fanCond_of_forced (hUn := hUQ) (hs := hs') (hτ := hm_τ) hfor_Q
      (fanProd_fst_generic hGQ) hpGQ
    exact (System.pair_mem_branch hK_Q).mpr
      ⟨val (fanFst Q G_Q) (mapNiceName i τ),
       ⟨hfc.2.1, _, hpGQ, s', hs', _, hm_τ, hmem_Q, fun _ h ↦ h⟩,
       s', hfc.2.2, hs_sub hzs⟩
  have hfP' := System.isFunc_branch hK_P
  have hfQ' := System.isFunc_branch hK_Q
  exact (func_ext hfP' hfQ' fun a ha ↦ by
    have hp := pair_apply_mem (isFunction_of_isFunc hfP') ((dom_eq_of_isFunc hfP').symm ▸ ha)
    exact (apply_eq_of_mem (isFunction_of_isFunc hfQ') (hsub hp)).symm).symm

/-- `strongCompleteEmbed`'s preimage coincides with `projImage`. -/
theorem strong_preimage_eq_projImage (T : StrongThetaTower M X) (m k : ℕ)
    (G : Set ZFSet.{u}) (hG : IsGeneric (T.order (m + k)) G) :
    (strongCompleteEmbed T m k).preimage G = projImage (T.order m) (T.forget m k) G := by
  let i := strongCompleteEmbed T m k
  ext q
  constructor
  · rintro ⟨hq, hiqG⟩
    refine ⟨hq, apply i.fn q, hiqG, ?_⟩
    have heq := (strongCompleteEmbed_equiv T m k hq).1
    have hfm := (T.proj m k).mono _ (i.apply_mem_P hq) _ (T.embed_mem m k q hq) heq
    rwa [T.forget_embed m k q hq] at hfm
  · rintro ⟨hq, r, hrG, hle⟩
    refine ⟨hq, hG.upward hrG (i.apply_mem_P hq) ?_⟩
    exact (T.pull_cone m k r q (hG.subset hrG) hq hle).trans
      (strongCompleteEmbed_equiv T m k hq).2

/-! ### 4. Uniform predicate `CodeEvalAt` -/

private theorem uniform_mem_dom_ce : Uniform.{u} fun _ _ ρ ↦ ρ 0 ∈ dom (ρ 1) := by
  have h : Uniform.{u} fun V _ ρ ↦
      ∃ y ∈ V, ∃ z ∈ V, z = ZFSet.pair (ρ 0) y ∧ z ∈ ρ 1 :=
    ex (ex ((CaptureFormula.eq (.var 0) (Term.pair (.var 2) (.var 1))).and
      (CaptureFormula.mem (.var 0) (.var 3))))
  exact h.of_iff fun V _ ρ hρ ↦ by
    constructor
    · rintro ⟨y, _, z, _, rfl, hz⟩; exact mem_dom.mpr ⟨y, hz⟩
    · intro hd
      obtain ⟨y, hy⟩ := mem_dom.mp hd
      have hz := TransitiveModel.trans (hρ 1) hy
      have hyV : y ∈ V := TransitiveModel.trans (TransitiveModel.trans hz (by
        unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
      exact ⟨y, hyV, ZFSet.pair (ρ 0) y, hz, rfl, hy⟩

private theorem term_dom_ce : Term.{u} fun _ _ ρ ↦ dom (ρ 0) :=
  ⟨fun _ _ ρ h ↦ dom_mem (h 0),
    (all ((CaptureFormula.mem (.var 0) (.var 1)).iff
      (app₂ (R := fun _ _ a b ↦ a ∈ dom b) uniform_mem_dom_ce (.var 0) (.var 2)))).of_iff
      fun V _ ρ hρ ↦ by
        constructor
        · intro hall; refine ZFSet.ext fun x ↦ ?_
          by_cases hx : x ∈ V
          · exact hall x hx
          · exact ⟨fun h1 ↦ (hx (TransitiveModel.trans (hρ 0) h1)).elim,
              fun h1 ↦ (hx (TransitiveModel.trans (dom_mem (hρ 1)) h1)).elim⟩
        · intro he _ _; rw [he]⟩

private theorem term_snoc_ce {t s : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
    (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : Term t) (hs : Term s) :
    Term.{u} fun V _ ρ ↦ snocSeq (t V ρ) (s V ρ) :=
  ⟨fun V _ ρ h ↦ CaptureBorelStep.snocSeq_mem (ht.mem V ρ h) (hs.mem V ρ h),
    app₃ (R := fun _ _ y a b ↦ y = snocSeq a b) (by
      have h : Uniform.{u} fun V _ ρ ↦
          ∃ d ∈ V,
            (∀ x ∈ V, x ∈ d ↔ x ∈ dom (ρ 1)) ∧
            ∀ z ∈ V, z ∈ ρ 0 ↔ z ∈ ρ 1 ∨ z = ZFSet.pair d (ρ 2) :=
        ex (Uniform.and
          (all ((CaptureFormula.mem (.var 0) (.var 1)).iff
            (app₂ (R := fun _ _ a b ↦ a ∈ dom b) uniform_mem_dom_ce (.var 0) (.var 3))))
          (all ((CaptureFormula.mem (.var 0) (.var 2)).iff
            ((CaptureFormula.mem (.var 0) (.var 3)).or
              (CaptureFormula.eq (.var 0) (Term.pair (.var 1) (.var 4)))))))
      exact h.of_iff fun V _ ρ hρ ↦ by
        constructor
        · rintro ⟨d, _, hd, hmem⟩
          have hdeq : d = dom (ρ 1) := ZFSet.ext fun x ↦ by
            by_cases hx : x ∈ V
            · exact hd x hx
            · exact ⟨fun h1 ↦ (hx (TransitiveModel.trans ‹d ∈ V› h1)).elim,
                fun h1 ↦ (hx (TransitiveModel.trans (dom_mem (hρ 1)) h1)).elim⟩
          subst hdeq
          refine ZFSet.ext fun z ↦ ?_
          by_cases hz : z ∈ V
          · exact (hmem z hz).trans (by rw [snocSeq, ZFSet.mem_insert_iff, or_comm])
          · exact ⟨fun h1 ↦ (hz (TransitiveModel.trans (hρ 0) h1)).elim,
              fun h1 ↦ (hz (TransitiveModel.trans
                (CaptureBorelStep.snocSeq_mem (hρ 1) (hρ 2)) h1)).elim⟩
        · intro heq
          exact ⟨dom (ρ 1), dom_mem (hρ 1), fun _ _ ↦ Iff.rfl, fun z _ ↦ by
            rw [heq, snocSeq, ZFSet.mem_insert_iff, or_comm]⟩)
      (.var 0) ht.shift hs.shift⟩

private theorem term_zf0_ce : Term.{u} fun _ _ _ ↦ zfNat.{u} 0 :=
  ⟨fun _ _ _ _ ↦ TransitiveModel.trans omega_mem (zfNat_mem_omega 0),
    (all ((CaptureFormula.mem (.var 0) (.var 1)).iff
      (CaptureFormula.eq (.var 0) (.var 0)).not)).of_iff fun V _ ρ hρ ↦ by
        constructor
        · intro h; ext x; by_cases hx : x ∈ V
          · simp only [zfNat]
            have hx' : x ∈ ρ 0 ↔ ¬ x = x := h x hx
            exact hx'.trans (by simp)
          · exact ⟨fun h1 ↦ (hx (TransitiveModel.trans (hρ 0) h1)).elim,
              fun h1 ↦ by simp [zfNat] at h1⟩
        · intro h x _; rw [h]; simp [zfNat]⟩

private theorem term_zf1_ce : Term.{u} fun _ _ _ ↦ zfNat.{u} 1 :=
  ⟨fun _ _ _ _ ↦ TransitiveModel.trans omega_mem (zfNat_mem_omega 1),
    (all ((CaptureFormula.mem (.var 0) (.var 1)).iff
      (CaptureFormula.eq (.var 0) term_zf0_ce))).of_iff fun V _ ρ hρ ↦ by
        constructor
        · intro h; ext x; by_cases hx : x ∈ V
          · have hx' : x ∈ ρ 0 ↔ x = zfNat 0 := h x hx
            exact hx'.trans (by simp [zfNat])
          · exact ⟨fun h1 ↦ (hx (TransitiveModel.trans (hρ 0) h1)).elim,
              fun h1 ↦ (hx (by
                have he : x = ∅ := by simpa [zfNat] using h1
                rw [he]; exact empty_mem V)).elim⟩
        · intro h x _; rw [h]; simp [zfNat]⟩

private theorem term_zf2_ce : Term.{u} fun _ _ _ ↦ zfNat.{u} 2 :=
  ⟨fun _ _ _ _ ↦ TransitiveModel.trans omega_mem (zfNat_mem_omega 2),
    (all ((CaptureFormula.mem (.var 0) (.var 1)).iff
      ((CaptureFormula.eq (.var 0) term_zf0_ce).or
        (CaptureFormula.eq (.var 0) term_zf1_ce)))).of_iff fun V _ ρ hρ ↦ by
        constructor
        · intro h; ext x; by_cases hx : x ∈ V
          · have hx' : x ∈ ρ 0 ↔ x = zfNat 0 ∨ x = zfNat 1 := h x hx
            exact hx'.trans (by simp [zfNat, ZFSet.mem_insert_iff, ZFSet.mem_singleton, or_comm])
          · exact ⟨fun h1 ↦ (hx (TransitiveModel.trans (hρ 0) h1)).elim,
              fun h1 ↦ by
                have hm : x = {∅} ∨ x = ∅ := by simpa [zfNat] using h1
                rcases hm with rfl | rfl
                · exact (hx (singleton_mem (empty_mem V))).elim
                · exact (hx (empty_mem V)).elim⟩
        · intro h x _; rw [h]; simp [zfNat, ZFSet.mem_insert_iff, ZFSet.mem_singleton, or_comm]⟩

/-- Uniform witness that `C` is a deterministic well-founded Borel code of
arity `k` evaluated by rank function `r_ev : D → α` with root rank `β₀`
(with `fs = finSeqs ZFSet.omega` passed as a parameter). -/
@[nolint unusedArguments]
def CodeEvalAt (W : Set ZFSet.{u}) [TransitiveModel W]
    (C k α r_ev β₀ fs : ZFSet.{u}) : Prop :=
  (∀ z ∈ C, ∃ u ∈ fs, ∃ c ∈ W, z = ZFSet.pair u c ∧
    (c = zfNat 0 ∨ c = zfNat 1 ∨
      ∃ i ∈ k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        c = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)))) ∧
  (∀ s ∈ W, ∀ c₁ ∈ W, ∀ c₂ ∈ W,
    ZFSet.pair s c₁ ∈ C → ZFSet.pair s c₂ ∈ C → c₁ = c₂) ∧
  ∃ D ∈ W, ZFSet.IsFunc D α r_ev ∧ ∅ ∈ D ∧ ZFSet.pair ∅ β₀ ∈ r_ev ∧
    ∀ s ∈ D,
      (∃ i ∈ k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C) ∨
      (ZFSet.pair s (zfNat 0) ∈ C ∧
        ∃ s' ∈ D, s' = snocSeq s (zfNat 0) ∧
          ∃ γ ∈ α, ∃ γ' ∈ γ,
            ZFSet.pair s γ ∈ r_ev ∧ ZFSet.pair s' γ' ∈ r_ev) ∨
      (ZFSet.pair s (zfNat 1) ∈ C ∧
        ∀ m ∈ ZFSet.omega.{u}, ∃ s' ∈ D, s' = snocSeq s m ∧
          ∃ γ ∈ α, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ r_ev ∧ ZFSet.pair s' γ' ∈ r_ev)

/-- `CodeEvalAt` is uniformly definable across all transitive models `W`. -/
theorem codeEvalAt_uniform :
    Uniform.{u} fun W _ ρ ↦ CodeEvalAt W (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  unfold CodeEvalAt
  uform [term_zf0_ce, term_zf1_ce, term_zf2_ce,
    term_snoc_ce (Term.var _) term_zf0_ce,
    term_snoc_ce (Term.var _) (Term.var _)]

/-- Construct an evaluation table `E_ev` on `cantorRealsIn W` from `CodeEvalAt`. -/
theorem exists_eval_of_codeEvalAt {W : Set ZFSet.{u}} [TransitiveModel W]
    {C α r_ev β₀ : ZFSet.{u}} {k : ℕ}
    (hCm : C ∈ W) (hαm : α ∈ W) (hrm : r_ev ∈ W) (hord : α.IsOrdinal)
    (hce : CodeEvalAt W C (zfNat k) α r_ev β₀ (finSeqs ZFSet.omega.{u})) :
    C ⊆ codeBase (zfNat k) ∧ IsDetCode C ∧
    ∃ E_ev ∈ W,
      IsCodeEval W (cantorRealsIn W) (zfNat k) C E_ev α r_ev ∧ ∅ ∈ dom E_ev := by
  obtain ⟨hCsub', hdet', D, hDm, hrf, hd0, -, hnode⟩ := hce
  have hCsub : C ⊆ codeBase (zfNat k) := fun z hz ↦ by
    obtain ⟨u, hu, c, _, rfl, hc⟩ := hCsub' z hz
    exact ZFSet.pair_mem_prod.mpr ⟨hu, by
      rcases hc with rfl | rfl | ⟨i, hi, j, hj, b, hb, rfl⟩
      · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_iff.mpr (.inl rfl)))
      · exact ZFSet.mem_union.mpr
          (.inl (ZFSet.mem_insert_iff.mpr (.inr (ZFSet.mem_singleton.mpr rfl))))
      · exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
            ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
           i, hi, j, hj, b, hb, rfl⟩))⟩
  have hdet : IsDetCode C := fun s c₁ c₂ h1 h2 ↦ by
    obtain ⟨u₁, hu₁, c₁', hc₁m, he₁, -⟩ := hCsub' _ h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    obtain ⟨_, _, c₂', hc₂m, he₂, -⟩ := hCsub' _ h2
    obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp he₂
    exact hdet' s (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hu₁)
      c₁ hc₁m c₂ hc₂m h1 h2
  obtain ⟨E_ev, hEvm, hce_ev, hdom⟩ := exists_eval_of_rank
    cantorRealsIn_mem (zfNat_mem_omega k) hCm hDm hαm hrm hord (isFunction_of_isFunc hrf)
    (dom_eq_of_isFunc hrf)
    (fun s hs ↦ apply_mem_codomain hrf hs)
    (fun s hs ↦ by
      rcases hnode s hs with hcyl | ⟨hc, s', hs', rfl, γ, _, γ', hγ', hr1, hr2⟩ |
          ⟨hc, hall⟩
      · exact .inl hcyl
      · exact .inr (.inl ⟨hc, hs', by
          rw [apply_eq_of_mem (isFunction_of_isFunc hrf) hr1,
              apply_eq_of_mem (isFunction_of_isFunc hrf) hr2]
          exact hγ'⟩)
      · exact .inr (.inr ⟨hc, fun m hm ↦ by
          obtain ⟨s', hs', rfl, γ, _, γ', hγ', hr1, hr2⟩ := hall m hm
          exact ⟨hs', by
            rw [apply_eq_of_mem (isFunction_of_isFunc hrf) hr1,
                apply_eq_of_mem (isFunction_of_isFunc hrf) hr2]
            exact hγ'⟩⟩))
    hdet
  exact ⟨hCsub, hdet, E_ev, hEvm, hce_ev, hdom.symm ▸ hd0⟩

/-- Extract `CodeEvalAt` from `IsCodeEval`. -/
theorem codeEvalAt_of_isCodeEval {W : Set ZFSet.{u}} [TransitiveModel W]
    {C E_ev α r_ev : ZFSet.{u}} {k : ℕ}
    (hCm : C ∈ W) (hCsub : C ⊆ codeBase (zfNat k)) (hdet : IsDetCode C)
    (hEvm : E_ev ∈ W)
    (hce : IsCodeEval W (cantorRealsIn W) (zfNat k) C E_ev α r_ev)
    (hd0 : ∅ ∈ dom E_ev) :
    CodeEvalAt W C (zfNat k) α r_ev (apply r_ev ∅) (finSeqs ZFSet.omega.{u}) := by
  have hDm := dom_mem hEvm
  have hrf : ZFSet.IsFunc (dom E_ev) α r_ev :=
    ⟨fun z hz ↦ by
        obtain ⟨a, b, rfl⟩ := hce.rFun.1 z hz
        have hda : a ∈ dom E_ev := hce.dom_eq ▸ mem_dom.mpr ⟨b, hz⟩
        have hb_eq : b = apply r_ev a := (apply_eq_of_mem hce.rFun hz).symm
        exact ZFSet.pair_mem_prod.mpr ⟨hda, hb_eq ▸ hce.rank_mem a hda⟩,
      fun a ha ↦ ⟨apply r_ev a, pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ ha),
        fun b hb ↦ (apply_eq_of_mem hce.rFun hb).symm⟩⟩
  refine ⟨fun z hz ↦ ?_, fun s _ c₁ _ c₂ _ h1 h2 ↦ hdet s c₁ c₂ h1 h2,
    dom E_ev, hDm, hrf, hd0, pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ hd0), fun s hs ↦ ?_⟩
  · obtain ⟨u, hu, c, hc, rfl⟩ := ZFSet.mem_prod.mp (hCsub hz)
    have hcm : c ∈ W := TransitiveModel.trans
      (TransitiveModel.trans (TransitiveModel.trans hCm hz) (by
        unfold ZFSet.pair
        exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
    refine ⟨u, hu, c, hcm, rfl, ?_⟩
    rcases ZFSet.mem_union.mp hc with h01 | h2
    · rcases ZFSet.mem_insert_iff.mp h01 with rfl | h1
      · exact .inl rfl
      · exact .inr (.inl (ZFSet.mem_singleton.mp h1))
    · obtain ⟨_, i, hi, j, hj, b, hb, rfl⟩ := ZFSet.mem_sep.mp h2
      exact .inr (.inr ⟨i, hi, j, hj, b, hb, rfl⟩)
  · rcases hce.node s hs with ⟨i, hi, j, hj, b, hb, hc, _⟩ |
        ⟨hc, hs', hr, _⟩ | ⟨hc, hall, _⟩
    · exact .inl ⟨i, hi, j, hj, b, hb, hc⟩
    · exact .inr (.inl ⟨hc, snocSeq s (zfNat 0), hs', rfl,
        apply r_ev s, hce.rank_mem s hs, apply r_ev (snocSeq s (zfNat 0)), hr,
        pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ hs),
        pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ hs')⟩)
    · exact .inr (.inr ⟨hc, fun m hm ↦ ⟨snocSeq s m, (hall m hm).1, rfl,
        apply r_ev s, hce.rank_mem s hs, apply r_ev (snocSeq s m), (hall m hm).2,
        pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ hs),
        pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ (hall m hm).1)⟩⟩)

/-! ### 5. `exists_generic_hitting_code` -/

set_option linter.longDeclaration false in
/-- For any `q' ∈ evalRO (FP n) (PosCode M[·] (val · C_fp) X k)`, there exists
an `FP (n + k)`-generic `H₁_raw` containing `emb q'` in which
`evalCodeOn M[H₁_raw] k (val (emb.preimage H₁_raw) C_fp) (dropFirst n k z_{n+k})`
holds. -/
theorem exists_generic_hitting_code (T : ReadTupleTower M X)
    (U : ℕ → ZFSet.{u})
    (hUn : ∀ n, Name (T.order n) (U n))
    (hfam : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G,
      IsFamily (M.extend (T.order n) hG).carrier (val G (U n)))
    (hext : ∀ n k, ∀ G, ∀ hG : IsGeneric (T.order (n + k)) G,
      ∀ t ∈ finSeqs ZFSet.omega.{u},
      ∀ A ∈ powersetIn
        (M.extend (T.order n)
          ((strongCompleteEmbed T.toStrongThetaTower n k).preimage_isGeneric hG)).carrier
        ZFSet.omega.{u},
        A ∈ fanAt (val ((strongCompleteEmbed T.toStrongThetaTower n k).preimage G) (U n)) t ↔
        A ∈ fanAt (val G (U (n + k))) t)
    (hLim : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G, ∀ k : ℕ,
      CaptureRank.Limits (familySystem ((hUn n).value hG) (hfam n G hG)) X (zfNat k))
    (hz_X : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G,
      val G (T.z_name n) ∈ tuples (M.extend (T.order n) hG).carrier
        (cantorRealsIn (M.extend (T.order n) hG).carrier) (zfNat n))
    (hnonpos_g : ∀ n k, ∀ G₀, ∀ hG₀ : IsGeneric (T.order n) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (T.order (n + k)) G₁,
        projImage (T.order n) (T.forget n k) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (T.z_name (n + k)))
        ∀ C' D', C' ∈ (M.extend (T.order n) hG₀).carrier →
          HasEval (M.extend (T.order n) hG₀).carrier X (zfNat k) C' D' →
          ¬ Positive (M.extend (T.order n) hG₀).carrier X (zfNat k) D' →
          ¬ evalCodeOn (M.extend (T.order (n + k)) hG₁).carrier k C' y)
    (htr : ∀ n k, 0 < k → ∀ G₀, ∀ hG₀ : IsGeneric (T.order n) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (T.order (n + k)) G₁,
        projImage (T.order n) (T.forget n k) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (T.z_name (n + k)))
        LargeTransfer (M.extend (T.order n) hG₀).carrier
          (M.extend (T.order (n + k)) hG₁).carrier
          (familySystem ((hUn n).value hG₀) (hfam n G₀ hG₀))
          (familySystem ((hUn (n + k)).value hG₁) (hfam (n + k) G₁ hG₁))
          X y k)
    {n k : ℕ} (hk : 0 < k)
    {C_fp q' : ZFSet.{u}}
    (hCfp : C_fp ∈ niceSubNames (fanProdPoset (T.order n) (U n) (hUn n) (hfam n))
      (codeBase (zfNat k)))
    (hq' : q' ∈ evalRO (fanProdPoset (T.order n) (U n) (hUn n) (hfam n)) (fun H' ↦
      ∀ hH' : IsGeneric (fanProdPoset (T.order n) (U n) (hUn n) (hfam n)) H',
        PosCode (M.extend (fanProdPoset (T.order n) (U n) (hUn n) (hfam n)) hH').carrier
          (val H' C_fp) X (zfNat k))) :
    let FP := fun m ↦ fanProdPoset (T.order m) (U m) (hUn m) (hfam m)
    let emb := Classical.choose
      (fanProd_complete_embed_spec (strongCompleteEmbed T.toStrongThetaTower n k)
        (hUP := hUn n) (hUQ := hUn (n + k)) (hfP := hfam n) (hfQ := hfam (n + k))
        (hext n k))
    ∃ H₁_raw : Set ZFSet.{u}, ∃ hH₁ : IsGeneric (FP (n + k)) H₁_raw,
      apply emb.fn q' ∈ H₁_raw ∧
      evalCodeOn (M.extend (FP (n + k)) hH₁).carrier k
        (val (emb.preimage H₁_raw) C_fp)
        (dropFirst n k (val (fanFst (T.order (n + k)) H₁_raw) (T.z_name (n + k)))) := by
  intro FP emb
  let hemb : emb.fn =
      fanEmbedFn (strongCompleteEmbed T.toStrongThetaTower n k) (U n) (U (n + k)) :=
    Classical.choose_spec
      (fanProd_complete_embed_spec (strongCompleteEmbed T.toStrongThetaTower n k)
        (hUP := hUn n) (hUQ := hUn (n + k)) (hfP := hfam n) (hfQ := hfam (n + k))
        (hext n k))
  let i_nk := strongCompleteEmbed T.toStrongThetaTower n k
  have hkw : zfNat.{u} k ∈ ZFSet.omega.{u} := zfNat_mem_omega k
  have hkv : zfNat.{u} k ∈ M.carrier := TransitiveModel.trans omega_mem hkw
  have hcbm : codeBase.{u} (zfNat k) ∈ M.carrier := by
    have h0m : zfNat.{u} 0 ∈ M.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
    have h1m : zfNat.{u} 1 ∈ M.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
    have h2m : zfNat.{u} 2 ∈ M.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
    have hpm := prod_mem omega_mem (prod_mem hkv (prod_mem omega_mem omega_mem))
    have hdef : Definable1 M.carrier fun y ↦ ∃ i ∈ zfNat k, ∃ j ∈ ZFSet.omega.{u},
        ∃ l ∈ ZFSet.omega.{u}, y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j l)) := by
      zfdef
    exact prod_mem (finSeqs_mem_of_mem omega_mem)
      (union_mem (insert_mem h0m (singleton_mem h1m)) (sep_mem_of_definable hdef hpm))
  -- Step 1: strengthen `q'` to `q''` forcing `PosCode` and take a generic `H_raw`.
  obtain ⟨hq'P, hcl⟩ := mem_roClose.mp hq'
  obtain ⟨a_pos, haS, q'', hq''P, hq''_q', hq''_a⟩ := hcl q' hq'P ((FP n).le_refl q' hq'P)
  obtain ⟨haP, ha_pos⟩ := mem_evalSet.mp haS
  obtain ⟨H_raw, hH_raw, hq''H⟩ := exists_generic M (FP n) hq''P
  have haH : a_pos ∈ H_raw := hH_raw.upward hq''H haP hq''_a
  -- Step 2: split `H_raw` into `(G_n, K_n)` over `M[G_n]`.
  let G_n := fanFst (T.order n) H_raw
  let hG_n := fanProd_fst_generic hH_raw
  let K_n := fanSnd (T.order n) (U n) (hUn n) (hfam n) H_raw hH_raw
  let hK_n := fanProd_snd_generic hH_raw
  let M₀ := M.extend (T.order n) hG_n
  let F_n := familySystem ((hUn n).value hG_n) (hfam n G_n hG_n)
  have hM₀_ext : (M.extend (FP n) hH_raw).carrier = (M₀.extend F_n.poset hK_n).carrier :=
    fanProd_extension hH_raw
  have hsub_M₀ : M.carrier ⊆ M₀.carrier := subset_genericExtension (T.order n) hG_n.one_mem
  have hsub_K₀ : M₀.carrier ⊆ (M₀.extend F_n.poset hK_n).carrier :=
    subset_genericExtension F_n.poset hK_n.one_mem
  have hX₀ : X ∈ M₀.carrier := hsub_M₀ T.X_mem
  have hXsub₀ : X ⊆ cantorRealsIn M₀.carrier :=
    T.X_sub_cantor.trans (cantorRealsIn_sub_of_subset hsub_M₀)
  have hTrace₀ : TraceCCC M₀.carrier X := T.traceCCC hG_n
  have hLim₀ : CaptureRank.Limits F_n X (zfNat k) := hLim n G_n hG_n k
  -- Step 3: reduce `C_fp` to a nice `F_n.poset`-name `C_n ∈ M₀.carrier`.
  obtain ⟨C_n, hCn_nice, hCn_val⟩ := twoStepNiceName_spec (T.order n) (hUn n) (hfam n)
    hcbm hG_n hCfp
  have hcbm₀ : codeBase.{u} (zfNat k) ∈ M₀.carrier := hsub_M₀ hcbm
  obtain ⟨hCnm, hCnN⟩ := isName_of_mem_niceSubNames hcbm₀ hCn_nice
  have hval_C : val K_n C_n = val H_raw C_fp := hCn_val H_raw hH_raw rfl
  -- Step 4: extract `HasEval` and `Positive` from `PosCode` in `M₀[K_n]`.
  have hpos_C : PosCode (M₀.extend F_n.poset hK_n).carrier (val K_n C_n) X (zfNat k) := by
    have hpos_raw : PosCode (M.extend (FP n) hH_raw).carrier (val H_raw C_fp) X (zfNat k) :=
      ha_pos H_raw hH_raw haH hH_raw
    rw [hval_C]
    have hcast_pc : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
        W₁ = W₂ → PosCode W₁ (val H_raw C_fp) X (zfNat k) →
        PosCode W₂ (val H_raw C_fp) X (zfNat k) := by
      intro W₁ W₂ _ _ h; subst h; exact id
    exact hcast_pc hM₀_ext hpos_raw
  have hC_mem_K₀ : val K_n C_n ∈ (M₀.extend F_n.poset hK_n).carrier :=
    ⟨C_n, hCnm, hCnN, rfl⟩
  have hpos_iff := posCode_iff (V := (M₀.extend F_n.poset hK_n).carrier) (k := k)
    hC_mem_K₀ (hsub_K₀ hX₀) (hXsub₀.trans (cantorRealsIn_sub_of_subset hsub_K₀))
  obtain ⟨B, hBm, hCB, hBpos⟩ := hpos_iff.mp hpos_C
  -- Step 5: collapse rank into `α ∈ aleph1In M₀` and build `E_tab ∈ M₀`.
  obtain ⟨E_ev, hEvm, α, hα_a1', r_ev, hrevm, hce_ev, hd0, hB_eq⟩ :=
    hasEval_countable_rank hCB
  have hα_a1 : α ∈ aleph1In M₀.carrier :=
    (ccc_aleph1In_eq M₀ F_n.poset (system_hasCCC F_n) hK_n) ▸ hα_a1'
  have hαm : α ∈ M₀.carrier := TransitiveModel.trans aleph1In_mem hα_a1
  have hα_ord : α.IsOrdinal := isOrdinal_aleph1In.mem hα_a1
  obtain ⟨r_n, hrnm, hrnN, hrn_val⟩ := hrevm
  let β₀ := apply r_ev ∅
  have hβ₀_α : β₀ ∈ α := hce_ev.rank_mem ∅ hd0
  have hβ₀m : β₀ ∈ M₀.carrier := TransitiveModel.trans hαm hβ₀_α
  obtain ⟨E_tab, hEtabm, hEtab_B, hEtab_ev, hEtab_iff⟩ :=
    evalCodeOn_iff_pureK1_of_names hX₀ hXsub₀ hk hTrace₀ hLim₀ hCnm hCnN hrnm hrnN hα_a1
  -- Step 6: force `CodeEvalAt` at some `S₀ ∈ K_n` below `q''`'s tree.
  obtain ⟨p₀, hp₀, s₀, hs₀, τ₀, hτ₀, hq''_eq, hfc₀⟩ :=
    mem_fanCarrier.mp (hH_raw.subset hq''H)
  have hq''H' : ZFSet.pair p₀ (ZFSet.pair s₀ τ₀) ∈ H_raw := hq''_eq ▸ hq''H
  have hp₀G : p₀ ∈ G_n := ⟨hp₀, s₀, hs₀, τ₀, hτ₀, hq''H'⟩
  have hT₀_props :=
    fanCond_of_forced (hUn := hUn n) (hs := hs₀) (hτ := hτ₀) hfc₀ hG_n hp₀G
  have hT₀K : val G_n τ₀ ∈ K_n :=
    ⟨hT₀_props.2.1, p₀, hp₀G, s₀, hs₀, τ₀, hτ₀, hq''H', fun _ h ↦ h⟩
  obtain ⟨φ_ce, hφ_ce⟩ := codeEvalAt_uniform.{u}
  let ρ_ce : ℕ → ZFSet.{u} := fun
    | 0 => C_n
    | 1 => check F_n.poset.one (zfNat k)
    | 2 => check F_n.poset.one α
    | 3 => r_n
    | 4 => check F_n.poset.one β₀
    | 5 => check F_n.poset.one (finSeqs ZFSet.omega.{u})
    | _ => ∅
  have hρ_m : ∀ j, ρ_ce j ∈ M₀.carrier := fun
    | 0 => hCnm
    | 1 => check_mem F_n.poset.one_mem (hsub_M₀ hkv)
    | 2 => check_mem F_n.poset.one_mem hαm
    | 3 => hrnm
    | 4 => check_mem F_n.poset.one_mem hβ₀m
    | 5 => check_mem F_n.poset.one_mem (finSeqs_mem_of_mem omega_mem)
    | _ + 6 => empty_mem M₀.carrier
  have hρ_N : ∀ j, IsName F_n.poset.P (ρ_ce j) := fun
    | 0 => hCnN
    | 1 => isName_check F_n.poset.one_mem_P _
    | 2 => isName_check F_n.poset.one_mem_P _
    | 3 => hrnN
    | 4 => isName_check F_n.poset.one_mem_P _
    | 5 => isName_check F_n.poset.one_mem_P _
    | _ + 6 => isName_empty F_n.poset.P
  have hce_true : Realize (M₀.extend F_n.poset hK_n).carrier φ_ce (val K_n ∘ ρ_ce) :=
    (hφ_ce (M₀.extend F_n.poset hK_n).carrier _
      fun j ↦ ⟨ρ_ce j, hρ_m j, hρ_N j, rfl⟩).mpr (by
      have hce0 := codeEvalAt_of_isCodeEval hC_mem_K₀ hCB.1 hCB.2.1 hEvm hce_ev hd0
      change CodeEvalAt _ (val K_n C_n) (val K_n (check F_n.poset.one (zfNat k)))
        (val K_n (check F_n.poset.one α)) (val K_n r_n)
        (val K_n (check F_n.poset.one β₀))
        (val K_n (check F_n.poset.one (finSeqs ZFSet.omega.{u})))
      rw [val_check hK_n.one_mem (zfNat k), val_check hK_n.one_mem α, hrn_val,
        val_check hK_n.one_mem β₀, val_check hK_n.one_mem (finSeqs ZFSet.omega.{u})]
      exact hce0)
  obtain ⟨S_ce, hSceK, hSce_f⟩ := (truth_lemma hK_n φ_ce hρ_m hρ_N).mp hce_true
  obtain ⟨S₁, hS₁K, hS₁_ce, hS₁_T₀⟩ := hK_n.directed hSceK hT₀K
  have hS₁_f : Forces F_n.poset φ_ce S₁ ρ_ce :=
    hSce_f.mono hS₁_ce
  obtain ⟨hS₁_L, s₁, hstem₁⟩ := F_n.mem_poset.mp (hK_n.subset hS₁K)
  have hs₁_seq : s₁ ∈ finSeqs ZFSet.omega.{u} := hS₁_L.2.1 hstem₁.1
  -- Step 7: find `s₂ ∈ S₁` with `Value F_n (At E) s₂` positive in `M₀`.
  let E := apply (apply E_tab β₀) ∅
  have hEB : CaptureEvents.Borel F_n.poset X (zfNat k) E :=
    (hEtab_B β₀ (ZFSet.mem_insert_of_mem _ hβ₀_α) ∅ empty_mem_finSeqs_omega).2
  have hev_K₀ : eval (tuples M₀.carrier X (zfNat k)) E K_n =
      B ∩ tuples M₀.carrier X (zfNat k) := by
    have := hEtab_ev hK_n hCB.1 hCB.2.1 hEvm (by rwa [hrn_val]) hd0 hB_eq
    have hr0 : apply (val K_n r_n) ∅ = β₀ := by rw [hrn_val]
    rwa [hr0] at this
  obtain ⟨s₂, hs₂_S₁, hs₁_s₂, hpos₂⟩ :=
    exists_positive_stem_below hK_n hX₀ hEB hLim₀ hTrace₀
    hS₁K hstem₁ (by
      rw [hev_K₀, ← tuples_ext hsub_K₀ hX₀ hkw]
      exact hBpos)
  -- Step 8: map `Value F_n (At E)` to Cantor codes and hit `apply P_code s₂` in `T.order (n+k)`.
  obtain ⟨P_code, hPc_fun, hPc_ev⟩ :=
    exists_value_code_map hX₀ hXsub₀ hk hTrace₀ hLim₀ hEB
  have hs₂_seq : s₂ ∈ finSeqs ZFSet.omega.{u} := hS₁_L.2.1 hs₂_S₁
  obtain ⟨A₂, hA₂m, hA₂_ev, hA₂_eq⟩ := hPc_ev s₂ hs₂_seq
  have hA₂_X : HasEval M₀.carrier X (zfNat k) (apply P_code s₂)
      (ZFSet.sep (CaptureRank.Value F_n (At E) s₂) (tuples M₀.carrier X (zfNat k))) := by
    rw [← hA₂_eq]
    obtain ⟨hCsub', hdet', Ev', hEvm', α', hαm', r', hrm', hce', hd0', hval'⟩ := hA₂_ev
    obtain ⟨Ex, hExm, hcex, hdomx⟩ := exists_eval_of_rank hX₀ hkw
      (TransitiveModel.trans (powersetIn_mem (codeBase_mem (hsub_M₀ hkv)))
        (apply_mem_codomain ((mem_funsIn (finSeqs_mem_of_mem omega_mem)
          (powersetIn_mem (codeBase_mem (hsub_M₀ hkv)))).mp hPc_fun).2 hs₂_seq) |> fun _ ↦
        ((mem_powersetIn (codeBase_mem (hsub_M₀ hkv))).mp
          (apply_mem_codomain ((mem_funsIn (finSeqs_mem_of_mem omega_mem)
            (powersetIn_mem (codeBase_mem (hsub_M₀ hkv)))).mp hPc_fun).2 hs₂_seq)).1)
      (dom_mem hEvm') hαm' hrm' hce'.ord hce'.rFun hce'.dom_eq
      (fun s hs ↦ hce'.rank_mem s hs)
      (fun s hs ↦ by
        rcases hce'.node s hs with ⟨i, hi, j, hj, b, hb, hc, _⟩ | ⟨hc, hs', hr, _⟩ |
            ⟨hc, hall⟩
        · exact .inl ⟨i, hi, j, hj, b, hb, hc⟩
        · exact .inr (.inl ⟨hc, hs', hr⟩)
        · exact .inr (.inr ⟨hc, hall.1⟩))
      hdet'
    have htr_x : ∀ β, ∀ s ∈ dom Ev', apply r' s = β →
        apply Ex s = apply Ev' s ∩ tuples M₀.carrier X (zfNat k) := by
      intro β; induction β using ZFSet.inductionOn with
      | h β ih =>
        intro s hs hβ
        have hsx : s ∈ dom Ex := hdomx.symm ▸ hs
        rcases hce'.node s hs with ⟨i, hi, j, hj, b, hb, hc, hEs⟩ | ⟨hc, hs', hr, hEs⟩ |
            ⟨hc, hall, hEs⟩ <;>
        rcases hcex.node s hsx with
            ⟨i', _, j', _, b', _, hc', hEx'⟩ | ⟨hc', hs'', _, hEx'⟩ |
            ⟨hc', hall', hEx'⟩
        · obtain ⟨_, hq⟩ := ZFSet.pair_inj.mp (hdet' s _ _ hc hc')
          obtain ⟨rfl, hq'⟩ := ZFSet.pair_inj.mp hq
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq'
          rw [hEs, hEx']; ext t; simp only [ZFSet.mem_inter, cylSet, ZFSet.mem_sep]
          exact ⟨fun ⟨ht, h⟩ ↦ ⟨⟨tuples_sub_cantor hX₀ hXsub₀ _ hkw ht, h⟩, ht⟩,
            fun ⟨⟨_, h⟩, ht⟩ ↦ ⟨ht, h⟩⟩
        · exfalso; have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
            (hdet' s _ _ hc' hc) ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
          simp [zfNat] at hm
        · exfalso; have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
            (hdet' s _ _ hc' hc) ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
          have he : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
          exact ZFSet.notMem_empty _ (he ▸ ZFSet.mem_singleton.mpr rfl)
        · exfalso; have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
            (hdet' s _ _ hc hc') ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
          simp [zfNat] at hm
        · rw [hEs, hEx']; ext t; simp only [ZFSet.mem_inter, CaptureTraces.mem_neg]
          have hih := ih _ (hβ ▸ hr) _ hs' rfl
          exact ⟨fun ⟨ht, hn⟩ ↦ ⟨⟨tuples_sub_cantor hX₀ hXsub₀ _ hkw ht,
              fun h ↦ hn (hih.symm ▸ ZFSet.mem_inter.mpr ⟨h, ht⟩)⟩, ht⟩,
            fun ⟨⟨_, hn⟩, ht⟩ ↦
              ⟨ht, fun h ↦ hn (ZFSet.mem_inter.mp (hih ▸ h)).1⟩⟩
        · exfalso; have := zfNat_injective (hdet' s _ _ hc hc'); omega
        · exfalso; have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
            (hdet' s _ _ hc hc') ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
          have he : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
          exact ZFSet.notMem_empty _ (he ▸ ZFSet.mem_singleton.mpr rfl)
        · exfalso; have := zfNat_injective (hdet' s _ _ hc' hc); omega
        · rw [hEs, hEx']; ext t; simp only [ZFSet.mem_inter, ZFSet.mem_sep]
          exact ⟨fun ⟨ht, m, hm, htm⟩ ↦ ⟨⟨tuples_sub_cantor hX₀ hXsub₀ _ hkw ht,
              m, hm, (ZFSet.mem_inter.mp
                (ih _ (hβ ▸ (hall m hm).2) _ (hall m hm).1 rfl ▸ htm)).1⟩,
              ht⟩,
            fun ⟨⟨_, m, hm, htm⟩, ht⟩ ↦ ⟨ht, m, hm,
              (ih _ (hβ ▸ (hall m hm).2) _ (hall m hm).1 rfl).symm ▸
                ZFSet.mem_inter.mpr ⟨htm, ht⟩⟩⟩
    exact ⟨hCsub', hdet', Ex, hExm, α', hαm', r', hrm', hcex, hdomx.symm ▸ hd0',
      by rw [htr_x _ ∅ hd0' rfl, hval']⟩
  have hPc_s₂_m : apply P_code s₂ ∈ M₀.carrier :=
    ((mem_powersetIn hcbm₀).mp
      (apply_mem_codomain ((mem_funsIn (finSeqs_mem_of_mem omega_mem)
        (powersetIn_mem hcbm₀)).mp hPc_fun).2 hs₂_seq)).1
  obtain ⟨r_T, hr_T, hr_T_hit⟩ :=
    T.code_pos_mem_quotient n k G_n hG_n (apply P_code s₂) _ hPc_s₂_m hA₂_X hpos₂
  obtain ⟨G₁, hG₁, hr_T_G₁, hproj_G₁⟩ :=
    exists_generic_of_mem_quotient (T.proj n k) hG_n hr_T
  let M₁ := M.extend (T.order (n + k)) hG₁
  let F₁ := familySystem ((hUn (n + k)).value hG₁) (hfam (n + k) G₁ hG₁)
  let y := dropFirst n k (val G₁ (T.z_name (n + k)))
  have hsub_M₀M₁ : M₀.carrier ⊆ M₁.carrier := by
    have h1 := projImage_ext_sub (T.proj n k) hG₁
    have hGeq : ∀ {G' G'' : Set ZFSet.{u}} (h : G' = G'')
        (h1 : IsGeneric (T.order n) G') (h2 : IsGeneric (T.order n) G''),
        (M.extend (T.order n) h1).carrier = (M.extend (T.order n) h2).carrier := by
      intro G' G'' h h1 h2; subst h; rfl
    rwa [hGeq hproj_G₁ _ hG_n] at h1
  have hhit_y : evalCodeOn M₁.carrier k (apply P_code s₂) y :=
    hr_T_hit G₁ hG₁ hr_T_G₁ hproj_G₁
  -- Step 9: lift cone `laverSubtree S₁ s₂` to `F₁`, shrink via `hom_subtree_of_value_code`.
  have hcone_le_S₁ := hstem₁.cone (hK_n.subset hS₁K) hs₂_S₁ hs₁_s₂
  have hhext_F : ∀ t ∈ finSeqs ZFSet.omega.{u},
      ∀ A ∈ powersetIn M₀.carrier ZFSet.omega.{u},
      A ∈ F_n.fan t → A ∈ F₁.fan t := by
    intro t ht A hA hAt
    have hpre_eq : i_nk.preimage G₁ = G_n :=
      (strong_preimage_eq_projImage T.toStrongThetaTower n k G₁ hG₁).trans hproj_G₁
    have hA' : A ∈ powersetIn (M.extend (T.order n) (i_nk.preimage_isGeneric hG₁)).carrier
        ZFSet.omega.{u} := by
      have hcast_pw : ∀ {G' G'' : Set ZFSet.{u}} (h : G' = G'')
          (h1 : IsGeneric (T.order n) G') (h2 : IsGeneric (T.order n) G''),
          A ∈ powersetIn (M.extend (T.order n) h1).carrier ZFSet.omega.{u} →
          A ∈ powersetIn (M.extend (T.order n) h2).carrier ZFSet.omega.{u} := by
        intro G' G'' h h1 h2; subst h; exact id
      exact hcast_pw hpre_eq.symm hG_n (i_nk.preimage_isGeneric hG₁) hA
    have hiff := hext n k G₁ hG₁ t ht A hA'
    have hAt' : A ∈ fanAt (val (i_nk.preimage G₁) (U n)) t := by rwa [hpre_eq]
    exact hiff.mp hAt'
  obtain ⟨hcone_F₁, hcone_stem₁⟩ :=
    fan_tree_lift hsub_M₀M₁ hhext_F hcone_le_S₁.1.mem_left hcone_le_S₁.2
  have hy_X : y ∈ tuples M₁.carrier (cantorRealsIn M₁.carrier) (zfNat k) := by
    have hz₁ := hz_X (n + k) G₁ hG₁
    have hz₁f := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (n + k))).mp hz₁
    have hmem_iff : ∀ {m : ℕ} (f : Fin m → ZFSet.{u}) {w : ZFSet.{u}},
        w ∈ zfFinSeq m f ↔ ∃ i : Fin m, w = ZFSet.pair (zfNat i.val) (f i) := by
      intro m f w; induction m with
      | zero => simp [zfFinSeq]
      | succ r ihr =>
        simp only [zfFinSeq, ZFSet.mem_insert_iff, ihr]
        exact ⟨fun o ↦
            o.elim (fun h ↦ ⟨Fin.last r, h⟩) (fun ⟨j, hj⟩ ↦ ⟨j.castSucc, hj⟩),
          fun ⟨i, hi⟩ ↦
            Fin.lastCases (motive := fun x ↦ w = ZFSet.pair (zfNat x.val) (f x) → _)
            (fun h ↦ .inl h) (fun j h ↦ .inr ⟨j, h⟩) i hi⟩
    refine (mem_tuples cantorRealsIn_mem hkw).mpr ⟨fun w hw ↦ ?_, fun a ha ↦ ?_⟩
    · obtain ⟨i, rfl⟩ := (hmem_iff _).mp hw
      exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr i.isLt,
        apply_mem_codomain hz₁f (zfNat_mem_iff.mpr (by omega))⟩
    · obtain ⟨i, rfl⟩ := index_cases ha
      refine ⟨_, (hmem_iff _).mpr ⟨i, rfl⟩, fun b hb ↦ ?_⟩
      obtain ⟨j, hj⟩ := (hmem_iff _).mp hb
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hj
      have hij : j = i := Fin.ext (zfNat_injective h1).symm
      rw [hij] at h2; exact h2
  obtain ⟨S₂, hS₂_P, hS₂_le, hS₂_stem, hS₂_hom⟩ :=
    hom_subtree_of_value_code hsub_M₀M₁ hX₀ hXsub₀ hk hTrace₀ hLim₀ hEB
      (htr n k hk G_n hG_n G₁ hG₁ hproj_G₁) hPc_fun hPc_ev hy_X
      (hnonpos_g n k G_n hG_n G₁ hG₁ hproj_G₁) hcone_F₁ hcone_stem₁
  -- Step 10: pick `K₁` generic for `F₁.poset` over `M₁`, assemble `H₁_raw`.
  obtain ⟨K₁, hK₁, hS₂_K₁⟩ := exists_generic M₁ F₁.poset hS₂_P
  obtain ⟨hH₁_raw, hfst₁, hsnd₁⟩ :=
    fanPair_spec (T.order (n + k)) (hUn (n + k)) (hfam (n + k))
    hG₁ hK₁
  let H₁_raw := fanPair (T.order (n + k)) (U (n + k)) (hUn (n + k)) (hfam (n + k)) G₁ K₁
  have hS₂_sub_S₁ : S₂ ⊆ S₁ :=
    (F₁.le_iff.mp hS₂_le).2.2.trans (F_n.le_iff.mp hcone_le_S₁.1).2.2
  have hS₁_sub_T₀ : S₁ ⊆ val G_n τ₀ := (F_n.le_iff.mp hS₁_T₀).2.2
  have hT₀_sub_S₂ : S₂ ⊆ val G_n τ₀ := hS₂_sub_S₁.trans hS₁_sub_T₀
  -- Show `emb q'' ∈ H₁_raw`, hence `emb q' ∈ H₁_raw`.
  have hpre_G₁ : i_nk.preimage G₁ = G_n :=
    (strong_preimage_eq_projImage T.toStrongThetaTower n k G₁ hG₁).trans hproj_G₁
  have hT₀_F₁ := fan_tree_lift hsub_M₀M₁ hhext_F hT₀_props.2.1 hT₀_props.2.2
  have hval_map_T₀ : val G₁ (mapNiceName i_nk τ₀) = val G_n τ₀ := by
    rw [val_mapNiceName i_nk hG₁ hτ₀, hpre_G₁]
  have hT₀_K₁ : val G₁ (mapNiceName i_nk τ₀) ∈ K₁ := by
    rw [hval_map_T₀]
    exact hK₁.upward hS₂_K₁ hT₀_F₁.1
      (F₁.le_iff.mpr ⟨hS₂_P, hT₀_F₁.1, hT₀_sub_S₂⟩)
  have hemb_q''_in : apply emb.fn q'' ∈ H₁_raw := by
    rw [hq''_eq, fanEmbedFn_apply i_nk emb hemb (hH_raw.subset hq''H')]
    have hmemP := emb.apply_mem_P (hH_raw.subset hq''H')
    rw [fanEmbedFn_apply i_nk emb hemb (hH_raw.subset hq''H')] at hmemP
    refine ⟨hmemP, apply i_nk.fn p₀, (hpre_G₁ ▸ hp₀G).2, s₀, hs₀,
      mapNiceName i_nk τ₀, mapNiceName_mem i_nk (name_of_mem_nicePool hτ₀).mem, rfl,
      hT₀_K₁, hval_map_T₀.symm ▸ hT₀_F₁.2.1,
      hval_map_T₀.symm ▸ hT₀_F₁.2.2.1, hval_map_T₀.symm ▸ hT₀_F₁.2.2.2⟩
  have hemb_q'_in : apply emb.fn q' ∈ H₁_raw :=
    hH₁_raw.upward hemb_q''_in (emb.apply_mem_P hq'P)
      (emb.mono q'' hq''P q' hq'P hq''_q')
  -- Step 11: verify `PureK1` holds for `branch K₁` and conclude via `hEtab_iff`!
  have hpk1 : PureK1 M₀.carrier M₁.carrier F_n X k (branch K₁) E y := by
    obtain ⟨ds, hdsω, hdsf⟩ := mem_finSeqs.mp hs₂_seq
    obtain ⟨m₀, rfl⟩ := mem_omega_iff.mp hdsω
    have hdom_s₂ : dom s₂ = zfNat m₀ := dom_eq_of_isFunc hdsf
    have hpref := (stem_eq_restrict_branch hK₁ hS₂_K₁ hS₂_stem).2
    refine ⟨zfNat m₀, zfNat_mem_omega m₀, fun m hm hdm' ↦ ?_⟩
    have hdm : dom s₂ ⊆ m := hdom_s₂ ▸ hdm'
    obtain ⟨hrest_in_S₂, hs₂_sub_r⟩ := hpref m hm hdm
    have hrest_fin : restrict (branch K₁) m ∈ finSeqs ZFSet.omega.{u} :=
      (F₁.mem_poset.mp hS₂_P).1.2.1 hrest_in_S₂
    have hcb₀ : codeBase.{u} (zfNat k) ∈ M₀.carrier := codeBase_mem (hsub_M₀ hkv)
    have hPc_r_m : apply P_code (restrict (branch K₁) m) ∈ M₀.carrier :=
      ((mem_powersetIn hcb₀).mp
        (apply_mem_codomain ((mem_funsIn (finSeqs_mem_of_mem omega_mem)
          (powersetIn_mem hcb₀)).mp hPc_fun).2 hrest_fin)).1
    obtain ⟨A_r, hArm, hAr_ev, hAr_eq⟩ := hPc_ev _ hrest_fin
    have hev_r : evalCodeOn M₁.carrier k (apply P_code (restrict (branch K₁) m)) y :=
      (hS₂_hom _ hrest_in_S₂ hs₂_sub_r).mpr hhit_y
    exact ⟨apply P_code (restrict (branch K₁) m), hPc_r_m, A_r, hArm, hAr_ev, hAr_eq, hev_r⟩
  -- Step 12: evaluate `val (emb.preimage H₁_raw) C_fp` via `hEtab_iff` on `(K_n', K₁)`!
  let H_n' := emb.preimage H₁_raw
  have hH_n' : IsGeneric (FP n) H_n' := emb.preimage_isGeneric hH₁_raw
  have hfst_n' : fanFst (T.order n) H_n' = G_n := by
    have h1 := fanProd_fst_preimage i_nk emb hemb hH₁_raw
    rw [h1, hfst₁, hpre_G₁]
  let K_n' := fanSnd (T.order n) (U n) (hUn n) (hfam n) H_n' hH_n'
  have hbr_eq : branch K₁ = branch K_n' := by
    have h1 := fan_branch_eq_of_emb i_nk emb hemb hH₁_raw
    simpa only [hsnd₁] using h1
  have hS₁_in_K_n' : S₁ ∈ K_n' := by
    have hS₁_P := hK_n.subset hS₁K
    have hS₁_F₁ := fan_tree_lift hsub_M₀M₁ hhext_F hS₁_P hstem₁
    obtain ⟨τ_S₁, hτm, hτN, hτv⟩ :=
      (show S₁ ∈ (M.extend (T.order n) hG_n).carrier from hS₁_L.1)
    have hσ₁_ex : ∃ σ₁ ∈ nicePool (T.order n), val G_n σ₁ = S₁ := by
      have hfm : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
      let σ₁ := ZFSet.sep (fun z ↦ ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ q ∈ (T.order n).P,
        z = ZFSet.pair (check (T.order n).one t) q ∧
          ForcesMem (T.order n) q (check (T.order n).one t) τ_S₁)
        (ZFSet.prod (checkSeqs (T.order n).one) (T.order n).P)
      have hσ₁m : σ₁ ∈ nicePool (T.order n) := by
        have hcm := checkSeqs_mem (T.order n).one_mem
        have hPm := (T.order n).P_mem
        have hfm_c := definable3_forcesMem (T.order n)
        have hchk := definable2_check (M := M.carrier) (T.order n).one_mem
        have hdef : Definable1 M.carrier fun z ↦
            ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ q ∈ (T.order n).P,
              ∃ x ∈ checkSeqs (T.order n).one,
                x = check (T.order n).one t ∧ z = ZFSet.pair x q ∧
                  ForcesMem (T.order n) q x τ_S₁ := by
          zfdef [hfm_c, hchk]
        have heq : σ₁ = ZFSet.sep (fun z ↦
            ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ q ∈ (T.order n).P,
              ∃ x ∈ checkSeqs (T.order n).one,
                x = check (T.order n).one t ∧ z = ZFSet.pair x q ∧
                  ForcesMem (T.order n) q x τ_S₁)
            (ZFSet.prod (checkSeqs (T.order n).one) (T.order n).P) := by
          ext z; simp only [σ₁, ZFSet.mem_sep]
          exact and_congr_right fun _ ↦ exists_congr fun t ↦ and_congr_right fun ht ↦
            exists_congr fun q ↦ and_congr_right fun _ ↦
              ⟨fun ⟨hz, hf⟩ ↦
                ⟨check (T.order n).one t, mem_checkSeqs.mpr ⟨t, ht, rfl⟩,
                rfl, hz, hf⟩,
               fun ⟨_, _, rfl, hz, hf⟩ ↦ ⟨hz, hf⟩⟩
        exact (mem_powersetIn (prod_mem hcm hPm)).mpr
          ⟨by rw [heq]; exact sep_mem_of_definable hdef (prod_mem hcm hPm), ZFSet.sep_subset⟩
      refine ⟨σ₁, hσ₁m, ?_⟩
      rw [← hτv]; ext t; rw [mem_val_nicePool hG_n hσ₁m]
      constructor
      · rintro ⟨ht, q, hqG, hp⟩
        obtain ⟨-, t', _, q', _, hpe, hf⟩ := ZFSet.mem_sep.mp hp
        obtain ⟨hce, rfl⟩ := ZFSet.pair_inj.mp hpe
        have hte : t = t' := by
          have h1 := val_check hG_n.one_mem t; have h2 := val_check hG_n.one_mem t'
          rw [hce] at h1; exact h1.symm.trans h2
        subst hte
        have ht' := (truth_mem hG_n (check_mem (T.order n).one_mem (TransitiveModel.trans hfm ht))
          hτm (isName_check (T.order n).one_mem_P t) hτN).mpr ⟨q, hqG, hf⟩
        rwa [val_check hG_n.one_mem] at ht'
      · intro ht_in
        have ht_seq : t ∈ finSeqs ZFSet.omega.{u} := hS₁_L.2.1 (hτv ▸ ht_in)
        obtain ⟨q, hqG, hf⟩ := (truth_mem hG_n
          (check_mem (T.order n).one_mem (TransitiveModel.trans hfm ht_seq))
          hτm (isName_check (T.order n).one_mem_P t) hτN).mp (by rwa [val_check hG_n.one_mem])
        exact ⟨ht_seq, q, hqG, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨mem_checkSeqs.mpr ⟨t, ht_seq, rfl⟩, hG_n.subset hqG⟩,
            t, ht_seq, q, hG_n.subset hqG, rfl, hf⟩⟩
    obtain ⟨σ₁, hσ₁, hval_σ₁⟩ := hσ₁_ex
    have hσ₁N := name_of_mem_nicePool hσ₁
    have heN : Name (T.order n) (check (T.order n).one ∅) :=
      ⟨check_mem (T.order n).one_mem (empty_mem M.carrier),
       isName_check (T.order n).one_mem_P ∅⟩
    have hs₁N : Name (T.order n) (check (T.order n).one s₁) :=
      ⟨check_mem (T.order n).one_mem
         (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hs₁_seq),
       isName_check (T.order n).one_mem_P s₁⟩
    obtain ⟨p₁, hp₁G, hfp₁⟩ := (fanCondReq.truth (hUn n) hs₁N heN hσ₁N hG_n).mp (by
      rw [val_check hG_n.one_mem s₁, val_check hG_n.one_mem ∅, hval_σ₁]
      exact (fanCondReq_iff ((hUn n).value hG_n) hS₁_L.1).mpr
        ⟨hfam n G_n hG_n, hS₁_P, hstem₁⟩)
    have hfc_p₁ := (fanCondReq.forced_iff (hUn n) hs₁N heN hσ₁N (hG_n.subset hp₁G)).mpr
      fun G' hG' hp₁G' ↦ (fanCondReq.truth (hUn n) hs₁N heN hσ₁N hG').mpr
        ⟨p₁, hG'.upward hp₁G' (hG_n.subset hp₁G)
          ((T.order n).le_refl p₁ (hG_n.subset hp₁G)), hfp₁⟩
    have hc₁P : ZFSet.pair p₁ (ZFSet.pair s₁ σ₁) ∈ (FP n).P :=
      mem_fanCarrier.mpr
        ⟨p₁, hG_n.subset hp₁G, s₁, hs₁_seq, σ₁, hσ₁, rfl, hfc_p₁⟩
    have hval_map_S₁ : val G₁ (mapNiceName i_nk σ₁) = S₁ := by
      rw [val_mapNiceName i_nk hG₁ hσ₁, hpre_G₁, hval_σ₁]
    have hc₁_in_H₁ : apply emb.fn (ZFSet.pair p₁ (ZFSet.pair s₁ σ₁)) ∈ H₁_raw := by
      rw [fanEmbedFn_apply i_nk emb hemb hc₁P]
      have hmP := emb.apply_mem_P hc₁P
      rw [fanEmbedFn_apply i_nk emb hemb hc₁P] at hmP
      have hp₁G₁ : apply i_nk.fn p₁ ∈ G₁ := by
        have h : p₁ ∈ G_n := hp₁G
        rw [← hpre_G₁] at h
        exact h.2
      refine ⟨hmP, apply i_nk.fn p₁, hp₁G₁, s₁, hs₁_seq,
        mapNiceName i_nk σ₁, mapNiceName_mem i_nk hσ₁N.mem, rfl, ?_,
        hval_map_S₁.symm ▸ hS₁_F₁.2.1, hval_map_S₁.symm ▸ hS₁_F₁.2.2.1,
        hval_map_S₁.symm ▸ hS₁_F₁.2.2.2⟩
      rw [hval_map_S₁]
      exact hK₁.upward hS₂_K₁ hS₁_F₁.1
        (F₁.le_iff.mpr ⟨hS₂_P, hS₁_F₁.1, hS₂_sub_S₁⟩)
    have hc₁_in_H_n' : ZFSet.pair p₁ (ZFSet.pair s₁ σ₁) ∈ H_n' :=
      ⟨hc₁P, hc₁_in_H₁⟩
    have hcast_S₁ : ∀ G' (hG' : G' = G_n) (hg : IsGeneric (T.order n) G'),
        (S₁ ∈ (familySystem ((hUn n).value hg) (hfam n G' hg)).poset.P ∧
          ∃ p ∈ G', ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ τ ∈ nicePool (T.order n),
            ZFSet.pair p (ZFSet.pair s τ) ∈ H_n' ∧ val G' τ ⊆ S₁) := by
      intro G' hG' hg; subst hG'
      exact ⟨hS₁_P, p₁, hp₁G, s₁, hs₁_seq, σ₁, hσ₁,
        hc₁_in_H_n', hval_σ₁.subset⟩
    exact hcast_S₁ (fanFst (T.order n) H_n') hfst_n' (fanProd_fst_generic hH_n')
  have hcast_S₁_ev : ∀ G' (hG' : G' = G_n) (hg : IsGeneric (T.order n) G')
      (K' : Set ZFSet.{u})
      (hK' : IsGeneric (familySystem ((hUn n).value hg) (hfam n G' hg)).poset K'),
      val H_n' C_fp = val K' C_n →
      S₁ ∈ K' →
      branch K₁ = branch K' →
      ((M.extend (T.order n) hg).extend
        (familySystem ((hUn n).value hg) (hfam n G' hg)).poset hK').carrier ⊆
        (M.extend (FP (n + k)) hH₁_raw).carrier →
      evalCodeOn (M.extend (FP (n + k)) hH₁_raw).carrier k (val H_n' C_fp) y := by
    intro G' hG' hg K' hK' hCv hS₁K' hbr' hsubK'
    subst hG'
    have hce_K' : CodeEvalAt (M₀.extend F_n.poset hK').carrier
        (val K' C_n) (zfNat k) α (val K' r_n) β₀ (finSeqs ZFSet.omega.{u}) := by
      have htrue := (truth_lemma hK' φ_ce hρ_m hρ_N).mpr ⟨S₁, hS₁K', hS₁_f⟩
      have hφ_iff := (hφ_ce (M₀.extend F_n.poset hK').carrier (val K' ∘ ρ_ce)
        fun j ↦ ⟨ρ_ce j, hρ_m j, hρ_N j, rfl⟩).mp htrue
      simp only [Function.comp_apply, ρ_ce] at hφ_iff
      rw [val_check hK'.one_mem (zfNat k), val_check hK'.one_mem α,
        val_check hK'.one_mem β₀, val_check hK'.one_mem (finSeqs ZFSet.omega.{u})] at hφ_iff
      exact hφ_iff
    obtain ⟨hCsub', hdet', E_ev', hEvm', hce_ev', hd0'⟩ :=
      exists_eval_of_codeEvalAt (W := (M₀.extend F_n.poset hK').carrier)
        ⟨C_n, hCnm, hCnN, rfl⟩
        (subset_genericExtension F_n.poset hK'.one_mem hαm)
        ⟨r_n, hrnm, hrnN, rfl⟩ hα_ord hce_K'
    have hr0' : apply (val K' r_n) ∅ = β₀ :=
      apply_eq_of_mem hce_ev'.rFun (hce_K'.2.2.choose_spec.2.2.2.1)
    have hW₁_sub_ev : M₁.carrier ⊆ (M.extend (FP (n + k)) hH₁_raw).carrier := by
      have h1 := fanProd_extension hH₁_raw
      rw [h1]
      have hGeq : ∀ G' (hG' : G' = G₁) (hg' : IsGeneric (T.order (n + k)) G')
          K' (hK' : K' = K₁)
          (hk' : IsGeneric (familySystem ((hUn (n + k)).value hg')
            (hfam (n + k) G' hg')).poset K'),
          (M.extend (T.order (n + k)) hg').carrier ⊆
            ((M.extend (T.order (n + k)) hg').extend _ hk').carrier := fun _ _ _ _ _ hk' ↦
        subset_genericExtension _ hk'.one_mem
      have h2 := hGeq (fanFst (T.order (n + k)) H₁_raw) hfst₁ (fanProd_fst_generic hH₁_raw)
        (fanSnd (T.order (n + k)) (U (n + k)) (hUn (n + k)) (hfam (n + k)) H₁_raw hH₁_raw)
        hsnd₁ (fanProd_snd_generic hH₁_raw)
      exact fun x hx ↦ h2 (by
        have hGeq2 : ∀ G' (hG' : G' = G₁) (hg' : IsGeneric (T.order (n + k)) G'),
            M₁.carrier = (M.extend (T.order (n + k)) hg').carrier :=
          fun _ h _ ↦ by subst h; rfl
        rwa [← hGeq2 _ hfst₁ _])
    have hiff := (hEtab_iff hK' hK₁ hbr' hsub_M₀M₁ hW₁_sub_ev hsubK'
      (htr n k hk G_n hG_n G₁ hG₁ hproj_G₁) hy_X
      (hnonpos_g n k G_n hG_n G₁ hG₁ hproj_G₁)
      hCsub' hdet' hEvm' hce_ev' hd0' rfl).2
    rw [hr0'] at hiff
    rw [hCv]
    exact hiff.mpr hpk1
  have hCv_n' : val H_n' C_fp = val K_n' C_n := (hCn_val H_n' hH_n' hfst_n').symm
  have hsubK_n' : (M.extend (FP n) hH_n').carrier ⊆
      (M.extend (FP (n + k)) hH₁_raw).carrier := by
    obtain ⟨hH₁_ro, hW₁_ro⟩ := ro_generic_of hH₁_raw
    obtain ⟨hH_n'_ro, hWn_ro⟩ := ro_generic_of hH_n'
    rw [← hW₁_ro, ← hWn_ro]
    have hproj_eq : projImage (roPoset (FP n)) (roProjGraph emb) (roFilter (FP (n + k)) H₁_raw) =
        roFilter (FP n) H_n' := by
      ext A; simp only [roFilter, Set.mem_ofPred_eq]
      constructor
      · rintro ⟨hA, B, ⟨hB, p, hpH₁, hpB⟩, hBA⟩
        have hpr_eq : apply (roProjGraph emb) B = roProjFn emb B :=
          apply_eq_of_mem (isFunction_of_isFunc (hasProjection_roProj emb).func)
            (Filling.pair_mem_pairSep.mpr ⟨hB, roProjFn_mem_ro emb hB, rfl⟩)
        rw [hpr_eq] at hBA
        let D_A := ZFSet.sep (fun q ↦ q ∈ A ∨
          ∀ b ∈ B, ¬ (FP (n + k)).Compat (apply emb.fn q) b) (FP n).P
        have hDAm : D_A ∈ M.carrier := by
          have hPm := (FP n).P_mem; have hQm := (FP (n + k)).P_mem
          have hQlm := (FP (n + k)).le_mem; have him := emb.fn_mem
          have hAm := TransitiveModel.trans (roPoset (FP n)).P_mem hA
          have hBm := TransitiveModel.trans (roPoset (FP (n + k))).P_mem hB
          have hdef : Definable1 M.carrier fun q ↦ q ∈ A ∨
              ∀ b ∈ B, ¬ ∃ eq ∈ (FP (n + k)).P, ZFSet.pair q eq ∈ emb.fn ∧
                ∃ u ∈ (FP (n + k)).P, (FP (n + k)).Le u eq ∧ (FP (n + k)).Le u b := by
            zfdef [CapturePatterns.le_def (FP (n + k))]
          have heq : D_A = ZFSet.sep (fun q ↦ q ∈ A ∨
              ∀ b ∈ B, ¬ ∃ eq ∈ (FP (n + k)).P, ZFSet.pair q eq ∈ emb.fn ∧
                ∃ u ∈ (FP (n + k)).P,
                  (FP (n + k)).Le u eq ∧ (FP (n + k)).Le u b) (FP n).P := by
            ext q; simp only [D_A, ZFSet.mem_sep]
            refine and_congr_right fun hq ↦
              or_congr_right (forall₂_congr fun b _ ↦ not_congr ?_)
            exact ⟨fun ⟨u, hu, huq, hub⟩ ↦ ⟨apply emb.fn q, emb.apply_mem_P hq,
                graph emb.isFunc hq, u, hu, huq, hub⟩,
              fun ⟨eq, _, hqe, u, hu, huq, hub⟩ ↦
                ⟨u, hu, (apply_eq_of_mem (isFunction_of_isFunc emb.isFunc)
                  hqe).symm ▸ huq, hub⟩⟩
          rw [heq]; exact sep_mem_of_definable hdef (FP n).P_mem
        have hDAd : (FP n).IsDense D_A := fun q hq ↦ by
          by_cases hc : ∃ b ∈ B, (FP (n + k)).Compat (apply emb.fn q) b
          · obtain ⟨b, hbB, u, hu, huq, hub⟩ := hc
            obtain ⟨q', hq'P, hred⟩ := emb.reduction u hu
            have hcomp_qq' : (FP n).Compat q q' := by
              obtain ⟨w, hw, hwq', hwu⟩ := hred q' hq'P ((FP n).le_refl q' hq'P)
              by_contra hni; exact emb.incompat q hq q' hq'P hni ⟨w, hw, hwu.trans huq, hwq'⟩
            obtain ⟨s, hs, hsq, hsq'⟩ := hcomp_qq'
            have hs_proj : s ∈ roProjFn emb B := (mem_roProjFn emb).mpr ⟨hs, fun t ht hts ↦ by
              obtain ⟨w, hw, hwt, hwu⟩ := hred t ht (hts.trans hsq')
              exact ⟨b, hbB, w, hw, hwt, hwu.trans hub⟩⟩
            exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, .inl ((roPoset_le.mp hBA).2.2 hs_proj)⟩, hsq⟩
          · push Not at hc
            exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inr hc⟩, (FP n).le_refl q hq⟩
        obtain ⟨q, hqH, hqD⟩ := hH_n'.meets_dense D_A hDAm hDAd
        rcases (ZFSet.mem_sep.mp hqD).2 with hqA | hno
        · exact ⟨hA, q, hqH, hqA⟩
        · exfalso
          obtain ⟨u, huH₁, huq, hup⟩ := hH₁_raw.directed hqH.2 hpH₁
          exact hno p hpB ⟨u, hH₁_raw.subset huH₁, huq, hup⟩
      · rintro ⟨hA, q, ⟨hqP, heqH₁⟩, hqA⟩
        refine ⟨hA, roCone (FP (n + k)) (apply emb.fn q),
          ⟨roCone_mem_ro (emb.apply_mem_P hqP), apply emb.fn q, heqH₁,
            mem_roCone_self (emb.apply_mem_P hqP)⟩, ?_⟩
        have hpr_eq : apply (roProjGraph emb) (roCone (FP (n + k)) (apply emb.fn q)) =
            roProjFn emb (roCone (FP (n + k)) (apply emb.fn q)) :=
          apply_eq_of_mem (isFunction_of_isFunc (hasProjection_roProj emb).func)
            (Filling.pair_mem_pairSep.mpr ⟨roCone_mem_ro (emb.apply_mem_P hqP),
              roProjFn_mem_ro emb (roCone_mem_ro (emb.apply_mem_P hqP)), rfl⟩)
        rw [hpr_eq]
        refine roPoset_le.mpr ⟨roProjFn_mem_ro emb (roCone_mem_ro (emb.apply_mem_P hqP)), hA,
          fun s hs ↦ ?_⟩
        obtain ⟨hsP, hcl⟩ := (mem_roProjFn emb).mp hs
        exact (mem_roCarrier.mp hA).2.2.2 _ hsP fun t ht hts ↦ by
          obtain ⟨b, hb, w, hw, hwt, hwb⟩ := hcl t ht hts
          obtain ⟨a, ha, u, hu, huw, hua⟩ := (mem_roClose.mp hb).2 w hw hwb
          obtain rfl := ZFSet.mem_singleton.mp ha
          have hcomp_tq : (FP n).Compat t q := by
            by_contra hni; exact emb.incompat t ht q hqP hni ⟨u, hu, huw.trans hwt, hua⟩
          obtain ⟨v, hv, hvt, hvq⟩ := hcomp_tq
          exact ⟨q, hqA, v, hv, hvt, hvq⟩
    have h1 := projImage_ext_sub (hasProjection_roProj emb) hH₁_ro
    have hGeq : ∀ {G' G'' : Set ZFSet.{u}} (h : G' = G'')
        (h1 : IsGeneric (roPoset (FP n)) G') (h2 : IsGeneric (roPoset (FP n)) G''),
        (M.extend (roPoset (FP n)) h1).carrier = (M.extend (roPoset (FP n)) h2).carrier := by
      intro G' G'' h h1 h2; subst h; rfl
    rwa [hGeq hproj_eq _ hH_n'_ro] at h1
  have hres := hcast_S₁_ev (fanFst (T.order n) H_n') hfst_n' (fanProd_fst_generic hH_n')
    K_n' (fanProd_snd_generic hH_n') hCv_n' hS₁_in_K_n' hbr_eq
    (by rw [← fanProd_extension hH_n']; exact hsubK_n')
  refine ⟨H₁_raw, hH₁_raw, hemb_q'_in, ?_⟩
  rw [hfst₁]
  exact hres

end TopologyByExample.Forcing.CaptureTheta
