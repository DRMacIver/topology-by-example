/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtFan
public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeRo
public import TopologyByExample.Forcing.CaptureTheta.FanStepFull

/-!
# Regular-open tower transport (`TowerRO`) for Laver-fan (`L`) steps

Connects `IndExtFan.fanProd_roMap_of_table` with
`ForcingOrderIso.readTableTower_of_iso`, `IndExtTreeIso.roIso_hforget_comm`,
and `CaptureTheta.ReadTableTower.fan_step_of_ultra`:

1. `roCompleteEmbed_preimage_eq`: `roCompleteEmbed emb` pulls back
   `roFilter P1 G1` strictly to `roFilter P0 (emb.preimage G1)`.
2. `fanProd_roMap_compat`: compatibility equivalence between `S'.emb n k`,
   `fanProd_complete_embed_spec`, and `fanProd_roMap_of_table`.
3. `towerRO_case1_fan_step`: constructs `TowerRO S'` directly from
   `R : TowerRO S`, coherent Laver-fan tables `L n`, and ultrafilter names
   `U_ro n` over `roPoset (S.iters n).poset`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureFan
open CaptureBorelStep TagPartition

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

/-! ### 1. Regular-open preimage and compatibility helpers -/

/-- Helper: `roClose Q raw` membership from a compatible witness in `raw`. -/
private theorem mem_roClose_of_le {M : CTM.{u}} {Q : ForcingPoset M.carrier}
    {raw r w : ZFSet.{u}} (hr : r ∈ raw) (hwQ : w ∈ Q.P) (hle : Q.Le w r) :
    w ∈ roClose Q raw :=
  mem_roClose.mpr ⟨hwQ, fun q' hq' hq'w ↦
    ⟨r, hr, q', hq', Q.le_refl q' hq', hq'w.trans hle⟩⟩

/-- Helper: `roEmbedFn emb A = roEmbedRaw emb A` for `A ∈ (roPoset P0).P`. -/
private theorem roEmbedFn_eq_roEmbedRaw {M : CTM.{u}} {P0 P1 : ForcingPoset M.carrier}
    (emb : CompleteEmbedding P0 P1) {A : ZFSet.{u}} (hA : A ∈ (roPoset P0).P) :
    roEmbedFn emb A = roEmbedRaw emb A :=
  ZFSet.ext fun q ↦ by
    rw [roEmbedFn, mem_roClose, mem_roEmbedRaw_of_ro emb hA]
    refine and_congr_right fun _ ↦ forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦ ?_
    constructor
    · rintro ⟨r, hr, hc⟩
      obtain ⟨-, a, haA, hpair⟩ := ZFSet.mem_sep.mp hr
      have hreq := apply_eq_of_mem (isFunction_of_isFunc emb.isFunc) hpair
      exact ⟨a, haA, hreq ▸ hc⟩
    · rintro ⟨a, haA, hc⟩
      have haP := (mem_roCarrier.mp hA).2.1 haA
      exact ⟨apply emb.fn a,
        ZFSet.mem_sep.mpr ⟨emb.apply_mem_P haP, a, haA,
          pair_apply_mem (isFunction_of_isFunc emb.isFunc)
            ((dom_eq_of_isFunc emb.isFunc).symm ▸ haP)⟩, hc⟩

/-- Helper: `apply (roCompleteEmbed emb).fn A = roEmbedFn emb A` for `A ∈ (roPoset P0).P`. -/
private theorem apply_roCompleteEmbed_eq_roEmbedFn {M : CTM.{u}}
    {P0 P1 : ForcingPoset M.carrier}
    (emb : CompleteEmbedding P0 P1) {A : ZFSet.{u}} (hA : A ∈ (roPoset P0).P) :
    apply (roCompleteEmbed emb).fn A = roEmbedFn emb A := by
  rw [roEmbedFn_eq_roEmbedRaw emb hA]
  exact apply_eq_of_mem (isFunction_of_isFunc (roCompleteEmbed emb).isFunc)
    (Filling.pair_mem_pairSep.mpr ⟨hA, roEmbedRaw_mem_ro emb hA, rfl⟩)

