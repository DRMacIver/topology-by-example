/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeIso

/-!
# Regular-open complete embeddings and `normPoset` transport

Provides the reusable regular-open lifting lemmas used by
`towerRO_case1_tree_step`, `IndExtFan`, and `IndExtBorel`:

1. `roCompleteEmbed`: lifts any `CompleteEmbedding P Q` to a
   `CompleteEmbedding (roPoset P) (roPoset Q)` strictly compatible with
   `roProjGraph emb` (`roProjGraph_compat`, `roCompleteEmbed_preimage_eq`).
2. `roCompleteEmbed_zero` and `roCompleteEmbed_comp`: functoriality under
   identity and composition of `CompleteEmbedding`s.
3. `normToRoIso` and `normToRoName`: canonical regular-open equivalence
   `roPoset (normPoset P) ≃ roPoset P` sending `normElem P.one p ↦ roElem P p`,
   translating any `normPoset P`-name to a `roPoset P`-name with identical
   interpretation (`val_normToRoName`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CapturePatterns CaptureTheta

section RoCompleteEmbed

variable {M : CTM.{u}} {P Q R : ForcingPoset M.carrier}

/-- Underlying set image of `roCompleteEmbed emb` before regular-open closure. -/
def roEmbedRaw (emb : CompleteEmbedding P Q) (A : ZFSet.{u}) : ZFSet.{u} :=
  roClose Q (ZFSet.sep (fun q ↦ ∃ p ∈ P.P, p ∈ A ∧ q = apply emb.fn p) Q.P)

/-- `roEmbedRaw emb A` belongs to `(roPoset Q).P` whenever `A ∈ (roPoset P).P`. -/
theorem roEmbedRaw_mem_ro (emb : CompleteEmbedding P Q) {A : ZFSet.{u}}
    (hA : A ∈ (roPoset P).P) : roEmbedRaw emb A ∈ (roPoset Q).P := by
  obtain ⟨hAm, hAsub, _, _⟩ := mem_roCarrier.mp hA
  obtain ⟨p₀, hp₀⟩ := ro_nonempty hA
  have hp₀P := hAsub hp₀
  have _ := P.P_mem; have _ := Q.P_mem; have _ := emb.fn_mem
  have hsm : ZFSet.sep (fun q ↦ ∃ p ∈ P.P, p ∈ A ∧ q = apply emb.fn p) Q.P ∈ M.carrier :=
    sep_mem_of_definable (by zfdef [def_app, app_mem]) Q.P_mem
  exact roClose_mem_ro hsm ⟨apply emb.fn p₀, emb.apply_mem_P hp₀P,
    ZFSet.mem_sep.mpr ⟨emb.apply_mem_P hp₀P, p₀, hp₀P, hp₀, rfl⟩⟩

/-- Membership characterization of `roEmbedRaw emb A`. -/
theorem mem_roEmbedRaw (emb : CompleteEmbedding P Q) {A q : ZFSet.{u}} :
    q ∈ roEmbedRaw emb A ↔
      q ∈ Q.P ∧ ∀ q' ∈ Q.P, Q.Le q' q → ∃ p ∈ P.P, p ∈ A ∧ Q.Compat q' (apply emb.fn p) := by
  rw [roEmbedRaw, mem_roClose]
  refine and_congr_right fun _ ↦ forall₂_congr fun q' _ ↦ imp_congr_right fun _ ↦ ?_
  constructor
  · rintro ⟨r, hr, hc⟩
    obtain ⟨_, p, hpP, hpA, rfl⟩ := ZFSet.mem_sep.mp hr
    exact ⟨p, hpP, hpA, hc⟩
  · rintro ⟨p, hpP, hpA, hc⟩
    exact ⟨apply emb.fn p, ZFSet.mem_sep.mpr ⟨emb.apply_mem_P hpP, p, hpP, hpA, rfl⟩, hc⟩

/-- Simplified membership characterization of `roEmbedRaw emb A` for `A ∈ (roPoset P).P`. -/
theorem mem_roEmbedRaw_of_ro (emb : CompleteEmbedding P Q) {A : ZFSet.{u}}
    (hA : A ∈ (roPoset P).P) {q : ZFSet.{u}} :
    q ∈ roEmbedRaw emb A ↔
      q ∈ Q.P ∧ ∀ q' ∈ Q.P, Q.Le q' q → ∃ p ∈ A, Q.Compat q' (apply emb.fn p) := by
  rw [mem_roEmbedRaw]
  exact and_congr_right fun _ ↦ forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦
    exists_congr fun _ ↦
      ⟨fun ⟨_, h1, h2⟩ ↦ ⟨h1, h2⟩, fun ⟨h1, h2⟩ ↦ ⟨(mem_roCarrier.mp hA).2.1 h1, h1, h2⟩⟩

/-- Key projection compatibility: `roProjFn emb B ≤ A ↔ B ≤ roEmbedRaw emb A`. -/
theorem roProjFn_le_iff_le_roEmbedRaw (emb : CompleteEmbedding P Q)
    {A B : ZFSet.{u}} (hA : A ∈ (roPoset P).P) (hB : B ∈ (roPoset Q).P) :
    (roPoset P).Le (roProjFn emb B) A ↔ (roPoset Q).Le B (roEmbedRaw emb A) := by
  rw [roPoset_le, roPoset_le]
  have hRp := roProjFn_mem_ro emb hB
  have hRe := roEmbedRaw_mem_ro emb hA
  change (roProjFn emb B ∈ roCarrier P ∧ A ∈ roCarrier P ∧ roProjFn emb B ⊆ A) ↔
    (B ∈ roCarrier Q ∧ roEmbedRaw emb A ∈ roCarrier Q ∧ B ⊆ roEmbedRaw emb A)
  have hA' : A ∈ roCarrier P := hA
  have hB' : B ∈ roCarrier Q := hB
  have hRe' : roEmbedRaw emb A ∈ roCarrier Q := hRe
  simp only [hRp, hRe', hA', hB', true_and]
  constructor
  · intro hsub q hqB
    have hqQ := (mem_roCarrier.mp hB).2.1 hqB
    refine (mem_roEmbedRaw_of_ro emb hA).mpr ⟨hqQ, fun q' hq' hq'q ↦ ?_⟩
    have hq'B := ro_down hB hqB hq'q
    obtain ⟨p', hp', hred⟩ := emb.reduction q' hq'
    have hp'_in : p' ∈ roProjFn emb B := (mem_roProjFn emb).mpr ⟨hp', fun p'' hp'' hle ↦ by
      obtain ⟨w, hw, hwe, hwq⟩ := hred p'' hp'' hle
      exact ⟨q', hq'B, w, hw, hwe, hwq⟩⟩
    obtain ⟨w, hw, hwe, hwq⟩ := hred p' hp' (P.le_refl p' hp')
    exact ⟨p', hsub hp'_in, w, hw, hwq, hwe⟩
  · intro hsub p hpR
    obtain ⟨hpP, hden⟩ := (mem_roProjFn emb).mp hpR
    refine (mem_roCarrier.mp hA).2.2.2 p hpP fun p' hp' hp'p ↦ ?_
    obtain ⟨b, hbB, w, hw, hwp', hwb⟩ := hden p' hp' hp'p
    have hwB := ro_down hB hbB hwb
    obtain ⟨_, hdenE⟩ := (mem_roEmbedRaw_of_ro emb hA).mp (hsub hwB)
    obtain ⟨a, haA, v, hv, hvw, hva⟩ := hdenE w hw (Q.le_refl w hw)
    have haP := (mem_roCarrier.mp hA).2.1 haA
    have hcp : P.Compat p' a := by
      by_contra hnc
      exact emb.incompat p' hp' a haP hnc ⟨v, hv, hvw.trans hwp', hva⟩
    exact ⟨a, haA, hcp⟩

/-- Lift a `CompleteEmbedding P Q` to a `CompleteEmbedding (roPoset P) (roPoset Q)`. -/
def roCompleteEmbed (emb : CompleteEmbedding P Q) :
    CompleteEmbedding (roPoset P) (roPoset Q) :=
  let fn := ZFSet.pairSep (fun A B ↦ B = roEmbedRaw emb A) (roPoset P).P (roPoset Q).P
  have hdef : Definable2 M.carrier fun A B ↦ B = roEmbedRaw emb A := by
    have _ := P.P_mem; have _ := Q.P_mem; have _ := Q.le_mem; have _ := emb.fn_mem
    have hle := CapturePatterns.le_def Q
    have hcp := compat_def Q
    have hd : Definable2 M.carrier fun A B ↦
        ∀ q ∈ M.carrier, q ∈ B ↔ q ∈ Q.P ∧
          ∀ q' ∈ Q.P, Q.Le q' q → ∃ p ∈ P.P, p ∈ A ∧ Q.Compat q' (apply emb.fn p) := by
      zfdef [hle, hcp, def_app, app_mem]
    exact hd.of_iff fun ρ hρ ↦ by
      have hsm : ZFSet.sep (fun q ↦ ∃ p ∈ P.P, p ∈ ρ 0 ∧ q = apply emb.fn p) Q.P ∈ M.carrier := by
        have _ := hρ 0
        exact sep_mem_of_definable (by zfdef [def_app, app_mem]) Q.P_mem
      have hrm : roEmbedRaw emb (ρ 0) ∈ M.carrier := roClose_mem hsm
      constructor
      · intro hall; refine ZFSet.ext fun q ↦ ?_
        by_cases hq : q ∈ M.carrier
        · exact (hall q hq).trans (mem_roEmbedRaw emb).symm
        · exact ⟨fun h ↦ (hq (TransitiveModel.trans (hρ 1) h)).elim,
            fun h ↦ (hq (TransitiveModel.trans hrm h)).elim⟩
      · intro he q _; rw [he]; exact mem_roEmbedRaw emb
  have hfn_m : fn ∈ M.carrier := pairSep_mem hdef (roPoset P).P_mem (roPoset Q).P_mem
  have hfn_f : ZFSet.IsFunc (roPoset P).P (roPoset Q).P fn :=
    ⟨Filling.pairSep_subset, fun A hA ↦
      ⟨roEmbedRaw emb A, Filling.pair_mem_pairSep.mpr ⟨hA, roEmbedRaw_mem_ro emb hA, rfl⟩,
        fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
  have happ : ∀ {A}, A ∈ (roPoset P).P → apply fn A = roEmbedRaw emb A := fun {A} hA ↦
    apply_eq_of_mem (isFunction_of_isFunc hfn_f)
      (Filling.pair_mem_pairSep.mpr ⟨hA, roEmbedRaw_mem_ro emb hA, rfl⟩)
  { fn := fn
    fn_mem := hfn_m
    isFunc := hfn_f
    map_one := by
      rw [happ (roPoset P).one_mem_P]
      change roEmbedRaw emb P.P = Q.P
      refine ZFSet.ext fun q ↦ ⟨fun hq ↦ (mem_roEmbedRaw emb).mp hq |>.1, fun hq ↦
        (mem_roEmbedRaw emb).mpr ⟨hq, fun q' hq' _ ↦ ?_⟩⟩
      obtain ⟨p, hp, hred⟩ := emb.reduction q' hq'
      obtain ⟨w, hw, hwe, hwq⟩ := hred p hp (P.le_refl p hp)
      exact ⟨p, hp, hp, w, hw, hwq, hwe⟩
    mono := fun A hA B hB hle ↦ by
      rw [happ hA, happ hB]
      refine roPoset_le.mpr ⟨roEmbedRaw_mem_ro emb hA, roEmbedRaw_mem_ro emb hB, fun q hq ↦ ?_⟩
      obtain ⟨hqQ, hden⟩ := (mem_roEmbedRaw_of_ro emb hA).mp hq
      exact (mem_roEmbedRaw_of_ro emb hB).mpr ⟨hqQ, fun q' hq' hq'q ↦ by
        obtain ⟨p, hpA, hc⟩ := hden q' hq' hq'q
        exact ⟨p, (roPoset_le.mp hle).2.2 hpA, hc⟩⟩
    incompat := fun A hA B hB hinc ⟨C, hC, hCA, hCB⟩ ↦ by
      rw [happ hA] at hCA; rw [happ hB] at hCB
      have hpr := (roProjFn_le_iff_le_roEmbedRaw emb hA hC).mpr hCA
      have hpr2 := (roProjFn_le_iff_le_roEmbedRaw emb hB hC).mpr hCB
      exact hinc ⟨roProjFn emb C, roProjFn_mem_ro emb hC, hpr, hpr2⟩
    reduction := fun B hB ↦ by
      refine ⟨roProjFn emb B, roProjFn_mem_ro emb hB, fun A hA hle ↦ ?_⟩
      rw [happ hA]
      obtain ⟨p, hpA⟩ := ro_nonempty hA
      have hpP := (mem_roCarrier.mp hA).2.1 hpA
      obtain ⟨b, hbB, hc⟩ := ((mem_roProjFn emb).mp ((roPoset_le.mp hle).2.2 hpA)).2
        p hpP (P.le_refl p hpP)
      obtain ⟨w, hw, hwp, hwb⟩ := hc
      refine ⟨roElem Q w, roElem_mem_ro Q hw,
        (roElem_le_iff_mem hw (roEmbedRaw_mem_ro emb hA)).mpr
          ((mem_roEmbedRaw_of_ro emb hA).mpr ⟨hw, fun q' hq' hq'w ↦
            ⟨p, hpA, q', hq', Q.le_refl q' hq', hq'w.trans hwp⟩⟩),
        (roElem_le_iff_mem hw hB).mpr (ro_down hB hbB hwb)⟩ }

/-- Pointwise evaluation of `roCompleteEmbed`. -/
theorem apply_roCompleteEmbed (emb : CompleteEmbedding P Q) {A : ZFSet.{u}}
    (hA : A ∈ (roPoset P).P) :
    apply (roCompleteEmbed emb).fn A = roEmbedRaw emb A :=
  apply_eq_of_mem (isFunction_of_isFunc (roCompleteEmbed emb).isFunc)
    (Filling.pair_mem_pairSep.mpr ⟨hA, roEmbedRaw_mem_ro emb hA, rfl⟩)

/-- `roCompleteEmbed emb` maps `roElem P p` to `roElem Q (apply emb.fn p)`. -/
theorem apply_roCompleteEmbed_roElem (emb : CompleteEmbedding P Q) {p : ZFSet.{u}}
    (hp : p ∈ P.P) :
    apply (roCompleteEmbed emb).fn (roElem P p) = roElem Q (apply emb.fn p) := by
  rw [apply_roCompleteEmbed emb (roElem_mem_ro P hp)]
  refine ZFSet.ext fun q ↦ ?_
  rw [mem_roEmbedRaw_of_ro emb (roElem_mem_ro P hp), mem_roElem]
  refine and_congr_right fun _ ↦ forall₂_congr fun q' _ ↦ imp_congr_right fun _ ↦ ?_
  constructor
  · rintro ⟨a, ha, w, hw, hwq, hwa⟩
    obtain ⟨haP, hden⟩ := mem_roElem.mp ha
    obtain ⟨r, hr, hred⟩ := emb.reduction w hw
    have hra : P.Compat r a := by
      by_contra hnc
      obtain ⟨v, hv, hvr, hvw⟩ := hred r hr (P.le_refl r hr)
      exact emb.incompat r hr a haP hnc ⟨v, hv, hvr, hvw.trans hwa⟩
    obtain ⟨a', ha', ha'r, ha'a⟩ := hra
    obtain ⟨t, ht, hta', htp⟩ := hden a' ha' ha'a
    obtain ⟨v, hv, hvt, hvw⟩ := hred t ht (hta'.trans ha'r)
    exact ⟨v, hv, hvw.trans hwq, hvt.trans (emb.mono t ht p hp htp)⟩
  · intro hc; exact ⟨p, mem_roElem_self P hp, hc⟩

/-- Exact projection compatibility for `roProjGraph emb` and `roCompleteEmbed emb`. -/
theorem roProjGraph_compat (emb : CompleteEmbedding P Q) {A B : ZFSet.{u}}
    (hA : A ∈ (roPoset P).P) (hB : B ∈ (roPoset Q).P) :
    (roPoset P).Le (apply (roProjGraph emb) B) A ↔
      (roPoset Q).Le B (apply (roCompleteEmbed emb).fn A) := by
  have hpapp : apply (roProjGraph emb) B = roProjFn emb B :=
    apply_eq_of_mem (isFunction_of_isFunc (hasProjection_roProj emb).func)
      (Filling.pair_mem_pairSep.mpr ⟨hB, roProjFn_mem_ro emb hB, rfl⟩)
  rw [hpapp, apply_roCompleteEmbed emb hA]
  exact roProjFn_le_iff_le_roEmbedRaw emb hA hB

/-- `preimage` along `roCompleteEmbed emb` equals `projImage` along `roProjGraph emb`. -/
theorem roCompleteEmbed_preimage_eq (emb : CompleteEmbedding P Q) {G : Set ZFSet.{u}}
    (hG : IsGeneric (roPoset Q) G) :
    (roCompleteEmbed emb).preimage G = projImage (roPoset P) (roProjGraph emb) G := by
  ext A
  constructor
  · rintro ⟨hA, hmem⟩
    exact ⟨hA, apply (roCompleteEmbed emb).fn A, hmem,
      (roProjGraph_compat emb hA ((roCompleteEmbed emb).apply_mem_P hA)).mpr
        ((roPoset Q).le_refl _ ((roCompleteEmbed emb).apply_mem_P hA))⟩
  · rintro ⟨hA, B, hBG, hle⟩
    exact ⟨hA, hG.upward hBG ((roCompleteEmbed emb).apply_mem_P hA)
      ((roProjGraph_compat emb hA (hG.subset hBG)).mp hle)⟩

/-- Identity law for `roCompleteEmbed`. -/
theorem roCompleteEmbed_zero (emb : CompleteEmbedding P P)
    (hid : ∀ p ∈ P.P, apply emb.fn p = p) {A : ZFSet.{u}} (hA : A ∈ (roPoset P).P) :
    apply (roCompleteEmbed emb).fn A = A := by
  rw [apply_roCompleteEmbed emb hA]
  obtain ⟨_, hAsub, _, hAreg⟩ := mem_roCarrier.mp hA
  refine ZFSet.ext fun q ↦ ⟨fun hq ↦ ?_, fun hq ↦ ?_⟩
  · obtain ⟨hqP, hden⟩ := (mem_roEmbedRaw_of_ro emb hA).mp hq
    refine hAreg q hqP fun q' hq' hq'q ↦ ?_
    obtain ⟨p, hpA, hc⟩ := hden q' hq' hq'q
    rw [hid p (hAsub hpA)] at hc
    exact ⟨p, hpA, hc⟩
  · have hqP := hAsub hq
    exact (mem_roEmbedRaw_of_ro emb hA).mpr ⟨hqP, fun q' hq' hq'q ↦
      ⟨q', ro_down hA hq hq'q, by
        rw [hid q' hq']; exact ⟨q', hq', P.le_refl q' hq', P.le_refl q' hq'⟩⟩⟩

/-- Composition law for `roCompleteEmbed`. -/
theorem roCompleteEmbed_comp (e₁ : CompleteEmbedding P Q) (e₂ : CompleteEmbedding Q R)
    (e₁₂ : CompleteEmbedding P R)
    (hcomp : ∀ p ∈ P.P, apply e₁₂.fn p = apply e₂.fn (apply e₁.fn p))
    {A : ZFSet.{u}} (hA : A ∈ (roPoset P).P) :
    apply (roCompleteEmbed e₁₂).fn A =
      apply (roCompleteEmbed e₂).fn (apply (roCompleteEmbed e₁).fn A) := by
  have h1 := roEmbedRaw_mem_ro e₁ hA
  rw [apply_roCompleteEmbed e₁₂ hA, apply_roCompleteEmbed e₁ hA, apply_roCompleteEmbed e₂ h1]
  refine ZFSet.ext fun r ↦ ?_
  rw [mem_roEmbedRaw_of_ro e₁₂ hA, mem_roEmbedRaw_of_ro e₂ h1]
  refine and_congr_right fun _ ↦ forall₂_congr fun r' _ ↦ imp_congr_right fun _ ↦ ?_
  constructor
  · rintro ⟨p, hpA, hc⟩
    have hpP := (mem_roCarrier.mp hA).2.1 hpA
    have he1p := e₁.apply_mem_P hpP
    refine ⟨apply e₁.fn p, (mem_roEmbedRaw_of_ro e₁ hA).mpr
      ⟨he1p, fun q' hq' hq'1 ↦ ⟨p, hpA, q', hq', Q.le_refl q' hq', hq'1⟩⟩, ?_⟩
    rwa [← hcomp p hpP]
  · rintro ⟨q, hqE, w, hw, hwr', hwq⟩
    have hqQ := (mem_roCarrier.mp h1).2.1 hqE
    obtain ⟨_, hdenE⟩ := (mem_roEmbedRaw_of_ro e₁ hA).mp hqE
    obtain ⟨t, ht, hred⟩ := e₂.reduction w hw
    have htq : Q.Compat t q := by
      by_contra hnc
      obtain ⟨v, hv, hvt, hvw⟩ := hred t ht (Q.le_refl t ht)
      exact e₂.incompat t ht q hqQ hnc ⟨v, hv, hvt, hvw.trans hwq⟩
    obtain ⟨q', hq', hq't, hq'q⟩ := htq
    obtain ⟨p, hpA, u, hu, huq', hue1⟩ := hdenE q' hq' hq'q
    have hpP := (mem_roCarrier.mp hA).2.1 hpA
    obtain ⟨v, hv, hvu, hvw⟩ := hred u hu (huq'.trans hq't)
    exact ⟨p, hpA, v, hv, hvw.trans hwr',
      by rw [hcomp p hpP]; exact hvu.trans (e₂.mono u hu _ (e₁.apply_mem_P hpP) hue1)⟩

end RoCompleteEmbed

section NormToRo

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- Raw forward map for `normToRoIso`. -/
def normToRoRaw (P : ForcingPoset M.carrier) (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ normElem P.one p ∈ A) P.P

/-- Raw inverse map for `normToRoIso`. -/
def roToNormRaw (P : ForcingPoset M.carrier) (B : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ p ∈ B, x = normElem P.one p) (normPoset P).P

/-- Canonical regular-open equivalence `roPoset (normPoset P) ≃ roPoset P`
sending `A ↦ { p ∈ P.P | normElem P.one p ∈ A }`. -/
def normToRoIso (P : ForcingPoset M.carrier) :
    ForcingOrderIso (roPoset (normPoset P)) (roPoset P) := by
  have hdef_ne := def_normElem_eq_rf P.one P.one_mem
  have hto_m : ∀ {A}, A ∈ M.carrier → normToRoRaw P A ∈ M.carrier := fun {A} hA ↦
    sep_mem_of_definable (by
      have hd : Definable1 M.carrier fun p ↦ ∃ x ∈ M.carrier, x = normElem P.one p ∧ x ∈ A := by
        zfdef [hdef_ne]
      exact hd.of_iff fun ρ hρ ↦
        ⟨fun ⟨_, _, he, hm⟩ ↦ by change normElem P.one (ρ 0) ∈ A; rw [← he]; exact hm,
         fun hm ↦ ⟨normElem P.one (ρ 0), by
           unfold normElem; by_cases h : ρ 0 = P.one
           · simp [h, empty_mem]
           · simp [h, singleton_mem (hρ 0)], rfl, hm⟩⟩) P.P_mem
  have hinv_m : ∀ {B}, B ∈ M.carrier → roToNormRaw P B ∈ M.carrier := fun {_} _ ↦
    sep_mem_of_definable (by zfdef [hdef_ne]) (normPoset P).P_mem
  have hto_ro : ∀ {A}, A ∈ (roPoset (normPoset P)).P → normToRoRaw P A ∈ (roPoset P).P := by
    intro A hA
    obtain ⟨hAm, hAsub, hAne, hAreg⟩ := mem_roCarrier.mp hA
    obtain ⟨x₀, hx₀⟩ := (ZFSet.eq_empty_or_nonempty A).resolve_left hAne
    obtain ⟨p₀, hp₀, rfl⟩ := mem_normDom.mp (hAsub hx₀)
    refine mem_roCarrier.mpr ⟨hto_m hAm, ZFSet.sep_subset,
      fun he ↦ ZFSet.notMem_empty p₀ (he ▸ ZFSet.mem_sep.mpr ⟨hp₀, hx₀⟩), fun p hp hden ↦ ?_⟩
    refine ZFSet.mem_sep.mpr ⟨hp, hAreg (normElem P.one p) (mem_normDom.mpr ⟨p, hp, rfl⟩) ?_⟩
    intro x hx hxp
    obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hx
    obtain ⟨r, hr, w, hw, hwq, hwr⟩ := hden q hq ((normPoset_le hq hp).mp hxp)
    obtain ⟨hrP, hrA⟩ := ZFSet.mem_sep.mp hr
    exact ⟨normElem P.one r, hrA, normElem P.one w, mem_normDom.mpr ⟨w, hw, rfl⟩,
      (normPoset_le hw hq).mpr hwq, (normPoset_le hw hrP).mpr hwr⟩
  have hinv_ro : ∀ {B}, B ∈ (roPoset P).P → roToNormRaw P B ∈ (roPoset (normPoset P)).P := by
    intro B hB
    obtain ⟨hBm, hBsub, hBne, hBreg⟩ := mem_roCarrier.mp hB
    obtain ⟨p₀, hp₀⟩ := (ZFSet.eq_empty_or_nonempty B).resolve_left hBne
    have hp₀P := hBsub hp₀
    refine mem_roCarrier.mpr ⟨hinv_m hBm, ZFSet.sep_subset,
      fun he ↦ ZFSet.notMem_empty (normElem P.one p₀)
        (he ▸ ZFSet.mem_sep.mpr ⟨mem_normDom.mpr ⟨p₀, hp₀P, rfl⟩, p₀, hp₀, rfl⟩),
      fun x hx hden ↦ ?_⟩
    obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hx
    refine ZFSet.mem_sep.mpr ⟨hx, p, hBreg p hp fun q hq hqp ↦ ?_, rfl⟩
    obtain ⟨y, hy, w, hw, hwy, hwq⟩ := hden (normElem P.one q)
      (mem_normDom.mpr ⟨q, hq, rfl⟩) ((normPoset_le hq hp).mpr hqp)
    obtain ⟨_, r, hrB, rfl⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨w', hw', rfl⟩ := mem_normDom.mp hw
    have hrP := hBsub hrB
    exact ⟨r, hrB, w', hw', (normPoset_le hw' hq).mp hwy, (normPoset_le hw' hrP).mp hwq⟩
  let to_fn := ZFSet.pairSep (fun A B ↦ B = normToRoRaw P A)
    (roPoset (normPoset P)).P (roPoset P).P
  let inv_fn := ZFSet.pairSep (fun B A ↦ A = roToNormRaw P B)
    (roPoset P).P (roPoset (normPoset P)).P
  have hto_def : Definable2 M.carrier fun A B ↦ B = normToRoRaw P A := by
    have _ := P.P_mem
    have hd : Definable2 M.carrier fun A B ↦ ∀ p ∈ M.carrier, p ∈ B ↔
        p ∈ P.P ∧ ∃ x ∈ M.carrier, x = normElem P.one p ∧ x ∈ A := by zfdef [hdef_ne]
    exact hd.of_iff fun ρ hρ ↦ by
      have hm := hto_m (hρ 0)
      constructor
      · intro hall; refine ZFSet.ext fun p ↦ ?_
        by_cases hp : p ∈ M.carrier
        · rw [hall p hp, normToRoRaw, ZFSet.mem_sep]
          exact and_congr_right fun _ ↦
            ⟨fun ⟨_, _, he, ha⟩ ↦ he ▸ ha, fun ha ↦ ⟨normElem P.one p, by
              unfold normElem; by_cases h : p = P.one
              · simp [h, empty_mem]
              · simp [h, singleton_mem hp], rfl, ha⟩⟩
        · exact ⟨fun h ↦ (hp (TransitiveModel.trans (hρ 1) h)).elim,
            fun h ↦ (hp (TransitiveModel.trans hm h)).elim⟩
      · intro he p hp; rw [he, normToRoRaw, ZFSet.mem_sep]
        exact and_congr_right fun _ ↦
          ⟨fun ha ↦ ⟨normElem P.one p, by
            unfold normElem; by_cases h : p = P.one
            · simp [h, empty_mem]
            · simp [h, singleton_mem hp], rfl, ha⟩, fun ⟨_, _, he', ha⟩ ↦ he' ▸ ha⟩
  have hinv_def : Definable2 M.carrier fun B A ↦ A = roToNormRaw P B := by
    have _ := (normPoset P).P_mem
    have hd : Definable2 M.carrier fun B A ↦ ∀ x ∈ M.carrier, x ∈ A ↔
        x ∈ (normPoset P).P ∧ ∃ p ∈ B, x = normElem P.one p := by zfdef [hdef_ne]
    exact hd.of_iff fun ρ hρ ↦ by
      have hm := hinv_m (hρ 0)
      constructor
      · intro hall; refine ZFSet.ext fun x ↦ ?_
        by_cases hx : x ∈ M.carrier
        · rw [hall x hx, roToNormRaw, ZFSet.mem_sep]
        · exact ⟨fun h ↦ (hx (TransitiveModel.trans (hρ 1) h)).elim,
            fun h ↦ (hx (TransitiveModel.trans hm h)).elim⟩
      · intro he x _; rw [he, roToNormRaw, ZFSet.mem_sep]
  have hto_fn_m : to_fn ∈ M.carrier :=
    pairSep_mem hto_def (roPoset (normPoset P)).P_mem (roPoset P).P_mem
  have hinv_fn_m : inv_fn ∈ M.carrier :=
    pairSep_mem hinv_def (roPoset P).P_mem (roPoset (normPoset P)).P_mem
  have hto_f : ZFSet.IsFunc (roPoset (normPoset P)).P (roPoset P).P to_fn :=
    ⟨Filling.pairSep_subset, fun A hA ↦
      ⟨normToRoRaw P A, Filling.pair_mem_pairSep.mpr ⟨hA, hto_ro hA, rfl⟩,
        fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
  have hinv_f : ZFSet.IsFunc (roPoset P).P (roPoset (normPoset P)).P inv_fn :=
    ⟨Filling.pairSep_subset, fun B hB ↦
      ⟨roToNormRaw P B, Filling.pair_mem_pairSep.mpr ⟨hB, hinv_ro hB, rfl⟩,
        fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
  have hto_app : ∀ {A}, A ∈ (roPoset (normPoset P)).P → apply to_fn A = normToRoRaw P A :=
    fun {A} hA ↦ apply_eq_of_mem (isFunction_of_isFunc hto_f)
      (Filling.pair_mem_pairSep.mpr ⟨hA, hto_ro hA, rfl⟩)
  have hinv_app : ∀ {B}, B ∈ (roPoset P).P → apply inv_fn B = roToNormRaw P B :=
    fun {B} hB ↦ apply_eq_of_mem (isFunction_of_isFunc hinv_f)
      (Filling.pair_mem_pairSep.mpr ⟨hB, hinv_ro hB, rfl⟩)
  exact ForcingOrderIso.ofMutual hto_fn_m hinv_fn_m hto_f hinv_f
    (by
      rw [hto_app (roPoset (normPoset P)).one_mem_P]
      exact ZFSet.ext fun p ↦ ⟨fun hp ↦ (ZFSet.mem_sep.mp hp).1,
        fun hp ↦ ZFSet.mem_sep.mpr ⟨hp, mem_normDom.mpr ⟨p, hp, rfl⟩⟩⟩)
    (by
      rw [hinv_app (roPoset P).one_mem_P]
      exact ZFSet.ext fun x ↦ ⟨fun hx ↦ (ZFSet.mem_sep.mp hx).1, fun hx ↦ by
        obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hx
        exact ZFSet.mem_sep.mpr ⟨hx, p, hp, rfl⟩⟩)
    (fun A₁ hA₁ A₂ hA₂ hle ↦ by
      rw [hto_app hA₁, hto_app hA₂]
      exact roPoset_le.mpr ⟨hto_ro hA₁, hto_ro hA₂, fun p hp ↦
        let ⟨hpP, hpa⟩ := ZFSet.mem_sep.mp hp
        ZFSet.mem_sep.mpr ⟨hpP, (roPoset_le.mp hle).2.2 hpa⟩⟩)
    (fun B₁ hB₁ B₂ hB₂ hle ↦ by
      rw [hinv_app hB₁, hinv_app hB₂]
      exact roPoset_le.mpr ⟨hinv_ro hB₁, hinv_ro hB₂, fun x hx ↦
        let ⟨hxP, p, hpB, he⟩ := ZFSet.mem_sep.mp hx
        ZFSet.mem_sep.mpr ⟨hxP, p, (roPoset_le.mp hle).2.2 hpB, he⟩⟩)
    (fun A hA ↦ by
      rw [hto_app hA, hinv_app (hto_ro hA)]
      refine ZFSet.ext fun x ↦ ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩
      · obtain ⟨_, p, hp, rfl⟩ := ZFSet.mem_sep.mp hx
        exact (ZFSet.mem_sep.mp hp).2
      · have hxN := (mem_roCarrier.mp hA).2.1 hx
        obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hxN
        exact ZFSet.mem_sep.mpr ⟨hxN, p, ZFSet.mem_sep.mpr ⟨hp, hx⟩, rfl⟩)
    (fun B hB ↦ by
      rw [hinv_app hB, hto_app (hinv_ro hB)]
      refine ZFSet.ext fun p ↦ ⟨fun hp ↦ ?_, fun hp ↦ ?_⟩
      · obtain ⟨_, hmem⟩ := ZFSet.mem_sep.mp hp
        obtain ⟨_, q, hqB, he⟩ := ZFSet.mem_sep.mp hmem
        exact (normElem_inj he) ▸ hqB
      · have hpP := (mem_roCarrier.mp hB).2.1 hp
        exact ZFSet.mem_sep.mpr ⟨hpP, ZFSet.mem_sep.mpr
          ⟨mem_normDom.mpr ⟨p, hpP, rfl⟩, p, hp, rfl⟩⟩)

/-- Membership in `apply (normToRoIso P).toEmb.fn A`. -/
theorem mem_apply_normToRoIso (P : ForcingPoset M.carrier) {A p : ZFSet.{u}}
    (hA : A ∈ (roPoset (normPoset P)).P) :
    p ∈ apply (normToRoIso P).toEmb.fn A ↔ p ∈ P.P ∧ normElem P.one p ∈ A := by
  have heq : apply (normToRoIso P).toEmb.fn A = normToRoRaw P A := by
    have hmem := pair_apply_mem (isFunction_of_isFunc (normToRoIso P).toEmb.isFunc)
      ((dom_eq_of_isFunc (normToRoIso P).toEmb.isFunc).symm ▸ hA)
    exact (Filling.pair_mem_pairSep.mp hmem).2.2
  rw [heq, normToRoRaw, ZFSet.mem_sep]

/-- Translate any `normPoset P`-name `τ` into an equivalent `roPoset P`-name. -/
noncomputable def normToRoName (P : ForcingPoset M.carrier) (τ : ZFSet.{u}) : ZFSet.{u} :=
  (normToRoIso P).toEmb.mapName (ForcingOrderIso.roEmbedName (normPoset P) τ)

/-- `normToRoName P τ ∈ M.carrier` whenever `τ ∈ M.carrier`. -/
theorem normToRoName_mem (P : ForcingPoset M.carrier) {τ : ZFSet.{u}} (hτ : τ ∈ M.carrier) :
    normToRoName P τ ∈ M.carrier :=
  (normToRoIso P).toEmb.mapName_mem (ForcingOrderIso.roEmbedName_mem (normPoset P) hτ)

/-- `normToRoName P τ` is a valid `(roPoset P)`-name whenever `τ` is a `(normPoset P)`-name. -/
theorem normToRoName_isName (P : ForcingPoset M.carrier) {τ : ZFSet.{u}}
    (hτ : IsName (normPoset P).P τ) : IsName (roPoset P).P (normToRoName P τ) :=
  (normToRoIso P).toEmb.isName_mapName (ForcingOrderIso.roEmbedName_isName (normPoset P) hτ)

/-- `val (roFilter P G) (normToRoName P τ) = val (normFilter P G) τ`. -/
theorem val_normToRoName (P : ForcingPoset M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {τ : ZFSet.{u}} (hτ : IsName (normPoset P).P τ) :
    val (roFilter P G) (normToRoName P τ) = val (normFilter P G) τ := by
  have hpre : (normToRoIso P).toEmb.preimage (roFilter P G) =
      roFilter (normPoset P) (normFilter P G) := by
    ext A; constructor
    · rintro ⟨hA, _, p, hpG, hp_in⟩
      exact ⟨hA, normElem P.one p, ⟨p, hpG, rfl⟩,
        ((mem_apply_normToRoIso P hA).mp hp_in).2⟩
    · rintro ⟨hA, x, ⟨p, hpG, rfl⟩, hxA⟩
      exact ⟨hA, (normToRoIso P).toEmb.apply_mem_P hA, p, hpG,
        (mem_apply_normToRoIso P hA).mpr ⟨hG.subset hpG, hxA⟩⟩
  rw [normToRoName, (normToRoIso P).toEmb.val_mapName
      (ForcingOrderIso.roEmbedName_isName (normPoset P) hτ),
    hpre, ForcingOrderIso.val_roEmbedName (normPoset P) (normFilter_generic hG) hτ]

end NormToRo

end TopologyByExample.Forcing.CaptureWideModels
