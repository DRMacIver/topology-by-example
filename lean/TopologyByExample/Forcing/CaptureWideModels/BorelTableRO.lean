/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BorelTableSeq
public import TopologyByExample.Forcing.CaptureWideModels.RoNormEquiv

/-!
# Coherent `BorelTable` sequence from a `roPoset`-based `ReadTableTower`

`LimitTowerBuild.limit_strongThetaTower` and `FanTower.roFanTower` construct
`ReadTableTower` instances whose orders are `roPoset (S.iters n).poset`,
whereas `RemapStepBorel` and `BorelTableSeq` operate on
`normPoset (S.iters n).poset`.

Using `RoNormEquiv` (`ro_generic_of_norm`, `unroName`, `val_unroName`,
`roNorm_proj_comm`) and `BorelTableSeq.build_borel_table_seq_of_lift`, this
module proves `build_borel_table_seq_ro` with zero duplication of the splicing
or name-construction logic.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureBorelStep CaptureTheta

/-- Helper: transport `IsName Q.P τ` across an equality of forcing posets. -/
private theorem isName_cast {M : CTM.{u}} {Q R : ForcingPoset M.carrier} (h : Q = R)
    {τ : ZFSet.{u}} (hτ : IsName Q.P τ) : IsName R.P τ := by
  subst h; exact hτ

/-- Helper: `unnormFilter` commutes with `CompleteEmbedding.preimage` and
`normConjEmbed`. -/
private theorem unnormFilter_preimage_comm {M : CTM.{u}} {Q R : ForcingPoset M.carrier}
    (i : CompleteEmbedding Q R) {G : Set ZFSet.{u}} (_hG : IsGeneric (normPoset R) G) :
    i.preimage (unnormFilter R G) = unnormFilter Q ((normConjEmbed i).preimage G) := by
  ext p; constructor
  · rintro ⟨hp, hmem⟩
    refine ⟨hp, mem_normDom.mpr ⟨p, hp, rfl⟩, ?_⟩
    rw [apply_normConjEmbed i hp]
    exact hmem.2
  · rintro ⟨hp, _, hmem⟩
    rw [apply_normConjEmbed i hp] at hmem
    exact ⟨hp, i.apply_mem_P hp, hmem⟩

/-- Helper: transport `A ∈ positives W X k` across carrier equality. -/
private theorem mem_positives_cast {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁]
    [TransitiveModel W₂] (h : W₁ = W₂) {X k A : ZFSet.{u}}
    (hp : A ∈ positives W₁ X k) : A ∈ positives W₂ X k := by
  subst h; exact hp

/-- Helper: transport `r ∈ aleph1In W` across carrier equality. -/
private theorem mem_aleph1_cast {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁]
    [TransitiveModel W₂] (h : W₁ = W₂) {r : ZFSet.{u}}
    (hr : r ∈ aleph1In W₁) : r ∈ aleph1In W₂ := by
  subst h; exact hr

/-- Helper: transport `BorelGuideLiftSeq` across carrier equality. -/
private def liftSeq_cast {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁]
    [TransitiveModel W₂] (h : W₁ = W₂) {X B : ZFSet.{u}} {l : ℕ}
    (L : BorelGuideLiftSeq W₁ X l B) : BorelGuideLiftSeq W₂ X l B := by
  subst h; exact L

/-- Helper: `liftSeq_cast` preserves `Φ_tab`. -/
private theorem liftSeq_cast_Φ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁]
    [TransitiveModel W₂] (h : W₁ = W₂) {X B : ZFSet.{u}} {l : ℕ}
    (L : BorelGuideLiftSeq W₁ X l B) : (liftSeq_cast h L).Φ_tab = L.Φ_tab := by
  subst h; rfl

/-- Helper: transport `IsBorelUltra` across carrier equality. -/
private theorem isBorelUltra_cast {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁]
    [TransitiveModel W₂] (h : W₁ = W₂) {X k B U : ZFSet.{u}}
    (hu : IsBorelUltra W₁ X k B U) : IsBorelUltra W₂ X k B U := by
  subst h; exact hu

/-- Helper: transport `IsBorelUltra` across a set equality. -/
private theorem isBorelUltra_of_eq_set {W : Set ZFSet.{u}} [TransitiveModel W]
    {X k B U₁ U₂ : ZFSet.{u}} (hu : IsBorelUltra W X k B U₁) (h : U₁ = U₂) :
    IsBorelUltra W X k B U₂ := by
  subst h; exact hu

/-- Helper: transport `liftedGuideCode` membership across carrier equalities. -/
private theorem mem_liftedGuideCode_cast {W₀ W₀' W W' : Set ZFSet.{u}}
    [TransitiveModel W₀] [TransitiveModel W₀'] [TransitiveModel W] [TransitiveModel W']
    (h0 : W₀ = W₀') (h1 : W = W') {X B Φ r z A : ZFSet.{u}} {l n : ℕ}
    (hm : A ∈ liftedGuideCode W₀ W X B Φ r z l n) :
    A ∈ liftedGuideCode W₀' W' X B Φ r z l n := by
  subst h0; subst h1; exact hm