/-- `roCompleteEmbed emb` pulls back `roFilter P1 G1` strictly to
`roFilter P0 (emb.preimage G1)`. -/
private theorem roCompleteEmbed_preimage_roFilter {M : CTM.{u}} {P0 P1 : ForcingPoset M.carrier}
    (emb : CompleteEmbedding P0 P1) {G1 : Set ZFSet.{u}} (hG1 : IsGeneric P1 G1) :
    (roCompleteEmbed emb).preimage (roFilter P1 G1) = roFilter P0 (emb.preimage G1) := by
  have hG0 := emb.preimage_isGeneric hG1
  ext A; constructor
  · rintro ⟨hA, _, r, hrG, hrA⟩
    rw [apply_roCompleteEmbed_eq_roEmbedFn emb hA] at hrA
    let D := ZFSet.sep (fun p' ↦ p' ∈ A ∨ ∀ y ∈ A, ¬ P0.Compat p' y) P0.P
    have hDm : D ∈ M.carrier := by
      have _ : A ∈ M.carrier := (mem_roCarrier.mp hA).1
      exact sep_mem_of_definable (by zfdef [compat_def P0]) P0.P_mem
    obtain ⟨d, hdG, hdD⟩ := hG0.meets_dense D hDm fun p' hp' ↦ by
      by_cases hc : ∃ y ∈ A, P0.Compat p' y
      · obtain ⟨y, hyA, v, hv, hvp, hvy⟩ := hc
        exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, .inl (ro_down hA hyA hvy)⟩, hvp⟩
      · push Not at hc
        exact ⟨p', ZFSet.mem_sep.mpr ⟨hp', .inr hc⟩, P0.le_refl p' hp'⟩
    rcases (ZFSet.mem_sep.mp hdD).2 with hdA | hno
    · exact ⟨hA, d, hdG, hdA⟩
    · exfalso
      obtain ⟨r', hr'G, hr'r, hr'd⟩ := hG1.directed hrG hdG.2
      obtain ⟨x, hxE, w, hw, hwr', hwx⟩ := (mem_roClose.mp hrA).2 r' (hG1.subset hr'G) hr'r
      obtain ⟨-, y, hyA, hxy⟩ := ZFSet.mem_sep.mp hxE
      have hxe : x = apply emb.fn y :=
        (apply_eq_of_mem (isFunction_of_isFunc emb.isFunc) hxy).symm
      obtain ⟨d0, hd0, hred0⟩ := emb.reduction w hw
      have hcdy : P0.Compat d0 y := by
        by_contra hinc
        obtain ⟨v, hv, hvd0, hvw⟩ := hred0 d0 hd0 (P0.le_refl d0 hd0)
        exact emb.incompat d0 hd0 y ((mem_roCarrier.mp hA).2.1 hyA) hinc
          ⟨v, hv, hvd0, hvw.trans (hxe ▸ hwx)⟩
      obtain ⟨d1, hd1, hd10, hd1y⟩ := hcdy
      obtain ⟨v, hv, hvd1, hvw⟩ := hred0 d1 hd1 hd10
      have hcd : P0.Compat d1 d := by
        by_contra hinc
        exact emb.incompat d1 hd1 d hdG.1 hinc ⟨v, hv, hvd1, (hvw.trans hwr').trans hr'd⟩
      obtain ⟨z, hz, hzd1, hzd⟩ := hcd
      exact hno z (ro_down hA hyA (hzd1.trans hd1y)) ⟨z, hz, hzd, P0.le_refl z hz⟩
  · rintro ⟨hA, d, hdG, hdA⟩
    have he_mem : apply emb.fn d ∈ roEmbedFn emb A :=
      mem_roClose_of_mem (emb.apply_mem_P hdG.1)
        (ZFSet.mem_sep.mpr ⟨emb.apply_mem_P hdG.1, d, hdA,
          pair_apply_mem (isFunction_of_isFunc emb.isFunc)
            ((dom_eq_of_isFunc emb.isFunc).symm ▸ hdG.1)⟩)
    exact ⟨hA, by rw [apply_roCompleteEmbed_eq_roEmbedFn emb hA]; exact roEmbedFn_mem_ro emb hA,
      apply emb.fn d, hdG.2,
      by rw [apply_roCompleteEmbed_eq_roEmbedFn emb hA]; exact he_mem⟩

/-- Helper: `roCone P1 x ⊆ roEmbedFn emb (roCone P0 p)` whenever `P1.Le x (apply emb.fn p)`. -/
private theorem roCone_sub_roEmbedFn {M : CTM.{u}} {P0 P1 : ForcingPoset M.carrier}
    (emb : CompleteEmbedding P0 P1) {p x : ZFSet.{u}}
    (hp : p ∈ P0.P) (hle : P1.Le x (apply emb.fn p)) :
    roCone P1 x ⊆ roEmbedFn emb (roCone P0 p) := fun y hy ↦ by
  have hyP := (mem_roCarrier.mp (roCone_mem_ro hle.mem_left)).2.1 hy
  refine mem_roClose.mpr ⟨hyP, fun y' hy' hy'y ↦ ?_⟩
  obtain ⟨v, hv, hvy', hvx⟩ := (mem_roElem.mp hy).2 y' hy' hy'y
  exact ⟨apply emb.fn p,
    ZFSet.mem_sep.mpr ⟨emb.apply_mem_P hp, p, mem_roCone_self hp,
      pair_apply_mem (isFunction_of_isFunc emb.isFunc)
        ((dom_eq_of_isFunc emb.isFunc).symm ▸ hp)⟩,
    v, hv, hvy', hvx.trans hle⟩

set_option linter.longDeclaration false in
/-- Helper: transport `fanCondReq` from `normPoset` extension to `roPoset` extension. -/
private theorem fanCond_of_norm_to_ro {P : ForcingPoset s.middle.carrier}
    {m U U_ro X e st : ZFSet.{u}}
    (L : CaptureIteration.Table (normPoset P) m U X true)
    (hUn : Name (roPoset P) U_ro)
    (hfam : ∀ G, ∀ hG : IsGeneric (roPoset P) G,
      IsFamily (s.middle.extend (roPoset P) hG).carrier (val G U_ro))
    (hU_eq : ∀ G, ∀ _hG : IsGeneric P G,
      val (normFilter P G) U = val (roFilter P G) U_ro)
    {idx ξ : ZFSet.{u}} (hidx : idx ∈ letters s.middle.carrier true)
    (hξ : ξ ∈ aleph1In s.middle.carrier) (heq : e = ZFSet.pair idx ξ)
    (hst : st = apply m idx)
    {Hr : Set ZFSet.{u}} (hHr : IsGeneric (roPoset P) Hr) :
    let he : e ∈ entries s.middle.carrier true := heq ▸ ZFSet.pair_mem_prod.mpr ⟨hidx, hξ⟩
    let τ := laverToNicePool P (apply X e)
    let _hτm : τ ∈ nicePool (roPoset P) :=
      laverToNicePool_mem_nicePool P
        ((mem_laverNiceB (normPoset P).P_mem).mp (apply_mem_codomain L.indexes.1 he)).1
    val Hr τ ∈ (familySystem (hUn.value hHr) (hfam Hr hHr)).poset.P ∧
      (familySystem (hUn.value hHr) (hfam Hr hHr)).Stem (val Hr τ) st := by
  intro he τ hτm
  obtain ⟨hG, hHrF, hCE⟩ := roPreFilter_generic hHr
  let G := roPreFilter P Hr
  have hGn := normFilter_generic hG
  have hval_u : val Hr U_ro = val (normFilter P G) U := by rw [← hHrF]; exact (hU_eq G hG).symm
  have hval_τ : val Hr τ = val (normFilter P G) (apply X e) := by
    rw [← hHrF]; exact val_laverToNicePool P hG (apply_mem_codomain L.indexes.1 he)
  have hc := (good_iff (normPoset_one P) L.fan (L.numbering.stem_at idx)
    (L.name (by rwa [← heq]))).mp (L.indexes.2.1 idx hidx ξ hξ) _ hGn
  rw [← heq, ← hst] at hc
  have hW_eq : (s.middle.extend (normPoset P) hGn).carrier =
      (s.middle.extend (roPoset P) hHr).carrier :=
    (genericExtension_normFilter_eq hG).trans hCE
  have hcreq := (fanCondReq_iff (L.fan.toName.value hGn)
    (by rw [← hval_τ]; exact hW_eq ▸ (name_of_mem_nicePool hτm).value hHr)).mpr
    ⟨L.fan.filters _ hGn, hc⟩
  have hcast : ∀ {W1 W2 : Set ZFSet.{u}} [TransitiveModel W1] [TransitiveModel W2],
      W1 = W2 → ∀ a b c d, fanCondReq.test W1 a b c d → fanCondReq.test W2 a b c d := by
    intro W1 W2 _ _ he; subst he; exact fun _ _ _ _ h ↦ h
  have hr := (fanCondReq_iff (hUn.value hHr) ((name_of_mem_nicePool hτm).value hHr)).mp
    (hcast hW_eq _ _ _ _ (by rw [hval_u, hval_τ]; exact hcreq))
  exact ⟨hr.2.1, hr.2.2⟩

/-- Helper: exact evaluation of `apply e.fn B` for `e = (roIso_of_dense_roMap ...).symm`. -/
private theorem mem_roIso_inv_app {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (hf_m : f ∈ M.carrier) (hf_f : ZFSet.IsFunc P.P (roPoset Q).P f)
    (hmono : ∀ p ∈ P.P, ∀ p' ∈ P.P, P.Le p p' → (roPoset Q).Le (apply f p) (apply f p'))
    (hinc : ∀ p ∈ P.P, ∀ p' ∈ P.P,
      (roPoset Q).Compat (apply f p) (apply f p') → P.Compat p p')
    (hden : ∀ B ∈ (roPoset Q).P, ∃ p ∈ P.P, (roPoset Q).Le (apply f p) B)
    {B : ZFSet.{u}} (hB : B ∈ (roPoset Q).P) :
    apply (roIso_of_dense_roMap hf_m hf_f hmono hinc hden).invEmb.fn B =
      ZFSet.sep (fun r ↦ (roPoset Q).Le (apply f r) B) P.P := by
  refine apply_eq_of_mem
    (isFunction_of_isFunc (roIso_of_dense_roMap hf_m hf_f hmono hinc hden).invEmb.isFunc)
    (Filling.pair_mem_pairSep.mpr ⟨hB, ?_, rfl⟩)
  obtain ⟨p0, hp0, hfp0⟩ := hden B hB
  have _ : B ∈ M.carrier := TransitiveModel.trans (roPoset Q).P_mem hB
  have _ := P.P_mem; have _ := (roPoset Q).P_mem; have _ := (roPoset Q).le_mem
  exact mem_roCarrier.mpr ⟨sep_mem_of_definable
    (by zfdef [CapturePatterns.le_def (roPoset Q), def_app, app_mem]) P.P_mem,
    ZFSet.sep_subset, fun he ↦ ZFSet.notMem_empty p0 (he ▸ ZFSet.mem_sep.mpr ⟨hp0, hfp0⟩),
    fun x hx hdense ↦ ZFSet.mem_sep.mpr ⟨hx, by
      by_contra hnx
      obtain ⟨w, hw, hwx, hdisj⟩ : ∃ w ∈ Q.P, w ∈ apply f x ∧
          ∀ y ∈ B, ¬ Q.Compat w y := by
        by_contra hno; push Not at hno
        have hfx := apply_mem_codomain hf_f hx
        exact hnx (roPoset_le.mpr ⟨hfx, hB, fun w hw ↦
          (mem_roCarrier.mp hB).2.2.2 w ((mem_roCarrier.mp hfx).2.1 hw)
            fun w' hw' hw'w ↦ hno w' hw' (ro_down hfx hw hw'w)⟩)
      obtain ⟨r, hrP, hfr_le⟩ := hden (roCone Q w) (roCone_mem_ro hw)
      obtain ⟨q, hq_fr⟩ := ro_nonempty (apply_mem_codomain hf_f hrP)
      have hq_rc := (roPoset_le.mp hfr_le).2.2 hq_fr
      obtain ⟨v, hv, hvq, hvw⟩ := (mem_roElem.mp hq_rc).2 q
        ((mem_roCarrier.mp (roCone_mem_ro hw)).2.1 hq_rc)
        (Q.le_refl q ((mem_roCarrier.mp (roCone_mem_ro hw)).2.1 hq_rc))
      have hfx := apply_mem_codomain hf_f hx
      have hfr := apply_mem_codomain hf_f hrP
      have hc_fx : (roPoset Q).Compat (apply f x) (apply f r) :=
        ⟨roCone Q v, roCone_mem_ro hv,
          roPoset_le.mpr ⟨roCone_mem_ro hv, hfx,
            (roCone_mono hvw).trans (roCone_sub_of_mem hfx hwx)⟩,
          roPoset_le.mpr ⟨roCone_mem_ro hv, hfr,
            (roCone_mono hvq).trans (roCone_sub_of_mem hfr hq_fr)⟩⟩
      obtain ⟨x', hx', hx'x, hx'r⟩ := hinc x hx r hrP hc_fx
      obtain ⟨x'', hx'', w', hw', hw'x', hw'x''⟩ := hdense x' hx' hx'x
      have hfr' := (hmono w' hw' x'' (ZFSet.sep_subset hx'') hw'x'').trans (ZFSet.mem_sep.mp hx'').2
      obtain ⟨z, hz⟩ := ro_nonempty (apply_mem_codomain hf_f hw')
      have hz_rc := (roPoset_le.mp hfr').2.2 hz
      have hz_w := (roPoset_le.mp hfr_le).2.2
        ((roPoset_le.mp (hmono w' hw' r hrP (hw'x'.trans hx'r))).2.2 hz)
      have hzQ := (mem_roCarrier.mp (apply_mem_codomain hf_f hw')).2.1 hz
      obtain ⟨u', hu', hu'z, hu'w⟩ := (mem_roElem.mp hz_w).2 z hzQ (Q.le_refl z hzQ)
      exact hdisj u' (ro_down hB hz_rc hu'z) ⟨u', hu', hu'w, Q.le_refl u' hu'⟩⟩⟩

set_option linter.longDeclaration false in
/-- Compatibility equivalence between `apply (S'.emb n k).fn p`, `q`, and their
images under `fanProd_roMap_of_table` and `fanProd_complete_embed_spec`. -/
theorem fanProd_roMap_compat
    {S : RemapStageData s c P_tag δ}
    (S' : RemapStageData s c P_tag (insert δ δ))
    {m : ZFSet.{u}} {U U_ro X : ℕ → ZFSet.{u}}
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ n, restrict (S'.books n) δ = restrict (S.books n) δ)
    (L : ∀ n, CaptureIteration.Table (normPoset (S.iters n).poset) m (U n) (X n) true)
    (hUn : ∀ n, Name (roPoset (S.iters n).poset) (U_ro n))
    (hfam : ∀ n, ∀ G, ∀ hG : IsGeneric (roPoset (S.iters n).poset) G,
      IsFamily (s.middle.extend (roPoset (S.iters n).poset) hG).carrier (val G (U_ro n)))
    (hU_eq : ∀ n, ∀ G, ∀ _hG : IsGeneric (S.iters n).poset G,
      val (normFilter (S.iters n).poset G) (U n) = val (roFilter (S.iters n).poset G) (U_ro n))
    (hext : ∀ n k, ∀ G, ∀ hG : IsGeneric (roPoset (S.iters (n + k)).poset) G,
      ∀ t ∈ finSeqs ZFSet.omega.{u},
      ∀ A ∈ powersetIn
        (s.middle.extend (roPoset (S.iters n).poset)
          ((roCompleteEmbed (S.emb n k)).preimage_isGeneric hG)).carrier
        ZFSet.omega.{u},
        A ∈ fanAt (val ((roCompleteEmbed (S.emb n k)).preimage G) (U_ro n)) t ↔
        A ∈ fanAt (val G (U_ro (n + k))) t)
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (X n) true)
    (hemb_fst : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
      ZFSet.pair a u ∈ (S'.iters n).poset.P →
      ∃ a' u',
        apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' ∧
        ZFSet.pair a' (restrict u' δ) = apply (S.emb n k).fn (ZFSet.pair a (restrict u δ)) ∧
        (δ ∈ dom u' ↔ δ ∈ dom u))
    (hval_emb : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
      ZFSet.pair a u ∈ (S'.iters n).poset.P → δ ∈ dom u →
      ∀ a' u', apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' →
      ∀ G, ∀ _hG : IsGeneric (S.iters (n + k)).poset G,
        val (normFilter (S.iters (n + k)).poset G) (apply (X (n + k)) (apply u' δ)) =
        val (normFilter (S.iters n).poset ((S.emb n k).preimage G))
          (apply (X n) (apply u δ)))
    (n k : ℕ)
    (embQ : CompleteEmbedding
      (fanProdPoset (roPoset (S.iters n).poset) (U_ro n) (hUn n) (hfam n))
      (fanProdPoset (roPoset (S.iters (n + k)).poset) (U_ro (n + k))
        (hUn (n + k)) (hfam (n + k))))
    (hembQ_fn : embQ.fn = fanEmbedFn (roCompleteEmbed (S.emb n k)) (U_ro n) (U_ro (n + k)))
    (p : ZFSet.{u}) (hp : p ∈ (S'.iters n).poset.P)
    (q : ZFSet.{u}) (hq : q ∈ (S'.iters (n + k)).poset.P) :
    let Q := fun j ↦ fanProdPoset (roPoset (S.iters j).poset) (U_ro j) (hUn j) (hfam j)
    (∃ z1 ∈ roClose (Q n) (rawFanMap S' n m (U_ro n) (X n) (hUn n) (hfam n) p),
      ∃ z2 ∈ roClose (Q (n + k))
        (rawFanMap S' (n + k) m (U_ro (n + k)) (X (n + k)) (hUn (n + k)) (hfam (n + k)) q),
      (Q (n + k)).Compat (apply embQ.fn z1) z2) ↔
    (S'.iters (n + k)).poset.Compat (apply (S'.emb n k).fn p) q := by
  intro Q
  let P0 := (S.iters n).poset
  let P1 := (S.iters (n + k)).poset
  let R0 := roPoset P0
  let R1 := roPoset P1
  let e_ro := roCompleteEmbed (S.emb n k)
  let raw0 := rawFanMap S' n m (U_ro n) (X n) (hUn n) (hfam n) p
  let raw1 := rawFanMap S' (n + k) m (U_ro (n + k)) (X (n + k)) (hUn (n + k)) (hfam (n + k)) q
  have hlt1 : ∀ l ∈ δ, apply (S'.books (n + k)) l = apply (S.books (n + k)) l :=
    fun l hl ↦ by
    have hm := pair_apply_mem (S.iters (n + k)).fn ((S.iters (n + k)).domain hl)
    have h2 : ZFSet.pair l (apply (S.books (n + k)) l) ∈ restrict (S'.books (n + k)) δ := by
      rw [hres (n + k)]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
    exact apply_eq_of_mem (S'.iters (n + k)).fn (mem_restrict.mp h2).1
  have hval_emb_ro : ∀ a u, ZFSet.pair a u ∈ (S'.iters n).poset.P → δ ∈ dom u →
      ∀ a' u', apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' →
      ∀ G1, ∀ hG1 : IsGeneric P1 G1,
        val (roFilter P1 G1) (laverToNicePool P1 (apply (X (n + k)) (apply u' δ))) =
        val (roFilter P1 G1)
          (mapNiceName e_ro (laverToNicePool P0 (apply (X n) (apply u δ)))) := by
    intro a u hpu hδu a' u' happ G1 hG1
    obtain ⟨ha, hu⟩ := ZFSet.pair_mem_prod.mp hpu
    have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
      (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
    obtain ⟨a'0, u'0, happ0, -, hdom_eq0⟩ := hemb_fst n k a ha u hu hpu
    have hpe_eq := ZFSet.pair_inj.mp (happ0.symm.trans happ)
    have hδu' : δ ∈ dom u' := hpe_eq.2 ▸ hdom_eq0.mpr hδu
    have hpe' := happ ▸ (S'.emb n k).apply_mem_P hpu
    have heu' := (ZFSet.pair_mem_prod.mp ((mem_pool.mp (ZFSet.pair_mem_prod.mp hpe').2).sub
      (pair_apply_mem (mem_pool.mp (ZFSet.pair_mem_prod.mp hpe').2).fn hδu'))).2
    have hτ0_m := laverToNicePool_mem_nicePool P0
      ((mem_laverNiceB (normPoset P0).P_mem).mp (apply_mem_codomain (L n).indexes.1 heu)).1
    rw [val_laverToNicePool P1 hG1 (apply_mem_codomain (L (n + k)).indexes.1 heu'),
      val_mapNiceName e_ro (ro_generic_of hG1).1 hτ0_m,
      roCompleteEmbed_preimage_roFilter (S.emb n k) hG1,
      val_laverToNicePool P0 ((S.emb n k).preimage_isGeneric hG1)
        (apply_mem_codomain (L n).indexes.1 heu)]
    exact hval_emb n k a ha u hu hpu hδu a' u' happ G1 hG1
  obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
  obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hq
  obtain ⟨a', u', hpe, hres_e, hdom_e⟩ := hemb_fst n k a ha u hu hp
  have hpe_P := hpe ▸ (S'.emb n k).apply_mem_P hp
  obtain ⟨ha', hu'⟩ := ZFSet.pair_mem_prod.mp hpe_P
  constructor
  · rintro ⟨z1, hz1, z2, hz2, w, hw, hw1, hw2⟩
    obtain ⟨z0, hz0, t1, ht1, ht1w, ht1z0⟩ := (mem_roClose.mp hz2).2 w hw hw2
    obtain ⟨d0, hd0, hred0⟩ := embQ.reduction t1 ht1
    have hcd0 : (Q n).Compat d0 z1 := by
      by_contra hnc
      obtain ⟨v0, hv0, hvd0, hvt1⟩ := hred0 d0 hd0 ((Q n).le_refl d0 hd0)
      exact embQ.incompat d0 hd0 z1 (roClose_sub hz1) hnc
        ⟨v0, hv0, hvd0, hvt1.trans (ht1w.trans hw1)⟩
    obtain ⟨s1, hs1, hs1d0, hs1z1⟩ := hcd0
    obtain ⟨x0, hx0, s0, hs0, hs0s1, hs0x0⟩ := (mem_roClose.mp hz1).2 s1 hs1 hs1z1
    obtain ⟨t2, ht2, ht2s0, ht2t1⟩ := hred0 s0 hs0 (hs0s1.trans hs1d0)
    have ht2z0 : (Q (n + k)).Le t2 z0 := ht2t1.trans ht1z0
    have ht2_es0 : (Q (n + k)).Le t2 (apply embQ.fn s0) := ht2s0
    obtain ⟨At, hAt, stt, hstt, τt, hτt, rfl, hfc_t⟩ := mem_fanCarrier.mp ht2
    obtain ⟨As, hAs, sts, hsts, τs, hτs, rfl, _⟩ := mem_fanCarrier.mp hs0
    rw [fanEmbedFn_apply e_ro embQ hembQ_fn hs0] at ht2_es0
    obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, eq1, eq2, hleAs, _, hf_e⟩ :=
      fanProd_le_iff.mp ht2_es0
    obtain ⟨rfl, r1a⟩ := ZFSet.pair_inj.mp eq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp r1a
    obtain ⟨rfl, r2a⟩ := ZFSet.pair_inj.mp eq2; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp r2a
    obtain ⟨_, _, _, _, _, he1, A0, hA0, hA0s, st0, hst0, τ0, hτ0, hx0_eq, hδ0⟩ :=
      ZFSet.mem_sep.mp (by dsimp only [raw0, rawFanMap] at hx0; exact hx0)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
    obtain ⟨_, _, _, _, _, he2, A2, hA2, hA2s, st2, hst2, τ2, hτ2, hz0_eq, hδ2⟩ :=
      ZFSet.mem_sep.mp (by dsimp only [raw1, rawFanMap] at hz0; exact hz0)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
    obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, eq1, eq2, hA_le_2, _, hfs_2⟩ :=
      fanProd_le_iff.mp (hz0_eq ▸ ht2z0)
    obtain ⟨rfl, r1⟩ := ZFSet.pair_inj.mp eq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp r1
    obtain ⟨rfl, r2⟩ := ZFSet.pair_inj.mp eq2; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp r2
    obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, eq1', eq2', hAs_le_0, _, hfs_1⟩ :=
      fanProd_le_iff.mp (hx0_eq ▸ hs0x0)
    obtain ⟨rfl, r1'⟩ := ZFSet.pair_inj.mp eq1'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp r1'
    obtain ⟨rfl, r2'⟩ := ZFSet.pair_inj.mp eq2'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp r2'
    have hA_le_0 : R1.Le At (apply e_ro.fn A0) := hleAs.trans (e_ro.mono _ hAs _ hA0 hAs_le_0)
    obtain ⟨q0, hq0A⟩ := ro_nonempty hAt
    obtain ⟨G1, hG1, hq0G⟩ := exists_generic s.middle P1 ((mem_roCarrier.mp hAt).2.1 hq0A)
    have hG1n := normFilter_generic hG1
    have hG1r := (ro_generic_of hG1).1
    have hAG : At ∈ roFilter P1 G1 := ⟨hAt, q0, hq0G, hq0A⟩
    have hpar2 : ZFSet.pair b (restrict v δ) ∈ P1.P :=
      ZFSet.pair_mem_prod.mpr ⟨hb, mem_pool.mpr ((mem_pool.mp hv).cut (S.iters (n + k)).mem)⟩
    have hp1_G : ZFSet.pair a' (restrict u' δ) ∈ G1 := by
      have hpar0 : ZFSet.pair a (restrict u δ) ∈ P0.P :=
        ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)⟩
      have hmem_0 : A0 ∈ roFilter P0 ((S.emb n k).preimage G1) := by
        rw [← roCompleteEmbed_preimage_roFilter (S.emb n k) hG1]
        exact ⟨hA0, hG1r.upward hAG (e_ro.apply_mem_P hA0) hA_le_0⟩
      have hrc_0 := (ro_generic_of ((S.emb n k).preimage_isGeneric hG1)).1.upward
        hmem_0 (roCone_mem_ro hpar0) (roPoset_le.mpr ⟨hA0, roCone_mem_ro hpar0, hA0s⟩)
      have hpre0 : ZFSet.pair a (restrict u δ) ∈
          roPreFilter P0 (roFilter P0 ((S.emb n k).preimage G1)) := ⟨hpar0, hrc_0⟩
      rw [roPreFilter_roFilter_eq ((S.emb n k).preimage_isGeneric hG1)] at hpre0
      exact hres_e.symm ▸ hpre0.2
    have hp2_G : ZFSet.pair b (restrict v δ) ∈ G1 := by
      have hrc := hG1r.upward hAG (roCone_mem_ro hpar2)
        (roPoset_le.mpr ⟨hAt, roCone_mem_ro hpar2, (roPoset_le.mp hA_le_2).2.2.trans hA2s⟩)
      have := show ZFSet.pair b (restrict v δ) ∈ roPreFilter P1 (roFilter P1 G1) from
        ⟨hpar2, hrc⟩
      rwa [roPreFilter_roFilter_eq hG1] at this
    rw [hpe]
    by_cases h1d : δ ∈ dom u'
    · have h1d0 : δ ∈ dom u := hdom_e.mp h1d
      have he1 := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu').sub
        (pair_apply_mem (mem_pool.mp hu').fn h1d))).2
      have he0 := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
        (pair_apply_mem (mem_pool.mp hu).fn h1d0))).2
      have hT_sub1 : val (roFilter P1 G1) τt ⊆
          val (normFilter P1 G1) (apply (X (n + k)) (apply u' δ)) := by
        have hτe0 := laverToNicePool_mem_nicePool P0
          ((mem_laverNiceB (normPoset P0).P_mem).mp (apply_mem_codomain (L n).indexes.1 he0)).1
        have hsub_t0 : val (roFilter P1 G1) τt ⊆
            val (roFilter P1 G1) (mapNiceName e_ro τ0) :=
          ((forced_fanSub_iff (hq := hAt) (hσ := hτt)
            (hτ := mapNiceName_mem e_ro (name_of_mem_nicePool hτs).mem)).mp hf_e _ hG1r hAG).trans
            (by
              rw [val_mapNiceName e_ro hG1r hτs, val_mapNiceName e_ro hG1r hτ0]
              have hpre_eq := roCompleteEmbed_preimage_roFilter (S.emb n k) hG1
              have hsub := (forced_fanSub_iff (hq := hAs) (hσ := hτs) (hτ := hτ0)).mp hfs_1 _
                (ro_generic_of ((S.emb n k).preimage_isGeneric hG1)).1
                (by
                  rw [← hpre_eq]
                  exact ⟨hAs, hG1r.upward hAG (e_ro.apply_mem_P hAs) hleAs⟩)
              rwa [← hpre_eq] at hsub)
        have hsub_0u : val (roFilter P1 G1) (mapNiceName e_ro τ0) ⊆
            val (roFilter P1 G1) (mapNiceName e_ro
              (laverToNicePool P0 (apply (X n) (apply u δ)))) := by
          rw [val_mapNiceName e_ro hG1r hτ0, val_mapNiceName e_ro hG1r hτe0]
          have hpre_eq := roCompleteEmbed_preimage_roFilter (S.emb n k) hG1
          have hsub := (forced_fanSub_iff (hq := hA0) (hσ := hτ0) (hτ := hτe0)).mp
            (hδ0 h1d0).2 _
            (ro_generic_of ((S.emb n k).preimage_isGeneric hG1)).1
            (by
              rw [← hpre_eq]
              exact ⟨hA0, hG1r.upward hAG (e_ro.apply_mem_P hA0) hA_le_0⟩)
          rwa [← hpre_eq] at hsub
        rw [← val_laverToNicePool P1 hG1 (apply_mem_codomain (L (n + k)).indexes.1 he1),
          hval_emb_ro a u hp h1d0 a' u' hpe G1 hG1]
        exact hsub_t0.trans hsub_0u
      by_cases h2d : δ ∈ dom v
      · have he2 := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hv).sub
          (pair_apply_mem (mem_pool.mp hv).fn h2d))).2
        have hT_sub2 : val (roFilter P1 G1) τt ⊆
            val (normFilter P1 G1) (apply (X (n + k)) (apply v δ)) := by
          rw [← val_laverToNicePool P1 hG1 (apply_mem_codomain (L (n + k)).indexes.1 he2)]
          exact ((forced_fanSub_iff (hq := hAt) (hσ := hτt) (hτ := hτ2)).mp
            hfs_2 _ hG1r hAG).trans
            ((forced_fanSub_iff (hq := hA2) (hσ := hτ2)
              (hτ := laverToNicePool_mem_nicePool P1
                ((mem_laverNiceB (normPoset P1).P_mem).mp
                  (apply_mem_codomain (L (n + k)).indexes.1 he2)).1)).mp
              (hδ2 h2d).2 _ hG1r (hG1r.upward hAG hA2 hA_le_2))
        have hTP_r := (fanCondReq.forced_iff (hUn (n + k))
          ⟨check_mem R1.one_mem (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hstt),
            isName_check R1.one_mem_P stt⟩
          ⟨check_mem R1.one_mem (empty_mem _), isName_check R1.one_mem_P ∅⟩
          (name_of_mem_nicePool hτt) hAt).mp hfc_t _ hG1r hAG
        rw [val_check hG1r.one_mem stt, val_check hG1r.one_mem ∅] at hTP_r
        have hTP_ro := ((fanCondReq_iff ((hUn (n + k)).value hG1r)
          ((name_of_mem_nicePool hτt).value hG1r)).mp hTP_r).2.1
        have hTP : val (roFilter P1 G1) τt ∈ ((L (n + k)).fan.system hG1n).poset.P := by
          have aux : ∀ {W1 W2 : Set ZFSet.{u}} [TransitiveModel W1] [TransitiveModel W2],
              W1 = W2 → ∀ {u1 u2 tv} (hm1 : u1 ∈ W1) (hm2 : u2 ∈ W2)
              (hf1 : IsFamily W1 u1) (hf2 : IsFamily W2 u2), u1 = u2 →
              tv ∈ (familySystem hm1 hf1).poset.P → tv ∈ (familySystem hm2 hf2).poset.P := by
            rintro _ _ _ _ rfl _ _ _ _ _ _ _ rfl; exact id
          exact aux ((ro_generic_of hG1).2.trans (genericExtension_normFilter_eq hG1).symm)
            ((hUn (n + k)).value hG1r) ((L (n + k)).fan.toName.value hG1n)
            (hfam (n + k) _ hG1r) ((L (n + k)).fan.filters _ hG1n)
            (hU_eq (n + k) G1 hG1).symm hTP_ro
        obtain ⟨e3, he3, he3_eq⟩ := fan_table_rep (L (n + k)) hG1n hTP
        obtain ⟨x1, hx1G, hxr1⟩ := ((L (n + k)).row_truth hG1n he3 he1).mp (he3_eq ▸ hT_sub1)
        obtain ⟨x2, hx2G, hxr2⟩ := ((L (n + k)).row_truth hG1n he3 he2).mp (he3_eq ▸ hT_sub2)
        obtain ⟨p1, hp1G, rfl⟩ := hx1G; obtain ⟨p2, hp2G, rfl⟩ := hx2G
        obtain ⟨r1', hr1'G, hr1a, hr1b⟩ := hG1.directed hp1_G hp2_G
        obtain ⟨r2', hr2'G, hr21, hr22⟩ := hG1.directed hp1G hp2G
        obtain ⟨r3, hr3G, hr3a, hr3b⟩ := hG1.directed hr1'G hr2'G
        obtain ⟨d, hd, wd, hwd, rfl⟩ := ZFSet.mem_prod.mp (hG1.subset hr3G)
        have hpt_m : ∀ {px ex}, px ∈ P1.P → P1.Le (ZFSet.pair d wd) px →
            ∀ hex : ex ∈ entries s.middle.carrier true,
            ZFSet.pair (normElem P1.one px) (ZFSet.pair e3 ex) ∈
              row s.middle.carrier (normPoset P1).P (normPoset P1).le (X (n + k)) true →
            PairTest (S'.books (n + k)) δ d wd e3 ex := fun px hle hex hrow ↦
          (htest_iff (n + k) d hd wd hwd e3 he3 _ hex).mpr
            (((L (n + k)).row_iff (mem_normDom.mpr ⟨_, hG1.subset hr3G, rfl⟩) he3 hex).mpr
              fun G2 hG2 hm ↦ ((L (n + k)).row_iff (mem_normDom.mpr ⟨_, px, rfl⟩) he3 hex).mp
                hrow G2 hG2 (hG2.upward hm (mem_normDom.mpr ⟨_, px, rfl⟩)
                  ((normPoset_le (hG1.subset hr3G) px).mpr hle)))
        have hle_1 := le_insert_of_pairTest_iet (S.iters (n + k)) (S'.iters (n + k)) hδ hlt1
          hd hwd ha' hu' he3 (hr3a.trans hr1a)
          (fun _ ↦ hpt_m (hG1.subset hp1G) (hr3b.trans hr21) he1 hxr1)
        have hle_2 := le_insert_of_pairTest_iet (S.iters (n + k)) (S'.iters (n + k)) hδ hlt1
          hd hwd hb hv he3 (hr3a.trans hr1b)
          (fun _ ↦ hpt_m (hG1.subset hp2G) (hr3b.trans hr22) he2 hxr2)
        exact ⟨_, hle_1.mem_left, hle_1, hle_2⟩
      · obtain ⟨r1', hr1'G, hr1a, hr1b⟩ := hG1.directed hp1_G hp2_G
        obtain ⟨d, hd, wd, hwd, rfl⟩ := ZFSet.mem_prod.mp (hG1.subset hr1'G)
        have hpt1 : PairTest (S'.books (n + k)) δ d wd (apply u' δ) (apply u' δ) :=
          (htest_iff (n + k) d hd wd hwd _ he1 _ he1).mpr
            (((L (n + k)).row_iff (mem_normDom.mpr ⟨_, hG1.subset hr1'G, rfl⟩) he1 he1).mpr
              fun _ _ _ _ hx ↦ hx)
        have hle_1 := le_insert_of_pairTest_iet (S.iters (n + k)) (S'.iters (n + k)) hδ hlt1
          hd hwd ha' hu' he1 hr1a (fun _ ↦ hpt1)
        exact ⟨_, hle_1.mem_left, hle_1,
          le_insert_of_pairTest_iet (S.iters (n + k)) (S'.iters (n + k)) hδ hlt1
            hd hwd hb hv he1 hr1b (fun h ↦ (h2d h).elim)⟩
    · obtain ⟨r1', hr1'G, hr1a, hr1b⟩ := hG1.directed hp1_G hp2_G
      obtain ⟨d, hd, wd, hwd, rfl⟩ := ZFSet.mem_prod.mp (hG1.subset hr1'G)
      have he_ch : ∃ e ∈ entries s.middle.carrier true,
          (δ ∈ dom v → PairTest (S'.books (n + k)) δ d wd e (apply v δ)) := by
        by_cases h2d : δ ∈ dom v
        · have he2 := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hv).sub
            (pair_apply_mem (mem_pool.mp hv).fn h2d))).2
          exact ⟨apply v δ, he2, fun _ ↦ (htest_iff (n + k) d hd wd hwd _ he2 _ he2).mpr
            (((L (n + k)).row_iff (mem_normDom.mpr ⟨_, hG1.subset hr1'G, rfl⟩) he2 he2).mpr
              fun _ _ _ _ hx ↦ hx)⟩
        · exact ⟨ZFSet.pair ∅ ∅, ZFSet.pair_mem_prod.mpr
            ⟨omega_subset_aleph1In ZFSet.omega_zero, omega_subset_aleph1In ZFSet.omega_zero⟩,
            fun h ↦ (h2d h).elim⟩
      obtain ⟨e, he, hpt2⟩ := he_ch
      have hle_1 := le_insert_of_pairTest_iet (S.iters (n + k)) (S'.iters (n + k)) hδ hlt1
        hd hwd ha' hu' he hr1a (fun h ↦ (h1d h).elim)
      exact ⟨_, hle_1.mem_left, hle_1,
        le_insert_of_pairTest_iet (S.iters (n + k)) (S'.iters (n + k)) hδ hlt1
          hd hwd hb hv he hr1b hpt2⟩
  · rintro ⟨wp, hwp, hwp1, hwp2⟩
    rw [hpe] at hwp1
    obtain ⟨d, hd, wu, hwu, rfl⟩ := ZFSet.mem_prod.mp hwp
    have hres_w : ZFSet.pair d (restrict wu δ) ∈ P1.P :=
      ZFSet.pair_mem_prod.mpr ⟨hd, mem_pool.mpr ((mem_pool.mp hwu).cut (S.iters (n + k)).mem)⟩
    have hpar0 : ZFSet.pair a (restrict u δ) ∈ P0.P :=
      ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)⟩
    have hres_l1 := pair_le_res_fan (hres (n + k)) hwp1
    have hres_l2 := pair_le_res_fan (hres (n + k)) hwp2
    have hAw := roCone_mem_ro hres_w
    have hAw_sub1 := roCone_sub_roEmbedFn (S.emb n k) hpar0 (by rwa [← hres_e])
    have hAw_sub2 := roCone_mono hres_l2
    by_cases hδu : δ ∈ dom u
    · have hδu' : δ ∈ dom u' := hdom_e.mpr hδu
      have hδw : δ ∈ dom wu := ((S'.iters (n + k)).le_iff.mp hwp1).2.2.2.2.2.1 hδu'
      have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
        (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
      have heu' := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu').sub
        (pair_apply_mem (mem_pool.mp hu').fn hδu'))).2
      have hew := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hwu).sub
        (pair_apply_mem (mem_pool.mp hwu).fn hδw))).2
      obtain ⟨idx0, hidx0, ξ0, hξ0, heq0⟩ := ZFSet.mem_prod.mp heu
      obtain ⟨idxw, hidxw, ξw, hξw, heqw⟩ := ZFSet.mem_prod.mp hew
      let st0 := apply m idx0; let stw := apply m idxw
      let τ0 := laverToNicePool P0 (apply (X n) (apply u δ))
      let τw := laverToNicePool P1 (apply (X (n + k)) (apply wu δ))
      have hτ0_m := laverToNicePool_mem_nicePool P0
        ((mem_laverNiceB (normPoset P0).P_mem).mp (apply_mem_codomain (L n).indexes.1 heu)).1
      have hτw_m := laverToNicePool_mem_nicePool P1
        ((mem_laverNiceB (normPoset P1).P_mem).mp (apply_mem_codomain (L (n + k)).indexes.1 hew)).1
      have hst_sub : st0 ⊆ stw := by
        obtain ⟨G1, hG1, hgw⟩ := exists_generic s.middle P1 hres_w
        have hGn1 := normFilter_generic hG1
        have hGn0 := normFilter_generic ((S.emb n k).preimage_isGeneric hG1)
        have hpt1 := ((S'.iters (n + k)).le_iff.mp hwp1).2.2.2.2.2.2 δ hδu'
        have hsub_u := ((L (n + k)).row_iff (mem_normDom.mpr ⟨_, hres_w, rfl⟩) hew heu').mp
          ((htest_iff (n + k) d hd _ (mem_pool.mpr ((mem_pool.mp hwu).cut
            (S.iters (n + k)).mem)) _ hew _ heu').mp hpt1) _ hGn1 ⟨_, hgw, rfl⟩
        have heq_val := hval_emb n k a ha u hu hp hδu a' u' hpe G1 hG1
        have hc0 := (good_iff (normPoset_one P0) (L n).fan ((L n).numbering.stem_at idx0)
          ((L n).name (by rwa [← heq0]))).mp ((L n).indexes.2.1 idx0 hidx0 ξ0 hξ0) _ hGn0
        have hcw := (good_iff (normPoset_one P1) (L (n + k)).fan
          ((L (n + k)).numbering.stem_at idxw)
          ((L (n + k)).name (by rwa [← heqw]))).mp
          ((L (n + k)).indexes.2.1 idxw hidxw ξw hξw) _ hGn1
        rw [← heq0] at hc0; rw [← heqw] at hcw
        have hW01 : (s.middle.extend (normPoset P0) hGn0).carrier ⊆
            (s.middle.extend (normPoset P1) hGn1).carrier := by
          rw [genericExtension_normFilter_eq ((S.emb n k).preimage_isGeneric hG1),
            genericExtension_normFilter_eq hG1]
          exact fun x ⟨σ, hσm, hσn, hσv⟩ ↦
            ⟨(S.emb n k).mapName σ, (S.emb n k).mapName_mem hσm,
              (S.emb n k).isName_mapName hσn, by rw [(S.emb n k).val_mapName hσn, hσv]⟩
        exact fan_stem_mono (((L (n + k)).fan.system hGn1).mem_poset.mp hcw.1).1
          (by have hT0 := (((L n).fan.system hGn0).mem_poset.mp hc0.1).1
              exact ⟨hW01 hT0.1, hT0.2.1, hT0.2.2⟩)
          hcw.2 ⟨hc0.2.1, hc0.2.2.1, fun t ht hst ↦ by
            have hlab := hc0.2.2.2 t ht hst
            have hG1r := (ro_generic_of hG1).1
            have hpre_eq := roCompleteEmbed_preimage_roFilter (S.emb n k) hG1
            have hT0 := (((L n).fan.system hGn0).mem_poset.mp hc0.1).1
            have htf : t ∈ finSeqs ZFSet.omega.{u} := hT0.2.1 ht
            have hlab_p := (mem_powersetIn omega_mem).mp
              (((L n).fan.filters _ hGn0 t htf).sub hlab)
            have hlm : CreatureQSet.lab (val (normFilter P0 ((S.emb n k).preimage G1))
                (apply (X n) (apply u δ))) t ∈
                powersetIn (s.middle.extend R0
                  ((roCompleteEmbed (S.emb n k)).preimage_isGeneric hG1r)).carrier
                  ZFSet.omega.{u} :=
              (mem_powersetIn omega_mem).mpr ⟨by
                have hce_eq : (s.middle.extend R0
                    ((roCompleteEmbed (S.emb n k)).preimage_isGeneric hG1r)).carrier =
                    (s.middle.extend (normPoset P0) hGn0).carrier := by
                  have aux : ∀ {F1 F2 : Set ZFSet.{u}} (h1 : IsGeneric R0 F1)
                      (h2 : IsGeneric R0 F2), F1 = F2 →
                      (s.middle.extend R0 h1).carrier = (s.middle.extend R0 h2).carrier := by
                    rintro _ _ _ _ rfl; rfl
                  exact (aux _ _ hpre_eq).trans
                    ((ro_generic_of ((S.emb n k).preimage_isGeneric hG1)).2.trans
                      (genericExtension_normFilter_eq ((S.emb n k).preimage_isGeneric hG1)).symm)
                rw [hce_eq]; exact hlab_p.1, hlab_p.2⟩
            have htr_f := (hext n k (roFilter P1 G1) hG1r t htf _ hlm).mp
            rw [hpre_eq, ← hU_eq n _ ((S.emb n k).preimage_isGeneric hG1)] at htr_f
            rw [← hU_eq (n + k) G1 hG1] at htr_f
            exact htr_f hlab⟩ (heq_val ▸ hsub_u)
      let z0 := ZFSet.pair (roCone P0 (ZFSet.pair a (restrict u δ))) (ZFSet.pair st0 τ0)
      let zw := ZFSet.pair (roCone P1 (ZFSet.pair d (restrict wu δ))) (ZFSet.pair stw τw)
      have hz0_Q : z0 ∈ (Q n).P := mem_fanCarrier.mpr
        ⟨_, roCone_mem_ro hpar0, st0, (L n).numbering.stem_at idx0, τ0, hτ0_m, rfl,
          forced_fanCond (hUn := hUn n) (hp := roCone_mem_ro hpar0)
            (hs := (L n).numbering.stem_at idx0) (hτ := hτ0_m) fun Hr hHr _ ↦
              ⟨hfam n Hr hHr, fanCond_of_norm_to_ro (L n) (hUn n) (hfam n) (hU_eq n)
                hidx0 hξ0 heq0 rfl hHr⟩⟩
      have hzw_Q : zw ∈ (Q (n + k)).P := mem_fanCarrier.mpr
        ⟨_, hAw, stw, (L (n + k)).numbering.stem_at idxw, τw, hτw_m, rfl,
          forced_fanCond (hUn := hUn (n + k)) (hp := hAw)
            (hs := (L (n + k)).numbering.stem_at idxw) (hτ := hτw_m) fun Hr hHr _ ↦
              ⟨hfam (n + k) Hr hHr, fanCond_of_norm_to_ro (L (n + k)) (hUn (n + k)) (hfam (n + k))
                (hU_eq (n + k)) hidxw hξw heqw rfl hHr⟩⟩
      have hz0_raw : z0 ∈ raw0 := by
        dsimp only [raw0, rawFanMap]
        exact ZFSet.mem_sep.mpr ⟨hz0_Q, a, ha, u, hu, rfl, _, roCone_mem_ro hpar0, fun _ h ↦ h,
          st0, (L n).numbering.stem_at idx0, τ0, hτ0_m, rfl, fun _ ↦
            ⟨by rw [heq0, Capture.Trace.unpack_pair],
             (forced_fanSub_iff (hq := roCone_mem_ro hpar0) (hσ := hτ0_m) (hτ := hτ0_m)).mpr
               fun _ _ _ _ h ↦ h⟩⟩
      have hzw_le1 : (Q (n + k)).Le zw (apply embQ.fn z0) := by
        have happ_e : apply embQ.fn z0 =
            ZFSet.pair (apply e_ro.fn (roCone P0 (ZFSet.pair a (restrict u δ))))
              (ZFSet.pair st0 (mapNiceName e_ro τ0)) :=
          fanEmbedFn_apply e_ro embQ hembQ_fn hz0_Q
        rw [happ_e]
        exact fanProd_le_iff.mpr ⟨hzw_Q, happ_e ▸ embQ.apply_mem_P hz0_Q,
          _, hAw, stw, (L (n + k)).numbering.stem_at idxw, τw, hτw_m,
          _, e_ro.apply_mem_P (roCone_mem_ro hpar0), st0, (L n).numbering.stem_at idx0,
          mapNiceName e_ro τ0, mapNiceName_mem e_ro (name_of_mem_nicePool hτ0_m).mem,
          rfl, rfl, roPoset_le.mpr ⟨hAw, e_ro.apply_mem_P (roCone_mem_ro hpar0), by
            rw [apply_roCompleteEmbed_eq_roEmbedFn (S.emb n k) (roCone_mem_ro hpar0)]
            exact hAw_sub1⟩,
          hst_sub, (forced_fanSub_iff (hq := hAw) (hσ := hτw_m)
            (hτ := mapNiceName_mem e_ro (name_of_mem_nicePool hτ0_m).mem)).mpr
            fun Hr hHr hAH ↦ by
              obtain ⟨hG1, hHrF, _⟩ := roPreFilter_generic hHr
              let G1 := roPreFilter P1 Hr
              have hpre : ZFSet.pair d (restrict wu δ) ∈ G1 := by
                have := show ZFSet.pair d (restrict wu δ) ∈ roPreFilter P1 Hr from
                ⟨hres_w, hAH⟩
                rwa [← hHrF, roPreFilter_roFilter_eq hG1] at this
              have hpt1 := ((S'.iters (n + k)).le_iff.mp hwp1).2.2.2.2.2.2 δ hδu'
              rw [← hHrF, ← hval_emb_ro a u hp hδu a' u' hpe G1 hG1,
                val_laverToNicePool P1 hG1 (apply_mem_codomain (L (n + k)).indexes.1 hew),
                val_laverToNicePool P1 hG1 (apply_mem_codomain (L (n + k)).indexes.1 heu')]
              exact ((L (n + k)).row_iff (mem_normDom.mpr ⟨_, hres_w, rfl⟩) hew heu').mp
                ((htest_iff (n + k) d hd _ (mem_pool.mpr ((mem_pool.mp hwu).cut
                  (S.iters (n + k)).mem)) _ hew _ heu').mp hpt1) _ (normFilter_generic hG1)
                ⟨_, hpre, rfl⟩⟩
      have hzw_raw1 : zw ∈ raw1 := by
        dsimp only [raw1, rawFanMap]
        refine ZFSet.mem_sep.mpr ⟨hzw_Q, b, hb, v, hv, rfl, _, hAw, hAw_sub2,
          stw, (L (n + k)).numbering.stem_at idxw, τw, hτw_m, rfl, fun hδv ↦ ?_⟩
        have hev := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hv).sub
          (pair_apply_mem (mem_pool.mp hv).fn hδv))).2
        obtain ⟨idxv, hidxv, ξv, hξv, heqv⟩ := ZFSet.mem_prod.mp hev
        have hpt2 := ((S'.iters (n + k)).le_iff.mp hwp2).2.2.2.2.2.2 δ hδv
        refine ⟨?_, (forced_fanSub_iff (hq := hAw) (hσ := hτw_m)
          (hτ := laverToNicePool_mem_nicePool P1
            ((mem_laverNiceB (normPoset P1).P_mem).mp
              (apply_mem_codomain (L (n + k)).indexes.1 hev)).1)).mpr fun Hr hHr hAH ↦ ?_⟩
        · obtain ⟨G1, hG1, hgw⟩ := exists_generic s.middle P1 hres_w
          have hGn1 := normFilter_generic hG1
          have hsub_v := ((L (n + k)).row_iff (mem_normDom.mpr ⟨_, hres_w, rfl⟩) hew hev).mp
            ((htest_iff (n + k) d hd _ (mem_pool.mpr ((mem_pool.mp hwu).cut
              (S.iters (n + k)).mem)) _ hew _ hev).mp hpt2) _ hGn1 ⟨_, hgw, rfl⟩
          have hcw := (good_iff (normPoset_one P1) (L (n + k)).fan
            ((L (n + k)).numbering.stem_at idxw)
            ((L (n + k)).name (by rwa [← heqw]))).mp
            ((L (n + k)).indexes.2.1 idxw hidxw ξw hξw) _ hGn1
          have hcv := (good_iff (normPoset_one P1) (L (n + k)).fan
            ((L (n + k)).numbering.stem_at idxv)
            ((L (n + k)).name (by rwa [← heqv]))).mp
            ((L (n + k)).indexes.2.1 idxv hidxv ξv hξv) _ hGn1
          rw [← heqw] at hcw; rw [← heqv] at hcv
          rw [heqv, Capture.Trace.unpack_pair]
          exact fan_stem_mono (((L (n + k)).fan.system hGn1).mem_poset.mp hcw.1).1
            (((L (n + k)).fan.system hGn1).mem_poset.mp hcv.1).1 hcw.2 hcv.2 hsub_v
        · obtain ⟨hG1, hHrF, _⟩ := roPreFilter_generic hHr
          let G1 := roPreFilter P1 Hr
          have hpre : ZFSet.pair d (restrict wu δ) ∈ G1 := by
            have := show ZFSet.pair d (restrict wu δ) ∈ roPreFilter P1 Hr from
                ⟨hres_w, hAH⟩
            rwa [← hHrF, roPreFilter_roFilter_eq hG1] at this
          rw [← hHrF, val_laverToNicePool P1 hG1 (apply_mem_codomain (L (n + k)).indexes.1 hew),
            val_laverToNicePool P1 hG1 (apply_mem_codomain (L (n + k)).indexes.1 hev)]
          exact ((L (n + k)).row_iff (mem_normDom.mpr ⟨_, hres_w, rfl⟩) hew hev).mp
            ((htest_iff (n + k) d hd _ (mem_pool.mpr ((mem_pool.mp hwu).cut
              (S.iters (n + k)).mem)) _ hew _ hev).mp hpt2) _ (normFilter_generic hG1)
            ⟨_, hpre, rfl⟩
      exact ⟨z0, mem_roClose_of_mem hz0_Q hz0_raw, zw, mem_roClose_of_mem hzw_Q hzw_raw1,
        zw, hzw_Q, hzw_le1, (Q (n + k)).le_refl zw hzw_Q⟩
    · let z0 := ZFSet.pair (roCone P0 (ZFSet.pair a (restrict u δ)))
        (ZFSet.pair ∅ (fullTreeName R0))
      have hz0_Q : z0 ∈ (Q n).P := mem_fanCarrier.mpr
        ⟨_, roCone_mem_ro hpar0, ∅, empty_mem_finSeqs_omega,
          fullTreeName R0, fullTreeName_mem R0, rfl,
          forced_fanCond (hUn := hUn n) (hp := roCone_mem_ro hpar0)
            (hs := empty_mem_finSeqs_omega) (hτ := fullTreeName_mem R0) fun Hr hHr _ ↦
              ⟨hfam n Hr hHr, by
                rw [val_fullTreeName hHr]
                exact (familySystem ((hUn n).value hHr) (hfam n Hr hHr)).poset.one_mem_P,
               by rw [val_fullTreeName hHr]
                  exact (familySystem ((hUn n).value hHr) (hfam n Hr hHr)).stem_full⟩⟩
      have hz0_raw : z0 ∈ raw0 := by
        dsimp only [raw0, rawFanMap]
        exact ZFSet.mem_sep.mpr ⟨hz0_Q, a, ha, u, hu, rfl, _, roCone_mem_ro hpar0, fun _ h ↦ h,
          ∅, empty_mem_finSeqs_omega, fullTreeName R0, fullTreeName_mem R0, rfl,
          fun h ↦ (hδu h).elim⟩
      have hzw_ch : ∃ stw τw, stw ∈ finSeqs ZFSet.omega.{u} ∧ τw ∈ nicePool R1 ∧
          ZFSet.pair (roCone P1 (ZFSet.pair d (restrict wu δ))) (ZFSet.pair stw τw) ∈ raw1 := by
        by_cases hδv : δ ∈ dom v
        · have hδw : δ ∈ dom wu := ((S'.iters (n + k)).le_iff.mp hwp2).2.2.2.2.2.1 hδv
          have hev := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hv).sub
            (pair_apply_mem (mem_pool.mp hv).fn hδv))).2
          have hew := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hwu).sub
            (pair_apply_mem (mem_pool.mp hwu).fn hδw))).2
          obtain ⟨idxw, hidxw, ξw, hξw, heqw⟩ := ZFSet.mem_prod.mp hew
          obtain ⟨idxv, hidxv, ξv, hξv, heqv⟩ := ZFSet.mem_prod.mp hev
          let τw := laverToNicePool P1 (apply (X (n + k)) (apply wu δ))
          have hτw_m := laverToNicePool_mem_nicePool P1
            ((mem_laverNiceB (normPoset P1).P_mem).mp
              (apply_mem_codomain (L (n + k)).indexes.1 hew)).1
          have hpt2 := ((S'.iters (n + k)).le_iff.mp hwp2).2.2.2.2.2.2 δ hδv
          refine ⟨apply m idxw, τw, (L (n + k)).numbering.stem_at idxw, hτw_m, ?_⟩
          dsimp only [raw1, rawFanMap]
          refine ZFSet.mem_sep.mpr ⟨mem_fanCarrier.mpr
            ⟨_, hAw, _, (L (n + k)).numbering.stem_at idxw,
            τw, hτw_m, rfl, forced_fanCond (hUn := hUn (n + k)) (hp := hAw)
              (hs := (L (n + k)).numbering.stem_at idxw) (hτ := hτw_m) fun Hr hHr _ ↦
                ⟨hfam (n + k) Hr hHr, fanCond_of_norm_to_ro (L (n + k)) (hUn (n + k))
                  (hfam (n + k)) (hU_eq (n + k)) hidxw hξw heqw rfl hHr⟩⟩,
            b, hb, v, hv, rfl, _, hAw, hAw_sub2,
            _, (L (n + k)).numbering.stem_at idxw, τw, hτw_m, rfl, fun _ ↦ ⟨?_, ?_⟩⟩
          · obtain ⟨G1, hG1, hgw⟩ := exists_generic s.middle P1 hres_w
            have hGn1 := normFilter_generic hG1
            have hsub_v := ((L (n + k)).row_iff (mem_normDom.mpr ⟨_, hres_w, rfl⟩) hew hev).mp
              ((htest_iff (n + k) d hd _ (mem_pool.mpr ((mem_pool.mp hwu).cut
                (S.iters (n + k)).mem)) _ hew _ hev).mp hpt2) _ hGn1 ⟨_, hgw, rfl⟩
            have hcw := (good_iff (normPoset_one P1) (L (n + k)).fan
              ((L (n + k)).numbering.stem_at idxw)
              ((L (n + k)).name (by rwa [← heqw]))).mp
              ((L (n + k)).indexes.2.1 idxw hidxw ξw hξw) _ hGn1
            have hcv := (good_iff (normPoset_one P1) (L (n + k)).fan
              ((L (n + k)).numbering.stem_at idxv)
              ((L (n + k)).name (by rwa [← heqv]))).mp
              ((L (n + k)).indexes.2.1 idxv hidxv ξv hξv) _ hGn1
            rw [← heqw] at hcw; rw [← heqv] at hcv
            rw [heqv, Capture.Trace.unpack_pair]
            exact fan_stem_mono (((L (n + k)).fan.system hGn1).mem_poset.mp hcw.1).1
              (((L (n + k)).fan.system hGn1).mem_poset.mp hcv.1).1 hcw.2 hcv.2 hsub_v
          · refine (forced_fanSub_iff (hq := hAw) (hσ := hτw_m)
              (hτ := laverToNicePool_mem_nicePool P1
                ((mem_laverNiceB (normPoset P1).P_mem).mp
                  (apply_mem_codomain (L (n + k)).indexes.1 hev)).1)).mpr fun Hr hHr hAH ↦ ?_
            obtain ⟨hG1, hHrF, _⟩ := roPreFilter_generic hHr
            let G1 := roPreFilter P1 Hr
            have hpre : ZFSet.pair d (restrict wu δ) ∈ G1 := by
              have := show ZFSet.pair d (restrict wu δ) ∈ roPreFilter P1 Hr from
                ⟨hres_w, hAH⟩
              rwa [← hHrF, roPreFilter_roFilter_eq hG1] at this
            rw [← hHrF, val_laverToNicePool P1 hG1 (apply_mem_codomain (L (n + k)).indexes.1 hew),
              val_laverToNicePool P1 hG1 (apply_mem_codomain (L (n + k)).indexes.1 hev)]
            exact ((L (n + k)).row_iff (mem_normDom.mpr ⟨_, hres_w, rfl⟩) hew hev).mp
              ((htest_iff (n + k) d hd _ (mem_pool.mpr ((mem_pool.mp hwu).cut
                (S.iters (n + k)).mem)) _ hew _ hev).mp hpt2) _ (normFilter_generic hG1)
              ⟨_, hpre, rfl⟩
        · refine ⟨∅, fullTreeName R1, empty_mem_finSeqs_omega, fullTreeName_mem R1, ?_⟩
          dsimp only [raw1, rawFanMap]
          refine ZFSet.mem_sep.mpr ⟨mem_fanCarrier.mpr ⟨_, hAw, ∅, empty_mem_finSeqs_omega,
            fullTreeName R1, fullTreeName_mem R1, rfl,
            forced_fanCond (hUn := hUn (n + k)) (hp := hAw) (hs := empty_mem_finSeqs_omega)
              (hτ := fullTreeName_mem R1) fun Hr hHr _ ↦
                ⟨hfam (n + k) Hr hHr, by
                  rw [val_fullTreeName hHr]
                  exact (familySystem ((hUn (n + k)).value hHr)
                    (hfam (n + k) Hr hHr)).poset.one_mem_P,
                 by rw [val_fullTreeName hHr]
                    exact (familySystem ((hUn (n + k)).value hHr)
                      (hfam (n + k) Hr hHr)).stem_full⟩⟩,
            b, hb, v, hv, rfl, _, hAw, hAw_sub2, ∅, empty_mem_finSeqs_omega,
            fullTreeName R1, fullTreeName_mem R1, rfl, fun h ↦ (hδv h).elim⟩
      obtain ⟨stw, τw, hstw, hτw_m, hzw_raw1⟩ := hzw_ch
      let zw := ZFSet.pair (roCone P1 (ZFSet.pair d (restrict wu δ))) (ZFSet.pair stw τw)
      have hzw_Q := ZFSet.sep_subset (by dsimp only [raw1, rawFanMap] at hzw_raw1; exact hzw_raw1)
      have hzw_le1 : (Q (n + k)).Le zw (apply embQ.fn z0) := by
        have happ_e : apply embQ.fn z0 =
            ZFSet.pair (apply e_ro.fn (roCone P0 (ZFSet.pair a (restrict u δ))))
              (ZFSet.pair ∅ (fullTreeName R1)) := by
          rw [fanEmbedFn_apply e_ro embQ hembQ_fn hz0_Q, mapNiceName_fullTreeName e_ro]
        rw [happ_e]
        exact fanProd_le_iff.mpr ⟨hzw_Q, happ_e ▸ embQ.apply_mem_P hz0_Q,
          _, hAw, stw, hstw, τw, hτw_m,
          _, e_ro.apply_mem_P (roCone_mem_ro hpar0), ∅, empty_mem_finSeqs_omega,
          fullTreeName R1, fullTreeName_mem R1, rfl, rfl,
          roPoset_le.mpr ⟨hAw, e_ro.apply_mem_P (roCone_mem_ro hpar0), by
            rw [apply_roCompleteEmbed_eq_roEmbedFn (S.emb n k) (roCone_mem_ro hpar0)]
            exact hAw_sub1⟩,
          fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
          (forced_fanSub_iff (hq := hAw) (hσ := hτw_m) (hτ := fullTreeName_mem R1)).mpr
            fun _ hHr _ ↦ by rw [val_fullTreeName hHr]; exact val_nicePool_sub hHr hτw_m⟩
      exact ⟨z0, mem_roClose_of_mem hz0_Q hz0_raw, zw, mem_roClose_of_mem hzw_Q hzw_raw1,
        zw, hzw_Q, hzw_le1, (Q (n + k)).le_refl zw hzw_Q⟩

/-! ### 2. `towerRO_case1_fan_step` -/

set_option linter.longDeclaration false in
/-- Transport `TowerRO S` to `TowerRO S'` across a Laver-fan (`L`) successor step
`δ → insert δ δ`, reusing `IndExtFan.fanProd_roMap_of_table`,
`IndExtTreeIso.roIso_hforget_comm`, `ForcingOrderIso.readTableTower_of_iso`, and
`CaptureTheta.ReadTableTower.fan_step_of_ultra`. -/
@[nolint defsWithUnderscore]
def towerRO_case1_fan_step
    {S : RemapStageData s c P_tag δ}
    (S' : RemapStageData s c P_tag (insert δ δ))
    (R : TowerRO S)
    {m : ZFSet.{u}} {U U_ro X : ℕ → ZFSet.{u}}
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ n, restrict (S'.books n) δ = restrict (S.books n) δ)
    (L : ∀ n, CaptureIteration.Table (normPoset (S.iters n).poset) m (U n) (X n) true)
    (hUn : ∀ n, Name (roPoset (S.iters n).poset) (U_ro n))
    (hfam : ∀ n, ∀ G, ∀ hG : IsGeneric (roPoset (S.iters n).poset) G,
      IsFamily (s.middle.extend (roPoset (S.iters n).poset) hG).carrier (val G (U_ro n)))
    (hU_eq : ∀ n, ∀ G, ∀ _hG : IsGeneric (S.iters n).poset G,
      val (normFilter (S.iters n).poset G) (U n) = val (roFilter (S.iters n).poset G) (U_ro n))
    (hLim : ∀ n, ∀ G, ∀ hG : IsGeneric (roPoset (S.iters n).poset) G, ∀ k : ℕ,
      CaptureRank.Limits (familySystem ((hUn n).value hG) (hfam n G hG)) c.X (zfNat k))
    (hnonpos_g : ∀ n k, ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁,
        projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (iterZName S (n + k)))
        ∀ C' D', C' ∈ (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier →
          HasEval (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X
            (zfNat k) C' D' →
          ¬ Positive (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X
            (zfNat k) D' →
          ¬ evalCodeOn (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier k C' y)
    (htr : ∀ n k, 0 < k → ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁,
        projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (iterZName S (n + k)))
        LargeTransfer (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier
          (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier
          (familySystem ((hUn n).value hG₀) (hfam n G₀ hG₀))
          (familySystem ((hUn (n + k)).value hG₁) (hfam (n + k) G₁ hG₁))
          c.X y k)
    (hext : ∀ n k, ∀ G, ∀ hG : IsGeneric (roPoset (S.iters (n + k)).poset) G,
      ∀ t ∈ finSeqs ZFSet.omega.{u},
      ∀ A ∈ powersetIn
        (s.middle.extend (roPoset (S.iters n).poset)
          ((roCompleteEmbed (S.emb n k)).preimage_isGeneric hG)).carrier
        ZFSet.omega.{u},
        A ∈ fanAt (val ((roCompleteEmbed (S.emb n k)).preimage G) (U_ro n)) t ↔
        A ∈ fanAt (val G (U_ro (n + k))) t)
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (X n) true)
    (hemb_fst : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
      ZFSet.pair a u ∈ (S'.iters n).poset.P →
      ∃ a' u',
        apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' ∧
        ZFSet.pair a' (restrict u' δ) = apply (S.emb n k).fn (ZFSet.pair a (restrict u δ)) ∧
        (δ ∈ dom u' ↔ δ ∈ dom u))
    (hval_emb : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
      ZFSet.pair a u ∈ (S'.iters n).poset.P → δ ∈ dom u →
      ∀ a' u', apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' →
      ∀ G, ∀ _hG : IsGeneric (S.iters (n + k)).poset G,
        val (normFilter (S.iters (n + k)).poset G) (apply (X (n + k)) (apply u' δ)) =
        val (normFilter (S.iters n).poset ((S.emb n k).preimage G))
          (apply (X n) (apply u δ))) :
    TowerRO S' :=
  let T_base := R.toReadTableTower
  let Q := fun n ↦ fanProdPoset (roPoset (S.iters n).poset) (U_ro n) (hUn n) (hfam n)
  let hse_eq : ∀ n k, strongCompleteEmbed T_base.toStrongThetaTower n k =
      roCompleteEmbed (S.emb n k) := fun n k ↦ by
    have hfn : (strongCompleteEmbed T_base.toStrongThetaTower n k).fn =
        (roCompleteEmbed (S.emb n k)).fn := ZFSet.ext fun z ↦ by
      constructor
      · intro hz
        obtain ⟨A, hA, B, hB, rfl, hcase⟩ := ZFSet.mem_pairSep.mp hz
        refine Filling.pair_mem_pairSep.mpr ⟨hA, hB, ?_⟩
        rcases hcase with ⟨rfl, rfl⟩ | ⟨_, rfl⟩
        · have h1 := (roCompleteEmbed (S.emb n k)).map_one
          change apply (roCompleteEmbed (S.emb n k)).fn (T_base.order n).one =
            (T_base.order (n + k)).one at h1
          rw [apply_roCompleteEmbed_eq_roEmbedFn (S.emb n k) hA,
            roEmbedFn_eq_roEmbedRaw (S.emb n k) hA] at h1
          exact h1.symm
        · exact roEmbedFn_eq_roEmbedRaw (S.emb n k) hA
      · intro hz
        obtain ⟨A, hA, B, hB, rfl, rfl⟩ := ZFSet.mem_pairSep.mp hz
        refine Filling.pair_mem_pairSep.mpr ⟨hA, hB, ?_⟩
        by_cases h1 : A = (roPoset (S.iters n).poset).one
        · refine .inl ⟨h1, ?_⟩
          have hm := (roCompleteEmbed (S.emb n k)).map_one
          change apply (roCompleteEmbed (S.emb n k)).fn (roPoset (S.iters n).poset).one =
            (roPoset (S.iters (n + k)).poset).one at hm
          have hA1 : A ∈ (roPoset (S.iters n).poset).P := hA
          rw [← roEmbedFn_eq_roEmbedRaw (S.emb n k) hA1,
            ← apply_roCompleteEmbed_eq_roEmbedFn (S.emb n k) hA1, h1]
          exact hm
        · exact .inr ⟨h1, (roEmbedFn_eq_roEmbedRaw (S.emb n k) hA).symm⟩
    have heq : ∀ {P0 P1 : ForcingPoset s.middle.carrier}
        (e1 e2 : CompleteEmbedding P0 P1), e1.fn = e2.fn → e1 = e2 := by
      rintro _ _ ⟨_, _, _, _, _, _, _⟩ ⟨_, _, _, _, _, _, _⟩ h
      dsimp only at h; subst h; rfl
    exact heq (strongCompleteEmbed T_base.toStrongThetaTower n k) (roCompleteEmbed (S.emb n k)) hfn
  let hext' : ∀ n k, ∀ G, ∀ hG : IsGeneric (T_base.order (n + k)) G,
      ∀ t ∈ finSeqs ZFSet.omega.{u},
      ∀ A ∈ powersetIn
        (s.middle.extend (T_base.order n)
          ((strongCompleteEmbed T_base.toStrongThetaTower n k).preimage_isGeneric hG)).carrier
        ZFSet.omega.{u},
        A ∈ fanAt (val ((strongCompleteEmbed T_base.toStrongThetaTower n k).preimage G)
          (U_ro n)) t ↔
        A ∈ fanAt (val G (U_ro (n + k))) t := by
    intro n k G hG t ht A hA
    rw [hse_eq n k] at hA ⊢; exact hext n k G hG t ht A hA
  let T_fan := T_base.fan_step_of_ultra U_ro hUn hfam hext' hLim
    (fun n _ hH ↦ iterZName_mem_tuples S n hH) hnonpos_g htr
  let f_spec := fun n ↦
    fanProd_roMap_of_table S' n m (U n) (U_ro n) (X n) hδ (hres n) (L n) (hUn n) (hfam n)
      (hU_eq n) (htest_iff n)
  let f := fun n ↦ Classical.choose (f_spec n)
  have hf_all := fun n ↦ Classical.choose_spec (f_spec n)
  let e : ∀ n, ForcingOrderIso (T_fan.order n) (roPoset (S'.iters n).poset) := fun n ↦
    (roIso_of_dense_roMap (hf_all n).1 (hf_all n).2.1 (hf_all n).2.2.1
      (hf_all n).2.2.2.1 (hf_all n).2.2.2.2.1).symm
  let embQ : ∀ n k, CompleteEmbedding (Q n) (Q (n + k)) := fun n k ↦
    Classical.choose (fanProd_complete_embed_spec
      (strongCompleteEmbed T_base.toStrongThetaTower n k)
      (hUP := hUn n) (hUQ := hUn (n + k)) (hfP := hfam n) (hfQ := hfam (n + k)) (hext' n k))
  let hembQ : ∀ n k, (embQ n k).fn =
      fanEmbedFn (strongCompleteEmbed T_base.toStrongThetaTower n k) (U_ro n) (U_ro (n + k)) :=
    fun n k ↦ Classical.choose_spec
      (fanProd_complete_embed_spec (strongCompleteEmbed T_base.toStrongThetaTower n k)
        (hUP := hUn n) (hUQ := hUn (n + k)) (hfP := hfam n) (hfQ := hfam (n + k)) (hext' n k))
  let T_out := ForcingOrderIso.readTableTower_of_iso T_fan
    (fun n ↦ roPoset (S'.iters n).poset)
    (fun n k ↦ roProjGraph (S'.emb n k))
    (fun n k ↦ hasProjection_roProj (S'.emb n k))
    e
    (fun n k A hA ↦ roIso_hforget_comm (S'.emb n k) (embQ n k)
      (hf_all n).1 (hf_all n).2.1 (hf_all n).2.2.1 (hf_all n).2.2.2.1 (hf_all n).2.2.2.2.1
      (hf_all (n + k)).1 (hf_all (n + k)).2.1 (hf_all (n + k)).2.2.1
      (hf_all (n + k)).2.2.2.1 (hf_all (n + k)).2.2.2.2.1
      (fun p hp q hq ↦ by
        have hiff := fanProd_roMap_compat S' hδ hres L hUn hfam hU_eq hext htest_iff hemb_fst
          hval_emb n k (embQ n k)
          ((hembQ n k).trans
            (congrArg (fun x ↦ fanEmbedFn x (U_ro n) (U_ro (n + k))) (hse_eq n k)))
          p hp q hq
        refine Iff.trans ?_ hiff
        refine exists_congr fun a ↦
          ⟨fun ⟨ha, b, hb, hc⟩ ↦ ?_, fun ⟨ha, b, hb, hc⟩ ↦ ?_⟩
        · have haQ := (mem_roCarrier.mp (apply_mem_codomain (hf_all n).2.1 hp)).2.1 ha
          have hbQ := (mem_roCarrier.mp (apply_mem_codomain (hf_all (n + k)).2.1 hq)).2.1 hb
          exact ⟨((hf_all n).2.2.2.2.2 p hp a haQ).mp ha, b,
            ((hf_all (n + k)).2.2.2.2.2 q hq b hbQ).mp hb, hc⟩
        · have haQ := (mem_roClose.mp ha).1
          have hbQ := (mem_roClose.mp hb).1
          exact ⟨((hf_all n).2.2.2.2.2 p hp a haQ).mpr ha, b,
            ((hf_all (n + k)).2.2.2.2.2 q hq b hbQ).mpr hb, hc⟩)
      A hA)
  have hzv : ∀ n (H : Set ZFSet.{u}) (hH : IsGeneric (roPoset (S'.iters n).poset) H),
      val H (T_out.z_name n) = val H (iterZName S' n) := fun n H hH ↦ by
    let K_ro := (e n).toEmb.preimage H
    have hK_ro : IsGeneric (roPoset (Q n)) K_ro := (e n).toEmb.preimage_isGeneric hH
    obtain ⟨hK, hKF, -⟩ := roPreFilter_generic hK_ro
    let K := roPreFilter (Q n) K_ro
    obtain ⟨hG_H, hGHF, -⟩ := roPreFilter_generic hH
    let G_H := roPreFilter (S'.iters n).poset H
    obtain ⟨hG_res, -⟩ := pair_succ_proj_generic (S.iters n) (S'.iters n) (hres n) hG_H
    have hδM : δ ∈ s.middle.carrier := s.middle.model.trans s.base.sys.coords hδ
    have hF_eq : fanFst (roPoset (S.iters n).poset) K =
        roFilter (S.iters n).poset { p | p ∈ (S.iters n).poset.P ∧ p ∈ G_H } := by
      ext A; constructor
      · rintro ⟨hA, hs, hsf, hτ, hτf, htK⟩
        have hC : roCone (Q n) (ZFSet.pair A (ZFSet.pair hs hτ)) ∈ K_ro :=
          hKF ▸ ⟨roCone_mem_ro (hK.subset htK), _, htK, mem_roCone_self (hK.subset htK)⟩
        obtain ⟨_, p, hpG, hp_in⟩ := (hGHF ▸ hC.2 : _ ∈ roFilter (S'.iters n).poset G_H)
        have happ_inv := mem_roIso_inv_app (hf_all n).1 (hf_all n).2.1 (hf_all n).2.2.1
          (hf_all n).2.2.2.1 (hf_all n).2.2.2.2.1 hC.1
        have hfp_le : (roPoset (Q n)).Le (apply (f n) p)
            (roCone (Q n) (ZFSet.pair A (ZFSet.pair hs hτ))) := by
          change p ∈ apply (roIso_of_dense_roMap (hf_all n).1 (hf_all n).2.1
            (hf_all n).2.2.1 (hf_all n).2.2.2.1 (hf_all n).2.2.2.2.1).invEmb.fn _ at hp_in
          rw [happ_inv] at hp_in
          exact (ZFSet.mem_sep.mp hp_in).2
        obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hG_H.subset hpG)
        have hres_p : ZFSet.pair a (restrict u δ) ∈ (S.iters n).poset.P :=
          ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)⟩
        have hres_G : ZFSet.pair a (restrict u δ) ∈ G_H :=
          hG_H.upward hpG (ZFSet.pair_mem_prod.mpr ⟨ha,
            mem_pool.mpr (((mem_pool.mp hu).cut (S.iters n).mem).mono
              (fun _ h ↦ ZFSet.mem_insert_of_mem _ h))⟩)
            ((S'.iters n).le_iff.mpr ⟨ha, hu, ha,
              mem_pool.mpr (((mem_pool.mp hu).cut (S.iters n).mem).mono
                (fun _ h ↦ ZFSet.mem_insert_of_mem _ h)),
              (extraZeroLift s c n).le_refl a ha,
              (S'.iters n).extends_of_subset ha (mem_pool.mp hu)
                (((mem_pool.mp hu).cut (S.iters n).mem).mono
                  (fun _ h ↦ ZFSet.mem_insert_of_mem _ h))
                fun _ h ↦ (mem_restrict.mp h).1⟩)
        let D := ZFSet.sep (fun p' ↦ p' ∈ A ∨ ∀ b ∈ A, ¬ (S.iters n).poset.Compat p' b)
          (S.iters n).poset.P
        have hDm : D ∈ s.middle.carrier := by
          have _ : A ∈ s.middle.carrier := (mem_roCarrier.mp hA).1
          exact sep_mem_of_definable (by zfdef [compat_def (S.iters n).poset])
            (S.iters n).poset.P_mem
        obtain ⟨r, hrG, hrD⟩ := hG_res.meets_dense D hDm fun p' hp' ↦ by
          by_cases hc : ∃ b ∈ A, (S.iters n).poset.Compat p' b
          · obtain ⟨b, hbA, v, hv, hvp, hvb⟩ := hc
            exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, .inl (ro_down hA hbA hvb)⟩, hvp⟩
          · push Not at hc
            exact ⟨p', ZFSet.mem_sep.mpr ⟨hp', .inr hc⟩, (S.iters n).poset.le_refl p' hp'⟩
        rcases (ZFSet.mem_sep.mp hrD).2 with hrA | hno
        · exact ⟨hA, r, hrG, hrA⟩
        · exfalso
          obtain ⟨r', hr'G, hr'r, hr'res⟩ := hG_res.directed hrG ⟨hres_p, hres_G⟩
          obtain ⟨rp, hrpG, hrp_r, hrp_p⟩ := hG_H.directed hr'G.2 hpG
          obtain ⟨br, hbr, vr, hvr, rfl⟩ := ZFSet.mem_prod.mp (hG_H.subset hrpG)
          have hfp_r := ((hf_all n).2.2.1 _ (hG_H.subset hrpG) _ (hG_H.subset hpG) hrp_p).trans
            hfp_le
          obtain ⟨bs, hbsQ, hbs_raw⟩ :=
            (show ∃ z ∈ (Q n).P, z ∈ rawFanMap S' n m (U_ro n) (X n) (hUn n) (hfam n)
                (ZFSet.pair br vr) by
              by_cases hδv : δ ∈ dom vr
              · have hev := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hvr).sub
                  (pair_apply_mem (mem_pool.mp hvr).fn hδv))).2
                obtain ⟨idx, hidx, ξ, hξ, heq⟩ := ZFSet.mem_prod.mp hev
                have hpr : ZFSet.pair br (restrict vr δ) ∈ (S.iters n).poset.P :=
                  ZFSet.pair_mem_prod.mpr
                    ⟨hbr, mem_pool.mpr ((mem_pool.mp hvr).cut (S.iters n).mem)⟩
                have hτm := laverToNicePool_mem_nicePool (S.iters n).poset
                  ((mem_laverNiceB (normPoset (S.iters n).poset).P_mem).mp
                    (apply_mem_codomain (L n).indexes.1 hev)).1
                have hzQ : ZFSet.pair (roCone (S.iters n).poset (ZFSet.pair br (restrict vr δ)))
                    (ZFSet.pair (apply m idx) (laverToNicePool (S.iters n).poset
                      (apply (X n) (apply vr δ)))) ∈ (Q n).P :=
                  mem_fanCarrier.mpr
                    ⟨_, roCone_mem_ro hpr, _, (L n).numbering.stem_at idx, _, hτm,
                    rfl, forced_fanCond (hUn := hUn n) (hp := roCone_mem_ro hpr)
                      (hs := (L n).numbering.stem_at idx) (hτ := hτm) fun Hr hHr _ ↦
                        ⟨hfam n Hr hHr, fanCond_of_norm_to_ro (L n) (hUn n) (hfam n) (hU_eq n)
                          hidx hξ heq rfl hHr⟩⟩
                dsimp only [rawFanMap]
                exact ⟨_, hzQ, ZFSet.mem_sep.mpr
                  ⟨hzQ, br, hbr, vr, hvr, rfl, _, roCone_mem_ro hpr,
                  fun _ h ↦ h, _, (L n).numbering.stem_at idx, _, hτm, rfl, fun _ ↦
                    ⟨by rw [heq, Capture.Trace.unpack_pair],
                     (forced_fanSub_iff (hq := roCone_mem_ro hpr) (hσ := hτm) (hτ := hτm)).mpr
                       fun _ _ _ _ h ↦ h⟩⟩⟩
              · have hpr : ZFSet.pair br (restrict vr δ) ∈ (S.iters n).poset.P :=
                  ZFSet.pair_mem_prod.mpr
                    ⟨hbr, mem_pool.mpr ((mem_pool.mp hvr).cut (S.iters n).mem)⟩
                have hzQ : ZFSet.pair (roCone (S.iters n).poset (ZFSet.pair br (restrict vr δ)))
                    (ZFSet.pair ∅ (fullTreeName (roPoset (S.iters n).poset))) ∈ (Q n).P :=
                  mem_fanCarrier.mpr ⟨_, roCone_mem_ro hpr, ∅, empty_mem_finSeqs_omega,
                    _, fullTreeName_mem _, rfl,
                    forced_fanCond (hUn := hUn n) (hp := roCone_mem_ro hpr)
                      (hs := empty_mem_finSeqs_omega) (hτ := fullTreeName_mem _) fun Hr hHr _ ↦
                        ⟨hfam n Hr hHr, by
                          rw [val_fullTreeName hHr]
                          exact (familySystem ((hUn n).value hHr) (hfam n Hr hHr)).poset.one_mem_P,
                         by rw [val_fullTreeName hHr]
                            exact (familySystem ((hUn n).value hHr) (hfam n Hr hHr)).stem_full⟩⟩
                dsimp only [rawFanMap]
                exact ⟨_, hzQ, ZFSet.mem_sep.mpr
                  ⟨hzQ, br, hbr, vr, hvr, rfl, _, roCone_mem_ro hpr,
                  fun _ h ↦ h, ∅, empty_mem_finSeqs_omega, _, fullTreeName_mem _, rfl,
                  fun h ↦ (hδv h).elim⟩⟩)
          have hbs_f : bs ∈ apply (f n) (ZFSet.pair br vr) :=
            ((hf_all n).2.2.2.2.2 _ (hG_H.subset hrpG) bs hbsQ).mpr
              (mem_roClose_of_mem hbsQ hbs_raw)
          obtain ⟨wq, hwqQ, hwq_bs, hwq_At⟩ :=
            (mem_roElem.mp ((roPoset_le.mp hfp_r).2.2 hbs_f)).2 bs hbsQ ((Q n).le_refl bs hbsQ)
          obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, eq1, eq2, hBw_sub, _, _⟩ :=
            fanProd_le_iff.mp hwq_bs
          obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, eq1', eq2', hCv_A, _, _⟩ :=
            fanProd_le_iff.mp hwq_At
          obtain ⟨_, _, _, _, _, he, _, _, hsub_br, _, _, _, _, rfl, _⟩ :=
            ZFSet.mem_sep.mp (by dsimp only [rawFanMap] at hbs_raw; exact hbs_raw)
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          obtain ⟨heq_w1, _⟩ := ZFSet.pair_inj.mp (eq1.symm.trans eq1')
          obtain ⟨heq_w2, _⟩ := ZFSet.pair_inj.mp eq2
          obtain ⟨heq_a, _⟩ := ZFSet.pair_inj.mp eq2'
          rw [heq_w1] at hBw_sub; rw [← heq_w2] at hBw_sub; rw [← heq_a] at hCv_A
          obtain ⟨q0, hq0C⟩ := ro_nonempty hCv_A.mem_left
          have hq0P := (mem_roCarrier.mp hCv_A.mem_left).2.1 hq0C
          have hq0_res := hsub_br ((roPoset_le.mp hBw_sub).2.2 hq0C)
          obtain ⟨ar', har', ur', hur', rfl⟩ := ZFSet.mem_prod.mp (hG_res.subset hr'G)
          have hru' : restrict ur' δ = ur' := ZFSet.ext fun z ↦
            ⟨fun hz ↦ (mem_restrict.mp hz).1, fun hz ↦ by
              obtain ⟨l, w', rfl⟩ := (mem_pool.mp hur').fn.1 z hz
              exact mem_restrict.mpr ⟨hz, l,
                (mem_pool.mp hur').bound (mem_dom.mpr ⟨w', hz⟩), w', rfl⟩⟩
          have hres_rp := pair_le_res_fan (hres n) hrp_r
          rw [hru'] at hres_rp
          obtain ⟨v, hv, hvq0, hvr'⟩ := (mem_roElem.mp hq0_res).2 q0 hq0P
            ((S.iters n).poset.le_refl q0 hq0P)
          exact hno q0 ((roPoset_le.mp hCv_A).2.2 hq0C)
            ⟨v, hv, (hvr'.trans hres_rp).trans hr'r, hvq0⟩
      · intro hmem
        obtain ⟨hA, p, hpG, hpA⟩ := hmem
        have hpP := (mem_roCarrier.mp hA).2.1 hpA
        obtain ⟨ap, hap, up, hup, rfl⟩ := ZFSet.mem_prod.mp hpP
        have hpp : ZFSet.pair ap up ∈ (S'.iters n).poset.P := ZFSet.pair_mem_prod.mpr
          ⟨hap, mem_pool.mpr ((mem_pool.mp hup).mono fun _ h' ↦ ZFSet.mem_insert_of_mem _ h')⟩
        have hru : restrict up δ = up := ZFSet.ext fun z' ↦
          ⟨fun hz' ↦ (mem_restrict.mp hz').1, fun hz' ↦ by
            obtain ⟨l, w', rfl⟩ := (mem_pool.mp hup).fn.1 z' hz'
            exact mem_restrict.mpr ⟨hz', l,
              (mem_pool.mp hup).bound (mem_dom.mpr ⟨w', hz'⟩), w', rfl⟩⟩
        have hA_rc : ZFSet.pair A (ZFSet.pair ∅ (fullTreeName (roPoset (S.iters n).poset))) ∈
            (Q n).P := mem_fanCarrier.mpr
          ⟨A, hA, ∅, empty_mem_finSeqs_omega, _, fullTreeName_mem _, rfl,
            forced_fanCond (hUn := hUn n) (hp := hA) (hs := empty_mem_finSeqs_omega)
              (hτ := fullTreeName_mem _) fun Hr hHr _ ↦
                ⟨hfam n Hr hHr, by
                  rw [val_fullTreeName hHr]
                  exact (familySystem ((hUn n).value hHr) (hfam n Hr hHr)).poset.one_mem_P,
                 by rw [val_fullTreeName hHr]
                    exact (familySystem ((hUn n).value hHr) (hfam n Hr hHr)).stem_full⟩⟩
        have hle_p : (roPoset (Q n)).Le (apply (f n) (ZFSet.pair ap up))
            (roCone (Q n) (ZFSet.pair A (ZFSet.pair ∅
              (fullTreeName (roPoset (S.iters n).poset))))) := by
          refine roPoset_le.mpr ⟨apply_mem_codomain (hf_all n).2.1 hpp, roCone_mem_ro hA_rc,
            fun y hy ↦ ?_⟩
          have hy' : y ∈ roClose (Q n)
              (rawFanMap S' n m (U_ro n) (X n) (hUn n) (hfam n) (ZFSet.pair ap up)) :=
            ((hf_all n).2.2.2.2.2 _ hpp y
              ((mem_roCarrier.mp (apply_mem_codomain (hf_all n).2.1 hpp)).2.1 hy)).mp hy
          refine (mem_roCarrier.mp (roCone_mem_ro hA_rc)).2.2.2 y (mem_roClose.mp hy').1
            fun y' hy'Q hy'y ↦ ?_
          obtain ⟨z, hz, v, hv, hvy', hvz⟩ := (mem_roClose.mp hy').2 y' hy'Q hy'y
          obtain ⟨hzQ, _, _, _, _, he, C, hC, hCsub, st, hst, τ, hτ, rfl, _⟩ :=
            ZFSet.mem_sep.mp (by dsimp only [rawFanMap] at hz; exact hz)
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          rw [hru] at hCsub
          exact ⟨v, mem_roElem.mpr ⟨hv, fun v' hv' hv'v ↦
              ⟨v', hv', (Q n).le_refl _ hv', hv'v.trans (hvz.trans (fanProd_le_iff.mpr
                ⟨hzQ, hA_rc, C, hC, st, hst, τ, hτ,
                 A, hA, ∅, empty_mem_finSeqs_omega, _, fullTreeName_mem _, rfl, rfl,
                 roPoset_le.mpr ⟨hC, hA, hCsub.trans (roCone_sub_of_mem hA hpA)⟩,
                 fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
                 (forced_fanSub_iff (hq := hC) (hσ := hτ) (hτ := fullTreeName_mem _)).mpr
                   fun _ hHr _ ↦ by
                     rw [val_fullTreeName hHr]; exact val_nicePool_sub hHr hτ⟩))⟩⟩,
            v, hv, hvy', (Q n).le_refl v hv⟩
        have happ_inv := mem_roIso_inv_app (hf_all n).1 (hf_all n).2.1 (hf_all n).2.2.1
          (hf_all n).2.2.2.1 (hf_all n).2.2.2.2.1 (roCone_mem_ro hA_rc)
        have hmem1 : apply (e n).toEmb.fn
            (roCone (Q n) (ZFSet.pair A (ZFSet.pair ∅
              (fullTreeName (roPoset (S.iters n).poset))))) ∈
            H := by
          rw [show H = roFilter (S'.iters n).poset G_H from hGHF.symm]
          exact ⟨(e n).toEmb.apply_mem_P (roCone_mem_ro hA_rc), ZFSet.pair ap up, hpG.2,
            by change ZFSet.pair ap up ∈ apply (roIso_of_dense_roMap (hf_all n).1 (hf_all n).2.1
                 (hf_all n).2.2.1 (hf_all n).2.2.2.1 (hf_all n).2.2.2.2.1).invEmb.fn _
               rw [happ_inv]; exact ZFSet.mem_sep.mpr ⟨hpp, hle_p⟩⟩
        exact ⟨hA, ∅, empty_mem_finSeqs_omega, fullTreeName (roPoset (S.iters n).poset),
          fullTreeName_mem _, hA_rc, ⟨roCone_mem_ro hA_rc, hmem1⟩⟩
    have hv_lhs : val K_ro (T_fan.z_name n) =
        val ((baseEmbedIter S n).preimage { p | p ∈ (S.iters n).poset.P ∧ p ∈ G_H })
          ((baseTowerLift s c).z_name n) := by
      change val K_ro (fanLiftName _ _ (hUn n) (hfam n) (iterZName S n)) = _
      rw [val_fanLiftName (hUn n) (hfam n) hK_ro (iterZName_isName S n).isName,
        hF_eq, val_iterZName S n hG_res]
    have hv_rhs : val H (iterZName S' n) =
        val ((baseEmbedIter S' n).preimage G_H) ((baseTowerLift s c).z_name n) := by
      rw [show H = roFilter (S'.iters n).poset G_H from hGHF.symm]
      exact val_iterZName S' n hG_H
    have hbase_eq : (baseEmbedIter S n).preimage { p | p ∈ (S.iters n).poset.P ∧ p ∈ G_H } =
        (baseEmbedIter S' n).preimage G_H := by
      ext a; simp only [CompleteEmbedding.preimage, Set.mem_ofPred_eq]
      constructor
      · rintro ⟨ha, _, hmem⟩
        rw [apply_baseEmbedIter S n ha] at hmem
        exact ⟨ha, by rw [apply_baseEmbedIter S' n ha]; exact hmem⟩
      · rintro ⟨ha, hmem⟩
        rw [apply_baseEmbedIter S' n ha] at hmem
        exact ⟨ha, by rw [apply_baseEmbedIter S n ha]
                      exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (s.base.empty_valid δ)⟩,
          by rw [apply_baseEmbedIter S n ha]; exact hmem⟩
    change val H ((e n).toEmb.mapName (T_fan.z_name n)) = _
    rw [(e n).toEmb.val_mapName (T_fan.z_isName n).isName, hv_lhs, hbase_eq, ← hv_rhs]
  { quotient := fun n G hG k ↦ T_out.quotient n G hG k
    code_nonpos_false := fun n k G0 hG0 C B hCm hCB hnp G1 hG1 hproj ↦ by
      have h := T_out.code_nonpos_false n k G0 hG0 C B hCm hCB hnp G1 hG1 hproj
      rwa [hzv (n + k) G1 hG1] at h
    code_pos_mem_quotient := fun n k G0 hG0 C B hCm hCB hpos ↦ by
      obtain ⟨r, hrQ, hhit⟩ := T_out.code_pos_mem_quotient n k G0 hG0 C B hCm hCB hpos
      exact ⟨r, hrQ, fun G1 hG1 hr hproj ↦ by
        have h := hhit G1 hG1 hr hproj; rwa [hzv (n + k) G1 hG1] at h⟩
    read_cond := fun n hn q hq G0 hG0 ↦ by
      obtain ⟨C, hCm, hCs, hCe, hiff⟩ := T_out.read_cond n hn q hq G0 hG0
      exact ⟨C, hCm, hCs, hCe, fun G hG hproj ↦ by
        have h := hiff G hG hproj; rwa [hzv n G hG] at h⟩
    read_tab := fun n hn G0 hG0 ↦ by
      obtain ⟨fr, hfm, hff, hfe, hiff⟩ := T_out.read_tab n hn G0 hG0
      exact ⟨fr, hfm, hff, hfe, fun G hG hproj q hq ↦ by
        have h := hiff G hG hproj q hq; rwa [hzv n G hG] at h⟩ }

end TopologyByExample.Forcing.CaptureWideModels
