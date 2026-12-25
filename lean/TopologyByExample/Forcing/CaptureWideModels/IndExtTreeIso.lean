/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtRoLift
public import TopologyByExample.Forcing.CaptureWideModels.TowerStepAdapters
public import TopologyByExample.Forcing.CaptureWideModels.RemapStepTree
public import TopologyByExample.Forcing.CaptureBranch.Table

/-!
# Regular-open tower isomorphism for Case 1 Souslin-tree (`S`) steps

Connects the concrete `RemapStageData.push_tree_remap` step (`S'`) with
`TowerStepAdapters.readTableTower_case1_tree_step` via `IndExtRoIso` and
`IndExtRoLift`:

1. `roIso_hforget_comm`: general 15-line criterion proving `hforget_comm` for
   `(roIso_of_dense_roMap f_n).symm` from a single compatibility equivalence
   between `f_n`, `f_nk`, `embP`, and `embQ`.
2. `treeProd_emb`: lifts `CompleteEmbedding (roPoset (S.iters n).poset)
   (roPoset (S.iters (n + k)).poset)` to `treeProdPoset`.
3. `treeProd_step_iso`: constructs `ForcingOrderIso (roPoset (S'.iters n).poset)
   (roPoset (treeProdPoset ...))` for every `n : ℕ` using `roIso_of_dense_roMap`
   and `CaptureBranch.Table`.
4. `towerRO_case1_tree_step`: transports `TowerRO S` to `TowerRO S'`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBranch
open CaptureBorelStep TagPartition

/-! ### 1. General `hforget_comm` criterion for `roIso_of_dense_roMap` -/

