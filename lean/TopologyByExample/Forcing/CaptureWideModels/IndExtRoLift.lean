/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtRoIso
public import TopologyByExample.Forcing.CaptureTheta.FanReadAllSeq

/-!
# Lifting `ReadTableTower` to `roPoset`

Provides `readTableTower_toRO`, converting any `T : ReadTableTower M X`
equipped with `CompleteEmbedding`s `emb n k : T.order n → T.order (n + k)`
commuting under composition and matching `T.forget` into a
`ReadTableTower M X` whose `order n` is `roPoset (T.order n)` and whose
`forget n k` is `roProjGraph (emb n k)`.

Together with `IndExtRoIso.roIso_of_dense_roMap`,
`ForcingOrderIso.readTableTower_of_iso`, and `towerRO_of_readTableTower_eq`,
this completes the `TowerRO` transport pipeline for all three successor steps
(`IndExtTree`, `IndExtFan`, `IndExtBorel`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureTheta CaptureBorelStep

section ToRO

variable {M : CTM.{u}} {X : ZFSet.{u}}

/-- Helper: definability of `C = roCone P p` inside any transitive `W` containing `P.P`, `P.le`. -/
private theorem def_roCone_eq_rl {W : Set ZFSet.{u}} [TransitiveModel W]
    (P : ForcingPoset M.carrier) (hPM : P.P ∈ W) (hLM : P.le ∈ W) :
    Definable2 W fun p C ↦ C = roCone P p := by
  have hle : Definable2 W P.Le := by unfold ForcingPoset.Le; zfdef
  have hcp : Definable2 W P.Compat := by unfold ForcingPoset.Compat; zfdef [hle]
  have hd : Definable2 W fun p C ↦
      ∀ x ∈ W, x ∈ C ↔ x ∈ P.P ∧ ∀ x' ∈ P.P, P.Le x' x → P.Compat x' p := by
    zfdef [hle, hcp]
  exact hd.of_iff fun ρ hρ ↦ by
    have hm : roCone P (ρ 0) ∈ W := by
      have hsp : Definable1 W fun x ↦ ∀ x' ∈ P.P, P.Le x' x → P.Compat x' (ρ 0) := by
        have _ := hρ 0; zfdef [hle, hcp]
      have heq : roCone P (ρ 0) =
          ZFSet.sep (fun x ↦ ∀ x' ∈ P.P, P.Le x' x → P.Compat x' (ρ 0)) P.P :=
        ZFSet.ext fun x ↦ by
          change x ∈ roElem P (ρ 0) ↔ _
          rw [mem_roElem, ZFSet.mem_sep]
      rw [heq]; exact sep_mem_of_definable hsp hPM
    constructor
    · intro hall; refine ZFSet.ext fun x ↦ ?_
      by_cases hx : x ∈ W
      · exact (hall x hx).trans mem_roElem.symm
      · exact ⟨fun h ↦ (hx (TransitiveModel.trans (hρ 1) h)).elim,
          fun h ↦ (hx (TransitiveModel.trans hm h)).elim⟩
    · intro he x _; rw [he]; exact mem_roElem

/-- Helper: `roFilter P (roPreFilter P H) = H` for every `roPoset P`-generic `H`. -/
private theorem roFilter_roPreFilter_rl {P : ForcingPoset M.carrier} {H : Set ZFSet.{u}}
    (hH : IsGeneric (roPoset P) H) :
    roFilter P (roPreFilter P H) = H := by
  ext A; constructor
  · rintro ⟨hA, p, ⟨hpP, hcone⟩, hpA⟩
    exact hH.upward hcone hA (roPoset_le.mpr ⟨roCone_mem_ro hpP, hA, roCone_sub_of_mem hA hpA⟩)
  · intro hA
    have hArc := hH.subset hA
    let D := ZFSet.sep (fun B ↦
      (∃ p ∈ A, ∃ C ∈ roCarrier P, C = roCone P p ∧ B ⊆ C) ∨
      ¬ (roPoset P).Compat B A) (roCarrier P)
    have hDm : D ∈ M.carrier := by
      have _ : A ∈ M.carrier := TransitiveModel.trans (roCarrier_mem P) hArc
      have hrc := def_roCone_eq_rl P P.P_mem P.le_mem
      have _ := roCarrier_mem P
      exact sep_mem_of_definable (by zfdef [hrc, compat_def (roPoset P)]) (roCarrier_mem P)
    have hDd : (roPoset P).IsDense D := fun B hB ↦ by
      by_cases hc : (roPoset P).Compat B A
      · obtain ⟨W, hW, hWB, hWA⟩ := hc
        obtain ⟨p, hpW⟩ := ro_nonempty hW
        have hpP := (mem_roCarrier.mp hW).2.1 hpW
        have hpA := (roPoset_le.mp hWA).2.2 hpW
        refine ⟨roCone P p, ZFSet.mem_sep.mpr ⟨roCone_mem_ro hpP,
            .inl ⟨p, hpA, roCone P p, roCone_mem_ro hpP, rfl, fun _ h ↦ h⟩⟩,
          roPoset_le.mpr ⟨roCone_mem_ro hpP, hB,
            (roCone_sub_of_mem hW hpW).trans (roPoset_le.mp hWB).2.2⟩⟩
      · exact ⟨B, ZFSet.mem_sep.mpr ⟨hB, .inr hc⟩, (roPoset P).le_refl B hB⟩
    obtain ⟨B, hBH, hBD⟩ := hH.meets_dense D hDm hDd
    rcases (ZFSet.mem_sep.mp hBD).2 with ⟨p, hpA, C, _, hCeq, hBsub⟩ | hnc
    · subst hCeq
      have hpP := (mem_roCarrier.mp hArc).2.1 hpA
      exact ⟨hArc, p, ⟨hpP, hH.upward hBH (roCone_mem_ro hpP)
        (roPoset_le.mpr ⟨hH.subset hBH, roCone_mem_ro hpP, hBsub⟩)⟩, hpA⟩
    · obtain ⟨W, hW, hWB, hWA⟩ := hH.directed hBH hA
      exact (hnc ⟨W, hH.subset hW, hWB, hWA⟩).elim

/-- Helper: `roPreFilter P (roFilter P G) = G` for every `P`-generic `G`. -/
private theorem roPreFilter_roFilter_rl {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) : roPreFilter P (roFilter P G) = G := by
  ext p; constructor
  · rintro ⟨hpP, _, q, hqG, hqc⟩
    let D := ZFSet.sep (fun r ↦ P.Le r p ∨ ¬ P.Compat r p) P.P
    have hDm : D ∈ M.carrier := by
      have _ : p ∈ M.carrier := TransitiveModel.trans P.P_mem hpP
      have _ := P.P_mem; have _ := P.le_mem
      exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def P, compat_def P]) P.P_mem
    have hDd : P.IsDense D := fun r hr ↦ by
      by_cases hc : P.Compat r p
      · obtain ⟨w, hw, hwr, hwp⟩ := hc
        exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inl hwp⟩, hwr⟩
      · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr hc⟩, P.le_refl r hr⟩
    obtain ⟨r, hrG, hrD⟩ := hG.meets_dense D hDm hDd
    rcases (ZFSet.mem_sep.mp hrD).2 with hrp | hnc
    · exact hG.upward hrG hpP hrp
    · obtain ⟨w, hwG, hwr, hwq⟩ := hG.directed hrG hqG
      obtain ⟨u, hu, huw, hup⟩ := (mem_roElem.mp hqc).2 w (hG.subset hwG) hwq
      exact (hnc ⟨u, hu, huw.trans hwr, hup⟩).elim
  · intro hpG
    exact ⟨hG.subset hpG, roCone_mem_ro (hG.subset hpG), p, hpG, mem_roCone_self (hG.subset hpG)⟩

