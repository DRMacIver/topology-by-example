/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FanReadAll
public import TopologyByExample.Forcing.CaptureTheta.FanTower
public import TopologyByExample.Forcing.CaptureTheta.RankAbs

/-!
# `ReadTupleTower.fan_step`: lifting `ReadTupleTower` across Laver-fan (`L`) steps

We connect `FanTower.roFanTower`, `FanLift.fanLiftName`, and
`FanReadAll.exists_fan_read_table` to lift a `ReadTupleTower M X` across a
Laver-fan (`L`) step:

1. `roProjGraph_apply`: `apply (roProjGraph i) B = roProjFn i B`.
2. `roProjFn_eq_of_equiv`, `roProjFn_id_equiv`, `roProjFn_comp_equiv`:
   functoriality of regular-open projections up to order equivalence.
3. `roProjImage_eq_roFilter_preimage`: exact compatibility of `projImage` on
   `roPoset` with `CompleteEmbedding.preimage` on `roPreFilter`.
4. `ReadTupleTower.fan_step`: builds the lifted `ReadTupleTower M X` over
   `n ↦ roPoset (fanProdPoset (T.order n) (U n))` with `z_name' n :=
   fanLiftName ... (T.z_name n)` and `read_cond` discharged via
   `FanReadAll.exists_fan_read_table`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureWide
open CaptureBorelStep CaptureIteration CaptureFan

variable {M : CTM.{u}} {P Q R : ForcingPoset M.carrier} {H : Set ZFSet.{u}}
  {X A B : ZFSet.{u}}

/-! ### 1. Functoriality of `roProjFn` and `roProjGraph` -/

/-- Evaluating `roProjGraph i` at any `B ∈ roCarrier P` yields `roProjFn i B`. -/
theorem roProjGraph_apply (i : CompleteEmbedding Q P) (hB : B ∈ roCarrier P) :
    apply (roProjGraph i) B = roProjFn i B :=
  apply_eq_of_mem (isFunction_of_isFunc (hasProjection_roProj i).func)
    (Filling.pair_mem_pairSep.mpr ⟨hB, roProjFn_mem_ro i hB, rfl⟩)

/-- Order-equivalent complete embeddings induce the exact same `roProjFn`. -/
theorem roProjFn_eq_of_equiv {i₁ i₂ : CompleteEmbedding Q P}
    (heq : ∀ q ∈ Q.P, P.Le (apply i₁.fn q) (apply i₂.fn q) ∧
      P.Le (apply i₂.fn q) (apply i₁.fn q))
    (B : ZFSet.{u}) :
    roProjFn i₁ B = roProjFn i₂ B := by
  ext q; rw [mem_roProjFn, mem_roProjFn]
  refine and_congr_right fun _ ↦ forall₂_congr fun q' hq' ↦ imp_congr_right fun _ ↦
    exists_congr fun b ↦ and_congr_right fun _ ↦ ?_
  exact ⟨fun ⟨r, hr, h1, h2⟩ ↦ ⟨r, hr, h1.trans (heq q' hq').1, h2⟩,
    fun ⟨r, hr, h1, h2⟩ ↦ ⟨r, hr, h1.trans (heq q' hq').2, h2⟩⟩

/-- If `i : CompleteEmbedding Q Q` is order-equivalent to the identity, then
`roProjFn i B = B` for every `B ∈ roCarrier Q`. -/
theorem roProjFn_id_equiv {i : CompleteEmbedding Q Q}
    (heq : ∀ q ∈ Q.P, Q.Le (apply i.fn q) q ∧ Q.Le q (apply i.fn q))
    (hB : B ∈ roCarrier Q) :
    roProjFn i B = B := by
  obtain ⟨-, hBsub, -, hBreg⟩ := mem_roCarrier.mp hB
  ext q; rw [mem_roProjFn]
  constructor
  · rintro ⟨hq, hr⟩
    refine hBreg q hq fun q' hq' hq'q ↦ ?_
    obtain ⟨b, hb, c, hc, hci, hcb⟩ := hr q' hq' hq'q
    exact ⟨b, hb, c, hc, hci.trans (heq q' hq').1, hcb⟩
  · intro hqB
    refine ⟨hBsub hqB, fun q' hq' hq'q ↦ ?_⟩
    exact ⟨q', hBreg.down hqB hq' hq'q, apply i.fn q', i.apply_mem_P hq',
      Q.le_refl _ (i.apply_mem_P hq'), (heq q' hq').1⟩

/-- Composition of `roProjFn` along complete embeddings commuting up to order
equivalence. -/
theorem roProjFn_comp_equiv {i₁ : CompleteEmbedding P Q} {i₂ : CompleteEmbedding Q R}
    {i₁₂ : CompleteEmbedding P R}
    (heq : ∀ p ∈ P.P,
      R.Le (apply i₁₂.fn p) (apply i₂.fn (apply i₁.fn p)) ∧
      R.Le (apply i₂.fn (apply i₁.fn p)) (apply i₁₂.fn p))
    (hB : B ∈ roCarrier R) :
    roProjFn i₁₂ B = roProjFn i₁ (roProjFn i₂ B) := by
  have hBsub := (mem_roCarrier.mp hB).2.1
  ext p; rw [mem_roProjFn, mem_roProjFn]
  refine and_congr_right fun _ ↦ ?_
  constructor
  · intro hr p' hp' hp'p
    obtain ⟨b, hb, c, hc, hcp', hcb⟩ := hr p' hp' hp'p
    have hci₂ : R.Le c (apply i₂.fn (apply i₁.fn p')) := hcp'.trans (heq p' hp').1
    obtain ⟨s₀, hs₀, hred⟩ := i₂.reduction c hc
    have hcs₀ : Q.Compat s₀ (apply i₁.fn p') := by
      by_contra hinc
      obtain ⟨u, hu, hus₀, huc⟩ := hred s₀ hs₀ (Q.le_refl s₀ hs₀)
      exact i₂.incompat s₀ hs₀ _ (i₁.apply_mem_P hp') hinc ⟨u, hu, hus₀, huc.trans hci₂⟩
    obtain ⟨q, hq, hqs₀, hqp'⟩ := hcs₀
    have hq_in : q ∈ roProjFn i₂ B := (mem_roProjFn i₂).mpr ⟨hq, fun q' hq' hq'q ↦ by
      obtain ⟨u, hu, huq', huc⟩ := hred q' hq' (hq'q.trans hqs₀)
      exact ⟨b, hb, u, hu, huq', huc.trans hcb⟩⟩
    exact ⟨q, hq_in, q, hq, hqp', Q.le_refl q hq⟩
  · intro hr p' hp' hp'p
    obtain ⟨q, hq, q', hq', hq'p', hq'q⟩ := hr p' hp' hp'p
    have hq'_in : q' ∈ roProjFn i₂ B :=
      (mem_roCarrier.mp (roProjFn_mem_ro i₂ hB)).2.2.2.down hq hq' hq'q
    obtain ⟨b, hb, c, hc, hcq', hcb⟩ := ((mem_roProjFn i₂).mp hq'_in).2 q' hq' (Q.le_refl q' hq')
    have _ := hBsub hb
    exact ⟨b, hb, c, hc,
      hcq'.trans ((i₂.mono q' hq' _ (i₁.apply_mem_P hp') hq'p').trans (heq p' hp').2), hcb⟩

