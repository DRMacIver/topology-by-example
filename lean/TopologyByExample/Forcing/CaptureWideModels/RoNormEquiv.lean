/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideStageBorelUltra
public import TopologyByExample.Forcing.CaptureTheta.FanDecomp
public import TopologyByExample.Forcing.CaptureTheta.TupleFan
public import TopologyByExample.Forcing.CaptureWideModels.PosExtStage

/-!
# Forcing equivalence between `normPoset P` and `roPoset P`

Bridges the `normPoset (S.iters n).poset` convention used by
`RemapStep{Fan,Tree,Borel}` and `BorelTableSeq` with the `roPoset (S.iters n).poset`
convention used by `LimitTowerBuild.limit_strongThetaTower` and
`FanTower.roFanTower`:

1. `roPreFilter_roFilter_eq`: `roPreFilter P (roFilter P G) = G` for every
   `P`-generic filter `G`.
2. `ro_generic_of_norm` / `norm_generic_of_ro`: exact carrier-preserving
   bijection between `normPoset P`-generics and `roPoset P`-generics.
3. `roNorm_proj_comm`: `roProjImage` matches `S.emb`'s preimage across
   `roFilter` and `normFilter` (wrapping `TupleFan.roProjImage_eq_roFilter_preimage`).
4. `unroName`, `mem_unroName`, `unroName_isName`, `unroName_mem`, and
   `val_unroName`: pulls any `roPoset P`-name `τ` back to a `P`-name with
   identical generic evaluation `val G (unroName P τ) = val (roFilter P G) τ`.
5. `hasPosExt_cast_eq`: transports `HasPosExt` across carrier equalities.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureTheta

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier}

/-! ### 1. Exact filter bijection `P ↔ roPoset P ↔ normPoset P` -/