/-- `roPreFilter P H` is `P`-generic with identical generic extension carrier. -/
theorem roPreFilter_generic_rl {P : ForcingPoset M.carrier} {H : Set ZFSet.{u}}
    (hH : IsGeneric (roPoset P) H) :
    ∃ hG : IsGeneric P (roPreFilter P H),
      (M.extend P hG).carrier = (M.extend (roPoset P) hH).carrier := by
  have hrc := def_roCone_eq_rl P P.P_mem P.le_mem
  have hfilt : IsFilter P (roPreFilter P H) := by
    refine ⟨fun _ h ↦ h.1, ⟨P.one_mem_P, by
        have heq : roCone P P.one = P.P := ZFSet.ext fun x ↦
          ⟨fun hx ↦ (mem_roElem.mp hx).1, fun hx ↦ mem_roElem.mpr ⟨hx,
            fun x' hx' _ ↦ ⟨x', hx', P.le_refl x' hx', P.le_one x' hx'⟩⟩⟩
        rw [heq]; exact hH.one_mem⟩, ?_, ?_⟩
    · intro p q ⟨hpP, hpH⟩ hqP hpq
      exact ⟨hqP, hH.upward hpH (roCone_mem_ro hqP)
        (roPoset_le.mpr ⟨roCone_mem_ro hpP, roCone_mem_ro hqP, roCone_mono hpq⟩)⟩
    · intro p q ⟨hpP, hpH⟩ ⟨hqP, hqH⟩
      obtain ⟨W, hWH, hWp, hWq⟩ := hH.directed hpH hqH
      let D := ZFSet.sep (fun B ↦
        (∃ r ∈ P.P, P.Le r p ∧ P.Le r q ∧ ∃ C ∈ roCarrier P, C = roCone P r ∧ B ⊆ C) ∨
        ¬ (roPoset P).Compat B W) (roCarrier P)
      have hDm : D ∈ M.carrier := by
        have _ : W ∈ M.carrier := TransitiveModel.trans (roCarrier_mem P) (hH.subset hWH)
        have _ : p ∈ M.carrier := TransitiveModel.trans P.P_mem hpP
        have _ : q ∈ M.carrier := TransitiveModel.trans P.P_mem hqP
        have _ := roCarrier_mem P
        have _ := (roPoset P).P_mem; have _ := (roPoset P).le_mem
        have hcp : Definable2 M.carrier (roPoset P).Compat := compat_def (roPoset P)
        have hle := CapturePatterns.le_def P
        have h1 : Definable1 M.carrier fun B ↦
            ∃ r ∈ P.P, P.Le r p ∧ P.Le r q ∧
              ∃ C ∈ roCarrier P, C = roCone P r ∧ B ⊆ C := by
          have _ := P.P_mem; zfdef [hle, hrc]
        have h2 : Definable1 M.carrier fun B ↦ ¬ (roPoset P).Compat B W := by
          have _ := TransitiveModel.trans (roCarrier_mem P) (hH.subset hWH)
          zfdef [hcp]
        exact sep_mem_of_definable
          ((h1.or h2).of_iff fun _ _ ↦ Iff.rfl) (roCarrier_mem P)
      have hDd : (roPoset P).IsDense D := fun B hB ↦ by
        by_cases hc : (roPoset P).Compat B W
        · obtain ⟨U, hU, hUB, hUW⟩ := hc
          obtain ⟨x, hxU⟩ := ro_nonempty hU
          have hxP := (mem_roCarrier.mp hU).2.1 hxU
          have hxW := (roPoset_le.mp hUW).2.2 hxU
          obtain ⟨_, hden1⟩ := mem_roElem.mp ((roPoset_le.mp hWp).2.2 hxW)
          obtain ⟨_, hden2⟩ := mem_roElem.mp ((roPoset_le.mp hWq).2.2 hxW)
          obtain ⟨w, hw, hwx, hwp⟩ := hden1 x hxP (P.le_refl x hxP)
          obtain ⟨r, hr, hrw, hrq⟩ := hden2 w hw hwx
          have hrU := ro_down hU hxU (hrw.trans hwx)
          exact ⟨roCone P r, ZFSet.mem_sep.mpr ⟨roCone_mem_ro hr,
              .inl ⟨r, hr, hrw.trans hwp, hrq, roCone P r, roCone_mem_ro hr, rfl, fun _ h ↦ h⟩⟩,
            roPoset_le.mpr ⟨roCone_mem_ro hr, hB,
              (roCone_sub_of_mem hU hrU).trans (roPoset_le.mp hUB).2.2⟩⟩
        · exact ⟨B, ZFSet.mem_sep.mpr ⟨hB, .inr hc⟩, (roPoset P).le_refl B hB⟩
      obtain ⟨B, hBH, hBD⟩ := hH.meets_dense D hDm hDd
      rcases (ZFSet.mem_sep.mp hBD).2 with ⟨r, hr, hrp, hrq, C, _, hCeq, hBsub⟩ | hnc
      · subst hCeq
        exact ⟨r, ⟨hr, hH.upward hBH (roCone_mem_ro hr)
          (roPoset_le.mpr ⟨hH.subset hBH, roCone_mem_ro hr, hBsub⟩)⟩, hrp, hrq⟩
      · obtain ⟨U, hU, hUB, hUW⟩ := hH.directed hBH hWH
        exact (hnc ⟨U, hH.subset hU, hUB, hUW⟩).elim
  have hG : IsGeneric P (roPreFilter P H) := by
    refine ⟨hfilt, fun D hDm hDd ↦ ?_⟩
    let D' := ZFSet.sep (fun A ↦ ∃ p ∈ D, ∃ C ∈ roCarrier P, C = roCone P p ∧ A ⊆ C)
      (roCarrier P)
    have hD'm : D' ∈ M.carrier := by
      have _ := roCarrier_mem P
      exact sep_mem_of_definable (by zfdef [hrc]) (roCarrier_mem P)
    have hD'd : (roPoset P).IsDense D' := fun A hA ↦ by
      obtain ⟨q, hqA⟩ := ro_nonempty hA
      have hqP := (mem_roCarrier.mp hA).2.1 hqA
      obtain ⟨p, hpD, hpq⟩ := hDd q hqP
      have hpP := hpq.mem_left
      have hpA := ro_down hA hqA hpq
      exact ⟨roCone P p, ZFSet.mem_sep.mpr ⟨roCone_mem_ro hpP, p, hpD,
          roCone P p, roCone_mem_ro hpP, rfl, fun _ h ↦ h⟩,
        roPoset_le.mpr ⟨roCone_mem_ro hpP, hA, roCone_sub_of_mem hA hpA⟩⟩
    obtain ⟨A, hAH, hAD'⟩ := hH.meets_dense D' hD'm hD'd
    obtain ⟨hArc, p, hpD, C, _, hCeq, hAsub⟩ := ZFSet.mem_sep.mp hAD'
    subst hCeq
    obtain ⟨q, hqA⟩ := ro_nonempty hArc
    have hqP := (mem_roCarrier.mp hArc).2.1 hqA
    obtain ⟨_, _, _, hwp⟩ := (mem_roElem.mp (hAsub hqA)).2 q hqP (P.le_refl q hqP)
    have hpP := hwp.mem_right
    exact ⟨p, ⟨hpP, hH.upward hAH (roCone_mem_ro hpP)
      (roPoset_le.mpr ⟨hArc, roCone_mem_ro hpP, hAsub⟩)⟩, hpD⟩
  obtain ⟨hH', hExt⟩ := ro_generic_of hG
  have heq : roFilter P (roPreFilter P H) = H := roFilter_roPreFilter_rl hH
  have hcast : ∀ {F₁ F₂ : Set ZFSet.{u}} (h : F₁ = F₂)
      (h1 : IsGeneric (roPoset P) F₁) (h2 : IsGeneric (roPoset P) F₂),
      (M.extend (roPoset P) h1).carrier = (M.extend (roPoset P) h2).carrier := by
    rintro _ _ rfl _ _; rfl
  exact ⟨hG, hExt.symm.trans (hcast heq hH' hH)⟩

/-- Helper: compatibility between `roPreFilter` and `projImage` along `roProjGraph`. -/
theorem projImage_roProj_eq_roFilter {Q P : ForcingPoset M.carrier}
    (i : CompleteEmbedding Q P) {H : Set ZFSet.{u}} (hH : IsGeneric (roPoset P) H) :
    projImage (roPoset Q) (roProjGraph i) H =
      roFilter Q (i.preimage (roPreFilter P H)) := by
  ext A; constructor
  · rintro ⟨hA, B, hBH, hBA⟩
    have hB := hH.subset hBH
    have hBi : apply (roProjGraph i) B ⊆ A := (roPoset_le.mp hBA).2.2
    let D := ZFSet.sep (fun C ↦
      (∃ q ∈ A, ∃ R ∈ roCarrier P, R = roCone P (apply i.fn q) ∧ C ⊆ R) ∨
      ¬ (roPoset P).Compat C B) (roCarrier P)
    have hDm : D ∈ M.carrier := by
      have _ : A ∈ M.carrier := TransitiveModel.trans (roCarrier_mem Q) hA
      have _ : B ∈ M.carrier := TransitiveModel.trans (roCarrier_mem P) hB
      have _ := i.fn_mem; have _ := roCarrier_mem P
      have hrc := def_roCone_eq_rl P P.P_mem P.le_mem
      exact sep_mem_of_definable
        (by zfdef [hrc, def_app, app_mem, compat_def (roPoset P)]) (roCarrier_mem P)
    have hDd : (roPoset P).IsDense D := fun C hC ↦ by
      by_cases hc : (roPoset P).Compat C B
      · obtain ⟨W, hW, hWC, hWB⟩ := hc
        obtain ⟨p, hpW⟩ := ro_nonempty hW
        have hpP := (mem_roCarrier.mp hW).2.1 hpW
        obtain ⟨q, hqQ, hred⟩ := i.reduction p hpP
        have hqA : q ∈ A := by
          refine hBi ?_
          rw [roProjGraph_apply i hB]
          refine (mem_roProjFn i).mpr ⟨hqQ, fun q' hq' hq'q ↦ ?_⟩
          obtain ⟨w, hw, hwq', hwp⟩ := hred q' hq' hq'q
          exact ⟨w, ro_down hB ((roPoset_le.mp hWB).2.2 hpW) hwp,
            w, hw, hwq', P.le_refl w hw⟩
        obtain ⟨w, hw, hwq, hwp⟩ := hred q hqQ (Q.le_refl q hqQ)
        have hwW := ro_down hW hpW hwp
        exact ⟨roCone P w, ZFSet.mem_sep.mpr ⟨roCone_mem_ro hw,
            .inl ⟨q, hqA, roCone P (apply i.fn q), roCone_mem_ro (i.apply_mem_P hqQ),
              rfl, roCone_mono hwq⟩⟩,
          roPoset_le.mpr ⟨roCone_mem_ro hw, hC,
            (roCone_sub_of_mem hW hwW).trans (roPoset_le.mp hWC).2.2⟩⟩
      · exact ⟨C, ZFSet.mem_sep.mpr ⟨hC, .inr hc⟩, (roPoset P).le_refl C hC⟩
    obtain ⟨C, hCH, hCD⟩ := hH.meets_dense D hDm hDd
    rcases (ZFSet.mem_sep.mp hCD).2 with ⟨q, hqA, R, _, hReq, hCsub⟩ | hnc
    · subst hReq
      have hqQ := (mem_roCarrier.mp hA).2.1 hqA
      exact ⟨hA, q, ⟨hqQ, i.apply_mem_P hqQ, hH.upward hCH (roCone_mem_ro (i.apply_mem_P hqQ))
        (roPoset_le.mpr ⟨hH.subset hCH, roCone_mem_ro (i.apply_mem_P hqQ), hCsub⟩)⟩, hqA⟩
    · obtain ⟨W, hW, hWC, hWB⟩ := hH.directed hCH hBH
      exact (hnc ⟨W, hH.subset hW, hWC, hWB⟩).elim
  · rintro ⟨hA, q, ⟨hqQ, hqP, hcone⟩, hqA⟩
    refine ⟨hA, roCone P (apply i.fn q), hcone, roPoset_le.mpr
      ⟨apply_mem_codomain (hasProjection_roProj i).func (roCone_mem_ro hqP), hA, ?_⟩⟩
    intro q' hq'
    rw [roProjGraph_apply i (roCone_mem_ro hqP)] at hq'
    obtain ⟨hq'Q, hden⟩ := (mem_roProjFn i).mp hq'
    refine (mem_roCarrier.mp hA).2.2.2 q' hq'Q fun q'' hq'' hq''q' ↦ ?_
    obtain ⟨b, hb, w, hw, hwq'', hwb⟩ := hden q'' hq'' hq''q'
    obtain ⟨u, hu, huw, huq⟩ := (mem_roElem.mp hb).2 w hw hwb
    have hcomp : Q.Compat q'' q := by
      by_contra hnc
      exact i.incompat q'' hq'' q hqQ hnc ⟨u, hu, huw.trans hwq'', huq⟩
    exact ⟨q, hqA, hcomp⟩

/-- Helper: `roProjGraph` acts as the identity when `emb` is the identity on `P.P`. -/
theorem apply_roProj_id_rl {P : ForcingPoset M.carrier}
    (i : CompleteEmbedding P P) (hid : ∀ p ∈ P.P, apply i.fn p = p)
    {A : ZFSet.{u}} (hA : A ∈ (roPoset P).P) :
    apply (roProjGraph i) A = A := by
  rw [roProjGraph_apply i hA]
  ext p; rw [mem_roProjFn]
  exact ⟨fun ⟨hp, hden⟩ ↦ (mem_roCarrier.mp hA).2.2.2 p hp fun p' hp' hle ↦ by
      obtain ⟨b, hb, hc⟩ := hden p' hp' hle
      rw [hid p' hp'] at hc; exact ⟨b, hb, hc⟩,
    fun hp ↦ ⟨(mem_roCarrier.mp hA).2.1 hp, fun p' hp' hle ↦
      ⟨p, hp, by rw [hid p' hp']; exact ⟨p', hp', P.le_refl p' hp', hle⟩⟩⟩⟩

/-- Helper: `roProjGraph` composes functorially when the underlying embeddings commute. -/
theorem apply_roProj_comp_rl {FP : ℕ → ForcingPoset M.carrier}
    (emb : ∀ n k, CompleteEmbedding (FP n) (FP (n + k)))
    (hcomp : ∀ m n k, ∀ p ∈ (FP m).P,
      apply (emb m (n + k)).fn p = apply (emb (m + n) k).fn (apply (emb m n).fn p))
    (m n k : ℕ) {A : ZFSet.{u}} (hA : A ∈ (roPoset (FP (m + (n + k)))).P) :
    apply (roProjGraph (emb m (n + k))) A =
      apply (roProjGraph (emb m n)) (apply (roProjGraph (emb (m + n) k)) A) := by
  have heq : m + (n + k) = m + n + k := (Nat.add_assoc m n k).symm
  have hA' : A ∈ (roPoset (FP (m + n + k))).P := heq ▸ hA
  have hB : apply (roProjGraph (emb (m + n) k)) A ∈ (roPoset (FP (m + n))).P :=
    apply_mem_codomain (hasProjection_roProj (emb (m + n) k)).func hA'
  rw [roProjGraph_apply (emb m (n + k)) hA,
    roProjGraph_apply (emb m n) hB,
    roProjGraph_apply (emb (m + n) k) hA']
  have hcast_c : ∀ {a b : ℕ} (h : a = b) {x y : ZFSet.{u}},
      (FP a).Compat x y ↔ (FP b).Compat x y := by rintro _ _ rfl _ _; exact Iff.rfl
  have hcast_l : ∀ {a b : ℕ} (h : a = b) {x y : ZFSet.{u}},
      (FP a).Le x y ↔ (FP b).Le x y := by rintro _ _ rfl _ _; exact Iff.rfl
  ext p; simp only [mem_roProjFn]
  constructor
  · rintro ⟨hp, hden⟩
    refine ⟨hp, fun p' hp' hle ↦ ?_⟩
    obtain ⟨b, hbA, hc⟩ := hden p' hp' hle
    rw [hcomp m n k p' hp'] at hc
    obtain ⟨w, hw, hw1, hw2⟩ := (hcast_c heq).mp hc
    obtain ⟨q₀, hq₀, hq₀_red⟩ := (emb (m + n) k).reduction w hw
    have hq₀_c : (FP (m + n)).Compat q₀ (apply (emb m n).fn p') := by
      by_contra hnc
      obtain ⟨u, hu, huq, huw⟩ := hq₀_red q₀ hq₀ ((FP (m + n)).le_refl q₀ hq₀)
      exact (emb (m + n) k).incompat q₀ hq₀ _ ((emb m n).apply_mem_P hp') hnc
        ⟨u, hu, huq, huw.trans hw1⟩
    have hq₀_in : q₀ ∈ (FP (m + n)).P ∧
        ∀ q' ∈ (FP (m + n)).P, (FP (m + n)).Le q' q₀ →
          ∃ b ∈ A, (FP (m + n + k)).Compat (apply (emb (m + n) k).fn q') b := by
      refine ⟨hq₀, fun q' hq' hq'q ↦ ?_⟩
      obtain ⟨u, hu, huq', huw⟩ := hq₀_red q' hq' hq'q
      exact ⟨b, hbA, u, hu, huq', huw.trans hw2⟩
    exact ⟨q₀, hq₀_in, hq₀_c.symm⟩
  · rintro ⟨hp, hden⟩
    refine ⟨hp, fun p' hp' hle ↦ ?_⟩
    obtain ⟨q, hqB, u, hu, hu_p', hu_q⟩ := hden p' hp' hle
    obtain ⟨_, hq_den⟩ := hqB
    obtain ⟨b, hbA, v, hv, hvu, hvb⟩ := hq_den u hu hu_q
    refine ⟨b, hbA, ?_⟩
    rw [hcomp m n k p' hp']
    exact (hcast_c heq.symm).mp
      ⟨v, hv, hvu.trans ((emb (m + n) k).mono u hu _ ((emb m n).apply_mem_P hp') hu_p'), hvb⟩

/-- Helper: transport `evalCodeOn`, `HasEval`, `Positive` across equal transitive models. -/
private theorem evalCodeOn_cast_rl {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
    (h : W₁ = W₂) {k : ℕ} {C z : ZFSet.{u}} :
    evalCodeOn W₁ k C z ↔ evalCodeOn W₂ k C z := by subst h; exact Iff.rfl

private theorem hasEval_cast_rl {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
    (h : W₁ = W₂) {Y m C B : ZFSet.{u}} :
    HasEval W₁ Y m C B ↔ HasEval W₂ Y m C B := by subst h; exact Iff.rfl

private theorem positive_cast_rl {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
    (h : W₁ = W₂) {Y m B : ZFSet.{u}} :
    Positive W₁ Y m B ↔ Positive W₂ Y m B := by subst h; exact Iff.rfl

private theorem evalCodeOn_empty_false_rl {W : Set ZFSet.{u}} [TransitiveModel W]
    {n : ℕ} (hn : 0 < n) {z : ZFSet.{u}} : ¬ evalCodeOn W n (emptyCode W n) z := by
  rintro ⟨B, _, hEB, hzB⟩
  exact ZFSet.notMem_empty z
    (HasEval.unique hEB (hasEval_emptyCode (V := W) (X := cantorRealsIn W)
      cantorRealsIn_mem hn) ▸ hzB)

set_option maxHeartbeats 400000 in
-- `zfdef` over `Good` / `unionCode` / `roPoset` needs extra elaboration budget.
/-- Helper: read every `A ∈ (roPoset P).P` uniformly in `W₀` as a `unionCode` of codes
from a countable maximal antichain `K ⊆ A` in `M.carrier`. -/
private theorem read_tab_toRO_rl {W₀ : CTM.{u}} {P : ForcingPoset M.carrier}
    {f_read : ZFSet.{u}} {n : ℕ} (hn : 0 < n)
    (hsubM : M.carrier ⊆ W₀.carrier)
    (hfM : f_read ∈ W₀.carrier)
    (hfF : ZFSet.IsFunc P.P (powersetIn W₀.carrier (codeBase (zfNat n))) f_read)
    (hfEv : ∀ p ∈ P.P, ∃ B ∈ W₀.carrier,
      HasEval W₀.carrier (cantorRealsIn W₀.carrier) (zfNat n) (apply f_read p) B)
    (hccc : HasCCC M.carrier P) :
    ∃ f_read' ∈ W₀.carrier,
      ZFSet.IsFunc (roPoset P).P (powersetIn W₀.carrier (codeBase (zfNat n))) f_read' ∧
      (∀ A ∈ (roPoset P).P, ∃ B ∈ W₀.carrier,
        HasEval W₀.carrier (cantorRealsIn W₀.carrier) (zfNat n) (apply f_read' A) B) ∧
      ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (_hW : W₀.carrier ⊆ W)
        (G : Set ZFSet.{u}) (_hG : IsGeneric P G) (z : ZFSet.{u}),
        z ∈ tuples W (cantorRealsIn W) (zfNat n) →
        (∀ p ∈ P.P, p ∈ G ↔ evalCodeOn W n (apply f_read p) z) →
        ∀ A ∈ (roPoset P).P, A ∈ roFilter P G ↔ evalCodeOn W n (apply f_read' A) z := by
  classical
  have hcb_m : codeBase.{u} (zfNat n) ∈ W₀.carrier :=
    codeBase_mem (TransitiveModel.trans (M := W₀.carrier) omega_mem (zfNat_mem_omega n))
  have hpcb_m : powersetIn W₀.carrier (codeBase (zfNat n)) ∈ W₀.carrier := powersetIn_mem hcb_m
  have hempty_m : emptyCode W₀.carrier n ∈ W₀.carrier := emptyCode_mem n
  have hempty_sub : emptyCode W₀.carrier n ⊆ codeBase (zfNat n) :=
    (hasEval_emptyCode cantorRealsIn_mem hn).1
  have hPM : P.P ∈ W₀.carrier := hsubM P.P_mem
  have hLM : P.le ∈ W₀.carrier := hsubM P.le_mem
  have hrcM : roCarrier P ∈ W₀.carrier := hsubM (roCarrier_mem P)
  have hωM : ZFSet.omega.{u} ∈ W₀.carrier := omega_mem
  have hPM_pow : powersetIn M.carrier P.P ∈ W₀.carrier := hsubM (powersetIn_mem P.P_mem)
  have hdu := def_unionCode_eq (W₀ := W₀.carrier) n
  let Good (A u : ZFSet.{u}) : Prop :=
    ZFSet.IsFunc ZFSet.omega.{u} (powersetIn W₀.carrier (codeBase (zfNat n))) u ∧
    (∀ k ∈ ZFSet.omega.{u},
      (∃ p ∈ A, apply u k = apply f_read p) ∨ apply u k = emptyCode W₀.carrier n) ∧
    ∃ K ∈ powersetIn M.carrier P.P,
      K ⊆ A ∧ (∀ q ∈ A, ∃ p ∈ K, P.Compat q p) ∧
      ∀ p ∈ K, ∃ k ∈ ZFSet.omega.{u}, apply u k = apply f_read p
  have hGood_def : Definable2 W₀.carrier Good := by
    let R_cb := powersetIn W₀.carrier (codeBase (zfNat n))
    have hfun : Definable1 W₀.carrier fun u ↦ ZFSet.IsFunc ZFSet.omega.{u} R_cb u := by
      have hd : Definable1 W₀.carrier fun u ↦
          u ⊆ ZFSet.prod ZFSet.omega.{u} R_cb ∧
          ∀ k ∈ ZFSet.omega.{u}, ∃ C ∈ R_cb, ZFSet.pair k C ∈ u ∧
            ∀ C' ∈ R_cb, ZFSet.pair k C' ∈ u → C' = C := by
        have _ : ZFSet.prod ZFSet.omega.{u} R_cb ∈ W₀.carrier := prod_mem hωM hpcb_m
        zfdef
      exact hd.of_iff fun ρ _ ↦ by
        change _ ↔ ZFSet.IsFunc ZFSet.omega.{u} R_cb (ρ 0)
        constructor
        · rintro ⟨hsub, htot⟩; refine ⟨hsub, fun k hk ↦ ?_⟩
          obtain ⟨C, hC, hkp, huniq⟩ := htot k hk
          exact ⟨C, hkp, fun C' hkp' ↦ huniq C' (ZFSet.pair_mem_prod.mp (hsub hkp')).2 hkp'⟩
        · rintro ⟨hsub, htot⟩; refine ⟨hsub, fun k hk ↦ ?_⟩
          obtain ⟨C, hkp, huniq⟩ := htot k hk
          exact ⟨C, (ZFSet.pair_mem_prod.mp (hsub hkp)).2, hkp, fun C' _ hkp' ↦ huniq C' hkp'⟩
    have hle : Definable2 W₀.carrier P.Le := by unfold ForcingPoset.Le; zfdef
    have hcp : Definable2 W₀.carrier P.Compat := by unfold ForcingPoset.Compat; zfdef [hle]
    exact (by zfdef [hfun, def_app, app_mem, hcp] :
      Definable2 W₀.carrier fun A u ↦
        ZFSet.IsFunc ZFSet.omega.{u} R_cb u ∧
        (∀ k ∈ ZFSet.omega.{u},
          (∃ p ∈ A, apply u k = apply f_read p) ∨ apply u k = emptyCode W₀.carrier n) ∧
        ∃ K ∈ powersetIn M.carrier P.P,
          K ⊆ A ∧ (∀ q ∈ A, ∃ p ∈ K, P.Compat q p) ∧
          ∀ p ∈ K, ∃ k ∈ ZFSet.omega.{u}, apply u k = apply f_read p)
  have hR_def : Definable2 W₀.carrier fun A C ↦
      ∃ u ∈ W₀.carrier, Good A u ∧
        ∀ w ∈ W₀.carrier, w ∈ C ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
          (w ∈ codeBase (zfNat n) ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
            ∃ y ∈ codeLabel (zfNat n),
              ZFSet.pair t y ∈ apply u j ∧ w = ZFSet.pair (consSeq j t) y) := by
    zfdef [hGood_def, hdu]
  have hex : ∀ A ∈ (roPoset P).P, ∃ C ∈ powersetIn W₀.carrier (codeBase (zfNat n)),
      ∃ u ∈ W₀.carrier, Good A u ∧ C = unionCode n u := by
    intro A hA
    obtain ⟨hAm, hAsub, _, _⟩ := mem_roCarrier.mp hA
    obtain ⟨K, hKa, hKA, hKmax⟩ := exists_max_antichain_in_subset P hAm hAsub
    obtain ⟨hKm, hKac⟩ := (mem_antichainsIn P).mp hKa
    obtain ⟨inj, hinjm, hinj⟩ := hccc K hKm hKac
    let u := ZFSet.pairSep (fun k C ↦
      (∃ p ∈ K, ZFSet.pair p k ∈ inj ∧ C = apply f_read p) ∨
      ((¬ ∃ p ∈ K, ZFSet.pair p k ∈ inj) ∧ C = emptyCode W₀.carrier n))
      ZFSet.omega.{u} (powersetIn W₀.carrier (codeBase (zfNat n)))
    have hKW : K ∈ W₀.carrier := hsubM hKm
    have hinjW : inj ∈ W₀.carrier := hsubM hinjm
    have hum : u ∈ W₀.carrier := pairSep_mem (by zfdef [def_app, app_mem]) hωM hpcb_m
    have huf : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn W₀.carrier (codeBase (zfNat n))) u :=
      ⟨Filling.pairSep_subset, fun k hk ↦ by
        by_cases h : ∃ p ∈ K, ZFSet.pair p k ∈ inj
        · obtain ⟨p, hpK, hpk⟩ := h
          have hpP := hAsub (hKA hpK)
          refine ⟨apply f_read p,
            Filling.pair_mem_pairSep.mpr ⟨hk, apply_mem_codomain hfF hpP, .inl ⟨p, hpK, hpk, rfl⟩⟩,
            fun C hC ↦ ?_⟩
          rcases (Filling.pair_mem_pairSep.mp hC).2.2 with ⟨p', hp'K, hp'k, rfl⟩ | ⟨hno, _⟩
          · exact congrArg (apply f_read) (hinj.2 p' hp'K p hpK k hk hp'k hpk)
          · exact (hno ⟨p, hpK, hpk⟩).elim
        · refine ⟨emptyCode W₀.carrier n,
            Filling.pair_mem_pairSep.mpr
              ⟨hk, (mem_powersetIn hcb_m).mpr ⟨hempty_m, hempty_sub⟩, .inr ⟨h, rfl⟩⟩,
            fun C hC ↦ ?_⟩
          rcases (Filling.pair_mem_pairSep.mp hC).2.2 with ⟨p', hp'K, hp'k, _⟩ | ⟨_, rfl⟩
          · exact (h ⟨p', hp'K, hp'k⟩).elim
          · rfl⟩
    have hu_good : Good A u := by
      refine ⟨huf, fun k hk ↦ ?_, K, (mem_powersetIn P.P_mem).mpr ⟨hKm, hKA.trans hAsub⟩,
        hKA, fun q hqA ↦ hKmax q hqA, fun p hpK ↦ ?_⟩
      · have hpair := CaptureVertices.graph huf hk
        rcases (Filling.pair_mem_pairSep.mp hpair).2.2 with ⟨p, hpK, _, heq⟩ | ⟨_, heq⟩
        · exact .inl ⟨p, hKA hpK, heq⟩
        · exact .inr heq
      · obtain ⟨k, hpk, _⟩ := hinj.1.2 p hpK
        have hkw := (ZFSet.pair_mem_prod.mp (hinj.1.1 hpk)).2
        have hval := apply_eq_of_mem (isFunction_of_isFunc huf)
          (Filling.pair_mem_pairSep.mpr
            ⟨hkw, apply_mem_codomain hfF (hAsub (hKA hpK)), .inl ⟨p, hpK, hpk, rfl⟩⟩)
        exact ⟨k, hkw, hval⟩
    exact ⟨unionCode n u, (mem_powersetIn hcb_m).mpr ⟨unionCode_mem n hum, unionCode_sub_base n u⟩,
      u, hum, hu_good, rfl⟩
  obtain ⟨f_read', hf'M, hf'F, hf'spec⟩ :=
    exists_selector_of_definable hrcM hpcb_m hR_def fun A hA ↦ by
      obtain ⟨C, hCP, u, hum, hug, rfl⟩ := hex A hA
      exact ⟨unionCode n u, hCP, u, hum, hug, fun w _ ↦ by
        rw [unionCode, ZFSet.mem_insert_iff, ZFSet.mem_sep]⟩
  have hf'_wit : ∀ A ∈ (roPoset P).P, ∃ u ∈ W₀.carrier,
      Good A u ∧ apply f_read' A = unionCode n u :=
    fun A hA ↦ by
      obtain ⟨u, hum, hug, heq⟩ := hf'spec A hA
      exact ⟨u, hum, hug, unionCode_eq_of_pred n hum
        ((mem_powersetIn hcb_m).mp (apply_mem_codomain hf'F hA)).1 heq⟩
  refine ⟨f_read', hf'M, hf'F, fun A hA ↦ ?_, fun W _ hW G hG z hz hread A hA ↦ ?_⟩
  · obtain ⟨u, hum, hug, heq⟩ := hf'_wit A hA
    rw [heq]
    have husub : ∀ k ∈ ZFSet.omega.{u}, apply u k ⊆ codeBase (zfNat n) := fun k hk ↦
      ((mem_powersetIn hcb_m).mp (apply_mem_codomain hug.1 hk)).2
    have hkev : ∀ k ∈ ZFSet.omega.{u}, ∃ B ∈ W₀.carrier,
        HasEval W₀.carrier (cantorRealsIn W₀.carrier) (zfNat n) (apply u k) B := fun k hk ↦ by
      rcases hug.2.1 k hk with ⟨p, hpA, hup⟩ | hue
      · rw [hup]; exact hfEv p ((mem_roCarrier.mp hA).2.1 hpA)
      · rw [hue]
        exact ⟨∅, empty_mem W₀.carrier,
          hasEval_emptyCode (V := W₀.carrier) (X := cantorRealsIn W₀.carrier)
            cantorRealsIn_mem hn⟩
    exact (exists_eval_unionCode_of_sub hum husub hkev).2.2.1
  · obtain ⟨u, hum, hug, heq⟩ := hf'_wit A hA
    rw [heq]
    have husub : ∀ k ∈ ZFSet.omega.{u}, apply u k ⊆ codeBase (zfNat n) := fun k hk ↦
      ((mem_powersetIn hcb_m).mp (apply_mem_codomain hug.1 hk)).2
    have hkev : ∀ k ∈ ZFSet.omega.{u}, ∃ B ∈ W₀.carrier,
        HasEval W₀.carrier (cantorRealsIn W₀.carrier) (zfNat n) (apply u k) B := fun k hk ↦ by
      rcases hug.2.1 k hk with ⟨p, hpA, hup⟩ | hue
      · rw [hup]; exact hfEv p ((mem_roCarrier.mp hA).2.1 hpA)
      · rw [hue]
        exact ⟨∅, empty_mem W₀.carrier,
          hasEval_emptyCode (V := W₀.carrier) (X := cantorRealsIn W₀.carrier)
            cantorRealsIn_mem hn⟩
    rw [(exists_eval_unionCode_of_sub hum husub hkev).2.2.2 W hW z hz]
    constructor
    · rintro ⟨_, q, hqG, hqA⟩
      have hqP := hG.subset hqG
      obtain ⟨K, hKp, hKA, hKmax, hKu⟩ := hug.2.2
      obtain ⟨hKm, hKP⟩ := (mem_powersetIn P.P_mem).mp hKp
      let D := ZFSet.sep (fun r ↦ (∃ p ∈ K, P.Le r p) ∨ ¬ P.Compat r q) P.P
      have hDm : D ∈ M.carrier := by
        have _ : q ∈ M.carrier := TransitiveModel.trans P.P_mem hqP
        have _ := P.P_mem; have _ := P.le_mem
        exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def P, compat_def P]) P.P_mem
      have hDd : P.IsDense D := fun r hr ↦ by
        by_cases hc : P.Compat r q
        · obtain ⟨w, hw, hwr, hwq⟩ := hc
          have hwA := ro_down hA hqA hwq
          obtain ⟨p, hpK, z, hz, hzw, hzp⟩ := hKmax w hwA
          exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, .inl ⟨p, hpK, hzp⟩⟩, hzw.trans hwr⟩
        · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr hc⟩, P.le_refl r hr⟩
      obtain ⟨r, hrG, hrD⟩ := hG.meets_dense D hDm hDd
      rcases (ZFSet.mem_sep.mp hrD).2 with ⟨p, hpK, hrp⟩ | hnc
      · obtain ⟨k, hk, hup⟩ := hKu p hpK
        have hpG := hG.upward hrG (hKP hpK) hrp
        exact ⟨k, hk, by rwa [hup, ← hread p (hKP hpK)]⟩
      · obtain ⟨w, hwG, hwr, hwq⟩ := hG.directed hrG hqG
        exact (hnc ⟨w, hG.subset hwG, hwr, hwq⟩).elim
    · rintro ⟨k, hk, hec⟩
      rcases hug.2.1 k hk with ⟨p, hpA, hup⟩ | hue
      · rw [hup] at hec
        have hpP : p ∈ P.P := (mem_roCarrier.mp hA).2.1 hpA
        exact ⟨hA, p, (hread p hpP).mpr hec, hpA⟩
      · rw [hue] at hec
        obtain ⟨B, -, hEB, hzB⟩ := hec
        exact (ZFSet.notMem_empty z
          (HasEval.unique hEB
            (hasEval_emptyCode_lift (W₀ := W₀.carrier) (W := W) hW hn) ▸ hzB)).elim

/-- Helper: `roPoset` quotient link for `readTableTower_toRO`. -/
theorem ro_quotient_rl (T : ReadTableTower M X)
    (emb : ∀ n k, CompleteEmbedding (T.order n) (T.order (n + k)))
    (hproj_compat : ∀ n k p q, p ∈ (T.order n).P → q ∈ (T.order (n + k)).P →
      ((T.order n).Le (apply (T.forget n k) q) p ↔ (T.order (n + k)).Le q (apply (emb n k).fn p)))
    (n : ℕ) (H : Set ZFSet.{u}) (hH : IsGeneric (roPoset (T.order n)) H) (k : ℕ) :
    ∃ e ∈ (M.extend (roPoset (T.order n)) hH).carrier,
      ZFSet.IsFunc
        (positives (M.extend (roPoset (T.order n)) hH).carrier X (zfNat k))
        (quotientCarrier (roPoset (T.order n)) (roPoset (T.order (n + k)))
          (roProjGraph (emb n k)) H) e ∧
      ∀ A ∈ positives (M.extend (roPoset (T.order n)) hH).carrier X (zfNat k),
        ∀ B ∈ positives (M.extend (roPoset (T.order n)) hH).carrier X (zfNat k),
          (quotientPoset (roPoset (T.order n)) (roPoset (T.order (n + k)))
            (roProjGraph (emb n k)) (hasProjection_roProj (emb n k)) hH).Compat
            (apply e A) (apply e B) →
          Positive (M.extend (roPoset (T.order n)) hH).carrier X (zfNat k) (A ∩ B) := by
  obtain ⟨hG, hExt⟩ := roPreFilter_generic_rl hH
  obtain ⟨e, hem, hef, hcompat⟩ := T.quotient n (roPreFilter (T.order n) H) hG k
  let W := (M.extend (T.order n) hG).carrier
  let W' := (M.extend (roPoset (T.order n)) hH).carrier
  let Q_old := quotientCarrier (T.order n) (T.order (n + k)) (T.forget n k)
    (roPreFilter (T.order n) H)
  let Q_new := quotientCarrier (roPoset (T.order n)) (roPoset (T.order (n + k)))
    (roProjGraph (emb n k)) H
  have hQ_m : Q_new ∈ W' :=
    quotientCarrier_mem _ _ _ (hasProjection_roProj (emb n k)) hH
  have hcone_in_Q : ∀ r ∈ Q_old, roCone (T.order (n + k)) r ∈ Q_new := fun r hr ↦ by
    obtain ⟨hrP, hfr⟩ := (mem_quotientCarrier (hπ := T.proj n k) hG).mp hr
    refine (mem_quotientCarrier (hπ := hasProjection_roProj (emb n k)) hH).mpr
      ⟨roCone_mem_ro hrP, ?_⟩
    rw [← roFilter_roPreFilter_rl hH]
    refine ⟨apply_mem_codomain (hasProjection_roProj (emb n k)).func (roCone_mem_ro hrP),
      apply (T.forget n k) r, hfr, ?_⟩
    rw [roProjGraph_apply (emb n k) (roCone_mem_ro hrP)]
    refine (mem_roProjFn (emb n k)).mpr ⟨hfr.1, fun q' hq' hle ↦ ?_⟩
    obtain ⟨w, hw, hwr, hwq'⟩ := (T.proj n k).lift r hrP q' hq' hle
    exact ⟨r, mem_roCone_self hrP, w, hw,
      (hproj_compat n k q' w hq' hw).mp (by exact hwq'), hwr⟩
  let e' := ZFSet.pairSep (fun A B ↦ B = roCone (T.order (n + k)) (apply e A))
    (positives W' X (zfNat k)) Q_new
  have hpos_eq : positives W' X (zfNat k) = positives W X (zfNat k) := by
    have aux : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
        W₁ = W₂ → positives W₁ X (zfNat k) = positives W₂ X (zfNat k) := by
      rintro _ _ _ _ rfl; rfl
    exact aux hExt.symm
  have he'_m : e' ∈ W' := by
    have hpos_m : positives W' X (zfNat k) ∈ W' :=
      positives_mem (subset_genericExtension _ hH.one_mem T.X_mem)
        (TransitiveModel.trans omega_mem (zfNat_mem_omega k))
    have _ : e ∈ W' := by
      change e ∈ (M.extend (roPoset (T.order n)) hH).carrier
      rw [← hExt]; exact hem
    have hrc_d := def_roCone_eq_rl (W := W') (T.order (n + k))
      (subset_genericExtension _ hH.one_mem (T.order (n + k)).P_mem)
      (subset_genericExtension _ hH.one_mem (T.order (n + k)).le_mem)
    exact pairSep_mem (by zfdef [hrc_d, def_app, app_mem]) hpos_m hQ_m
  have he'_f : ZFSet.IsFunc (positives W' X (zfNat k)) Q_new e' :=
    ⟨Filling.pairSep_subset, fun A hA ↦
      ⟨roCone (T.order (n + k)) (apply e A),
       Filling.pair_mem_pairSep.mpr
         ⟨hA, hcone_in_Q _ (apply_mem_codomain hef (hpos_eq ▸ hA)), rfl⟩,
       fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
  refine ⟨e', he'_m, he'_f, fun A hA B hB hcp ↦ ?_⟩
  rw [apply_eq_of_mem (isFunction_of_isFunc he'_f)
      (Filling.pair_mem_pairSep.mpr
        ⟨hA, hcone_in_Q _ (apply_mem_codomain hef (hpos_eq ▸ hA)), rfl⟩),
    apply_eq_of_mem (isFunction_of_isFunc he'_f)
      (Filling.pair_mem_pairSep.mpr
        ⟨hB, hcone_in_Q _ (apply_mem_codomain hef (hpos_eq ▸ hB)), rfl⟩)] at hcp
  obtain ⟨C, hC, hCA, hCB⟩ := hcp
  obtain ⟨hCQ, hCf⟩ := (mem_quotientCarrier (hπ := hasProjection_roProj (emb n k)) hH).mp hC
  obtain ⟨r, hrC⟩ := ro_nonempty hCQ
  have hrP := (mem_roCarrier.mp hCQ).2.1 hrC
  have hrA := (roPoset_le.mp ((quotientPoset_le
    (hπ := hasProjection_roProj (emb n k)) hH).mp hCA).1).2.2 hrC
  have hrB := (roPoset_le.mp ((quotientPoset_le
    (hπ := hasProjection_roProj (emb n k)) hH).mp hCB).1).2.2 hrC
  obtain ⟨w, hw, hwr, hweA⟩ := (mem_roElem.mp hrA).2 r hrP ((T.order (n + k)).le_refl r hrP)
  obtain ⟨u, hu, huw, hueB⟩ := (mem_roElem.mp hrB).2 w hw hwr
  have hcomp_old : (quotientPoset (T.order n) (T.order (n + k)) (T.forget n k)
      (T.proj n k) hG).Compat (apply e A) (apply e B) := by
    let a₀ := apply e A
    let b₀ := apply e B
    have ha₀_Q : a₀ ∈ Q_old := apply_mem_codomain hef (hpos_eq ▸ hA)
    have hb₀_Q : b₀ ∈ Q_old := apply_mem_codomain hef (hpos_eq ▸ hB)
    have ha₀P : a₀ ∈ (T.order (n + k)).P :=
      ((mem_quotientCarrier (hπ := T.proj n k) hG).mp ha₀_Q).1
    have hb₀P : b₀ ∈ (T.order (n + k)).P :=
      ((mem_quotientCarrier (hπ := T.proj n k) hG).mp hb₀_Q).1
    have ha₀M : a₀ ∈ M.carrier := TransitiveModel.trans (T.order (n + k)).P_mem ha₀P
    have hb₀M : b₀ ∈ M.carrier := TransitiveModel.trans (T.order (n + k)).P_mem hb₀P
    let D_hit := ZFSet.sep (fun q ↦
      (∃ u ∈ (T.order (n + k)).P, (T.order (n + k)).Le u a₀ ∧ (T.order (n + k)).Le u b₀ ∧
        (T.order n).Le q (apply (T.forget n k) u)) ∨
      ¬ ∃ u ∈ (T.order (n + k)).P, (T.order (n + k)).Le u a₀ ∧ (T.order (n + k)).Le u b₀ ∧
        (T.order n).Compat q (apply (T.forget n k) u)) (T.order n).P
    have hDh_m : D_hit ∈ M.carrier := by
      have _ := (T.order n).P_mem; have _ := (T.order n).le_mem
      have _ := (T.order (n + k)).P_mem; have _ := (T.order (n + k)).le_mem
      have _ := (T.proj n k).mem
      have hle_n := CapturePatterns.le_def (T.order n)
      have hle_nk := CapturePatterns.le_def (T.order (n + k))
      have hcp_n := compat_def (T.order n)
      exact sep_mem_of_definable (by zfdef [hle_n, hle_nk, hcp_n, def_app, app_mem])
        (T.order n).P_mem
    have hDh_d : (T.order n).IsDense D_hit := fun q hq ↦ by
      by_cases h : ∃ u ∈ (T.order (n + k)).P, (T.order (n + k)).Le u a₀ ∧
          (T.order (n + k)).Le u b₀ ∧ (T.order n).Compat q (apply (T.forget n k) u)
      · obtain ⟨u, hu, hua, hub, v, hv, hvq, hvu⟩ := h
        exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, .inl ⟨u, hu, hua, hub, hvu⟩⟩, hvq⟩
      · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inr h⟩, (T.order n).le_refl q hq⟩
    obtain ⟨q₀, hq₀G, hq₀D⟩ := hG.meets_dense D_hit hDh_m hDh_d
    have hqH : apply (roProjGraph (emb n k)) C ∈ H := hCf
    rw [← roFilter_roPreFilter_rl hH] at hqH
    obtain ⟨_, q₁, hq₁G, hq₁C⟩ := hqH
    obtain ⟨q₂, hq₂G, hq₂0, hq₂1⟩ := hG.directed hq₀G hq₁G
    have hq₂P := hG.subset hq₂G
    rw [roProjGraph_apply (emb n k) hCQ] at hq₁C
    obtain ⟨b, hbC, s, hs, hs_q₂, hs_b⟩ := (mem_roProjFn (emb n k)).mp hq₁C |>.2 q₂ hq₂P hq₂1
    have hsP : s ∈ (T.order (n + k)).P := hs
    have hsA := (roPoset_le.mp ((quotientPoset_le
      (hπ := hasProjection_roProj (emb n k)) hH).mp hCA).1).2.2 (ro_down hCQ hbC hs_b)
    have hsB := (roPoset_le.mp ((quotientPoset_le
      (hπ := hasProjection_roProj (emb n k)) hH).mp hCB).1).2.2 (ro_down hCQ hbC hs_b)
    obtain ⟨w, hw, hws, hwa⟩ := (mem_roElem.mp hsA).2 s hsP ((T.order (n + k)).le_refl s hsP)
    obtain ⟨u, hu, huw, hub⟩ := (mem_roElem.mp hsB).2 w hw hws
    have hfu_le : (T.order n).Le (apply (T.forget n k) u) q₂ :=
      (hproj_compat n k q₂ u hq₂P hu).mpr ((huw.trans hws).trans hs_q₂)
    rcases (ZFSet.mem_sep.mp hq₀D).2 with ⟨u', hu', hu'a, hu'b, hq₀u'⟩ | hno
    · have hu'_old : u' ∈ Q_old := (mem_quotientCarrier (hπ := T.proj n k) hG).mpr
        ⟨hu', hG.upward hq₀G (apply_mem_codomain (T.proj n k).func hu') hq₀u'⟩
      exact ⟨u', hu'_old,
        (quotientPoset_le (hπ := T.proj n k) hG).mpr ⟨hu'a, hu'_old, ha₀_Q⟩,
        (quotientPoset_le (hπ := T.proj n k) hG).mpr ⟨hu'b, hu'_old, hb₀_Q⟩⟩
    · exact (hno ⟨u, hu, huw.trans hwa, hub, apply (T.forget n k) u,
        apply_mem_codomain (T.proj n k).func hu, hfu_le.trans hq₂0,
        (T.order n).le_refl _ (apply_mem_codomain (T.proj n k).func hu)⟩).elim
  exact (positive_cast_rl hExt).mp (hcompat A (hpos_eq ▸ hA) B (hpos_eq ▸ hB) hcomp_old)

set_option linter.longDeclaration false in
/-- Lift any `ReadTableTower M X` equipped with commuting `CompleteEmbedding`s
into a `ReadTableTower M X` on `n ↦ roPoset (T.order n)` with
`forget n k = roProjGraph (emb n k)`. -/
@[nolint defsWithUnderscore]
def readTableTower_toRO (T : ReadTableTower M X)
    (emb : ∀ n k, CompleteEmbedding (T.order n) (T.order (n + k)))
    (hemb_zero : ∀ n, ∀ p ∈ (T.order n).P, apply (emb n 0).fn p = p)
    (hemb_comp : ∀ m n k, ∀ p ∈ (T.order m).P,
      apply (emb m (n + k)).fn p = apply (emb (m + n) k).fn (apply (emb m n).fn p))
    (hpre_eq : ∀ n k {G : Set ZFSet.{u}}, IsGeneric (T.order (n + k)) G →
      (emb n k).preimage G = projImage (T.order n) (T.forget n k) G)
    (hproj_compat : ∀ n k p q, p ∈ (T.order n).P → q ∈ (T.order (n + k)).P →
      ((T.order n).Le (apply (T.forget n k) q) p ↔ (T.order (n + k)).Le q (apply (emb n k).fn p))) :
    ReadTableTower M X :=
  let ST := roTowerOfEmbed T.order T.ccc emb
    (fun n k r p hp ↦ by
      have h := hemb_comp n k r p hp
      have hm := (emb n (k + r)).apply_mem_P hp
      exact ⟨by rw [← h]; exact (T.order (n + (k + r))).le_refl _ hm,
        by rw [← h]; exact (T.order (n + (k + r))).le_refl _ hm⟩)
    (ro_quotient_rl T emb hproj_compat)
  have hproj_nk : ∀ n k {H : Set ZFSet.{u}} (hH : IsGeneric (roPoset (T.order (n + k))) H),
      projImage (T.order n) (T.forget n k) (roPreFilter (T.order (n + k)) H) =
        roPreFilter (T.order n) (projImage (roPoset (T.order n)) (roProjGraph (emb n k)) H) :=
    fun n k H hH ↦ by
      obtain ⟨hG, -⟩ := roPreFilter_generic_rl hH
      have hpr := projImage_roProj_eq_roFilter (emb n k) hH
      rw [hpre_eq n k hG] at hpr
      have h1 := congrArg (roPreFilter (T.order n)) hpr
      rw [roPreFilter_roFilter_rl (projImage_generic (T.proj n k) hG)] at h1
      exact h1.symm
  { toStrongThetaTower := ST
    X_mem := T.X_mem
    X_sub_cantor := T.X_sub_cantor
    z_name := fun n ↦ ForcingOrderIso.roEmbedName (T.order n) (T.z_name n)
    z_isName := fun n ↦ ⟨ForcingOrderIso.roEmbedName_mem _ (T.z_isName n).mem,
      ForcingOrderIso.roEmbedName_isName _ (T.z_isName n).isName⟩
    z_mem_tuples := fun n H hH ↦ by
      obtain ⟨hG, hExt⟩ := roPreFilter_generic_rl hH
      have hF : roFilter (T.order n) (roPreFilter (T.order n) H) = H := roFilter_roPreFilter_rl hH
      have hv := ForcingOrderIso.val_roEmbedName (T.order n) hG (T.z_isName n).isName
      rw [hF] at hv; rw [hv]
      have aux : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
          W₁ = W₂ → ∀ {z}, z ∈ tuples W₁ (cantorRealsIn W₁) (zfNat n) →
            z ∈ tuples W₂ (cantorRealsIn W₂) (zfNat n) := by
        rintro _ _ _ _ rfl _ h; exact h
      exact aux hExt (T.z_mem_tuples n _ hG)
    z_dropLast := fun n k H hH ↦ by
      obtain ⟨hG, -⟩ := roPreFilter_generic_rl hH
      have hF := roFilter_roPreFilter_rl hH
      have hF_n := projImage_roProj_eq_roFilter (emb n k) hH
      rw [hpre_eq n k hG] at hF_n
      have hv1 := ForcingOrderIso.val_roEmbedName (T.order (n + k)) hG (T.z_isName (n + k)).isName
      rw [hF] at hv1
      have hv2 := ForcingOrderIso.val_roEmbedName (T.order n)
        (projImage_generic (T.proj n k) hG) (T.z_isName n).isName
      rw [← hF_n] at hv2
      rw [hv1, T.z_dropLast n k _ hG]
      exact hv2.symm
    code_nonpos_false := fun n k H₀ hH₀ C B hCm hev hnp H₁ hH₁ hproj ↦ by
      obtain ⟨hG₀, hExt₀⟩ := roPreFilter_generic_rl hH₀
      obtain ⟨hG₁, hExt₁⟩ := roPreFilter_generic_rl hH₁
      have hF₁ := roFilter_roPreFilter_rl hH₁
      have hpr_G : projImage (T.order n) (T.forget n k) (roPreFilter (T.order (n + k)) H₁) =
          roPreFilter (T.order n) H₀ := by
        rw [hproj_nk n k hH₁]; exact congrArg (roPreFilter (T.order n)) hproj
      intro hec
      have hv1 := ForcingOrderIso.val_roEmbedName (T.order (n + k)) hG₁ (T.z_isName (n + k)).isName
      rw [hF₁] at hv1; rw [hv1] at hec
      exact T.code_nonpos_false n k _ hG₀ C B (hExt₀.symm ▸ hCm)
        ((hasEval_cast_rl hExt₀.symm).mp hev) (fun hp ↦ hnp ((positive_cast_rl hExt₀).mp hp))
        _ hG₁ hpr_G ((evalCodeOn_cast_rl hExt₁.symm).mp hec)
    code_pos_mem_quotient := fun n k H₀ hH₀ C B hCm hev hpos ↦ by
      obtain ⟨hG₀, hExt₀⟩ := roPreFilter_generic_rl hH₀
      have hF₀ := roFilter_roPreFilter_rl hH₀
      obtain ⟨r, hrQ, hhit⟩ := T.code_pos_mem_quotient n k _ hG₀ C B (hExt₀.symm ▸ hCm)
        ((hasEval_cast_rl hExt₀.symm).mp hev) ((positive_cast_rl hExt₀.symm).mp hpos)
      obtain ⟨hrP, hfr⟩ := (mem_quotientCarrier (hπ := T.proj n k) hG₀).mp hrQ
      refine ⟨roCone (T.order (n + k)) r,
        (mem_quotientCarrier (hπ := hasProjection_roProj (emb n k)) hH₀).mpr
          ⟨roCone_mem_ro hrP, by
            rw [← hF₀]
            refine ⟨apply_mem_codomain (hasProjection_roProj (emb n k)).func (roCone_mem_ro hrP),
              apply (T.forget n k) r, hfr, ?_⟩
            rw [roProjGraph_apply (emb n k) (roCone_mem_ro hrP)]
            refine (mem_roProjFn (emb n k)).mpr ⟨hfr.1, fun q' hq' hle ↦ ?_⟩
            obtain ⟨w, hw, hwr, hwq'⟩ := (T.proj n k).lift r hrP q' hq' hle
            exact ⟨r, mem_roCone_self hrP, w, hw,
              (hproj_compat n k q' w hq' hw).mp (by exact hwq'), hwr⟩⟩,
        fun H₁ hH₁ hrH₁ hproj ↦ ?_⟩
      obtain ⟨hG₁, hExt₁⟩ := roPreFilter_generic_rl hH₁
      have hF₁ := roFilter_roPreFilter_rl hH₁
      have hpr_G : projImage (T.order n) (T.forget n k) (roPreFilter (T.order (n + k)) H₁) =
          roPreFilter (T.order n) H₀ := by
        rw [hproj_nk n k hH₁]; exact congrArg (roPreFilter (T.order n)) hproj
      have hv1 := ForcingOrderIso.val_roEmbedName (T.order (n + k)) hG₁ (T.z_isName (n + k)).isName
      rw [hF₁] at hv1; rw [hv1]
      exact (evalCodeOn_cast_rl hExt₁).mp (hhit _ hG₁ ⟨hrP, hrH₁⟩ hpr_G)
    forget_add_zero := fun m A hA ↦ apply_roProj_id_rl (emb m 0) (hemb_zero m) hA
    forget_comp := fun m n k A hA ↦ apply_roProj_comp_rl emb hemb_comp m n k hA
    read_cond := fun n hn A hA H₀ hH₀ ↦ by
      obtain ⟨hG₀, hExt₀⟩ := roPreFilter_generic_rl hH₀
      obtain ⟨f_read, hfM, hfF, hfEv, hfRead⟩ := T.read_tab n hn _ hG₀
      obtain ⟨f_read', hf'M, hf'F, hf'Ev, hf'Read⟩ :=
        read_tab_toRO_rl hn (subset_genericExtension _ hG₀.one_mem) hfM hfF hfEv (T.ccc n)
      have hcb_m : codeBase.{u} (zfNat n) ∈ (M.extend (T.order 0) hG₀).carrier :=
        codeBase_mem (TransitiveModel.trans (M := (M.extend (T.order 0) hG₀).carrier)
          omega_mem (zfNat_mem_omega n))
      obtain ⟨hCM, hCsub⟩ := (mem_powersetIn hcb_m).mp (apply_mem_codomain hf'F hA)
      obtain ⟨B, hBM, hBev⟩ := hf'Ev A hA
      have hev_cast : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
          W₁ = W₂ → HasEval W₁ (cantorRealsIn W₁) (zfNat n) (apply f_read' A) B →
          HasEval W₂ (cantorRealsIn W₂) (zfNat n) (apply f_read' A) B := by
        rintro _ _ _ _ rfl; exact id
      refine ⟨apply f_read' A, hExt₀ ▸ hCM, hCsub, ⟨B, hExt₀ ▸ hBM, hev_cast hExt₀ hBev⟩,
        fun H hH hproj ↦ ?_⟩
      have hH' : IsGeneric (roPoset (T.order (0 + n))) H := by
        have h0 : 0 + n = n := Nat.zero_add n
        exact h0.symm ▸ (show IsGeneric (roPoset (T.order n)) H from hH)
      obtain ⟨hG, hExt⟩ := roPreFilter_generic_rl hH
      have hF := roFilter_roPreFilter_rl hH
      have hpr_G : projImage (T.order 0) (T.forget 0 n) (roPreFilter (T.order n) H) =
          roPreFilter (T.order 0) H₀ := by
        have := hproj_nk 0 n hH'
        have hp : projImage (roPoset (T.order 0)) (roProjGraph (emb 0 n)) H = H₀ := hproj
        simpa [Nat.zero_add, hp] using this
      have hsub_0n : (M.extend (T.order 0) hG₀).carrier ⊆ (M.extend (T.order n) hG).carrier := by
        have h := projImage_ext_sub (by simpa [Nat.zero_add] using T.proj 0 n) hG
        have hc : ∀ {F₁ F₂ : Set ZFSet.{u}} (he : F₁ = F₂)
            (h1 : IsGeneric (T.order 0) F₁) (h2 : IsGeneric (T.order 0) F₂),
            (M.extend (T.order 0) h1).carrier = (M.extend (T.order 0) h2).carrier := by
          rintro _ _ rfl _ _; rfl
        rwa [hc hpr_G _ hG₀] at h
      have hv := ForcingOrderIso.val_roEmbedName (T.order n) hG (T.z_isName n).isName
      rw [hF] at hv; rw [hv]
      have hiff := hf'Read (M.extend (T.order n) hG).carrier hsub_0n
        _ hG _ (T.z_mem_tuples n _ hG) (hfRead _ hG hpr_G) A hA
      rw [hF] at hiff
      exact hiff.trans (evalCodeOn_cast_rl hExt)
    read_tab := fun n hn H₀ hH₀ ↦ by
      obtain ⟨hG₀, hExt₀⟩ := roPreFilter_generic_rl hH₀
      obtain ⟨f_read, hfM, hfF, hfEv, hfRead⟩ := T.read_tab n hn _ hG₀
      obtain ⟨f_read', hf'M, hf'F, hf'Ev, hf'Read⟩ :=
        read_tab_toRO_rl hn (subset_genericExtension _ hG₀.one_mem) hfM hfF hfEv (T.ccc n)
      have hpow_eq : powersetIn (M.extend (T.order 0) hG₀).carrier (codeBase (zfNat n)) =
          powersetIn (M.extend (roPoset (T.order 0)) hH₀).carrier (codeBase (zfNat n)) := by
        have aux : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
            W₁ = W₂ → powersetIn W₁ (codeBase (zfNat n)) = powersetIn W₂ (codeBase (zfNat n)) := by
          rintro _ _ _ _ rfl; rfl
        exact aux hExt₀
      have hev_cast : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
          W₁ = W₂ → ∀ {C B}, HasEval W₁ (cantorRealsIn W₁) (zfNat n) C B →
          HasEval W₂ (cantorRealsIn W₂) (zfNat n) C B := by
        rintro _ _ _ _ rfl _ _; exact id
      refine ⟨f_read', hExt₀ ▸ hf'M, hpow_eq ▸ hf'F, fun A hA ↦ ?_,
        fun H hH hproj A hA ↦ ?_⟩
      · obtain ⟨B, hBM, hBev⟩ := hf'Ev A hA
        exact ⟨B, hExt₀ ▸ hBM, hev_cast hExt₀ hBev⟩
      · have hH' : IsGeneric (roPoset (T.order (0 + n))) H := by
          have h0 : 0 + n = n := Nat.zero_add n
          exact h0.symm ▸ (show IsGeneric (roPoset (T.order n)) H from hH)
        obtain ⟨hG, hExt⟩ := roPreFilter_generic_rl hH
        have hF := roFilter_roPreFilter_rl hH
        have hpr_G : projImage (T.order 0) (T.forget 0 n) (roPreFilter (T.order n) H) =
            roPreFilter (T.order 0) H₀ := by
          have := hproj_nk 0 n hH'
          have hp : projImage (roPoset (T.order 0)) (roProjGraph (emb 0 n)) H = H₀ := hproj
          simpa [Nat.zero_add, hp] using this
        have hsub_0n : (M.extend (T.order 0) hG₀).carrier ⊆ (M.extend (T.order n) hG).carrier := by
          have h := projImage_ext_sub (by simpa [Nat.zero_add] using T.proj 0 n) hG
          have hc : ∀ {F₁ F₂ : Set ZFSet.{u}} (he : F₁ = F₂)
              (h1 : IsGeneric (T.order 0) F₁) (h2 : IsGeneric (T.order 0) F₂),
              (M.extend (T.order 0) h1).carrier = (M.extend (T.order 0) h2).carrier := by
            rintro _ _ rfl _ _; rfl
          rwa [hc hpr_G _ hG₀] at h
        have hv := ForcingOrderIso.val_roEmbedName (T.order n) hG (T.z_isName n).isName
        rw [hF] at hv; rw [hv]
        have hiff := hf'Read (M.extend (T.order n) hG).carrier hsub_0n
          _ hG _ (T.z_mem_tuples n _ hG) (hfRead _ hG hpr_G) A hA
        rw [hF] at hiff
        exact hiff.trans (evalCodeOn_cast_rl hExt) }

end ToRO

end TopologyByExample.Forcing.CaptureWideModels