/-- `projImage` along `roProjGraph i` equals `roFilter Q` of `i.preimage`. -/
theorem roProjImage_eq_roFilter_preimage (i : CompleteEmbedding Q P)
    (hH : IsGeneric (roPoset P) H) :
    projImage (roPoset Q) (roProjGraph i) H = roFilter Q (i.preimage (roPreFilter P H)) := by
  obtain ⟨hG, hro, -⟩ := roPreFilter_generic hH
  ext A
  constructor
  · rintro ⟨hA, B, hBH, hle⟩
    rw [roProjGraph_apply i (hH.subset hBH)] at hle
    obtain ⟨hBro, p₀, hp₀G, hp₀B⟩ := (hro.symm ▸ hBH : B ∈ roFilter P (roPreFilter P H))
    have hdef : Definable1 M.carrier fun r ↦
        (∃ q ∈ roProjFn i B, P.Le r (apply i.fn q)) ∨ ¬ P.Compat r p₀ := by
      have hPm := P.P_mem; have hlm := P.le_mem
      have hpm := TransitiveModel.trans P.P_mem (hG.subset hp₀G)
      have hRm : roProjFn i B ∈ M.carrier := (mem_roCarrier.mp (roProjFn_mem_ro i hBro)).1
      have him := i.fn_mem
      have h1 : Definable1 M.carrier fun r ↦
          (∃ q ∈ roProjFn i B, ∃ c ∈ P.P, ZFSet.pair q c ∈ i.fn ∧ P.Le r c) ∨
          ¬ P.Compat r p₀ := by
        zfdef [CapturePatterns.le_def P, compat_def P]
      exact h1.of_iff fun _ _ ↦ or_congr_left (exists_congr fun q ↦ and_congr_right fun hq ↦ by
        have hqQ := ((mem_roProjFn i).mp hq).1
        exact ⟨fun ⟨_, _, hqc, hr⟩ ↦
            (apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hqc).symm ▸ hr,
          fun hr ↦ ⟨apply i.fn q, i.apply_mem_P hqQ,
            pair_apply_mem (isFunction_of_isFunc i.isFunc)
              ((dom_eq_of_isFunc i.isFunc).symm ▸ hqQ), hr⟩⟩)
    have hd : P.IsDense (ZFSet.sep (fun r ↦
        (∃ q ∈ roProjFn i B, P.Le r (apply i.fn q)) ∨ ¬ P.Compat r p₀) P.P) := by
      intro r hr
      by_cases hc : P.Compat r p₀
      · obtain ⟨w, hw, hwr, hwp₀⟩ := hc
        have hwB : w ∈ B := (mem_roCarrier.mp hBro).2.2.2.down hp₀B hw hwp₀
        obtain ⟨q₀, hq₀, hred⟩ := i.reduction w hw
        have hq₀R : q₀ ∈ roProjFn i B := (mem_roProjFn i).mpr ⟨hq₀, fun q' hq' hq'q ↦ by
          obtain ⟨u, hu, huq', huw⟩ := hred q' hq' hq'q
          exact ⟨w, hwB, u, hu, huq', huw⟩⟩
        obtain ⟨u, hu, huq₀, huw⟩ := hred q₀ hq₀ (Q.le_refl q₀ hq₀)
        exact ⟨u, ZFSet.mem_sep.mpr ⟨hu, .inl ⟨q₀, hq₀R, huq₀⟩⟩, huw.trans hwr⟩
      · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr hc⟩, P.le_refl r hr⟩
    obtain ⟨r, hrG, hrE⟩ := hG.meets_dense _ (sep_mem_of_definable hdef P.P_mem) hd
    rcases (ZFSet.mem_sep.mp hrE).2 with ⟨q, hqR, hrq⟩ | hinc
    · have hqQ := ((mem_roProjFn i).mp hqR).1
      have hiqG : apply i.fn q ∈ roPreFilter P H := hG.upward hrG (i.apply_mem_P hqQ) hrq
      exact ⟨hA, q, ⟨hqQ, hiqG⟩, (roPoset_le.mp hle).2.2 hqR⟩
    · exfalso
      obtain ⟨w, hwG, hwr, hwp₀⟩ := hG.directed hrG hp₀G
      exact hinc ⟨w, hG.subset hwG, hwr, hwp₀⟩
  · rintro ⟨hA, q, ⟨hqQ, hqH⟩, hqA⟩
    refine ⟨hA, roCone P (apply i.fn q), hqH.2, ?_⟩
    rw [roProjGraph_apply i (roCone_mem_ro (i.apply_mem_P hqQ))]
    refine roPoset_le.mpr ⟨roProjFn_mem_ro i (roCone_mem_ro (i.apply_mem_P hqQ)), hA, ?_⟩
    intro r hr
    obtain ⟨hrQ, hdense⟩ := (mem_roProjFn i).mp hr
    refine (mem_roCarrier.mp hA).2.2.2 r hrQ fun r' hr' hr'r ↦ ?_
    obtain ⟨b, hb, c, hc, hcr', hcb⟩ := hdense r' hr' hr'r
    obtain ⟨y, hy, w, hw, hwc, hwy⟩ := (mem_roClose.mp hb).2 c hc hcb
    rw [ZFSet.mem_singleton] at hy
    have hcomp_q : Q.Compat r' q := by
      by_contra hinc
      exact i.incompat r' hr' q hqQ hinc ⟨w, hw, hwc.trans hcr', (hy ▸ hwy)⟩
    obtain ⟨u, hu, hur', huq⟩ := hcomp_q
    exact ⟨u, (mem_roCarrier.mp hA).2.2.2.down hqA hu huq, u, hu, hur', Q.le_refl u hu⟩

/-! ### 2. `ReadTupleTower.fan_step` -/