/-- Round-trip `roPreFilter P (roFilter P G) = G` for any `P`-generic filter `G`. -/
theorem roPreFilter_roFilter_eq {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    roPreFilter P (roFilter P G) = G := by
  ext p; constructor
  · rintro ⟨hpP, -, q, hqG, hqCone⟩
    have hD : Definable1 M.carrier fun r ↦ P.Le r p ∨ ¬ P.Compat r p := by
      have _ := P.P_mem; have _ := trans P.P_mem hpP
      zfdef [CapturePatterns.le_def P, compat_def P]
    obtain ⟨r, hrG, hdec, -⟩ := hG.meets_definable_denseBelow hqG hD fun w hw _ ↦ by
      by_cases hc : P.Compat w p
      · obtain ⟨v, hv, hvw, hvp⟩ := hc
        exact ⟨v, hv, hvw, .inl hvp⟩
      · exact ⟨w, hw, P.le_refl w hw, .inr hc⟩
    rcases hdec with hle | hnc
    · exact hG.upward hrG hpP hle
    · exfalso
      obtain ⟨s, hsG, hsq, hsr⟩ := hG.directed hqG hrG
      have hsP := hG.subset hsG
      have hsCone : s ∈ roCone P p :=
        (mem_roCarrier.mp (roCone_mem_ro hpP)).2.2.2.down hqCone hsP hsq
      obtain ⟨a, ha, hcs⟩ := (mem_roClose.mp hsCone).2 s hsP (P.le_refl s hsP)
      rw [ZFSet.mem_singleton] at ha; subst ha
      obtain ⟨v, hv, hvs, hvp⟩ := hcs
      exact hnc ⟨v, hv, hvs.trans hsr, hvp⟩
  · intro hpG
    have hpP := hG.subset hpG
    exact ⟨hpP, roCone_mem_ro hpP, p, hpG, mem_roCone_self hpP⟩

/-- Carrier equality between `P` and `normPoset P` generic extensions. -/
private theorem extend_normFilter_eq_rn (P : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    (M.extend (normPoset P) (normFilter_generic hG)).carrier = (M.extend P hG).carrier := by
  have hG' := normFilter_generic hG
  refine Set.ext fun x ↦ ⟨?_, ?_⟩
  · rintro ⟨τ, hτM, hτN, rfl⟩
    let i := unnormEmbed P
    have hpre : i.preimage G = normFilter P G := by
      ext y; constructor
      · rintro ⟨hy, hmem⟩
        obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hy
        have he : apply i.fn (normElem P.one p) = p :=
          apply_eq_of_mem (isFunction_of_isFunc i.isFunc)
            (Filling.pair_mem_pairSep.mpr ⟨hy, hp, rfl⟩)
        rw [he] at hmem; exact ⟨p, hmem, rfl⟩
      · rintro ⟨p, hp, rfl⟩
        have hy := mem_normDom.mpr ⟨p, hG.subset hp, rfl⟩
        have he : apply i.fn (normElem P.one p) = p :=
          apply_eq_of_mem (isFunction_of_isFunc i.isFunc)
            (Filling.pair_mem_pairSep.mpr ⟨hy, hG.subset hp, rfl⟩)
        exact ⟨hy, he.symm ▸ hp⟩
    refine ⟨i.mapName τ, i.mapName_mem hτM, i.isName_mapName hτN, ?_⟩
    rw [i.val_mapName (G := G) hτN, hpre]
  · rintro ⟨τ, hτM, hτN, rfl⟩
    let i := normEmbed P
    have hpre : i.preimage (normFilter P G) = G := by
      ext p; constructor
      · rintro ⟨hp, p', hp', heq⟩
        have he : apply i.fn p = normElem P.one p :=
          apply_eq_of_mem (isFunction_of_isFunc i.isFunc)
            (Filling.pair_mem_pairSep.mpr ⟨hp, mem_normDom.mpr ⟨p, hp, rfl⟩, rfl⟩)
        rw [he] at heq
        exact (normElem_inj heq) ▸ hp'
      · intro hp
        have he : apply i.fn p = normElem P.one p :=
          apply_eq_of_mem (isFunction_of_isFunc i.isFunc)
            (Filling.pair_mem_pairSep.mpr ⟨hG.subset hp, mem_normDom.mpr ⟨p, hG.subset hp, rfl⟩,
              rfl⟩)
        exact ⟨hG.subset hp, p, hp, he⟩
    refine ⟨i.mapName τ, i.mapName_mem hτM, i.isName_mapName hτN, ?_⟩
    rw [i.val_mapName (G := normFilter P G) hτN, hpre]

/-- Forward map from a `normPoset P`-generic to a `roPoset P`-generic with
identical generic extension carrier. -/
theorem ro_generic_of_norm {G : Set ZFSet.{u}} (hG : IsGeneric (normPoset P) G) :
    ∃ hH : IsGeneric (roPoset P) (roFilter P (unnormFilter P G)),
      (M.extend (roPoset P) hH).carrier = (M.extend (normPoset P) hG).carrier := by
  have hGu : IsGeneric P (unnormFilter P G) := unnormFilter_generic hG
  obtain ⟨hH, hEq⟩ := ro_generic_of hGu
  have hEq2 : (M.extend P hGu).carrier = (M.extend (normPoset P) hG).carrier := by
    have hnf : normFilter P (unnormFilter P G) = G := normFilter_unnormFilter hG
    have h1 : ∀ {F₁ F₂ : Set ZFSet.{u}} (h : F₁ = F₂)
        (h₁ : IsGeneric (normPoset P) F₁) (h₂ : IsGeneric (normPoset P) F₂),
        (M.extend (normPoset P) h₁).carrier = (M.extend (normPoset P) h₂).carrier := by
      intro _ _ h _ _; subst h; rfl
    exact (extend_normFilter_eq_rn P hGu).symm.trans (h1 hnf (normFilter_generic hGu) hG)
  exact ⟨hH, hEq.trans hEq2⟩

/-- Backward map from a `roPoset P`-generic to a `normPoset P`-generic with
identical generic extension carrier. -/
theorem norm_generic_of_ro {H : Set ZFSet.{u}} (hH : IsGeneric (roPoset P) H) :
    ∃ hG : IsGeneric (normPoset P) (normFilter P (roPreFilter P H)),
      (M.extend (normPoset P) hG).carrier = (M.extend (roPoset P) hH).carrier := by
  obtain ⟨hGu, -, hEq⟩ := roPreFilter_generic hH
  have hG : IsGeneric (normPoset P) (normFilter P (roPreFilter P H)) := normFilter_generic hGu
  exact ⟨hG, (extend_normFilter_eq_rn P hGu).trans hEq⟩

/-- `roProjImage` commutes with `roFilter` and `CompleteEmbedding.preimage`. -/
theorem roNorm_proj_comm (i : CompleteEmbedding Q P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    projImage (roPoset Q) (roProjGraph i) (roFilter P G) =
      roFilter Q (i.preimage G) := by
  obtain ⟨hH, -⟩ := ro_generic_of hG
  have h := roProjImage_eq_roFilter_preimage i hH
  rwa [roPreFilter_roFilter_eq hG] at h

/-! ### 2. Pulling `roPoset P`-names back to `P`-names -/

/-- Pull a `roPoset P`-name `τ` back to a `P`-name by replacing every
condition `A ∈ roCarrier P` with all `p ∈ A`. -/
noncomputable def unroName (P : ForcingPoset M.carrier) (τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sUnion (ZFSet.range fun pr :
      ZFSet.sep (fun z ↦ ∃ σ ∈ dom τ, ∃ A ∈ roCarrier P, z = ZFSet.pair σ A) τ ↦
    let σ := ZFSet.sUnion (ZFSet.sep (fun σ' ↦ ∃ A ∈ roCarrier P, pr.val = ZFSet.pair σ' A)
      (dom τ))
    let A := ZFSet.sUnion (ZFSet.sep (fun A' ↦ ∃ σ' ∈ dom τ, pr.val = ZFSet.pair σ' A')
      (roCarrier P))
    ZFSet.prod {unroName P σ} A)
termination_by τ.rank
decreasing_by
  have hp := pr.property
  obtain ⟨_, σ', hσ'dom, A', hA'ro, hpeq⟩ := ZFSet.mem_sep.mp hp
  have heq : ZFSet.sUnion
      (ZFSet.sep (fun s ↦ ∃ A ∈ roCarrier P, pr.val = ZFSet.pair s A) (dom τ)) = σ' := by
    have hsep : ZFSet.sep (fun s ↦ ∃ A ∈ roCarrier P, pr.val = ZFSet.pair s A) (dom τ) = {σ'} := by
      ext s; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
      exact ⟨fun ⟨_, A, _, hp'⟩ ↦ (ZFSet.pair_inj.mp (hp'.symm.trans hpeq)).1,
        fun h ↦ h ▸ ⟨hσ'dom, A', hA'ro, hpeq⟩⟩
    rw [hsep, ZFSet.sUnion_singleton]
  rw [heq]
  exact rank_lt_of_mem_dom hσ'dom

/-- Exact membership characterization of `unroName P τ`. -/
theorem mem_unroName (P : ForcingPoset M.carrier) {τ z : ZFSet.{u}} :
    z ∈ unroName P τ ↔
      ∃ σ A p, ZFSet.pair σ A ∈ τ ∧ A ∈ roCarrier P ∧ p ∈ A ∧
        z = ZFSet.pair (unroName P σ) p := by
  rw [unroName, ZFSet.mem_sUnion]
  constructor
  · rintro ⟨B, hB, hzB⟩
    obtain ⟨⟨pr, hpr⟩, rfl⟩ := ZFSet.mem_range.mp hB
    obtain ⟨hprτ, σ, hσdom, A, hAro, hpeq⟩ := ZFSet.mem_sep.mp hpr
    have hσeq : ZFSet.sUnion
        (ZFSet.sep (fun σ' ↦ ∃ A' ∈ roCarrier P, pr = ZFSet.pair σ' A') (dom τ)) = σ := by
      have hsep : ZFSet.sep (fun σ' ↦ ∃ A' ∈ roCarrier P, pr = ZFSet.pair σ' A') (dom τ) = {σ} := by
        ext σ'; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
        exact ⟨fun ⟨_, A', _, hp'⟩ ↦ (ZFSet.pair_inj.mp (hp'.symm.trans hpeq)).1,
          fun h ↦ h ▸ ⟨hσdom, A, hAro, hpeq⟩⟩
      rw [hsep, ZFSet.sUnion_singleton]
    have hAeq : ZFSet.sUnion
        (ZFSet.sep (fun A' ↦ ∃ σ' ∈ dom τ, pr = ZFSet.pair σ' A') (roCarrier P)) = A := by
      have hsep : ZFSet.sep (fun A' ↦ ∃ σ' ∈ dom τ, pr = ZFSet.pair σ' A') (roCarrier P) = {A} := by
        ext A'; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
        exact ⟨fun ⟨_, σ', _, hp'⟩ ↦ (ZFSet.pair_inj.mp (hp'.symm.trans hpeq)).2,
          fun h ↦ h ▸ ⟨hAro, σ, hσdom, hpeq⟩⟩
      rw [hsep, ZFSet.sUnion_singleton]
    dsimp only at hzB
    rw [hσeq, hAeq] at hzB
    obtain ⟨w, hw, p, hpA, rfl⟩ := ZFSet.mem_prod.mp hzB
    rw [ZFSet.mem_singleton] at hw; subst hw
    exact ⟨σ, A, p, hpeq ▸ hprτ, hAro, hpA, rfl⟩
  · rintro ⟨σ, A, p, hσA, hAro, hpA, rfl⟩
    have hσdom : σ ∈ dom τ := mem_dom.mpr ⟨A, hσA⟩
    have hpr : ZFSet.pair σ A ∈
        ZFSet.sep (fun z ↦ ∃ σ' ∈ dom τ, ∃ A' ∈ roCarrier P, z = ZFSet.pair σ' A') τ :=
      ZFSet.mem_sep.mpr ⟨hσA, σ, hσdom, A, hAro, rfl⟩
    have hσeq : ZFSet.sUnion
        (ZFSet.sep (fun σ' ↦ ∃ A' ∈ roCarrier P, ZFSet.pair σ A = ZFSet.pair σ' A') (dom τ)) =
        σ := by
      have hsep : ZFSet.sep
          (fun σ' ↦ ∃ A' ∈ roCarrier P, ZFSet.pair σ A = ZFSet.pair σ' A') (dom τ) = {σ} := by
        ext σ'; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
        exact ⟨fun ⟨_, A', _, hp'⟩ ↦ (ZFSet.pair_inj.mp hp').1.symm,
          fun h ↦ h.symm ▸ ⟨hσdom, A, hAro, rfl⟩⟩
      rw [hsep, ZFSet.sUnion_singleton]
    have hAeq : ZFSet.sUnion
        (ZFSet.sep (fun A' ↦ ∃ σ' ∈ dom τ, ZFSet.pair σ A = ZFSet.pair σ' A') (roCarrier P)) =
        A := by
      have hsep : ZFSet.sep
          (fun A' ↦ ∃ σ' ∈ dom τ, ZFSet.pair σ A = ZFSet.pair σ' A') (roCarrier P) = {A} := by
        ext A'; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
        exact ⟨fun ⟨_, σ', _, hp'⟩ ↦ (ZFSet.pair_inj.mp hp').2.symm,
          fun h ↦ h.symm ▸ ⟨hAro, σ, hσdom, rfl⟩⟩
      rw [hsep, ZFSet.sUnion_singleton]
    refine ⟨ZFSet.prod {unroName P σ} A, ZFSet.mem_range.mpr ⟨⟨ZFSet.pair σ A, hpr⟩, by
        dsimp only; rw [hσeq, hAeq]⟩,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hpA⟩⟩

/-- `unroName P τ` is a valid `IsName P.P`. -/
theorem unroName_isName (P : ForcingPoset M.carrier) {τ : ZFSet.{u}}
    (hτ : IsName (roPoset P).P τ) : IsName P.P (unroName P τ) := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    refine isName_iff.mpr fun z hz ↦ ?_
    obtain ⟨σ, A, p, hσA, hAro, hpA, rfl⟩ := (mem_unroName P).mp hz
    obtain ⟨_, _, hpair, -, hσn⟩ := isName_iff.mp hτ (ZFSet.pair σ A) hσA
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    have hlt : σ.rank < α := hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨A, hσA⟩)
    exact ⟨unroName P σ, p, rfl, (mem_roCarrier.mp hAro).2.1 hpA, ih σ.rank hlt hσn rfl⟩

/-- Finite-depth approximation table for `unroName P` inside `M.carrier`. -/
private def IsUnroApprox (P : ForcingPoset M.carrier) (F : ZFSet.{u}) : Prop :=
  IsFunction F ∧
  (∀ x ∈ dom F, ∀ σ ∈ dom x, σ ∈ dom F) ∧
  (∀ x ∈ dom F, ∀ z, z ∈ apply F x ↔
    ∃ σ ∈ dom x, ∃ A ∈ roCarrier P, ∃ p ∈ A,
      ZFSet.pair σ A ∈ x ∧ z = ZFSet.pair (apply F σ) p)

private theorem definable1_isUnroApprox (P : ForcingPoset M.carrier) :
    Definable1 M.carrier (IsUnroApprox P) := by
  have _ := roCarrier_mem P
  have h1 : Definable1 M.carrier fun F ↦
      (∀ pr ∈ F, ∃ a ∈ M.carrier, ∃ b ∈ M.carrier, pr = ZFSet.pair a b) ∧
      (∀ a ∈ M.carrier, ∀ b₁ ∈ M.carrier, ∀ b₂ ∈ M.carrier,
        ZFSet.pair a b₁ ∈ F → ZFSet.pair a b₂ ∈ F → b₁ = b₂) ∧
      (∀ x ∈ dom F, ∀ σ ∈ dom x, σ ∈ dom F) ∧
      (∀ x ∈ dom F, ∀ z ∈ M.carrier, z ∈ apply F x ↔
        ∃ σ ∈ dom x, ∃ A ∈ roCarrier P, ∃ p ∈ A,
          ZFSet.pair σ A ∈ x ∧ z = ZFSet.pair (apply F σ) p) := by
    zfdef [def_app, app_mem]
  exact h1.of_iff fun ρ hρ ↦ by
    have hfn_iff : IsFunction (ρ 0) ↔
        (∀ pr ∈ ρ 0, ∃ a ∈ M.carrier, ∃ b ∈ M.carrier, pr = ZFSet.pair a b) ∧
        (∀ a ∈ M.carrier, ∀ b₁ ∈ M.carrier, ∀ b₂ ∈ M.carrier,
          ZFSet.pair a b₁ ∈ ρ 0 → ZFSet.pair a b₂ ∈ ρ 0 → b₁ = b₂) :=
      ⟨fun ⟨h1', h2'⟩ ↦ ⟨fun pr hpr ↦ by
            obtain ⟨a, b, rfl⟩ := h1' pr hpr
            have ham := trans (dom_mem (hρ 0)) (mem_dom.mpr ⟨b, hpr⟩)
            have hbm := trans (ran_mem (hρ 0)) (mem_ran.mpr ⟨a, hpr⟩)
            exact ⟨a, ham, b, hbm, rfl⟩,
          fun a _ b₁ _ b₂ _ h₁ h₂ ↦ h2' a b₁ b₂ h₁ h₂⟩,
       fun ⟨h1', h2'⟩ ↦ ⟨fun pr hpr ↦ by
            obtain ⟨a, _, b, _, rfl⟩ := h1' pr hpr; exact ⟨a, b, rfl⟩,
          fun a b₁ b₂ h₁ h₂ ↦ h2' a (trans (dom_mem (hρ 0)) (mem_dom.mpr ⟨b₁, h₁⟩))
            b₁ (trans (ran_mem (hρ 0)) (mem_ran.mpr ⟨a, h₁⟩))
            b₂ (trans (ran_mem (hρ 0)) (mem_ran.mpr ⟨a, h₂⟩)) h₁ h₂⟩⟩
    change _ ↔ IsFunction (ρ 0) ∧ _
    rw [hfn_iff, and_assoc]
    refine and_congr_right fun hfn ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ forall₂_congr fun x hx ↦ ?_
    have hxm := trans (dom_mem (hρ 0)) hx
    have haxm := apply_mem (hρ 0) hxm
    constructor
    · intro hall z
      by_cases hz : z ∈ M.carrier
      · exact hall z hz
      · refine ⟨fun h ↦ (hz (trans haxm h)).elim, ?_⟩
        rintro ⟨σ, hσd, A, hAro, p, hpA, -, rfl⟩
        have hσm := trans (dom_mem hxm) hσd
        have hpm := trans (trans (roCarrier_mem P) hAro) hpA
        exact (hz (pair_mem (apply_mem (hρ 0) hσm) hpm)).elim
    · exact fun hall z _ ↦ hall z

/-- `unroName P τ` belongs to `M.carrier` whenever `τ ∈ M.carrier`. -/
theorem unroName_mem (P : ForcingPoset M.carrier) {τ : ZFSet.{u}} (hτM : τ ∈ M.carrier) :
    unroName P τ ∈ M.carrier := by
  have hAgree : ∀ F, IsUnroApprox P F → ∀ x ∈ dom F, apply F x = unroName P x := by
    intro F hF x hx
    induction hr : x.rank using WellFoundedLT.induction generalizing x with
    | ind α ih =>
      ext z; rw [hF.2.2 x hx z, mem_unroName P]
      constructor
      · rintro ⟨σ, hσd, A, hAro, p, hpA, hσA, rfl⟩
        rw [ih σ.rank (hr ▸ rank_lt_of_mem_dom hσd) σ (hF.2.1 x hx σ hσd) rfl]
        exact ⟨σ, A, p, hσA, hAro, hpA, rfl⟩
      · rintro ⟨σ, A, p, hσA, hAro, hpA, rfl⟩
        have hσd : σ ∈ dom x := mem_dom.mpr ⟨A, hσA⟩
        rw [← ih σ.rank (hr ▸ rank_lt_of_mem_dom hσd) σ (hF.2.1 x hx σ hσd) rfl]
        exact ⟨σ, hσd, A, hAro, p, hpA, hσA, rfl⟩
  have hAD := definable1_isUnroApprox P
  suffices hEx : ∀ x ∈ M.carrier, ∃ F ∈ M.carrier, IsUnroApprox P F ∧ x ∈ dom F by
    obtain ⟨F, hFM, hF, hd⟩ := hEx τ hτM
    rw [← hAgree F hF τ hd]
    exact apply_mem hFM hτM
  intro x hxM
  induction hr : x.rank using WellFoundedLT.induction generalizing x with
  | ind α ih =>
    have hPDef : Definable2 M.carrier fun σ F ↦ IsUnroApprox P F ∧ σ ∈ dom F := by
      zfdef [hAD]
    obtain ⟨B, hBM, hB⟩ := collection_of_definable hPDef (dom_mem hxM)
      fun σ hσ ↦ ih σ.rank (hr ▸ rank_lt_of_mem_dom hσ) σ (trans (dom_mem hxM) hσ) rfl
    let B' := ZFSet.sep (IsUnroApprox P) B
    have hB'M : B' ∈ M.carrier := sep_mem_of_definable hAD hBM
    let F₀ := ZFSet.sUnion B'
    have hF₀M : F₀ ∈ M.carrier := sUnion_mem hB'M
    have hF₀fn : IsFunction F₀ := by
      refine ⟨fun p hp ↦ ?_, fun a b₁ b₂ h₁ h₂ ↦ ?_⟩
      · obtain ⟨F, hFB', hpF⟩ := ZFSet.mem_sUnion.mp hp
        exact (ZFSet.mem_sep.mp hFB').2.1.1 p hpF
      · obtain ⟨F₁, hF₁, hp₁⟩ := ZFSet.mem_sUnion.mp h₁
        obtain ⟨F₂, hF₂, hp₂⟩ := ZFSet.mem_sUnion.mp h₂
        have ha₁ : a ∈ dom F₁ := mem_dom.mpr ⟨b₁, hp₁⟩
        have ha₂ : a ∈ dom F₂ := mem_dom.mpr ⟨b₂, hp₂⟩
        rw [← apply_eq_of_mem (ZFSet.mem_sep.mp hF₁).2.1 hp₁,
            ← apply_eq_of_mem (ZFSet.mem_sep.mp hF₂).2.1 hp₂,
            hAgree F₁ (ZFSet.mem_sep.mp hF₁).2 a ha₁,
            hAgree F₂ (ZFSet.mem_sep.mp hF₂).2 a ha₂]
    have hdom_sub : ∀ F ∈ B', dom F ⊆ dom F₀ := fun F hFB' a ha ↦ by
      obtain ⟨b, hb⟩ := mem_dom.mp ha
      exact mem_dom.mpr ⟨b, ZFSet.mem_sUnion.mpr ⟨F, hFB', hb⟩⟩
    have hdom_x : ∀ σ ∈ dom x, σ ∈ dom F₀ := fun σ hσ ↦ by
      obtain ⟨F, hFB, hFa, hσF⟩ := hB σ hσ
      exact hdom_sub F (ZFSet.mem_sep.mpr ⟨hFB, hFa⟩) hσF
    have hF₀_app : ∀ a ∈ dom F₀, apply F₀ a = unroName P a := fun a ha ↦ by
      obtain ⟨b, hb⟩ := mem_dom.mp ha
      obtain ⟨F, hFB', hbF⟩ := ZFSet.mem_sUnion.mp hb
      have hFa := (ZFSet.mem_sep.mp hFB').2
      have haF : a ∈ dom F := mem_dom.mpr ⟨b, hbF⟩
      have h1 := apply_eq_of_mem hF₀fn hb
      have h2 := apply_eq_of_mem hFa.1 hbF
      rw [h1, ← h2, hAgree F hFa a haF]
    by_cases hxF : x ∈ dom F₀
    · refine ⟨F₀, hF₀M, ⟨hF₀fn, ?_, ?_⟩, hxF⟩
      · intro a ha σ hσ
        obtain ⟨b, hb⟩ := mem_dom.mp ha
        obtain ⟨F, hFB', hbF⟩ := ZFSet.mem_sUnion.mp hb
        exact hdom_sub F hFB' ((ZFSet.mem_sep.mp hFB').2.2.1 a (mem_dom.mpr ⟨b, hbF⟩) σ hσ)
      · intro a ha z
        rw [hF₀_app a ha, mem_unroName P]
        constructor
        · rintro ⟨σ, A, p, hσA, hAro, hpA, rfl⟩
          have hσd : σ ∈ dom a := mem_dom.mpr ⟨A, hσA⟩
          have hσF : σ ∈ dom F₀ := by
            obtain ⟨b, hb⟩ := mem_dom.mp ha
            obtain ⟨F, hFB', hbF⟩ := ZFSet.mem_sUnion.mp hb
            exact hdom_sub F hFB' ((ZFSet.mem_sep.mp hFB').2.2.1 a (mem_dom.mpr ⟨b, hbF⟩) σ hσd)
          exact ⟨σ, hσd, A, hAro, p, hpA, hσA, by rw [hF₀_app σ hσF]⟩
        · rintro ⟨σ, hσd, A, hAro, p, hpA, hσA, rfl⟩
          have hσF : σ ∈ dom F₀ := by
            obtain ⟨b, hb⟩ := mem_dom.mp ha
            obtain ⟨F, hFB', hbF⟩ := ZFSet.mem_sUnion.mp hb
            exact hdom_sub F hFB' ((ZFSet.mem_sep.mp hFB').2.2.1 a (mem_dom.mpr ⟨b, hbF⟩) σ hσd)
          exact ⟨σ, A, p, hσA, hAro, hpA, by rw [hF₀_app σ hσF]⟩
    · have _ := roCarrier_mem P
      let val_x := ZFSet.sep (fun z ↦ ∃ σ ∈ dom x, ∃ A ∈ roCarrier P, ∃ p ∈ A,
          ZFSet.pair σ A ∈ x ∧ z = ZFSet.pair (apply F₀ σ) p)
        (ZFSet.prod (ran F₀) P.P)
      have hvx_m : val_x ∈ M.carrier := by
        have _ := ran_mem hF₀M; have _ := P.P_mem
        exact sep_mem_of_definable (by zfdef [def_app, app_mem]) (prod_mem (ran_mem hF₀M) P.P_mem)
      let F₁ := insert (ZFSet.pair x val_x) F₀
      have hF₁m : F₁ ∈ M.carrier := insert_mem (pair_mem hxM hvx_m) hF₀M
      have hF₁fn : IsFunction F₁ := by
        refine ⟨fun p hp ↦ (ZFSet.mem_insert_iff.mp hp).elim
            (fun h ↦ h ▸ ⟨x, val_x, rfl⟩) (hF₀fn.1 p),
          fun a b₁ b₂ h₁ h₂ ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp h₁ with h₁ | h₁ <;>
        rcases ZFSet.mem_insert_iff.mp h₂ with h₂ | h₂
        · exact (ZFSet.pair_inj.mp h₁).2.trans (ZFSet.pair_inj.mp h₂).2.symm
        · exact (hxF (mem_dom.mpr ⟨b₂, (ZFSet.pair_inj.mp h₁).1 ▸ h₂⟩)).elim
        · exact (hxF (mem_dom.mpr ⟨b₁, (ZFSet.pair_inj.mp h₂).1 ▸ h₁⟩)).elim
        · exact hF₀fn.2 a b₁ b₂ h₁ h₂
      have hF₁_app_old : ∀ a ∈ dom F₀, apply F₁ a = apply F₀ a := fun a ha ↦ by
        have hpa := pair_apply_mem hF₀fn ha
        exact apply_eq_of_mem hF₁fn (ZFSet.mem_insert_of_mem _ hpa)
      have hF₁_app_x : apply F₁ x = val_x :=
        apply_eq_of_mem hF₁fn (ZFSet.mem_insert _ _)
      refine ⟨F₁, hF₁m, ⟨hF₁fn, ?_, ?_⟩,
        mem_dom.mpr ⟨val_x, ZFSet.mem_insert _ _⟩⟩
      · intro a ha σ hσ
        obtain ⟨b, hb⟩ := mem_dom.mp ha
        rcases ZFSet.mem_insert_iff.mp hb with hb | hb
        · have hax : a = x := (ZFSet.pair_inj.mp hb).1
          rw [hax] at hσ
          obtain ⟨c, hc⟩ := mem_dom.mp (hdom_x σ hσ)
          exact mem_dom.mpr ⟨c, ZFSet.mem_insert_of_mem _ hc⟩
        · obtain ⟨F, hFB', hbF⟩ := ZFSet.mem_sUnion.mp hb
          obtain ⟨c, hc⟩ := mem_dom.mp (hdom_sub F hFB'
            ((ZFSet.mem_sep.mp hFB').2.2.1 a (mem_dom.mpr ⟨b, hbF⟩) σ hσ))
          exact mem_dom.mpr ⟨c, ZFSet.mem_insert_of_mem _ hc⟩
      · intro a ha z
        obtain ⟨b, hb⟩ := mem_dom.mp ha
        rcases ZFSet.mem_insert_iff.mp hb with hb | hb
        · have hax : a = x := (ZFSet.pair_inj.mp hb).1
          subst hax
          rw [hF₁_app_x, ZFSet.mem_sep]
          constructor
          · rintro ⟨-, σ, hσd, A, hAro, p, hpA, hσA, rfl⟩
            exact ⟨σ, hσd, A, hAro, p, hpA, hσA, by rw [hF₁_app_old σ (hdom_x σ hσd)]⟩
          · rintro ⟨σ, hσd, A, hAro, p, hpA, hσA, rfl⟩
            have hσF := hdom_x σ hσd
            rw [hF₁_app_old σ hσF]
            exact ⟨ZFSet.pair_mem_prod.mpr ⟨mem_ran.mpr ⟨σ, pair_apply_mem hF₀fn hσF⟩,
              (mem_roCarrier.mp hAro).2.1 hpA⟩, σ, hσd, A, hAro, p, hpA, hσA, rfl⟩
        · have haF₀ : a ∈ dom F₀ := mem_dom.mpr ⟨b, hb⟩
          rw [hF₁_app_old a haF₀, hF₀_app a haF₀, mem_unroName P]
          constructor
          · rintro ⟨σ, A, p, hσA, hAro, hpA, rfl⟩
            have hσd : σ ∈ dom a := mem_dom.mpr ⟨A, hσA⟩
            have hσF₀ : σ ∈ dom F₀ := by
              obtain ⟨F, hFB', hbF⟩ := ZFSet.mem_sUnion.mp hb
              exact hdom_sub F hFB' ((ZFSet.mem_sep.mp hFB').2.2.1 a (mem_dom.mpr ⟨b, hbF⟩) σ hσd)
            exact ⟨σ, hσd, A, hAro, p, hpA, hσA, by rw [hF₁_app_old σ hσF₀, hF₀_app σ hσF₀]⟩
          · rintro ⟨σ, hσd, A, hAro, p, hpA, hσA, rfl⟩
            have hσF₀ : σ ∈ dom F₀ := by
              obtain ⟨F, hFB', hbF⟩ := ZFSet.mem_sUnion.mp hb
              exact hdom_sub F hFB' ((ZFSet.mem_sep.mp hFB').2.2.1 a (mem_dom.mpr ⟨b, hbF⟩) σ hσd)
            exact ⟨σ, A, p, hσA, hAro, hpA, by rw [hF₁_app_old σ hσF₀, hF₀_app σ hσF₀]⟩

/-- Generic evaluation agrees identically along `roFilter P`. -/
theorem val_unroName (P : ForcingPoset M.carrier) {G : Set ZFSet.{u}} (_hG : IsGeneric P G)
    {τ : ZFSet.{u}} (hτ : IsName (roPoset P).P τ) :
    val G (unroName P τ) = val (roFilter P G) τ := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    ext x; rw [Forcing.mem_val, Forcing.mem_val]
    constructor
    · rintro ⟨w, p, hwp, hpG, rfl⟩
      obtain ⟨σ, A, p', hσA, hAro, hp'A, hpair⟩ := (mem_unroName P).mp hwp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      obtain ⟨_, _, hpe, -, hσn⟩ := isName_iff.mp hτ (ZFSet.pair σ A) hσA
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
      have hlt : σ.rank < α := hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨A, hσA⟩)
      refine ⟨σ, A, hσA, ⟨hAro, p, hpG, hp'A⟩, (ih σ.rank hlt hσn rfl).symm⟩
    · rintro ⟨σ, A, hσA, ⟨hAro, p, hpG, hpA⟩, rfl⟩
      obtain ⟨_, _, hpe, -, hσn⟩ := isName_iff.mp hτ (ZFSet.pair σ A) hσA
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
      have hlt : σ.rank < α := hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨A, hσA⟩)
      exact ⟨unroName P σ, p, (mem_unroName P).mpr ⟨σ, A, p, hσA, hAro, hpA, rfl⟩,
        hpG, ih σ.rank hlt hσn rfl⟩

/-! ### 3. Transport of `HasPosExt` across carrier equalities -/

/-- Transport `HasPosExt` across an equality of transitive model carriers. -/
theorem hasPosExt_cast_eq {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
    {X : ZFSet.{u}} (h : W₁ = W₂) (hpe : HasPosExt W₁ X) : HasPosExt W₂ X := by
  subst h; exact hpe

end TopologyByExample.Forcing.CaptureWideModels