/-- For two `ForcingOrderIso`s built by `roIso_of_dense_roMap` from dense maps
`f₀ : P₀ → RO(Q₀)` and `f₁ : P₁ → RO(Q₁)`, compatibility equivalence with
`embP : P₀ → P₁` and `embQ : Q₀ → Q₁` implies strict commutativity of the
regular-open projections. -/
theorem roIso_hforget_comm {M : CTM.{u}}
    {P₀ P₁ Q₀ Q₁ : ForcingPoset M.carrier}
    (embP : CompleteEmbedding P₀ P₁) (embQ : CompleteEmbedding Q₀ Q₁)
    {f₀ f₁ : ZFSet.{u}}
    (hf₀_m : f₀ ∈ M.carrier) (hf₀_f : ZFSet.IsFunc P₀.P (roPoset Q₀).P f₀)
    (hmono₀ : ∀ p ∈ P₀.P, ∀ p' ∈ P₀.P, P₀.Le p p' →
      (roPoset Q₀).Le (apply f₀ p) (apply f₀ p'))
    (hinc₀ : ∀ p ∈ P₀.P, ∀ p' ∈ P₀.P,
      (roPoset Q₀).Compat (apply f₀ p) (apply f₀ p') → P₀.Compat p p')
    (hden₀ : ∀ B ∈ (roPoset Q₀).P, ∃ p ∈ P₀.P, (roPoset Q₀).Le (apply f₀ p) B)
    (hf₁_m : f₁ ∈ M.carrier) (hf₁_f : ZFSet.IsFunc P₁.P (roPoset Q₁).P f₁)
    (hmono₁ : ∀ p ∈ P₁.P, ∀ p' ∈ P₁.P, P₁.Le p p' →
      (roPoset Q₁).Le (apply f₁ p) (apply f₁ p'))
    (hinc₁ : ∀ p ∈ P₁.P, ∀ p' ∈ P₁.P,
      (roPoset Q₁).Compat (apply f₁ p) (apply f₁ p') → P₁.Compat p p')
    (hden₁ : ∀ B ∈ (roPoset Q₁).P, ∃ p ∈ P₁.P, (roPoset Q₁).Le (apply f₁ p) B)
    (hcompat : ∀ p ∈ P₀.P, ∀ q ∈ P₁.P,
      (∃ a ∈ apply f₀ p, ∃ b ∈ apply f₁ q, Q₁.Compat (apply embQ.fn a) b) ↔
        P₁.Compat (apply embP.fn p) q) :
    let e₀ := (roIso_of_dense_roMap hf₀_m hf₀_f hmono₀ hinc₀ hden₀).symm
    let e₁ := (roIso_of_dense_roMap hf₁_m hf₁_f hmono₁ hinc₁ hden₁).symm
    ∀ A ∈ (roPoset P₁).P,
      apply (roProjGraph embP) A =
        apply e₀.toEmb.fn (apply (roProjGraph embQ) (apply e₁.invEmb.fn A)) := by
  intro e₀ e₁ A hA
  have hproj_app : ∀ {R S : ForcingPoset M.carrier} (emb : CompleteEmbedding R S)
      {C : ZFSet.{u}}, C ∈ (roPoset S).P →
      apply (roProjGraph emb) C = roProjFn emb C := fun {R S} emb {C} hC ↦
    apply_eq_of_mem (isFunction_of_isFunc (hasProjection_roProj emb).func)
      (Filling.pair_mem_pairSep.mpr ⟨hC, roProjFn_mem_ro emb hC, rfl⟩)
  have hto_app_raw : ∀ {P Q : ForcingPoset M.carrier} {f : ZFSet.{u}}
      (hf_m : f ∈ M.carrier) (hf_f : ZFSet.IsFunc P.P (roPoset Q).P f)
      (hmono : ∀ p ∈ P.P, ∀ p' ∈ P.P, P.Le p p' →
        (roPoset Q).Le (apply f p) (apply f p'))
      (hinc : ∀ p ∈ P.P, ∀ p' ∈ P.P,
        (roPoset Q).Compat (apply f p) (apply f p') → P.Compat p p')
      (hden : ∀ B ∈ (roPoset Q).P, ∃ p ∈ P.P, (roPoset Q).Le (apply f p) B)
      {C : ZFSet.{u}}, C ∈ (roPoset P).P →
      apply (roIso_of_dense_roMap hf_m hf_f hmono hinc hden).toEmb.fn C =
        roClose Q (ZFSet.sep (fun q ↦ ∃ p ∈ C, q ∈ apply f p) Q.P) := by
    intro P Q f hf_m hf_f hmono hinc hden C hC
    exact apply_eq_of_mem
      (isFunction_of_isFunc (roIso_of_dense_roMap hf_m hf_f hmono hinc hden).toEmb.isFunc)
      (Filling.pair_mem_pairSep.mpr ⟨hC, by
        obtain ⟨p₀, hp₀⟩ := ro_nonempty hC
        have hp₀P := (mem_roCarrier.mp hC).2.1 hp₀
        obtain ⟨q₀, hq₀⟩ := ro_nonempty (apply_mem_codomain hf_f hp₀P)
        have hq₀Q := (mem_roCarrier.mp (apply_mem_codomain hf_f hp₀P)).2.1 hq₀
        have _ : C ∈ M.carrier := TransitiveModel.trans (roPoset P).P_mem hC
        have _ := Q.P_mem
        exact roClose_mem_ro (sep_mem_of_definable (by zfdef [def_app, app_mem]) Q.P_mem)
          ⟨q₀, hq₀Q, ZFSet.mem_sep.mpr ⟨hq₀Q, p₀, hp₀, hq₀⟩⟩, rfl⟩)
  have hinv_app_raw : ∀ {P Q : ForcingPoset M.carrier} {f : ZFSet.{u}}
      (hf_m : f ∈ M.carrier) (hf_f : ZFSet.IsFunc P.P (roPoset Q).P f)
      (hmono : ∀ p ∈ P.P, ∀ p' ∈ P.P, P.Le p p' →
        (roPoset Q).Le (apply f p) (apply f p'))
      (hinc : ∀ p ∈ P.P, ∀ p' ∈ P.P,
        (roPoset Q).Compat (apply f p) (apply f p') → P.Compat p p')
      (hden : ∀ B ∈ (roPoset Q).P, ∃ p ∈ P.P, (roPoset Q).Le (apply f p) B)
      {B : ZFSet.{u}}, B ∈ (roPoset Q).P →
      apply (roIso_of_dense_roMap hf_m hf_f hmono hinc hden).invEmb.fn B =
        ZFSet.sep (fun p ↦ (roPoset Q).Le (apply f p) B) P.P := by
    intro P Q f hf_m hf_f hmono hinc hden B hB
    refine apply_eq_of_mem
      (isFunction_of_isFunc (roIso_of_dense_roMap hf_m hf_f hmono hinc hden).invEmb.isFunc)
      (Filling.pair_mem_pairSep.mpr ⟨hB, ?_, rfl⟩)
    obtain ⟨p₀, hp₀, hfp₀⟩ := hden B hB
    have hp₀_in : p₀ ∈ ZFSet.sep (fun p ↦ (roPoset Q).Le (apply f p) B) P.P :=
      ZFSet.mem_sep.mpr ⟨hp₀, hfp₀⟩
    have _ : B ∈ M.carrier := TransitiveModel.trans (roPoset Q).P_mem hB
    have _ := P.P_mem; have _ := (roPoset Q).P_mem; have _ := (roPoset Q).le_mem
    refine mem_roCarrier.mpr ⟨sep_mem_of_definable
      (by zfdef [CapturePatterns.le_def (roPoset Q), def_app, app_mem]) P.P_mem,
      ZFSet.sep_subset, fun he ↦ ZFSet.notMem_empty p₀ (he ▸ hp₀_in), fun p hp hden' ↦ ?_⟩
    refine ZFSet.mem_sep.mpr ⟨hp, roPoset_le.mpr ⟨apply_mem_codomain hf_f hp, hB, fun q hq ↦ ?_⟩⟩
    have hqQ := (mem_roCarrier.mp (apply_mem_codomain hf_f hp)).2.1 hq
    refine (mem_roCarrier.mp hB).2.2.2 q hqQ fun q' hq' hq'q ↦ ?_
    have hq'fp := ro_down (apply_mem_codomain hf_f hp) hq hq'q
    have hC_sub := (roPoset_le.mp ((roElem_le_iff_mem hq' (apply_mem_codomain hf_f hp)).mpr
      hq'fp)).2.2
    obtain ⟨p₁, hp₁, hfp₁⟩ := hden (roElem Q q') (roElem_mem_ro Q hq')
    obtain ⟨p₂, hp₂, hp₂p, hp₂p₁⟩ := hinc p hp p₁ hp₁
      ⟨apply f p₁, apply_mem_codomain hf_f hp₁,
        roPoset_le.mpr ⟨apply_mem_codomain hf_f hp₁, apply_mem_codomain hf_f hp,
          fun _ hz ↦ hC_sub ((roPoset_le.mp hfp₁).2.2 hz)⟩,
        (roPoset Q).le_refl _ (apply_mem_codomain hf_f hp₁)⟩
    obtain ⟨p₃, hp₃, w, hw, hwp₂, hwp₃⟩ := hden' p₂ hp₂ hp₂p
    have hfwB := (hmono w hw p₃ (ZFSet.mem_sep.mp hp₃).1 hwp₃).trans (ZFSet.mem_sep.mp hp₃).2
    have hfwC := (hmono w hw p₁ hp₁ (hwp₂.trans hp₂p₁)).trans hfp₁
    obtain ⟨r, hr⟩ := ro_nonempty (apply_mem_codomain hf_f hw)
    obtain ⟨hrQ, hdq'⟩ := mem_roElem.mp ((roPoset_le.mp hfwC).2.2 hr)
    obtain ⟨u, hu, hur, huq'⟩ := hdq' r hrQ (Q.le_refl r hrQ)
    exact ⟨r, (roPoset_le.mp hfwB).2.2 hr, u, hu, huq', hur⟩
  have h1 := hto_app_raw hf₁_m hf₁_f hmono₁ hinc₁ hden₁ hA
  have hB1 : apply e₁.invEmb.fn A ∈ (roPoset Q₁).P := e₁.invEmb.apply_mem_P hA
  have h2 := hproj_app embQ hB1
  have h3 := hinv_app_raw hf₀_m hf₀_f hmono₀ hinc₀ hden₀ (roProjFn_mem_ro embQ hB1)
  have h4 := hproj_app embP hA
  change apply (roProjGraph embP) A =
    apply e₀.toEmb.fn (apply (roProjGraph embQ) (apply e₁.invEmb.fn A))
  rw [h4, h2]
  change roProjFn embP A =
    apply (roIso_of_dense_roMap hf₀_m hf₀_f hmono₀ hinc₀ hden₀).invEmb.fn
      (roProjFn embQ (apply e₁.invEmb.fn A))
  rw [h3]
  have he1' : apply e₁.invEmb.fn A =
      roClose Q₁ (ZFSet.sep (fun q ↦ ∃ p ∈ A, q ∈ apply f₁ p) Q₁.P) := h1
  rw [he1']
  refine ZFSet.ext fun p ↦ ?_
  rw [mem_roProjFn embP, ZFSet.mem_sep]
  refine and_congr_right fun hp ↦ ?_
  rw [roPoset_le]
  have hfp := apply_mem_codomain hf₀_f hp
  have hR := roProjFn_mem_ro embQ (he1' ▸ hB1)
  simp only [hR, true_and]
  constructor
  · intro hall
    refine ⟨hfp, fun a ha ↦ ?_⟩
    have haQ := (mem_roCarrier.mp hfp).2.1 ha
    refine (mem_roProjFn embQ).mpr ⟨haQ, fun a' ha' ha'a ↦ ?_⟩
    have ha'f := ro_down hfp ha ha'a
    obtain ⟨p', hp', hfp'⟩ := hden₀ (roElem Q₀ a') (roElem_mem_ro Q₀ ha')
    have hcomp0 : (roPoset Q₀).Compat (apply f₀ p) (apply f₀ p') :=
      ⟨apply f₀ p', apply_mem_codomain hf₀_f hp',
        hfp'.trans ((roElem_le_iff_mem ha' hfp).mpr ha'f),
        (roPoset Q₀).le_refl _ (apply_mem_codomain hf₀_f hp')⟩
    obtain ⟨p'', hp'', hp''p, hp''p'⟩ := hinc₀ p hp p' hp' hcomp0
    obtain ⟨q, hqA, hcomp1⟩ := hall p'' hp'' hp''p
    have hqP₁ := (mem_roCarrier.mp hA).2.1 hqA
    have hcomp1' := (hcompat p'' hp'' q hqP₁).mpr hcomp1
    obtain ⟨c, hc, b, hb, w, hw, hwc, hwb⟩ := hcomp1'
    have hcf' : c ∈ roElem Q₀ a' :=
      (roPoset_le.mp ((hmono₀ p'' hp'' p' hp' hp''p').trans hfp')).2.2 hc
    obtain ⟨hcQ, hdc⟩ := mem_roElem.mp hcf'
    have hbm : b ∈ roClose Q₁ (ZFSet.sep (fun r ↦ ∃ s ∈ A, r ∈ apply f₁ s) Q₁.P) :=
      mem_roClose_of_mem ((mem_roCarrier.mp (apply_mem_codomain hf₁_f hqP₁)).2.1 hb)
        (ZFSet.mem_sep.mpr ⟨(mem_roCarrier.mp (apply_mem_codomain hf₁_f hqP₁)).2.1 hb, q, hqA, hb⟩)
    obtain ⟨s, hs, hred⟩ := embQ.reduction w hw
    have hsc : Q₀.Compat s c := by
      by_contra hnc
      obtain ⟨v, hv, hvs, hvw⟩ := hred s hs (Q₀.le_refl s hs)
      exact embQ.incompat s hs c hcQ hnc ⟨v, hv, hvs, hvw.trans hwc⟩
    obtain ⟨c', hc', hc's, hc'c⟩ := hsc
    obtain ⟨t, ht, htc', hta'⟩ := hdc c' hc' hc'c
    obtain ⟨r, hr, hrt, hrw⟩ := hred t ht (htc'.trans hc's)
    exact ⟨b, hbm, r, hr, hrt.trans (embQ.mono t ht a' ha' hta'), hrw.trans hwb⟩
  · intro hsub p' hp' hp'p
    obtain ⟨a, ha⟩ := ro_nonempty (apply_mem_codomain hf₀_f hp')
    have ha' : a ∈ apply f₀ p := (roPoset_le.mp (hmono₀ p' hp' p hp hp'p)).2.2 ha
    have haQ := (mem_roCarrier.mp (apply_mem_codomain hf₀_f hp')).2.1 ha
    obtain ⟨b, hb, w, hw, hwa, hwb⟩ :=
      ((mem_roProjFn embQ).mp (hsub.2 ha')).2 a haQ (Q₀.le_refl a haQ)
    obtain ⟨r, hr_sep, z, hz, hzw, hzr⟩ := (mem_roClose.mp hb).2 w hw hwb
    obtain ⟨_, q, hqA, hrq⟩ := ZFSet.mem_sep.mp hr_sep
    have hqP₁ := (mem_roCarrier.mp hA).2.1 hqA
    have hzq := ro_down (apply_mem_codomain hf₁_f hqP₁) hrq hzr
    exact ⟨q, hqA, (hcompat p' hp' q hqP₁).mp
      ⟨a, ha, z, hzq, z, hz, hzw.trans hwa, Q₁.le_refl z hz⟩⟩

/-! ### 2. `CompleteEmbedding` lifted to `treeProdPoset` -/

/-- Lift a `CompleteEmbedding emb : P₁ → P₂` (with a compatible projection `g : P₂ → P₁`)
to a `CompleteEmbedding` between `treeProdPoset P₁` and `treeProdPoset P₂`. -/
@[nolint defsWithUnderscore]
def treeProd_emb {M : CTM.{u}} {P₀ P₁ P₂ : ForcingPoset M.carrier}
    {g g₀₁ g₀₂ π_name : ZFSet.{u}}
    (hπ : HasProjection P₁ P₂ g)
    (hπ₁ : HasProjection P₀ P₁ g₀₁) (hπ₂ : HasProjection P₀ P₂ g₀₂)
    (emb : CompleteEmbedding P₁ P₂)
    (hproj_compat : ∀ p q, p ∈ P₁.P → q ∈ P₂.P →
      (P₁.Le (apply g q) p ↔ P₂.Le q (apply emb.fn p)))
    (hcomp_g : ∀ q ∈ P₂.P, apply g₀₁ (apply g q) = apply g₀₂ q)
    (hcomm_e : ∀ p ∈ P₁.P, apply g₀₂ (apply emb.fn p) = apply g₀₁ p)
    (hπn : Name P₀ π_name)
    (hlev : ∀ G₀, ∀ hG₀ : IsGeneric P₀ G₀,
      LevelData (M.extend P₀ hG₀).carrier (aleph1In M.carrier) (val G₀ π_name)) :
    CompleteEmbedding
      (treeProdPoset P₁ P₀ g₀₁ π_name hπ₁ hπn hlev)
      (treeProdPoset P₂ P₀ g₀₂ π_name hπ₂ hπn hlev) :=
  let Q₁ := treeProdPoset P₁ P₀ g₀₁ π_name hπ₁ hπn hlev
  let Q₂ := treeProdPoset P₂ P₀ g₀₂ π_name hπ₂ hπn hlev
  let fn := ZFSet.pairSep (fun x y ↦ ∃ p ∈ P₁.P, ∃ s ∈ treeDom (aleph1In M.carrier),
    x = ZFSet.pair p s ∧ y = ZFSet.pair (apply emb.fn p) s) Q₁.P Q₂.P
  have hfn_m : fn ∈ M.carrier := by
    have _ := P₁.P_mem; have _ := treeDom_mem (aleph1In_mem (M := M.carrier))
    have _ := emb.fn_mem
    exact pairSep_mem (by zfdef [def_app, app_mem]) Q₁.P_mem Q₂.P_mem
  have hfn_f : ZFSet.IsFunc Q₁.P Q₂.P fn := by
    refine ⟨Filling.pairSep_subset, fun x hx ↦ ?_⟩
    obtain ⟨p, hp, s, hs, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ⟨ZFSet.pair (apply emb.fn p) s,
      Filling.pair_mem_pairSep.mpr
        ⟨hx, ZFSet.pair_mem_prod.mpr ⟨emb.apply_mem_P hp, hs⟩, p, hp, s, hs, rfl, rfl⟩,
      fun y hy ↦ by
        obtain ⟨-, -, p', -, s', -, he, hy'⟩ := Filling.pair_mem_pairSep.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact hy'⟩
  have hfn_app : ∀ {p s}, p ∈ P₁.P → s ∈ treeDom (aleph1In M.carrier) →
      apply fn (ZFSet.pair p s) = ZFSet.pair (apply emb.fn p) s := fun {p s} hp hs ↦
    apply_eq_of_mem (isFunction_of_isFunc hfn_f)
      (Filling.pair_mem_pairSep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hs⟩,
        ZFSet.pair_mem_prod.mpr ⟨emb.apply_mem_P hp, hs⟩, p, hp, s, hs, rfl, rfl⟩)
  { fn := fn
    fn_mem := hfn_m
    isFunc := hfn_f
    map_one := by
      change apply fn (ZFSet.pair P₁.one ∅) = ZFSet.pair P₂.one ∅
      rw [hfn_app P₁.one_mem_P (ZFSet.mem_insert ∅ _), emb.map_one]
    mono := fun x hx y hy hle ↦ by
      obtain ⟨p, hp, s, hs, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨q, hq, t, ht, rfl⟩ := ZFSet.mem_prod.mp hy
      rw [hfn_app hp hs, hfn_app hq ht]
      obtain ⟨-, -, -, -, hpq, htn⟩ := treeProd_le_iff.mp hle
      exact treeProd_le_iff.mpr ⟨emb.apply_mem_P hp, hs, emb.apply_mem_P hq, ht,
        emb.mono p hp q hq hpq, by rwa [hcomm_e p hp]⟩
    incompat := fun x hx y hy hinc ⟨z, hz, hzx, hzy⟩ ↦ by
      obtain ⟨p₁, hp₁, s₁, hs₁, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨p₂, hp₂, s₂, hs₂, rfl⟩ := ZFSet.mem_prod.mp hy
      obtain ⟨r, hr, t, ht, rfl⟩ := ZFSet.mem_prod.mp hz
      rw [hfn_app hp₁ hs₁] at hzx; rw [hfn_app hp₂ hs₂] at hzy
      have h1 := treeProd_le_iff.mp hzx
      have h2 := treeProd_le_iff.mp hzy
      have hgrP : apply g r ∈ P₁.P := apply_mem_codomain hπ.func hr
      refine hinc ⟨ZFSet.pair (apply g r) t, mem_treeProd_iff.mpr ⟨hgrP, ht⟩,
        treeProd_le_iff.mpr ⟨hgrP, ht, hp₁, hs₁,
          (hproj_compat p₁ r hp₁ hr).mpr h1.2.2.2.2.1,
          by rw [hcomp_g r hr]; exact h1.2.2.2.2.2⟩,
        treeProd_le_iff.mpr ⟨hgrP, ht, hp₂, hs₂,
          (hproj_compat p₂ r hp₂ hr).mpr h2.2.2.2.2.1,
          by rw [hcomp_g r hr]; exact h2.2.2.2.2.2⟩⟩
    reduction := fun y hy ↦ by
      obtain ⟨q, hq, t, ht, rfl⟩ := ZFSet.mem_prod.mp hy
      have hgqP : apply g q ∈ P₁.P := apply_mem_codomain hπ.func hq
      refine ⟨ZFSet.pair (apply g q) t, mem_treeProd_iff.mpr ⟨hgqP, ht⟩, fun z hz hle ↦ ?_⟩
      obtain ⟨p, hp, s, hs, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨-, -, -, -, hpgq, htn⟩ := treeProd_le_iff.mp hle
      obtain ⟨q', hq', hq'q, hq'p⟩ := hπ.lift q hq p hp hpgq
      have htn' := treeNodeLe_mono hπn (apply_mem_codomain hπ₂.func hq')
        (by rw [← hcomp_g q' hq']; exact hπ₁.mono _ (apply_mem_codomain hπ.func hq') p hp hq'p) htn
      rw [hfn_app hp hs]
      exact ⟨ZFSet.pair q' s, mem_treeProd_iff.mpr ⟨hq', hs⟩,
        treeProd_le_iff.mpr ⟨hq', hs, emb.apply_mem_P hp, hs,
          (hproj_compat p q' hp hq').mp hq'p,
          treeNodeLe_refl hπn hlev (apply_mem_codomain hπ₂.func hq') hs⟩,
        treeProd_le_iff.mpr ⟨hq', hs, hq, ht, hq'q, htn'⟩⟩ }

/-- Pointwise evaluation of `treeProd_emb`. -/
theorem apply_treeProd_emb {M : CTM.{u}} {P₀ P₁ P₂ : ForcingPoset M.carrier}
    {g g₀₁ g₀₂ π_name : ZFSet.{u}}
    (hπ : HasProjection P₁ P₂ g)
    (hπ₁ : HasProjection P₀ P₁ g₀₁) (hπ₂ : HasProjection P₀ P₂ g₀₂)
    (emb : CompleteEmbedding P₁ P₂)
    (hproj_compat : ∀ p q, p ∈ P₁.P → q ∈ P₂.P →
      (P₁.Le (apply g q) p ↔ P₂.Le q (apply emb.fn p)))
    (hcomp_g : ∀ q ∈ P₂.P, apply g₀₁ (apply g q) = apply g₀₂ q)
    (hcomm_e : ∀ p ∈ P₁.P, apply g₀₂ (apply emb.fn p) = apply g₀₁ p)
    (hπn : Name P₀ π_name)
    (hlev : ∀ G₀, ∀ hG₀ : IsGeneric P₀ G₀,
      LevelData (M.extend P₀ hG₀).carrier (aleph1In M.carrier) (val G₀ π_name))
    {p s : ZFSet.{u}} (hp : p ∈ P₁.P) (hs : s ∈ treeDom (aleph1In M.carrier)) :
    apply (treeProd_emb hπ hπ₁ hπ₂ emb hproj_compat hcomp_g hcomm_e hπn hlev).fn
      (ZFSet.pair p s) = ZFSet.pair (apply emb.fn p) s :=
  apply_eq_of_mem
    (isFunction_of_isFunc (treeProd_emb hπ hπ₁ hπ₂ emb hproj_compat hcomp_g hcomm_e
      hπn hlev).isFunc)
    (Filling.pair_mem_pairSep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hs⟩,
      ZFSet.pair_mem_prod.mpr ⟨emb.apply_mem_P hp, hs⟩, p, hp, s, hs, rfl, rfl⟩)

/-! ### 3. Reusable `TowerRO` transport from a tower of dense maps `S'.iters n → RO(Q n)` -/

/-- Construct `TowerRO S'` from a `ReadTableTower s.middle c.X` on posets
`Q n = T.order n` equipped with commuting `CompleteEmbedding`s and a family of
dense, monotone, compatibility-reflecting maps `f n : (S'.iters n).poset → RO(Q n)`
commuting with compatibility along `S'.emb n k` and `embQ n k`. -/
@[nolint defsWithUnderscore]
def towerRO_of_dense_roMap_tower
    {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}
    (S' : RemapStageData s c P_tag δ)
    (T : ReadTableTower s.middle c.X)
    (embQ : ∀ n k, CompleteEmbedding (T.order n) (T.order (n + k)))
    (hembQ_zero : ∀ n, ∀ p ∈ (T.order n).P, apply (embQ n 0).fn p = p)
    (hembQ_comp : ∀ m n k, ∀ p ∈ (T.order m).P,
      apply (embQ m (n + k)).fn p = apply (embQ (m + n) k).fn (apply (embQ m n).fn p))
    (hpreQ_eq : ∀ n k {G : Set ZFSet.{u}}, IsGeneric (T.order (n + k)) G →
      (embQ n k).preimage G = projImage (T.order n) (T.forget n k) G)
    (hprojQ_compat : ∀ n k p q, p ∈ (T.order n).P → q ∈ (T.order (n + k)).P →
      ((T.order n).Le (apply (T.forget n k) q) p ↔
        (T.order (n + k)).Le q (apply (embQ n k).fn p)))
    (f : ℕ → ZFSet.{u})
    (hf_m : ∀ n, f n ∈ s.middle.carrier)
    (hf_f : ∀ n, ZFSet.IsFunc (S'.iters n).poset.P (roPoset (T.order n)).P (f n))
    (hmono : ∀ n, ∀ p ∈ (S'.iters n).poset.P, ∀ p' ∈ (S'.iters n).poset.P,
      (S'.iters n).poset.Le p p' → (roPoset (T.order n)).Le (apply (f n) p) (apply (f n) p'))
    (hinc : ∀ n, ∀ p ∈ (S'.iters n).poset.P, ∀ p' ∈ (S'.iters n).poset.P,
      (roPoset (T.order n)).Compat (apply (f n) p) (apply (f n) p') →
      (S'.iters n).poset.Compat p p')
    (hden : ∀ n, ∀ B ∈ (roPoset (T.order n)).P,
      ∃ p ∈ (S'.iters n).poset.P, (roPoset (T.order n)).Le (apply (f n) p) B)
    (hcompat : ∀ n k, ∀ p ∈ (S'.iters n).poset.P, ∀ q ∈ (S'.iters (n + k)).poset.P,
      (∃ a ∈ apply (f n) p, ∃ b ∈ apply (f (n + k)) q,
        (T.order (n + k)).Compat (apply (embQ n k).fn a) b) ↔
      (S'.iters (n + k)).poset.Compat (apply (S'.emb n k).fn p) q)
    (hz_eq : ∀ n (H : Set ZFSet.{u}) (_hH : IsGeneric (roPoset (S'.iters n).poset) H),
      let e := (roIso_of_dense_roMap (hf_m n) (hf_f n) (hmono n) (hinc n) (hden n)).symm
      val (e.toEmb.preimage H) (ForcingOrderIso.roEmbedName (T.order n) (T.z_name n)) =
        val H (iterZName S' n)) :
    TowerRO S' :=
  let T_ro := readTableTower_toRO T embQ hembQ_zero hembQ_comp hpreQ_eq hprojQ_compat
  let e : ∀ n, ForcingOrderIso (T_ro.order n) (roPoset (S'.iters n).poset) := fun n ↦
    (roIso_of_dense_roMap (hf_m n) (hf_f n) (hmono n) (hinc n) (hden n)).symm
  let T_out := ForcingOrderIso.readTableTower_of_iso T_ro
    (fun n ↦ roPoset (S'.iters n).poset)
    (fun n k ↦ roProjGraph (S'.emb n k))
    (fun n k ↦ hasProjection_roProj (S'.emb n k))
    e
    (fun n k A hA ↦ roIso_hforget_comm (S'.emb n k) (embQ n k)
      (hf_m n) (hf_f n) (hmono n) (hinc n) (hden n)
      (hf_m (n + k)) (hf_f (n + k)) (hmono (n + k)) (hinc (n + k)) (hden (n + k))
      (hcompat n k) A hA)
  have hzv : ∀ n (H : Set ZFSet.{u}) (hH : IsGeneric (roPoset (S'.iters n).poset) H),
      val H (T_out.z_name n) = val H (iterZName S' n) := fun n H hH ↦ by
    change val H ((e n).toEmb.mapName (ForcingOrderIso.roEmbedName (T.order n) (T.z_name n))) = _
    rw [(e n).toEmb.val_mapName
      (ForcingOrderIso.roEmbedName_isName (T.order n) (T.z_isName n).isName)]
    exact hz_eq n H hH
  { quotient := fun n G hG k ↦ T_out.quotient n G hG k
    code_nonpos_false := fun n k G₀ hG₀ C B hCm hCB hnp G₁ hG₁ hproj ↦ by
      have h := T_out.code_nonpos_false n k G₀ hG₀ C B hCm hCB hnp G₁ hG₁ hproj
      rwa [hzv (n + k) G₁ hG₁] at h
    code_pos_mem_quotient := fun n k G₀ hG₀ C B hCm hCB hpos ↦ by
      obtain ⟨r, hrQ, hhit⟩ := T_out.code_pos_mem_quotient n k G₀ hG₀ C B hCm hCB hpos
      exact ⟨r, hrQ, fun G₁ hG₁ hr hproj ↦ by
        have h := hhit G₁ hG₁ hr hproj
        rwa [hzv (n + k) G₁ hG₁] at h⟩
    read_cond := fun n hn q hq G₀ hG₀ ↦ by
      obtain ⟨C, hCm, hCs, hCe, hiff⟩ := T_out.read_cond n hn q hq G₀ hG₀
      exact ⟨C, hCm, hCs, hCe, fun G hG hproj ↦ by
        have h := hiff G hG hproj
        rwa [hzv n G hG] at h⟩
    read_tab := fun n hn G₀ hG₀ ↦ by
      obtain ⟨fr, hfm, hff, hfe, hiff⟩ := T_out.read_tab n hn G₀ hG₀
      exact ⟨fr, hfm, hff, hfe, fun G hG hproj q hq ↦ by
        have h := hiff G hG hproj q hq
        rwa [hzv n G hG] at h⟩ }

end TopologyByExample.Forcing.CaptureWideModels