set_option linter.longDeclaration false in
/-- Build the coherent `(B, T, tbl)` sequence required by
`RemapStageData.push_borel_remap` from a `ReadTableTower` whose orders match
`roPoset (S.iters n).poset` (such as `LimitTowerBuild.limit_strongThetaTower`
or `FanTower.roFanTower`). -/
theorem build_borel_table_seq_ro {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}
    (S : RemapStageData s c P_tag δ)
    (RT : ReadTableTower s.middle c.X)
    (hRT_ord : ∀ n, RT.order n = roPoset (S.iters n).poset)
    (hRT_proj : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + k)).poset G,
      projImage (RT.order n) (RT.forget n k) (roFilter (S.iters (n + k)).poset G) =
        roFilter (S.iters n).poset ((S.emb n k).preimage G))
    (hκ_eq : ∀ n, ∀ G, ∀ hG : IsGeneric (normPoset (S.iters n).poset) G,
      aleph1In (s.middle.extend (normPoset (S.iters n).poset) hG).carrier =
        aleph1In s.middle.carrier)
    (hCH : ∀ G, ∀ hG : IsGeneric (normPoset (S.iters 0).poset) G,
      CHIn (s.middle.extend (normPoset (S.iters 0).poset) hG).carrier)
    (hCH₀ : CHIn s.middle.carrier)
    (hsize : ∀ n, HasInjectionIn s.middle.carrier (normPoset (S.iters n).poset).P
      (aleph1In s.middle.carrier))
    (hsec : ∀ G, ∀ hG : IsGeneric (normPoset (S.iters 0).poset) G,
      Sections (s.middle.extend (normPoset (S.iters 0).poset) hG).carrier c.X)
    (hpe : ∀ G, ∀ hG : IsGeneric (normPoset (S.iters 0).poset) G,
      HasPosExt (s.middle.extend (normPoset (S.iters 0).poset) hG).carrier c.X)
    (htrace : ∀ n, ∀ G, ∀ hG : IsGeneric (normPoset (S.iters n).poset) G,
      TraceCCC (s.middle.extend (normPoset (S.iters n).poset) hG).carrier c.X)
    (hreals : ∀ x ∈ c.X, x ∈ ZFSet.funs ZFSet.omega.{u} ZFSet.omega.{u})
    {l : ℕ} (hl : 0 < l) {B₀ : ZFSet.{u}}
    (cone₀ : BorelConeName (normPoset (S.iters 0).poset) c.X (zfNat l) B₀)
    (hB_pos : ∀ n, ∀ G, ∀ hG : IsGeneric (normPoset (S.iters n).poset) G,
      val G ((normConjEmbed (S.emb 0 n)).mapName B₀) ∈
        positives (s.middle.extend (normPoset (S.iters n).poset) hG).carrier c.X (zfNat l)) :
    ∃ (B T : ℕ → ZFSet.{u})
      (_ : ∀ n, BorelTable (normPoset (S.iters n).poset) c.X (zfNat l) (B n) (T n)),
      (∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
        val (normFilter (S.iters (n + (k + 1))).poset G) (B (n + (k + 1))) =
        val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (B n)) ∧
      (∀ n, ∀ r ∈ aleph1In s.middle.carrier,
        ∀ G, IsGeneric (normPoset (S.iters n).poset) G →
          val G (apply (T n) (ZFSet.pair r P_tag.baseTag)) = val G (B n)) ∧
      (∀ n, ∀ r ∈ aleph1In s.middle.carrier, ∀ ξ ∈ aleph1In s.middle.carrier,
        ¬ P_tag.InSliceUpTo (n + 1) ξ →
        ∀ G, IsGeneric (normPoset (S.iters n).poset) G →
          val G (apply (T n) (ZFSet.pair r ξ)) = val G (B n)) ∧
      (∀ n, ∀ r ∈ aleph1In s.middle.carrier, ∀ ξ ∈ aleph1In s.middle.carrier,
        P_tag.InSliceUpTo (n + 1) ξ →
        ∀ G, IsGeneric (normPoset (S.iters (n + 1)).poset) G →
          val G (apply (T (n + 1)) (ZFSet.pair r ξ)) =
            val ((normConjEmbed (S.emb n 1)).preimage G) (apply (T n) (ZFSet.pair r ξ))) ∧
      (∀ n, ∀ r ∈ aleph1In s.middle.carrier,
        ∀ A : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 s.middle.carrier A →
        (∀ p ∈ (normPoset (S.iters n).poset).P, ∀ e ∈ entries s.middle.carrier true, A p e →
          ∃ ξ ∈ aleph1In s.middle.carrier, e = ZFSet.pair r ξ) →
        (∀ p ∈ (normPoset (S.iters n).poset).P, ∀ q ∈ (normPoset (S.iters n).poset).P,
          (normPoset (S.iters n).poset).Compat p q →
          ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
            A p e → A q e' → e = e') →
        ∃ ξ ∈ aleph1In s.middle.carrier,
          ∀ p ∈ (normPoset (S.iters n).poset).P, ∀ e ∈ entries s.middle.carrier true, A p e →
            ∀ G, ∀ _hg : IsGeneric (normPoset (S.iters n).poset) G, p ∈ G →
              val G (apply (T n) (ZFSet.pair r ξ)) = val G (apply (T n) e)) ∧
      (∀ n, B n = (normConjEmbed (S.emb 0 n)).mapName B₀) := by
  let M := s.middle
  let P (n : ℕ) := normPoset (S.iters n).poset
  let embN (n k : ℕ) : CompleteEmbedding (P n) (P (n + k)) := normConjEmbed (S.emb n k)
  let z_raw (n : ℕ) : ZFSet.{u} := unroName (S.iters n).poset (RT.z_name n)
  let z_norm (n : ℕ) : ZFSet.{u} := (normEmbed (S.iters n).poset).mapName (z_raw n)
  have hz_raw_name : ∀ n, Name (S.iters n).poset (z_raw n) := fun n ↦
    ⟨unroName_mem (S.iters n).poset (RT.z_isName n).mem,
     unroName_isName (S.iters n).poset (isName_cast (hRT_ord n) (RT.z_isName n).isName)⟩
  have hz_norm_val : ∀ n, ∀ G_n, ∀ _hG_n : IsGeneric (P n) G_n,
      val G_n (z_norm n) = val (roFilter (S.iters n).poset (unnormFilter (S.iters n).poset G_n))
        (RT.z_name n) := by
    intro n G_n hG_n
    have hpre :
        (normEmbed (S.iters n).poset).preimage G_n = unnormFilter (S.iters n).poset G_n := by
      ext p; constructor
      · rintro ⟨hp, hm⟩
        refine ⟨hp, ?_⟩
        have h1 := apply_eq_of_mem (isFunction_of_isFunc (normEmbed (S.iters n).poset).isFunc)
          (Filling.pair_mem_pairSep.mpr ⟨hp, mem_normDom.mpr ⟨p, hp, rfl⟩, rfl⟩)
        rwa [h1] at hm
      · rintro ⟨hp, hm⟩
        refine ⟨hp, ?_⟩
        have h1 := apply_eq_of_mem (isFunction_of_isFunc (normEmbed (S.iters n).poset).isFunc)
          (Filling.pair_mem_pairSep.mpr ⟨hp, mem_normDom.mpr ⟨p, hp, rfl⟩, rfl⟩)
        rwa [h1]
    rw [show z_norm n = (normEmbed (S.iters n).poset).mapName (z_raw n) from rfl,
      (normEmbed (S.iters n).poset).val_mapName (hz_raw_name n).isName, hpre,
      val_unroName (S.iters n).poset (unnormFilter_generic hG_n)
        (isName_cast (hRT_ord n) (RT.z_isName n).isName)]
  have hB0_eq : (embN 0 0).mapName B₀ = B₀ := by
    have hmap_id : ∀ {τ : ZFSet.{u}}, IsName (P 0).P τ → (embN 0 0).mapName τ = τ := by
      intro τ hτ
      induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
      | ind α ih =>
        ext z; rw [(embN 0 0).mem_mapName]
        constructor
        · rintro ⟨σ, q, hσq, hqP, rfl⟩
          obtain ⟨_, _, hpair, -, hσn⟩ := isName_iff.mp hτ (ZFSet.pair σ q) hσq
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
          have hσlt : σ.rank < τ.rank :=
            (ZFSet.rank_lt_of_mem (ZFSet.mem_insert_iff.mpr (.inl rfl))).trans
              ((ZFSet.rank_lt_of_mem (ZFSet.mem_insert_iff.mpr (.inl rfl))).trans
                (ZFSet.rank_lt_of_mem hσq))
          obtain ⟨q₀, hq₀, rfl⟩ := mem_normDom.mp hqP
          have he : apply (embN 0 0).fn (normElem (S.iters 0).poset.one q₀) =
              normElem (S.iters 0).poset.one q₀ := by
            rw [apply_normConjEmbed (S.emb 0 0) hq₀, S.apply_emb_zero 0 hq₀]
          rw [ih σ.rank (hr ▸ hσlt) hσn rfl, he]; exact hσq
        · intro hz
          obtain ⟨σ, q, rfl, hqP, hσn⟩ := isName_iff.mp hτ z hz
          have hσlt : σ.rank < τ.rank :=
            (ZFSet.rank_lt_of_mem (ZFSet.mem_insert_iff.mpr (.inl rfl))).trans
              ((ZFSet.rank_lt_of_mem (ZFSet.mem_insert_iff.mpr (.inl rfl))).trans
                (ZFSet.rank_lt_of_mem hz))
          obtain ⟨q₀, hq₀, rfl⟩ := mem_normDom.mp hqP
          have he : apply (embN 0 0).fn (normElem (S.iters 0).poset.one q₀) =
              normElem (S.iters 0).poset.one q₀ := by
            rw [apply_normConjEmbed (S.emb 0 0) hq₀, S.apply_emb_zero 0 hq₀]
          exact ⟨σ, _, hz, hqP, by rw [ih σ.rank (hr ▸ hσlt) hσn rfl, he]⟩
    exact hmap_id cone₀.bName.isName
  have hB_val_eq : ∀ n, ∀ G_n, ∀ hG_n : IsGeneric (P n) G_n,
      ∀ G₀, ∀ hG₀ : IsGeneric (P 0) G₀,
      (∀ p, p ∈ G₀ ↔ p ∈ (P 0).P ∧ apply (embN 0 n).fn p ∈ G_n) →
      val G_n ((embN 0 n).mapName B₀) = val G₀ B₀ := by
    intro n G_n hG_n G₀ _ hG₀_iff
    have hpre : (embN 0 n).preimage G_n = G₀ := by ext p; exact (hG₀_iff p).symm
    have h := (embN 0 n).val_mapName (G := G_n) cone₀.bName.isName
    rwa [hpre] at h
  have hro_pre_0 : ∀ m, ∀ G_n, ∀ hG_n : IsGeneric (P m) G_n,
      ∀ G₀, (∀ p, p ∈ G₀ ↔ p ∈ (P 0).P ∧ apply (embN 0 m).fn p ∈ G_n) →
      projImage (RT.order 0) (RT.forget 0 m)
        (roFilter (S.iters m).poset (unnormFilter (S.iters m).poset G_n)) =
        roFilter (S.iters 0).poset (unnormFilter (S.iters 0).poset G₀) := by
    intro m G_n hG_n G₀ hG₀_iff
    have hpre_eq : (S.emb 0 m).preimage (unnormFilter (S.iters (0 + m)).poset G_n) =
        unnormFilter (S.iters 0).poset G₀ := by
      have hG0_eq : (embN 0 m).preimage G_n = G₀ := by ext p; exact (hG₀_iff p).symm
      rw [← hG0_eq]
      exact unnormFilter_preimage_comm (S.emb 0 m) (by
        have h := Nat.zero_add m
        exact h.symm ▸ hG_n)
    have haux : ∀ k, k = 0 + m →
        ∀ hG_k : IsGeneric (P k) G_n,
        projImage (RT.order 0) (RT.forget 0 m)
          (roFilter (S.iters k).poset (unnormFilter (S.iters k).poset G_n)) =
          roFilter (S.iters 0).poset
            ((S.emb 0 m).preimage (unnormFilter (S.iters (0 + m)).poset G_n)) := by
      rintro _ rfl hG_k
      exact hRT_proj 0 m _ (unnormFilter_generic hG_k)
    rw [haux m (Nat.zero_add m).symm hG_n, hpre_eq]
  have hro_pre_step : ∀ m, ∀ G_s, ∀ hG_s : IsGeneric (P (m + 1)) G_s,
      ∀ G_n, G_n = (embN m 1).preimage G_s →
      projImage (RT.order m) (RT.forget m 1)
        (roFilter (S.iters (m + 1)).poset (unnormFilter (S.iters (m + 1)).poset G_s)) =
        roFilter (S.iters m).poset (unnormFilter (S.iters m).poset G_n) := by
    intro m G_s hG_s G_n hGn_eq
    have hp := hRT_proj m 1 _ (unnormFilter_generic hG_s)
    rw [hGn_eq, ← unnormFilter_preimage_comm (S.emb m 1) hG_s]
    exact hp
  have hcast_rt_ord : ∀ n {H : Set ZFSet.{u}} (hH : IsGeneric (roPoset (S.iters n).poset) H),
      IsGeneric (RT.order n) H := fun n {H} hH ↦ by
    have : roPoset (S.iters n).poset = RT.order n := (hRT_ord n).symm
    exact this ▸ hH
  have hcarrier_rt : ∀ n {G_n : Set ZFSet.{u}} (hG_n : IsGeneric (P n) G_n)
      (hH : IsGeneric (RT.order n)
        (roFilter (S.iters n).poset (unnormFilter (S.iters n).poset G_n))),
      (M.extend (RT.order n) hH).carrier = (M.extend (P n) hG_n).carrier := by
    intro n G_n hG_n hH
    obtain ⟨hH', hEq⟩ := ro_generic_of_norm hG_n
    have aux : ∀ {Q R : ForcingPoset M.carrier} (h : Q = R)
        {F : Set ZFSet.{u}} (h1 : IsGeneric Q F) (h2 : IsGeneric R F),
        (M.extend Q h1).carrier = (M.extend R h2).carrier := by
      rintro Q _ rfl _ _ _; rfl
    exact (aux (hRT_ord n) hH hH').trans hEq
  refine build_borel_table_seq_of_lift S RT.X_sub_cantor hκ_eq hCH hCH₀ hsize hsec hpe htrace
    hreals hl cone₀ hB_pos z_norm
    (fun m ↦ ⟨(normEmbed (S.iters (m + 1)).poset).mapName_mem (hz_raw_name (m + 1)).mem,
      (normEmbed (S.iters (m + 1)).poset).isName_mapName (hz_raw_name (m + 1)).isName⟩)
    (fun m G_n hG_n ↦ by
      obtain ⟨hH', hEq⟩ := ro_generic_of_norm hG_n
      have hH := hcast_rt_ord (m + 1) hH'
      have hz_rt := RT.z_mem_tuples (m + 1) _ hH
      have hC := hcarrier_rt (m + 1) hG_n hH
      rw [hz_norm_val (m + 1) G_n hG_n]
      have hcast_t : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
          (h : W₁ = W₂) {z : ZFSet.{u}},
          z ∈ tuples W₁ (cantorRealsIn W₁) (zfNat (m + 1)) →
          z ∈ tuples W₂ (cantorRealsIn W₂) (zfNat (m + 1)) := by
        intro _ _ _ _ h _ hz; subst h; exact hz
      exact hcast_t hC hz_rt)
    (fun n G_n hG_n G₀ hG₀ hG₀_iff L r hr0 ↦ by
      obtain ⟨hH₀', hEq₀⟩ := ro_generic_of_norm hG₀
      have hH₀ := hcast_rt_ord 0 hH₀'
      have hC₀ := hcarrier_rt 0 hG₀ hH₀
      obtain ⟨hHₙ', hEqₙ⟩ := ro_generic_of_norm hG_n
      have hHₙ := hcast_rt_ord n hHₙ'
      have hCₙ := hcarrier_rt n hG_n hHₙ
      cases n with
      | zero =>
        have hG_eq : G₀ = G_n := by
          ext p; rw [hG₀_iff p]; exact ⟨fun ⟨hp, hm⟩ ↦ by
              obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hp
              rwa [apply_normConjEmbed (S.emb 0 0) hq, S.apply_emb_zero 0 hq] at hm,
            fun hp ↦ ⟨hG_n.subset hp, by
              obtain ⟨q, hq, rfl⟩ := mem_normDom.mp (hG_n.subset hp)
              rwa [apply_normConjEmbed (S.emb 0 0) hq, S.apply_emb_zero 0 hq]⟩⟩
        let hL_rt : BorelGuideLiftSeq (M.extend (RT.order 0) hH₀).carrier c.X l (val G₀ B₀) :=
          liftSeq_cast hC₀.symm L
        have hu0 := liftedGuideCode_zero_isBorelUltra RT hH₀ hL_rt (mem_aleph1_cast hC₀.symm hr0)
        have aux2 : ∀ {H₁ H₂ : Set ZFSet.{u}} (he : H₁ = H₂)
            (h₁ : IsGeneric (P 0) H₁) (h₂ : IsGeneric (P 0) H₂)
            (L₁ : BorelGuideLiftSeq (M.extend (P 0) h₁).carrier c.X l (val H₁ B₀)),
            IsBorelUltra (M.extend (P 0) h₁).carrier c.X (zfNat l) (val H₁ B₀)
              (liftedGuideCode (M.extend (P 0) h₁).carrier (M.extend (P 0) h₁).carrier
                c.X (val H₁ B₀) L₁.Φ_tab r ∅ l 0) →
            IsBorelUltra (M.extend (P 0) h₂).carrier c.X (zfNat l) (val H₁ B₀)
              (liftedGuideCode (M.extend (P 0) h₁).carrier (M.extend (P 0) h₂).carrier
                c.X (val H₁ B₀) L₁.Φ_tab r ∅ l 0) := by
          intro _ _ he _ _ _ h; subst he; exact h
        have hu0_p : IsBorelUltra (M.extend (P 0) hG₀).carrier c.X (zfNat l) (val G₀ B₀)
            (liftedGuideCode (M.extend (P 0) hG₀).carrier (M.extend (P 0) hG₀).carrier
              c.X (val G₀ B₀) L.Φ_tab r ∅ l 0) :=
          isBorelUltra_of_eq_set (isBorelUltra_cast hC₀ hu0) (ZFSet.ext fun A ↦ by
            have h0 : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
                (he : W₁ = W₂) {X B Φ r z : ZFSet.{u}} {l : ℕ},
                liftedGuideCode W₁ W₁ X B Φ r z l 0 = liftedGuideCode W₂ W₂ X B Φ r ∅ l 0 := by
              intro _ _ _ _ he _ _ _ _ _ _; subst he; simp [liftedGuideCode]
            rw [h0 hC₀, show hL_rt.Φ_tab = L.Φ_tab from liftSeq_cast_Φ hC₀.symm L])
        simpa only [↓reduceIte] using aux2 hG_eq hG₀ hG_n L hu0_p
      | succ m =>
        have hproj := hro_pre_0 (m + 1) G_n hG_n G₀ hG₀_iff
        have hB0_p : val G₀ B₀ ∈ positives (M.extend (RT.order 0) hH₀).carrier c.X (zfNat l) :=
          mem_positives_cast hC₀.symm (by
            have h0 : val G₀ ((embN 0 0).mapName B₀) ∈ _ := hB_pos 0 G₀ hG₀
            rwa [hB0_eq] at h0)
        have hBn_p : val G₀ B₀ ∈
            positives (M.extend (RT.order (m + 1)) hHₙ).carrier c.X (zfNat l) :=
          mem_positives_cast hCₙ.symm (by
            rw [← hB_val_eq (m + 1) G_n hG_n G₀ hG₀ hG₀_iff]
            exact hB_pos (m + 1) G_n hG_n)
        let hL_rt : BorelGuideLiftSeq (M.extend (RT.order 0) hH₀).carrier c.X l (val G₀ B₀) :=
          liftSeq_cast hC₀.symm L
        have hpe_rt : HasPosExt (M.extend (RT.order 0) hH₀).carrier c.X :=
          hasPosExt_cast_eq hC₀.symm (hpe G₀ hG₀)
        have hu := liftedGuideCode_isBorelUltra RT (Nat.succ_pos m) hH₀ hHₙ hproj hpe_rt
          hL_rt hB0_p hBn_p (mem_aleph1_cast hC₀.symm hr0)
        rw [hz_norm_val (m + 1) G_n hG_n]
        have heq_set :
            liftedGuideCode (M.extend (RT.order 0) hH₀).carrier
              (M.extend (RT.order (m + 1)) hHₙ).carrier c.X (val G₀ B₀) hL_rt.Φ_tab r
              (val (roFilter (S.iters (m + 1)).poset
                (unnormFilter (S.iters (m + 1)).poset G_n)) (RT.z_name (m + 1))) l (m + 1) =
            liftedGuideCode (M.extend (P 0) hG₀).carrier
              (M.extend (P (m + 1)) hG_n).carrier c.X (val G₀ B₀) L.Φ_tab r
              (val (roFilter (S.iters (m + 1)).poset
                (unnormFilter (S.iters (m + 1)).poset G_n)) (RT.z_name (m + 1))) l (m + 1) := by
          rw [show hL_rt.Φ_tab = L.Φ_tab from liftSeq_cast_Φ hC₀.symm L]
          ext A
          exact ⟨mem_liftedGuideCode_cast hC₀ hCₙ, mem_liftedGuideCode_cast hC₀.symm hCₙ.symm⟩
        simpa only [Nat.succ_ne_zero, ↓reduceIte] using
          isBorelUltra_of_eq_set (isBorelUltra_cast hCₙ hu) heq_set)
    (fun n G_n hG_n G₀ hG₀ hG₀_iff L A hAp hAB ↦ by
      obtain ⟨hH₀', _⟩ := ro_generic_of_norm hG₀
      have hH₀ := hcast_rt_ord 0 hH₀'
      have hC₀ := hcarrier_rt 0 hG₀ hH₀
      obtain ⟨hHₙ', _⟩ := ro_generic_of_norm hG_n
      have hHₙ := hcast_rt_ord n hHₙ'
      have hCₙ := hcarrier_rt n hG_n hHₙ
      cases n with
      | zero =>
        have hG_eq : G₀ = G_n := by
          ext p; rw [hG₀_iff p]; exact ⟨fun ⟨hp, hm⟩ ↦ by
              obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hp
              rwa [apply_normConjEmbed (S.emb 0 0) hq, S.apply_emb_zero 0 hq] at hm,
            fun hp ↦ ⟨hG_n.subset hp, by
              obtain ⟨q, hq, rfl⟩ := mem_normDom.mp (hG_n.subset hp)
              rwa [apply_normConjEmbed (S.emb 0 0) hq, S.apply_emb_zero 0 hq]⟩⟩
        have hB0_p : val G₀ B₀ ∈ positives (M.extend (P 0) hG₀).carrier c.X (zfNat l) := by
          have h0 : val G₀ ((embN 0 0).mapName B₀) ∈ _ := hB_pos 0 G₀ hG₀; rwa [hB0_eq] at h0
        have aux : ∀ {H₁ H₂ : Set ZFSet.{u}} (he : H₁ = H₂)
            (h₁ : IsGeneric (P 0) H₁) (h₂ : IsGeneric (P 0) H₂)
            (L₁ : BorelGuideLiftSeq (M.extend (P 0) h₁).carrier c.X l (val H₁ B₀))
            (hR₁ : IsGeneric (RT.order 0)
              (roFilter (S.iters 0).poset (unnormFilter (S.iters 0).poset H₁))),
            (M.extend (RT.order 0) hR₁).carrier = (M.extend (P 0) h₁).carrier →
            A ∈ positives (M.extend (P 0) h₂).carrier c.X (zfNat l) →
            A ⊆ val H₁ B₀ →
            ∃ r ∈ aleph1In (M.extend (P 0) h₁).carrier,
              A ∈ liftedGuideCode (M.extend (P 0) h₁).carrier (M.extend (P 0) h₂).carrier
                c.X (val H₁ B₀) L₁.Φ_tab r ∅ l 0 := by
          intro _ _ he _ _ L₁ hR₁ hCE hAp' hAB'; subst he
          let hL_rt : BorelGuideLiftSeq (M.extend (RT.order 0) hR₁).carrier c.X l (val _ B₀) :=
            liftSeq_cast hCE.symm L₁
          obtain ⟨r, hr, hm⟩ := liftedGuideCode_zero_covers RT hR₁ hL_rt
            (mem_positives_cast hCE.symm hAp') hAB'
          refine ⟨r, mem_aleph1_cast hCE hr, ?_⟩
          have h0 : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
              (he : W₁ = W₂) {X B Φ r z : ZFSet.{u}} {l : ℕ},
              liftedGuideCode W₁ W₁ X B Φ r z l 0 = liftedGuideCode W₂ W₂ X B Φ r ∅ l 0 := by
            intro _ _ _ _ he _ _ _ _ _ _; subst he; simp [liftedGuideCode]
          rw [show hL_rt.Φ_tab = L₁.Φ_tab from liftSeq_cast_Φ hCE.symm L₁] at hm
          exact (h0 hCE) ▸ hm
        simpa only [↓reduceIte] using aux hG_eq hG₀ hG_n L hH₀ hC₀ hAp hAB
      | succ m =>
        have hproj := hro_pre_0 (m + 1) G_n hG_n G₀ hG₀_iff
        have hB0_p : val G₀ B₀ ∈ positives (M.extend (RT.order 0) hH₀).carrier c.X (zfNat l) :=
          mem_positives_cast hC₀.symm (by
            have h0 : val G₀ ((embN 0 0).mapName B₀) ∈ _ := hB_pos 0 G₀ hG₀
            rwa [hB0_eq] at h0)
        let hL_rt : BorelGuideLiftSeq (M.extend (RT.order 0) hH₀).carrier c.X l (val G₀ B₀) :=
          liftSeq_cast hC₀.symm L
        obtain ⟨r, hr, hm⟩ := liftedGuideCode_covers RT (Nat.succ_pos m) hH₀ hHₙ hproj
          hL_rt hB0_p (mem_positives_cast hCₙ.symm hAp) hAB
        rw [show hL_rt.Φ_tab = L.Φ_tab from liftSeq_cast_Φ hC₀.symm L] at hm
        refine ⟨r, mem_aleph1_cast hC₀ hr, ?_⟩
        rw [hz_norm_val (m + 1) G_n hG_n]
        simpa only [Nat.succ_ne_zero, ↓reduceIte] using mem_liftedGuideCode_cast hC₀ hCₙ hm)
    (fun n G hG G_n hG_n G₀ hG₀ hGn_eq hG₀_iff L r hr0 A hA_p_s hprev_in ↦ by
      obtain ⟨hH₀', _⟩ := ro_generic_of_norm hG₀
      have hH₀ := hcast_rt_ord 0 hH₀'
      have hC₀ := hcarrier_rt 0 hG₀ hH₀
      obtain ⟨hHₙ', _⟩ := ro_generic_of_norm hG_n
      have hHₙ := hcast_rt_ord n hHₙ'
      have hCₙ := hcarrier_rt n hG_n hHₙ
      obtain ⟨hHₛ', _⟩ := ro_generic_of_norm hG
      have hHₛ := hcast_rt_ord (n + 1) hHₛ'
      have hCₛ := hcarrier_rt (n + 1) hG hHₛ
      have hB0_p : val G₀ B₀ ∈ positives (M.extend (RT.order 0) hH₀).carrier c.X (zfNat l) :=
        mem_positives_cast hC₀.symm (by
          have h0 : val G₀ ((embN 0 0).mapName B₀) ∈ _ := hB_pos 0 G₀ hG₀
          rwa [hB0_eq] at h0)
      let hL_rt : BorelGuideLiftSeq (M.extend (RT.order 0) hH₀).carrier c.X l (val G₀ B₀) :=
        liftSeq_cast hC₀.symm L
      have hstep_proj := hro_pre_step n G hG G_n hGn_eq
      have hproj_s := hro_pre_0 (n + 1) G hG G₀ hG₀_iff
      have hpe_rt : HasPosExt (M.extend (RT.order 0) hH₀).carrier c.X :=
        hasPosExt_cast_eq hC₀.symm (hpe G₀ hG₀)
      cases n with
      | zero =>
        have hG0_eq' : G₀ = G_n := by
          ext p; rw [hG₀_iff p, hGn_eq]; exact Iff.rfl
        have aux : ∀ {H₁ H₂ : Set ZFSet.{u}} (he : H₁ = H₂)
            (h₁ : IsGeneric (P 0) H₁) (h₂ : IsGeneric (P 0) H₂) {B : ZFSet.{u}},
            B ∈ liftedGuideCode (M.extend (P 0) h₁).carrier (M.extend (P 0) h₂).carrier
              c.X (val H₁ B₀) L.Φ_tab r ∅ l 0 →
            B ∈ liftedGuideCode (M.extend (P 0) h₁).carrier (M.extend (P 0) h₁).carrier
              c.X (val H₁ B₀) L.Φ_tab r ∅ l 0 := by
          intro _ _ he _ _ _ hm; subst he; exact hm
        have hprev0 := aux hG0_eq' hG₀ hG_n (by simpa only [↓reduceIte] using hprev_in)
        have hprev_rt : A ∈ liftedGuideCode (M.extend (RT.order 0) hH₀).carrier
            (M.extend (RT.order 0) hH₀).carrier c.X (val G₀ B₀) hL_rt.Φ_tab r
            (val (roFilter (S.iters 0).poset (unnormFilter (S.iters 0).poset G₀))
              (RT.z_name 0)) l 0 := by
          rw [show hL_rt.Φ_tab = L.Φ_tab from liftSeq_cast_Φ hC₀.symm L]
          have h0 : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
              (he : W₁ = W₂) {X B Φ r z : ZFSet.{u}} {l : ℕ},
              liftedGuideCode W₁ W₁ X B Φ r z l 0 = liftedGuideCode W₂ W₂ X B Φ r ∅ l 0 := by
            intro _ _ _ _ he _ _ _ _ _ _; subst he; simp [liftedGuideCode]
          exact (h0 hC₀) ▸ hprev0
        have hres := liftedGuideCode_mono_zero RT hl hH₀ hHₛ hproj_s hL_rt hB0_p
          (mem_aleph1_cast hC₀.symm hr0) (mem_positives_cast hCₛ.symm hA_p_s) hprev_rt
        rw [show hL_rt.Φ_tab = L.Φ_tab from liftSeq_cast_Φ hC₀.symm L] at hres
        rw [hz_norm_val 1 G hG]
        exact mem_liftedGuideCode_cast hC₀ hCₛ hres
      | succ k =>
        have hGn_iff : ∀ p, p ∈ G₀ ↔ p ∈ (P 0).P ∧ apply (embN 0 (k + 1)).fn p ∈ G_n := by
          intro p; rw [hG₀_iff p, hGn_eq, CompleteEmbedding.preimage, Set.mem_ofPred_eq]
          refine and_congr_right fun hp ↦ ?_
          have h0k := (embN 0 (k + 1)).apply_mem_P hp
          have hcomm : apply (embN 0 (k + 2)).fn p =
              apply (embN (k + 1) 1).fn (apply (embN 0 (k + 1)).fn p) := by
            obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hp
            have h1 := apply_normConjEmbed (S.emb 0 (k + 2)) hq
            have h2 := apply_normConjEmbed (S.emb 0 (k + 1)) hq
            have h3 := apply_normConjEmbed (S.emb (k + 1) 1)
              (by simpa [Nat.zero_add] using (S.emb 0 (k + 1)).apply_mem_P hq)
            have hone : ∀ a b, a = b → (S.iters a).poset.one = (S.iters b).poset.one := by
              rintro a _ rfl; rfl
            have hfn : ∀ a b, a = b → ∀ x, apply (S.emb a 1).fn x = apply (S.emb b 1).fn x := by
              rintro a _ rfl _; rfl
            change apply (normConjEmbed (S.emb 0 (k + 2))).fn _ =
              apply (normConjEmbed (S.emb (k + 1) 1)).fn
                (apply (normConjEmbed (S.emb 0 (k + 1))).fn _)
            rw [h1, h2, hone (0 + (k + 1)) (k + 1) (Nat.zero_add _), h3,
              hone (0 + (k + 2)) (k + 2) (Nat.zero_add _)]
            exact congrArg (normElem _)
              ((S.emb_comm 0 (k + 1) 1 hq).trans (hfn (0 + (k + 1)) (k + 1) (Nat.zero_add _) _))
          rw [hcomm]; exact ⟨fun hm ↦ ⟨by simpa only [Nat.zero_add] using h0k, hm⟩, And.right⟩
        have hproj_n := hro_pre_0 (k + 1) G_n hG_n G₀ hGn_iff
        have hprev' : A ∈ liftedGuideCode (M.extend (RT.order 0) hH₀).carrier
            (M.extend (RT.order (k + 1)) hHₙ).carrier c.X (val G₀ B₀) hL_rt.Φ_tab r
            (val (roFilter (S.iters (k + 1)).poset
              (unnormFilter (S.iters (k + 1)).poset G_n)) (RT.z_name (k + 1))) l (k + 1) := by
          rw [show hL_rt.Φ_tab = L.Φ_tab from liftSeq_cast_Φ hC₀.symm L]
          refine mem_liftedGuideCode_cast hC₀.symm hCₙ.symm ?_
          rw [← hz_norm_val (k + 1) G_n hG_n]
          simpa only [Nat.succ_ne_zero, ↓reduceIte] using hprev_in
        have hres := liftedGuideCode_mono RT (Nat.succ_pos k) hH₀ hHₙ hHₛ
          hproj_n hproj_s hstep_proj hpe_rt hL_rt hB0_p (mem_aleph1_cast hC₀.symm hr0)
          (mem_positives_cast hCₛ.symm hA_p_s) hprev'
        rw [show hL_rt.Φ_tab = L.Φ_tab from liftSeq_cast_Φ hC₀.symm L] at hres
        rw [hz_norm_val (k + 2) G hG]
        exact mem_liftedGuideCode_cast hC₀ hCₛ hres)

end TopologyByExample.Forcing.CaptureWideModels