set_option linter.longDeclaration false in
/-- Lift a `ReadTupleTower M X` across a Laver-fan (`L`) step, using
`FanTower.roFanTower`, `FanLift.fanLiftName`, and
`FanReadAll.exists_fan_read_table`. -/
@[nolint defsWithUnderscore]
def ReadTupleTower.fan_step (T : ReadTupleTower M X)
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
    (hquot : ∀ (n : ℕ) (G : Set ZFSet.{u})
      (hG : IsGeneric (roPoset (fanProdPoset (T.order n) (U n) (hUn n) (hfam n))) G) (k : ℕ),
      let FP := fun m ↦ fanProdPoset (T.order m) (U m) (hUn m) (hfam m)
      let i_nk := Classical.choose
        (fanProd_complete_embed_spec (strongCompleteEmbed T.toStrongThetaTower n k)
          (hUP := hUn n) (hUQ := hUn (n + k)) (hfP := hfam n) (hfQ := hfam (n + k))
          (hext n k))
      ∃ e ∈ (M.extend (roPoset (FP n)) hG).carrier,
        ZFSet.IsFunc (positives (M.extend (roPoset (FP n)) hG).carrier X (zfNat k))
          (quotientCarrier (roPoset (FP n)) (roPoset (FP (n + k))) (roProjGraph i_nk) G) e ∧
        ∀ A ∈ positives (M.extend (roPoset (FP n)) hG).carrier X (zfNat k),
          ∀ B ∈ positives (M.extend (roPoset (FP n)) hG).carrier X (zfNat k),
            (quotientPoset (roPoset (FP n)) (roPoset (FP (n + k))) (roProjGraph i_nk)
              (hasProjection_roProj i_nk) hG).Compat (apply e A) (apply e B) →
            Positive (M.extend (roPoset (FP n)) hG).carrier X (zfNat k) (A ∩ B))
    (hread_tab : ∀ n, 0 < n → ∀ G₀, ∀ hG₀ : IsGeneric (T.order 0) G₀,
      ∃ f_read ∈ (M.extend (T.order 0) hG₀).carrier,
        ZFSet.IsFunc (T.order n).P
          (powersetIn (M.extend (T.order 0) hG₀).carrier (codeBase (zfNat n))) f_read ∧
        (∀ q ∈ (T.order n).P,
          ∃ B ∈ (M.extend (T.order 0) hG₀).carrier,
            HasEval (M.extend (T.order 0) hG₀).carrier
              (cantorRealsIn (M.extend (T.order 0) hG₀).carrier) (zfNat n)
              (apply f_read q) B) ∧
        ∀ G, ∀ hG : IsGeneric (T.order n) G,
          projImage (T.order 0) (T.forget 0 n) G = G₀ →
          ∀ q ∈ (T.order n).P, q ∈ G ↔
            evalCodeOn (M.extend (T.order n) hG).carrier n (apply f_read q) (val G (T.z_name n)))
    (hcode_nonpos :
      let R' := roFanTower T.toStrongThetaTower U hUn hfam hext hquot
      ∀ n k, ∀ G₀, ∀ hG₀ : IsGeneric (R'.order n) G₀,
        ∀ C B, C ∈ (M.extend (R'.order n) hG₀).carrier →
          HasEval (M.extend (R'.order n) hG₀).carrier X (zfNat k) C B →
          ¬ Positive (M.extend (R'.order n) hG₀).carrier X (zfNat k) B →
          ∀ G₁, ∀ hG₁ : IsGeneric (R'.order (n + k)) G₁,
            projImage (R'.order n) (R'.forget n k) G₁ = G₀ →
            ¬ evalCodeOn (M.extend (R'.order (n + k)) hG₁).carrier k C
                (dropFirst n k (val G₁
                  (fanLiftName (T.order (n + k)) (U (n + k)) (hUn (n + k)) (hfam (n + k))
                    (T.z_name (n + k))))))
    (hcode_pos :
      let R' := roFanTower T.toStrongThetaTower U hUn hfam hext hquot
      ∀ n k, ∀ G₀, ∀ hG₀ : IsGeneric (R'.order n) G₀,
        ∀ C B, C ∈ (M.extend (R'.order n) hG₀).carrier →
          HasEval (M.extend (R'.order n) hG₀).carrier X (zfNat k) C B →
          Positive (M.extend (R'.order n) hG₀).carrier X (zfNat k) B →
          ∃ r ∈ quotientCarrier (R'.order n) (R'.order (n + k)) (R'.forget n k) G₀,
            ∀ G₁, ∀ hG₁ : IsGeneric (R'.order (n + k)) G₁, r ∈ G₁ →
              projImage (R'.order n) (R'.forget n k) G₁ = G₀ →
              evalCodeOn (M.extend (R'.order (n + k)) hG₁).carrier k C
                (dropFirst n k (val G₁
                  (fanLiftName (T.order (n + k)) (U (n + k)) (hUn (n + k)) (hfam (n + k))
                    (T.z_name (n + k)))))) :
    ReadTupleTower M X :=
  let FP := fun m ↦ fanProdPoset (T.order m) (U m) (hUn m) (hfam m)
  let emb : ∀ n k, CompleteEmbedding (FP n) (FP (n + k)) := fun n k ↦
    Classical.choose
      (fanProd_complete_embed_spec (strongCompleteEmbed T.toStrongThetaTower n k)
        (hUP := hUn n) (hUQ := hUn (n + k)) (hfP := hfam n) (hfQ := hfam (n + k))
        (hext n k))
  let hemb : ∀ n k, (emb n k).fn =
      fanEmbedFn (strongCompleteEmbed T.toStrongThetaTower n k) (U n) (U (n + k)) := fun n k ↦
    Classical.choose_spec
      (fanProd_complete_embed_spec (strongCompleteEmbed T.toStrongThetaTower n k)
        (hUP := hUn n) (hUQ := hUn (n + k)) (hfP := hfam n) (hfQ := hfam (n + k))
        (hext n k))
  let R' := roFanTower T.toStrongThetaTower U hUn hfam hext hquot
  let zn : ∀ n, ZFSet.{u} := fun n ↦
    fanLiftName (T.order n) (U n) (hUn n) (hfam n) (T.z_name n)
  have hpre_eq_proj : ∀ m k (G : Set ZFSet.{u}) (hG : IsGeneric (T.order (m + k)) G),
      (strongCompleteEmbed T.toStrongThetaTower m k).preimage G =
        projImage (T.order m) (T.forget m k) G := by
    intro m k G hG
    let i := strongCompleteEmbed T.toStrongThetaTower m k
    ext q
    constructor
    · rintro ⟨hq, hiqG⟩
      refine ⟨hq, apply i.fn q, hiqG, ?_⟩
      have heq := (strongCompleteEmbed_equiv T.toStrongThetaTower m k hq).1
      have hfm := (T.proj m k).mono _ (i.apply_mem_P hq) _ (T.embed_mem m k q hq) heq
      rwa [T.forget_embed m k q hq] at hfm
    · rintro ⟨hq, r, hrG, hle⟩
      refine ⟨hq, hG.upward hrG (i.apply_mem_P hq) ?_⟩
      exact (T.pull_cone m k r q (hG.subset hrG) hq hle).trans
        (strongCompleteEmbed_equiv T.toStrongThetaTower m k hq).2
  { toStrongThetaTower := R'
    X_mem := T.X_mem
    X_sub_cantor := T.X_sub_cantor
    z_name := zn
    z_isName := fun n ↦ fanLiftName_isName (hUn n) (hfam n) (T.z_isName n)
    z_mem_tuples := fun n H hH ↦ by
      obtain ⟨hG_fan, -, hW_eq⟩ := roPreFilter_generic hH
      have hG := fanProd_fst_generic hG_fan
      rw [val_fanLiftName (hUn n) (hfam n) hH (T.z_isName n).isName]
      have hsub : (M.extend (T.order n) hG).carrier ⊆ (M.extend (roPoset (FP n)) hH).carrier :=
        fun x hx ↦ by
          have h1 := projImage_ext_sub (hasProjection_fanFst (hUn n) (hfam n)) hG_fan (by
            change x ∈ genericExtension _ _ _ at hx ⊢
            rwa [projImage_fanFst_eq_fanFst (hUn n) (hfam n) hG_fan])
          change x ∈ (M.extend (roPoset (FP n)) hH).carrier
          rw [← hW_eq]; exact h1
      exact cantor_tuples_sub hsub n (T.z_mem_tuples n _ hG)
    z_dropLast := fun n k H hH ↦ by
      obtain ⟨hG_fan, hro, -⟩ := roPreFilter_generic hH
      have hG := fanProd_fst_generic hG_fan
      have hproj_eq := roProjImage_eq_roFilter_preimage (emb n k) hH
      have hH_n : IsGeneric (roPoset (FP n))
          (projImage (roPoset (FP n)) (roProjGraph (emb n k)) H) :=
        hproj_eq ▸ (ro_generic_of ((emb n k).preimage_isGeneric hG_fan)).1
      have hpre_pre : roPreFilter (FP n)
          (roFilter (FP n) ((emb n k).preimage (roPreFilter (FP (n + k)) H))) =
          (emb n k).preimage (roPreFilter (FP (n + k)) H) := by
        have hGn := (emb n k).preimage_isGeneric hG_fan
        ext c; constructor
        · rintro ⟨hc, hmem⟩
          obtain ⟨-, c', hc'G, hc'cone⟩ := hmem
          have hdef : Definable1 M.carrier fun r ↦ (FP n).Le r c ∨ ¬ (FP n).Compat r c := by
            have _ := (FP n).P_mem; have _ := (FP n).le_mem
            have _ := TransitiveModel.trans (FP n).P_mem hc
            zfdef [CapturePatterns.le_def (FP n), compat_def (FP n)]
          have hd : (FP n).IsDense (ZFSet.sep (fun r ↦
              (FP n).Le r c ∨ ¬ (FP n).Compat r c) (FP n).P) := fun r hr ↦ by
            by_cases hco : (FP n).Compat r c
            · obtain ⟨w, hw, hwr, hwc⟩ := hco; exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inl hwc⟩, hwr⟩
            · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr hco⟩, (FP n).le_refl r hr⟩
          obtain ⟨r, hrG, hrE⟩ := hGn.meets_dense _ (sep_mem_of_definable hdef (FP n).P_mem) hd
          rcases (ZFSet.mem_sep.mp hrE).2 with hrc | hinc
          · exact hGn.upward hrG hc hrc
          · exfalso
            obtain ⟨w, hwG, hwr, hwc'⟩ := hGn.directed hrG hc'G
            have hwc : w ∈ roCone (FP n) c :=
              (mem_roCarrier.mp (roCone_mem_ro hc)).2.2.2.down hc'cone (hGn.subset hwG) hwc'
            obtain ⟨y, hy, u, hu, huw, huy⟩ := (mem_roClose.mp hwc).2 w (hGn.subset hwG)
              ((FP n).le_refl w (hGn.subset hwG))
            rw [ZFSet.mem_singleton] at hy
            exact hinc ⟨u, hu, huw.trans hwr, hy ▸ huy⟩
        · intro hcG; exact ⟨hGn.subset hcG, roCone_mem_ro (hGn.subset hcG),
            c, hcG, mem_roCone_self (hGn.subset hcG)⟩
      change dropLast n (val H (zn (n + k))) =
        val (projImage (roPoset (FP n)) (roProjGraph (emb n k)) H) (zn n)
      rw [val_fanLiftName (hUn (n + k)) (hfam (n + k)) hH (T.z_isName (n + k)).isName,
        T.z_dropLast n k _ hG,
        val_fanLiftName (hUn n) (hfam n) hH_n (T.z_isName n).isName,
        ← hpre_eq_proj n k _ hG,
        ← fanProd_fst_preimage (strongCompleteEmbed T.toStrongThetaTower n k) (emb n k) (hemb n k)
          hG_fan]
      congr 2
      rw [hproj_eq, hpre_pre]
    code_nonpos_false := hcode_nonpos
    code_pos_mem_quotient := hcode_pos
    forget_add_zero := fun m A hA ↦ by
      change apply (roProjGraph (emb m 0)) A = A
      rw [roProjGraph_apply (emb m 0) hA]
      refine roProjFn_id_equiv (fun c hc ↦ ?_) hA
      obtain ⟨p, hp, s, hs, τ, hτ, rfl, -⟩ := mem_fanCarrier.mp hc
      rw [fanEmbedFn_apply (strongCompleteEmbed T.toStrongThetaTower m 0) (emb m 0) (hemb m 0) hc]
      have hpe : (T.order (m + 0)).Le
            (apply (strongCompleteEmbed T.toStrongThetaTower m 0).fn p) p ∧
          (T.order (m + 0)).Le p
            (apply (strongCompleteEmbed T.toStrongThetaTower m 0).fn p) := by
        have h1 := strongCompleteEmbed_equiv T.toStrongThetaTower m 0 hp
        have h2 : T.embed m 0 p = p := by
          have := T.forget_embed m 0 p hp
          rwa [T.forget_add_zero m _ (T.embed_mem m 0 p hp)] at this
        rwa [h2] at h1
      have hval_eq : ∀ G, ∀ hG : IsGeneric (T.order (m + 0)) G,
          val G (mapNiceName (strongCompleteEmbed T.toStrongThetaTower m 0) τ) = val G τ := by
        intro G hG
        rw [val_mapNiceName _ hG hτ]
        have hpre : (strongCompleteEmbed T.toStrongThetaTower m 0).preimage G = G := by
          ext q; constructor
          · rintro ⟨hq, hiq⟩; exact hG.upward hiq hq (by
              have h1 := strongCompleteEmbed_equiv T.toStrongThetaTower m 0 hq
              have h2 : T.embed m 0 q = q := by
                have := T.forget_embed m 0 q hq
                rwa [T.forget_add_zero m _ (T.embed_mem m 0 q hq)] at this
              rw [h2] at h1; exact h1.1)
          · intro hqG; have hq := hG.subset hqG
            exact ⟨hq, hG.upward hqG ((strongCompleteEmbed T.toStrongThetaTower m 0).apply_mem_P hq)
              (by have h1 := strongCompleteEmbed_equiv T.toStrongThetaTower m 0 hq
                  have h2 : T.embed m 0 q = q := by
                    have := T.forget_embed m 0 q hq
                    rwa [T.forget_add_zero m _ (T.embed_mem m 0 q hq)] at this
                  rw [h2] at h1; exact h1.2)⟩
        rw [hpre]
      have hm₁ := mapNiceName_mem (strongCompleteEmbed T.toStrongThetaTower m 0)
        (name_of_mem_nicePool hτ).mem
      have hp1 := (strongCompleteEmbed T.toStrongThetaTower m 0).apply_mem_P hp
      have hc1 := (emb m 0).apply_mem_P hc
      rw [fanEmbedFn_apply (strongCompleteEmbed T.toStrongThetaTower m 0) (emb m 0) (hemb m 0) hc]
        at hc1
      exact ⟨fanProd_le_iff.mpr ⟨hc1, hc, _, hp1, s, hs, _, hm₁, p, hp, s, hs, τ, hτ, rfl, rfl,
          hpe.1, fun _ h ↦ h,
          (forced_fanSub_iff (hq := hp1) (hσ := hm₁) (hτ := hτ)).mpr fun G hG _ ↦ by
            rw [hval_eq G hG]⟩,
        fanProd_le_iff.mpr ⟨hc, hc1, p, hp, s, hs, τ, hτ, _, hp1, s, hs, _, hm₁, rfl, rfl,
          hpe.2, fun _ h ↦ h,
          (forced_fanSub_iff (hq := hp) (hσ := hτ) (hτ := hm₁)).mpr fun G hG _ ↦ by
            rw [hval_eq G hG]⟩⟩
    forget_comp := fun m n k A hA ↦ by
      change apply (roProjGraph (emb m (n + k))) A =
        apply (roProjGraph (emb m n)) (apply (roProjGraph (emb (m + n) k)) A)
      have hA_r : A ∈ roCarrier (FP ((m + n) + k)) := Nat.add_assoc m n k ▸ hA
      rw [roProjGraph_apply (emb m (n + k)) hA,
        roProjGraph_apply (emb (m + n) k) hA_r,
        roProjGraph_apply (emb m n) (roProjFn_mem_ro (emb (m + n) k) hA_r)]
      let i₁ := strongCompleteEmbed T.toStrongThetaTower m n
      let i₂_raw := strongCompleteEmbed T.toStrongThetaTower (m + n) k
      let i₂ : CompleteEmbedding (T.order (m + n)) (T.order (m + (n + k))) :=
        Nat.add_assoc m n k ▸ i₂_raw
      let i₁₂ := strongCompleteEmbed T.toStrongThetaTower m (n + k)
      let e₂_raw := emb (m + n) k
      let e₂ : CompleteEmbedding (FP (m + n)) (FP (m + (n + k))) :=
        Nat.add_assoc m n k ▸ e₂_raw
      have hfn_T : ∀ {a b : ℕ} (h : a = b) (e : CompleteEmbedding (T.order (m + n)) (T.order a)),
          (h ▸ e : CompleteEmbedding (T.order (m + n)) (T.order b)).fn = e.fn := by
        intro a b h e; subst h; rfl
      have hfn_FP : ∀ {a b : ℕ} (h : a = b) (e : CompleteEmbedding (FP (m + n)) (FP a)),
          (h ▸ e : CompleteEmbedding (FP (m + n)) (FP b)).fn = e.fn := by
        intro a b h e; subst h; rfl
      have he₂_fn : e₂.fn = fanEmbedFn i₂ (U (m + n)) (U (m + (n + k))) := by
        have hcast : ∀ {a b : ℕ} (h : a = b)
            (ja : CompleteEmbedding (T.order (m + n)) (T.order a))
            (ea : CompleteEmbedding (FP (m + n)) (FP a)),
            ea.fn = fanEmbedFn ja (U (m + n)) (U a) →
            (h ▸ ea : CompleteEmbedding (FP (m + n)) (FP b)).fn =
              fanEmbedFn (h ▸ ja : CompleteEmbedding (T.order (m + n)) (T.order b))
                (U (m + n)) (U b) := by
          intro a b h ja ea hea; subst h; exact hea
        exact hcast (Nat.add_assoc m n k) i₂_raw e₂_raw (hemb (m + n) k)
      have heq_base : ∀ p ∈ (T.order m).P,
          (T.order (m + (n + k))).Le (apply i₁₂.fn p) (apply i₂.fn (apply i₁.fn p)) ∧
          (T.order (m + (n + k))).Le (apply i₂.fn (apply i₁.fn p)) (apply i₁₂.fn p) := fun p hp ↦ by
        have hc := congrArg (fun f ↦ apply f (apply i₁.fn p)) (hfn_T (Nat.add_assoc m n k) i₂_raw)
        rw [hc]; exact strongCompleteEmbed_add_equiv T.toStrongThetaTower m n k hp
      have heq_fp : ∀ c ∈ (FP m).P,
          (FP (m + (n + k))).Le (apply (emb m (n + k)).fn c)
            (apply e₂.fn (apply (emb m n).fn c)) ∧
          (FP (m + (n + k))).Le (apply e₂.fn (apply (emb m n).fn c))
            (apply (emb m (n + k)).fn c) := fun c hc ↦
        fanEmbedFn_comp_equiv i₁ i₂ i₁₂ heq_base (emb m n) e₂
          (emb m (n + k)) (hemb m n) he₂_fn (hemb m (n + k)) hc
      have hcast_proj : roProjFn e₂ A = roProjFn e₂_raw A := by
        have hc : ∀ {a b : ℕ} (h : a = b) (ea : CompleteEmbedding (FP (m + n)) (FP a)),
            roProjFn (h ▸ ea : CompleteEmbedding (FP (m + n)) (FP b)) A = roProjFn ea A := by
          intro a b h ea; subst h; rfl
        exact hc (Nat.add_assoc m n k) e₂_raw
      rw [← hcast_proj]
      have hres := roProjFn_comp_equiv heq_fp hA
      exact hres.trans (by rw [hcast_proj])
    read_cond := fun n hn A hA H₀ hH₀ ↦ by
      obtain ⟨hG₀_fan, hro₀, hW₀_eq⟩ := roPreFilter_generic hH₀
      have hG₀ := fanProd_fst_generic hG₀_fan
      have hK₀ := fanProd_snd_generic hG₀_fan
      let W₀ := (M.extend (roPoset (FP 0)) hH₀).carrier
      have hsub₀ : (M.extend (T.order 0) hG₀).carrier ⊆ W₀ := fun x hx ↦ by
        have h1 := projImage_ext_sub (hasProjection_fanFst (hUn 0) (hfam 0)) hG₀_fan (by
          change x ∈ genericExtension _ _ _ at hx ⊢
          rwa [projImage_fanFst_eq_fanFst (hUn 0) (hfam 0) hG₀_fan])
        change x ∈ (M.extend (roPoset (FP 0)) hH₀).carrier
        rw [← hW₀_eq]; exact h1
      obtain ⟨f_read, hfM₀, hfF₀, hfEv₀, hfRead⟩ := hread_tab n hn _ hG₀
      have hcbm : codeBase (zfNat n) ∈ (M.extend (T.order 0) hG₀).carrier := by
        have h0m : zfNat.{u} 0 ∈ (M.extend (T.order 0) hG₀).carrier :=
          TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
        have h1m : zfNat.{u} 1 ∈ (M.extend (T.order 0) hG₀).carrier :=
          TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
        have h2m : zfNat.{u} 2 ∈ (M.extend (T.order 0) hG₀).carrier :=
          TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
        have hlm : zfNat.{u} n ∈ (M.extend (T.order 0) hG₀).carrier :=
          TransitiveModel.trans omega_mem (zfNat_mem_omega n)
        have hpm := prod_mem omega_mem (prod_mem hlm (prod_mem omega_mem omega_mem))
        exact prod_mem (finSeqs_mem_of_mem omega_mem)
          (union_mem (insert_mem h0m (singleton_mem h1m))
            (sep_mem_of_definable (by zfdef) hpm))
      have hfF : ZFSet.IsFunc (T.order n).P (powersetIn W₀ (codeBase (zfNat n))) f_read :=
        ⟨fun z hz ↦ by
            obtain ⟨q, hq, C, hC, rfl⟩ := ZFSet.mem_prod.mp (hfF₀.1 hz)
            obtain ⟨hCm, hCsub⟩ := (mem_powersetIn hcbm).mp hC
            exact ZFSet.pair_mem_prod.mpr
              ⟨hq, (mem_powersetIn (hsub₀ hcbm)).mpr ⟨hsub₀ hCm, hCsub⟩⟩,
          hfF₀.2⟩
      have hfEv : ∀ q ∈ (T.order n).P,
          ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_read q) B := fun q hq ↦ by
        obtain ⟨B, hB, hev⟩ := hfEv₀ q hq
        exact hasEval_cantor_lift hsub₀ ((mem_powersetIn hcbm).mp
          (apply_mem_codomain hfF₀ hq)).1 hev
      let b₀ := branch (fanSnd (T.order 0) (U 0) (hUn 0) (hfam 0) (roPreFilter (FP 0) H₀) hG₀_fan)
      have hb₀_mem : b₀ ∈ omegaFunsIn W₀ := by
        have hG₀_mem : genericSet (FP 0) (roPreFilter (FP 0) H₀) ∈ W₀ := by
          change _ ∈ (M.extend (roPoset (FP 0)) hH₀).carrier
          rw [← hW₀_eq]
          exact genericSet_mem_genericExtension (M := M.carrier) (FP 0) hG₀_fan.toIsFilter
        have hb₀_eq_sep : b₀ = ZFSet.sep (fun z ↦
            ∃ c ∈ genericSet (FP 0) (roPreFilter (FP 0) H₀),
              ∃ p ∈ (T.order 0).P, ∃ s ∈ finSeqs ZFSet.omega.{u},
              ∃ τ ∈ nicePool (T.order 0), c = ZFSet.pair p (ZFSet.pair s τ) ∧ z ∈ s)
            (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) := by
          ext z; rw [ZFSet.mem_sep]
          constructor
          · intro hz
            have hzp : z ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
              (System.isFunc_branch hK₀).1 hz
            obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp hzp
            obtain ⟨T₀, hT₀, s, hstem, hzs⟩ := (System.pair_mem_branch hK₀).mp hz
            have hT₀_mem := hT₀
            obtain ⟨-, p, hpG₀, s', hs', τ, hτ, hc_mem, hT₀_sub⟩ := hT₀
            obtain ⟨_, _, _, _, _, _, heq, hfor⟩ := mem_fanCarrier.mp (hG₀_fan.subset hc_mem)
            obtain ⟨rfl, hr⟩ := ZFSet.pair_inj.mp heq
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr
            have hT₀_pos := hK₀.subset hT₀_mem
            have hfc := fanCond_of_forced (hUn := hUn 0) (hs := hs') (hτ := hτ) hfor hG₀ hpG₀
            have hs_sub : s ⊆ s' := hfc.2.2.mono
              ((familySystem ((hUn 0).value hG₀) (hfam 0 _ hG₀)).le_iff.mpr
                ⟨hfc.2.1, hT₀_pos, hT₀_sub⟩) hstem
            exact ⟨hzp, _, (mem_genericSet hG₀_fan.subset).mpr hc_mem,
              p, hG₀.subset hpG₀, s', hs', τ, hτ, rfl, hs_sub hzs⟩
          · rintro ⟨hzp, c, hcG, p, _, s, hs, τ, hτ, rfl, hzs⟩
            obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp hzp
            have hc_mem := (mem_genericSet hG₀_fan.subset).mp hcG
            obtain ⟨_, _, _, _, _, _, heq, hfor⟩ := mem_fanCarrier.mp (hG₀_fan.subset hc_mem)
            obtain ⟨rfl, hr⟩ := ZFSet.pair_inj.mp heq
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr
            have hpG₀ : p ∈ fanFst (T.order 0) (roPreFilter (FP 0) H₀) := by
              obtain ⟨p', hp', _, _, _, _, he, -⟩ := mem_fanCarrier.mp (hG₀_fan.subset hc_mem)
              exact ⟨(ZFSet.pair_inj.mp he).1 ▸ hp', s, hs, τ, hτ, hc_mem⟩
            have hfc := fanCond_of_forced (hUn := hUn 0) (hs := hs) (hτ := hτ) hfor hG₀ hpG₀
            exact (System.pair_mem_branch hK₀).mpr
              ⟨val (fanFst (T.order 0) (roPreFilter (FP 0) H₀)) τ,
               ⟨hfc.2.1, p, hpG₀, s, hs, τ, hτ, hc_mem, fun _ h ↦ h⟩,
               s, hfc.2.2, hzs⟩
        have hMW₀' : M.carrier ⊆ W₀ := subset_genericExtension (roPoset (FP 0)) hH₀.one_mem
        have _ := hMW₀' (T.order 0).P_mem
        have _ := hMW₀' (nicePool_mem (T.order 0))
        have _ : finSeqs ZFSet.omega.{u} ∈ W₀ := finSeqs_mem_of_mem omega_mem
        exact mem_omegaFunsIn.mpr ⟨hb₀_eq_sep ▸ sep_mem_of_definable (by zfdef)
          (prod_mem omega_mem omega_mem), System.isFunc_branch hK₀⟩
      have hMW₀ : M.carrier ⊆ W₀ := subset_genericExtension (roPoset (FP 0)) hH₀.one_mem
      obtain ⟨f_read', hf'W₀, hf'F, hf'Ev, hf'Read⟩ :=
        exists_fan_read_table (z_name := T.z_name n) (T.ccc n) (hUn n) (hfam n) hn hMW₀
          (hsub₀ hfM₀) hfF hfEv hb₀_mem
      refine ⟨apply f_read' A,
        TransitiveModel.trans (powersetIn_mem (hsub₀ hcbm)) (apply_mem_codomain hf'F hA),
        ((mem_powersetIn (hsub₀ hcbm)).mp (apply_mem_codomain hf'F hA)).2,
        hf'Ev A hA, ?_⟩
      intro H₁ hH₁ hproj
      obtain ⟨hG₁_fan, hro₁, hW₁_eq⟩ := roPreFilter_generic hH₁
      have hG₁ := fanProd_fst_generic hG₁_fan
      have hK₁ := fanProd_snd_generic hG₁_fan
      have hW₀W₁ : W₀ ⊆ (M.extend (roPoset (FP n)) hH₁).carrier := by
        have hcast : ∀ {a b : ℕ} (h : a = b) (H : Set ZFSet.{u})
            (hH : IsGeneric (roPoset (FP a)) H) (hHb : IsGeneric (roPoset (FP b)) H),
            (M.extend (roPoset (FP a)) hH).carrier = (M.extend (roPoset (FP b)) hHb).carrier := by
          intro a b h H hH hHb; subst h; rfl
        have hH₁' : IsGeneric (roPoset (FP (0 + n))) H₁ := (Nat.zero_add n).symm ▸ hH₁
        have hproj' : projImage (roPoset (FP 0)) (roProjGraph (emb 0 n)) H₁ = H₀ := by
          dsimp [R', roFanTower, roTowerOfEmbed] at hproj; exact hproj
        have hsub' : (M.extend (roPoset (FP 0))
            (projImage_generic (hasProjection_roProj (emb 0 n)) hH₁')).carrier ⊆
            (M.extend (roPoset (FP (0 + n))) hH₁').carrier :=
          projImage_ext_sub (hasProjection_roProj (emb 0 n)) hH₁'
        have hG_eq : ∀ {G₁ G₂ : Set ZFSet.{u}} (h : G₁ = G₂)
            (h1 : IsGeneric (roPoset (FP 0)) G₁) (h2 : IsGeneric (roPoset (FP 0)) G₂),
            (M.extend (roPoset (FP 0)) h1).carrier = (M.extend (roPoset (FP 0)) h2).carrier := by
          intro G₁ G₂ h h1 h2; subst h; rfl
        rw [hG_eq hproj' _ hH₀] at hsub'
        rwa [hcast (Nat.zero_add n) H₁ hH₁' hH₁] at hsub'
      have hpre_eq : (emb 0 n).preimage (roPreFilter (FP (0 + n)) H₁) = roPreFilter (FP 0) H₀ := by
        have hH₁' : IsGeneric (roPoset (FP (0 + n))) H₁ := (Nat.zero_add n).symm ▸ hH₁
        have hG₁_0n : IsGeneric (FP (0 + n)) (roPreFilter (FP (0 + n)) H₁) :=
          (Nat.zero_add n).symm ▸ hG₁_fan
        have hproj' : projImage (roPoset (FP 0)) (roProjGraph (emb 0 n)) H₁ = H₀ := by
          dsimp [R', roFanTower, roTowerOfEmbed] at hproj; exact hproj
        have h1 := roProjImage_eq_roFilter_preimage (emb 0 n) hH₁'
        rw [hproj'] at h1
        have hG₀' := (emb 0 n).preimage_isGeneric hG₁_0n
        ext c; constructor
        · intro hc
          have hrc : roCone (FP 0) c ∈ H₀ := by
            rw [h1]
            exact ⟨roCone_mem_ro (hG₀'.subset hc), c, hc, mem_roCone_self (hG₀'.subset hc)⟩
          exact ⟨hG₀'.subset hc, hrc⟩
        · rintro ⟨hc, hmem⟩
          rw [h1] at hmem
          obtain ⟨-, c', hc', hcc'⟩ := hmem
          have hdef : Definable1 M.carrier fun r ↦ (FP 0).Le r c ∨ ¬ (FP 0).Compat r c := by
            have _ := (FP 0).P_mem; have _ := (FP 0).le_mem
            have _ := TransitiveModel.trans (FP 0).P_mem hc
            zfdef [CapturePatterns.le_def (FP 0), compat_def (FP 0)]
          have hd : (FP 0).IsDense (ZFSet.sep (fun r ↦
              (FP 0).Le r c ∨ ¬ (FP 0).Compat r c) (FP 0).P) := fun r hr ↦ by
            by_cases hco : (FP 0).Compat r c
            · obtain ⟨w, hw, hwr, hwc⟩ := hco; exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inl hwc⟩, hwr⟩
            · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr hco⟩, (FP 0).le_refl r hr⟩
          obtain ⟨r, hrG, hrE⟩ := hG₀'.meets_dense _ (sep_mem_of_definable hdef (FP 0).P_mem) hd
          rcases (ZFSet.mem_sep.mp hrE).2 with hrc | hinc
          · exact hG₀'.upward hrG hc hrc
          · exfalso
            obtain ⟨w, hwG, hwr, hwc'⟩ := hG₀'.directed hrG hc'
            have hwc : w ∈ roCone (FP 0) c :=
              (mem_roCarrier.mp (roCone_mem_ro hc)).2.2.2.down hcc' (hG₀'.subset hwG) hwc'
            obtain ⟨y, hy, u, hu, huw, huy⟩ := (mem_roClose.mp hwc).2 w (hG₀'.subset hwG)
              ((FP 0).le_refl w (hG₀'.subset hwG))
            rw [ZFSet.mem_singleton] at hy
            exact hinc ⟨u, hu, huw.trans hwr, hy ▸ huy⟩
      have hb_eq : branch (fanSnd (T.order n) (U n) (hUn n) (hfam n)
          (roPreFilter (FP n) H₁) hG₁_fan) = b₀ := by
        have hbr_eq : ∀ {G₁ G₂ : Set ZFSet.{u}} (h : G₁ = G₂)
            (h1 : IsGeneric (FP 0) G₁) (h2 : IsGeneric (FP 0) G₂),
            branch (fanSnd (T.order 0) (U 0) (hUn 0) (hfam 0) G₁ h1) =
            branch (fanSnd (T.order 0) (U 0) (hUn 0) (hfam 0) G₂ h2) := by
          intro G₁ G₂ h h1 h2; subst h; rfl
        have hsnd_eq : ∀ {G_Q : Set ZFSet.{u}} (hGQ : IsGeneric (FP (0 + n)) G_Q),
            branch (fanSnd (T.order (0 + n)) (U (0 + n)) (hUn (0 + n)) (hfam (0 + n)) G_Q hGQ) =
            branch (fanSnd (T.order 0) (U 0) (hUn 0) (hfam 0) ((emb 0 n).preimage G_Q)
              ((emb 0 n).preimage_isGeneric hGQ)) := by
          intro G_Q hGQ
          let hK_n := fanProd_snd_generic hGQ
          let hK_0 := fanProd_snd_generic ((emb 0 n).preimage_isGeneric hGQ)
          have hsub : branch (fanSnd (T.order 0) (U 0) (hUn 0) (hfam 0) ((emb 0 n).preimage G_Q)
                ((emb 0 n).preimage_isGeneric hGQ)) ⊆
              branch (fanSnd (T.order (0 + n)) (U (0 + n)) (hUn (0 + n)) (hfam (0 + n))
                G_Q hGQ) := by
            intro z hz
            have hzp : z ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
              (System.isFunc_branch hK_0).1 hz
            obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp hzp
            obtain ⟨T₀, hT₀, s, hstem, hzs⟩ := (System.pair_mem_branch hK_0).mp hz
            have hT₀_mem := hT₀
            obtain ⟨-, p, hpG₀, s', hs', τ, hτ, hc_mem, hT₀_sub⟩ := hT₀
            obtain ⟨_, _, _, _, _, _, heq, hfor⟩ := mem_fanCarrier.mp
              (((emb 0 n).preimage_isGeneric hGQ).subset hc_mem)
            obtain ⟨rfl, hr⟩ := ZFSet.pair_inj.mp heq
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr
            have hT₀_pos := hK_0.subset hT₀_mem
            have hfc₀ := fanCond_of_forced (hUn := hUn 0) (hs := hs') (hτ := hτ) hfor
              (fanProd_fst_generic ((emb 0 n).preimage_isGeneric hGQ)) hpG₀
            have hs_sub : s ⊆ s' := hfc₀.2.2.mono
              ((familySystem ((hUn 0).value _) (hfam 0 _ _)).le_iff.mpr
                ⟨hfc₀.2.1, hT₀_pos, hT₀_sub⟩) hstem
            have hmem_Q : ZFSet.pair (apply (strongCompleteEmbed T.toStrongThetaTower 0 n).fn p)
                (ZFSet.pair s' (mapNiceName (strongCompleteEmbed T.toStrongThetaTower 0 n) τ)) ∈
                G_Q := by
              have hm := hc_mem.2
              rwa [fanEmbedFn_apply (strongCompleteEmbed T.toStrongThetaTower 0 n)
                (emb 0 n) (hemb 0 n) (((emb 0 n).preimage_isGeneric hGQ).subset hc_mem)] at hm
            have hm_τ := mapNiceName_mem (strongCompleteEmbed T.toStrongThetaTower 0 n)
              (name_of_mem_nicePool hτ).mem
            have hfor_Q : fanCondReq.Forced M.carrier (T.order (0 + n)).P (T.order (0 + n)).le
                (apply (strongCompleteEmbed T.toStrongThetaTower 0 n).fn p)
                (U (0 + n)) (check (T.order (0 + n)).one s') (check (T.order (0 + n)).one ∅)
                (mapNiceName (strongCompleteEmbed T.toStrongThetaTower 0 n) τ) := by
              obtain ⟨_, _, _, _, _, _, he, hf⟩ := mem_fanCarrier.mp (hGQ.subset hmem_Q)
              obtain ⟨rfl, hr⟩ := ZFSet.pair_inj.mp he
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr
              exact hf
            have hpG_n : apply (strongCompleteEmbed T.toStrongThetaTower 0 n).fn p ∈
                fanFst (T.order (0 + n)) G_Q :=
              ⟨(strongCompleteEmbed T.toStrongThetaTower 0 n).apply_mem_P hpG₀.1,
                s', hs', _, hm_τ, hmem_Q⟩
            have hfc := fanCond_of_forced (hUn := hUn (0 + n)) (hs := hs') (hτ := hm_τ) hfor_Q
              (fanProd_fst_generic hGQ) hpG_n
            exact (System.pair_mem_branch hK_n).mpr
              ⟨val (fanFst (T.order (0 + n)) G_Q)
                  (mapNiceName (strongCompleteEmbed T.toStrongThetaTower 0 n) τ),
               ⟨hfc.2.1, _, hpG_n, s', hs', _, hm_τ, hmem_Q, fun _ h ↦ h⟩,
               s', hfc.2.2, hs_sub hzs⟩
          have hf0 := System.isFunc_branch hK_0
          have hfn := System.isFunc_branch hK_n
          exact (func_ext hf0 hfn fun a ha ↦ by
            have hp := pair_apply_mem (isFunction_of_isFunc hf0) ((dom_eq_of_isFunc hf0).symm ▸ ha)
            exact (apply_eq_of_mem (isFunction_of_isFunc hfn) (hsub hp)).symm).symm
        have hcast_branch : ∀ {a b : ℕ} (h : a = b) (H : Set ZFSet.{u})
            (ha : IsGeneric (FP a) (roPreFilter (FP a) H))
            (hb : IsGeneric (FP b) (roPreFilter (FP b) H)),
            branch (fanSnd (T.order b) (U b) (hUn b) (hfam b) (roPreFilter (FP b) H) hb) =
            branch (fanSnd (T.order a) (U a) (hUn a) (hfam a) (roPreFilter (FP a) H) ha) := by
          intro a b h H ha hb; subst h; rfl
        rw [hcast_branch (Nat.zero_add n) H₁ ((Nat.zero_add n).symm ▸ hG₁_fan) hG₁_fan]
        exact (hsnd_eq ((Nat.zero_add n).symm ▸ hG₁_fan)).trans
          (hbr_eq hpre_eq ((emb 0 n).preimage_isGeneric ((Nat.zero_add n).symm ▸ hG₁_fan)) hG₀_fan)
      have hread_G₁ : ∀ q ∈ (T.order n).P, q ∈ fanFst (T.order n) (roPreFilter (FP n) H₁) ↔
          evalCodeOn (M.extend (roPoset (FP n)) hH₁).carrier n (apply f_read q)
            (val H₁ (fanLiftName (T.order n) (U n) (hUn n) (hfam n) (T.z_name n))) := by
        intro q hq
        have hproj_T : projImage (T.order 0) (T.forget 0 n)
            (fanFst (T.order n) (roPreFilter (FP n) H₁)) =
            fanFst (T.order 0) (roPreFilter (FP 0) H₀) := by
          have hG₁_0n : IsGeneric (FP (0 + n)) (roPreFilter (FP (0 + n)) H₁) :=
            (Nat.zero_add n).symm ▸ hG₁_fan
          have h1 := hpre_eq_proj 0 n (fanFst (T.order (0 + n)) (roPreFilter (FP (0 + n)) H₁))
            (fanProd_fst_generic hG₁_0n)
          have h2 := fanProd_fst_preimage (strongCompleteEmbed T.toStrongThetaTower 0 n)
            (emb 0 n) (hemb 0 n) hG₁_0n
          have hcast_p : ∀ {a b : ℕ} (h : a = b) (H : Set ZFSet.{u}),
              fanFst (T.order b) (roPreFilter (FP b) H) =
              fanFst (T.order a) (roPreFilter (FP a) H) := by intro a b h H; subst h; rfl
          rw [hcast_p (Nat.zero_add n) H₁, ← h1, ← h2, hpre_eq]
        rw [hfRead _ hG₁ hproj_T q hq,
          val_fanLiftName (hUn n) (hfam n) hH₁ (T.z_isName n).isName]
        have hsub₁ : (M.extend (T.order n) hG₁).carrier ⊆
            (M.extend (roPoset (FP n)) hH₁).carrier := fun x hx ↦ by
          have h1 := projImage_ext_sub (hasProjection_fanFst (hUn n) (hfam n)) hG₁_fan (by
            change x ∈ genericExtension _ _ _ at hx ⊢
            rwa [projImage_fanFst_eq_fanFst (hUn n) (hfam n) hG₁_fan])
          change x ∈ (M.extend (roPoset (FP n)) hH₁).carrier
          rw [← hW₁_eq]; exact h1
        have hC_mem : apply f_read q ∈ (M.extend (T.order 0) hG₀).carrier :=
          ((mem_powersetIn hcbm).mp (apply_mem_codomain hfF₀ hq)).1
        have hsub01 : (M.extend (T.order 0) hG₀).carrier ⊆ (M.extend (T.order n) hG₁).carrier := by
          have hcast_s : ∀ {a b : ℕ} (h : a = b) (H : Set ZFSet.{u})
              (ha : IsGeneric (T.order a) (fanFst (T.order a) (roPreFilter (FP a) H)))
              (hb : IsGeneric (T.order b) (fanFst (T.order b) (roPreFilter (FP b) H))),
              (M.extend (T.order a) ha).carrier = (M.extend (T.order b) hb).carrier := by
            intro a b h H ha hb; subst h; rfl
          have hG₁_0n : IsGeneric (T.order (0 + n))
              (fanFst (T.order (0 + n)) (roPreFilter (FP (0 + n)) H₁)) :=
            fanProd_fst_generic ((Nat.zero_add n).symm ▸ hG₁_fan)
          have hproj_0n : projImage (T.order 0) (T.forget 0 n)
              (fanFst (T.order (0 + n)) (roPreFilter (FP (0 + n)) H₁)) =
              fanFst (T.order 0) (roPreFilter (FP 0) H₀) := by
            have h1 := hpre_eq_proj 0 n (fanFst (T.order (0 + n)) (roPreFilter (FP (0 + n)) H₁))
              hG₁_0n
            have h2 := fanProd_fst_preimage (strongCompleteEmbed T.toStrongThetaTower 0 n)
              (emb 0 n) (hemb 0 n) ((Nat.zero_add n).symm ▸ hG₁_fan)
            rw [← h1, ← h2, hpre_eq]
          have hsub_0n : (M.extend (T.order 0)
              (projImage_generic (T.proj 0 n) hG₁_0n)).carrier ⊆
              (M.extend (T.order (0 + n)) hG₁_0n).carrier :=
            projImage_ext_sub (T.proj 0 n) hG₁_0n
          have hG_eq : ∀ {G₁ G₂ : Set ZFSet.{u}} (h : G₁ = G₂)
              (h1 : IsGeneric (T.order 0) G₁) (h2 : IsGeneric (T.order 0) G₂),
              (M.extend (T.order 0) h1).carrier = (M.extend (T.order 0) h2).carrier := by
            intro G₁ G₂ h h1 h2; subst h; rfl
          rw [hG_eq hproj_0n _ hG₀] at hsub_0n
          rwa [hcast_s (Nat.zero_add n) H₁ hG₁_0n hG₁] at hsub_0n
        obtain ⟨Bq, -, hBq_ev⟩ := hfEv₀ q hq
        exact evalCodeOn_abs hsub₁ (T.z_mem_tuples n _ hG₁)
          (hasEval_cantor_lift hsub01 hC_mem hBq_ev)
          (hasEval_cantor_lift (hsub01.trans hsub₁) hC_mem hBq_ev)
      exact hf'Read H₁ hH₁ hW₀W₁ hb_eq hread_G₁ (T.z_isName n).isName
        (T.z_mem_tuples n _ hG₁) A hA }

end TopologyByExample.Forcing.CaptureTheta
