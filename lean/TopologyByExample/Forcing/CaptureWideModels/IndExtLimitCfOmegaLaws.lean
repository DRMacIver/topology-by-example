/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtLimitCfOmegaInd
public import TopologyByExample.Forcing.CaptureWideModels.IndExtReadMatches
public import TopologyByExample.Forcing.CaptureWideModels.IndExtReadTower
public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelTowerRo

/-!
# Code laws, `HasPosExt`, `Sections`, and `LocalizesIn` at `cf(δ) = ω`

Discharges the remaining tuple-code and regularity obligations for
`IndExtState.limit_cf_omega` on top of `IndExtLimitCfOmegaInd.lean`:

1. `elem_exists_ro_quotient_of_mem_elemGeneric`: for any `r ∈ G_y` (where
   `G_y` is `N`-generic on `Pₖ` extending `roPreFilter P₀ G₀ ∩ N`), its
   regular-open cone `roCone Pₖ r` lies in
   `quotientCarrier (roPoset P₀) (roPoset Pₖ) (roProjGraph emb) G₀`.
2. `code_nonpos_false_zero_cf_omega`: proves `TowerRO.code_nonpos_false` at
   `n = 0` directly from `buildCodeDec_of_isCodeRankNice`,
   `hasCCC_cover_countable_subset`, `ElemExtAt`, and
   `codeDec_sound_and_elem_iff`.
3. `code_pos_mem_quotient_zero_cf_omega`: proves
   `TowerRO.code_pos_mem_quotient` at `n = 0` directly from `IndGenAt`,
   `buildCodeDec_of_isCodeRankNice`, `codeDec_sound_and_elem_iff`, and
   `elem_exists_ro_quotient_of_mem_elemGeneric`.
4. `code_nonpos_false_of_zero_and_joint` and
   `code_pos_mem_quotient_of_zero_and_joint`: lift the `n = 0` tuple-code laws
   to all `(n, k)` via `IndExtBorelTowerRo.exists_joint_code_of_read_table`
   and `HasPosExt` (with `read_tab_limit_cf_omega`).
5. `hasPosExt_limit_cf_omega_of_indExt`: derives `HasPosExt W₀ c.X` via
   `PosExtCfOmega.hasPosExt_of_elem_extension` from `IndGenAt`, `ElemExtAt`,
   `hasCCC_cover_countable_subset`, and `codeDec_sound_and_elem_iff`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep
open Tools (exists_elem_max_antichain_countable HThetaFormula HThetaTerm elem_witness_of_HTheta)

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. Regular-open quotient membership from `N`-generic extension -/

set_option linter.longDeclaration false in
/-- If `G_y` is `N`-generic on `Pₖ` extending `(roPreFilter P₀ G₀) ∩ N`
along a complete embedding `emb : CompleteEmbedding P₀ Pₖ` (with `HasCCC P₀`
and parameters in `N`), then every `r ∈ G_y` has `roCone Pₖ r` in
`quotientCarrier (roPoset P₀) (roPoset Pₖ) (roProjGraph emb) G₀`. -/
theorem elem_exists_ro_quotient_of_mem_elemGeneric {M : CTM.{u}}
    {P₀ Pₖ : ForcingPoset M.carrier} (emb : CompleteEmbedding P₀ Pₖ)
    (hccc : HasCCC M.carrier P₀)
    {θ N : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (h1θ : aleph1In M.carrier ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hP₀N : P₀.P ∈ N) (hL₀N : P₀.le ∈ N)
    (hPₖN : Pₖ.P ∈ N) (hLₖN : Pₖ.le ∈ N) (hembN : emb.fn ∈ N)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (roPoset P₀) G₀)
    {G_y : Set ZFSet.{u}} (hGy : IsElemGeneric Pₖ N G_y)
    (hExt : ∀ p ∈ P₀.P, p ∈ N →
      (p ∈ roPreFilter P₀ G₀ ↔ ∃ w ∈ G_y, Pₖ.Le w (apply emb.fn p)))
    {r : ZFSet.{u}} (hrG : r ∈ G_y) :
    roCone Pₖ r ∈ quotientCarrier (roPoset P₀) (roPoset Pₖ) (roProjGraph emb) G₀ := by
  have hrP : r ∈ Pₖ.P := (hGy.subset r hrG).1
  have hrN : r ∈ N := (hGy.subset r hrG).2
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hπ := hasProjection_roProj emb
  let R := roCone Pₖ r
  have hR_ro : R ∈ (roPoset Pₖ).P := roCone_mem_ro hrP
  let A₀ := apply (roProjGraph emb) R
  have hA₀_ro : A₀ ∈ (roPoset P₀).P := apply_mem_codomain hπ.func hR_ro
  have hA₀_mem : ∀ p, p ∈ A₀ ↔ p ∈ P₀.P ∧
      ∀ p' ∈ P₀.P, P₀.Le p' p → ∃ b ∈ R, Pₖ.Compat (apply emb.fn p') b := fun p ↦ by
    rw [show A₀ = apply (roProjGraph emb) R from rfl, roProjGraph_apply emb hR_ro, mem_roProjFn]
  have hR_mem : ∀ b, b ∈ R ↔ b ∈ Pₖ.P ∧
      ∀ b' ∈ Pₖ.P, Pₖ.Le b' b → ∃ w ∈ Pₖ.P, Pₖ.Le w b' ∧ Pₖ.Le w r := fun b ↦ by
    change b ∈ roClose Pₖ {r} ↔ _
    rw [mem_roClose]
    exact and_congr_right fun _ ↦ forall₂_congr fun b' _ ↦ forall_congr' fun _ ↦
      ⟨fun ⟨a, ha, w, hw, h1, h2⟩ ↦ ⟨w, hw, h1, ZFSet.mem_singleton.mp ha ▸ h2⟩,
       fun ⟨w, hw, h1, h2⟩ ↦ ⟨r, ZFSet.mem_singleton.mpr rfl, w, hw, h1, h2⟩⟩
  -- Show `R ∈ N` and `A₀ ∈ N` by `H(θ)` reflection.
  have hRH : R ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 (mem_roCarrier.mp hR_ro).1 (hEl.1 hPₖN)
      (mem_roCarrier.mp hR_ro).2.1
  have hRN : R ∈ N := by
    have hfm := HThetaFormula.all (HThetaFormula.iff
      (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
      ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 2)).and
        (HThetaFormula.all ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 3)).imp
          ((HThetaFormula.mem
              (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1))
              (HThetaTerm.var 4)).imp
            (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 4)).and
              ((HThetaFormula.mem
                  (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1))
                  (HThetaTerm.var 5)).and
                (HThetaFormula.mem
                  (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 6))
                  (HThetaTerm.var 5))))))))))
    obtain ⟨R', hR'N, hR'R⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
      (l := [Pₖ.P, Pₖ.le, r])
      (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl <;> assumption)
      ⟨Pₖ.P, hPₖN⟩
      ⟨R, hRH, fun b _ ↦ by
        dsimp only [envCons, envOfList]; rw [hR_mem]
        exact and_congr_right fun _ ↦
          ⟨fun h b' _ hb' hle ↦
            let ⟨w, hw, h1, h2⟩ := h b' hb' hle
            ⟨w, hH _ (hEl.1 hPₖN) hw, hw, h1, h2⟩,
           fun h b' hb' hle ↦
            let ⟨w, _, hw, h1, h2⟩ := h b' (hH _ (hEl.1 hPₖN) hb') hb' hle
            ⟨w, hw, h1, h2⟩⟩⟩
    have hEq : R' = R := ZFSet.ext fun b ↦ by
      by_cases hb : b ∈ heredCardLtIn M.carrier θ
      · have h := hR'R b hb; dsimp only [envCons, envOfList] at h
        rw [h, hR_mem]
        exact and_congr_right fun _ ↦
          ⟨fun h' b' hb' hle ↦
            let ⟨w, _, hw, h1, h2⟩ := h' b' (hH _ (hEl.1 hPₖN) hb') hb' hle
            ⟨w, hw, h1, h2⟩,
           fun h' b' _ hb' hle ↦
            let ⟨w, hw, h1, h2⟩ := h' b' hb' hle
            ⟨w, hH _ (hEl.1 hPₖN) hw, hw, h1, h2⟩⟩
      · exact ⟨fun h ↦ (hb (hH _ (hEl.1 hR'N) h)).elim, fun h ↦ (hb (hH _ hRH h)).elim⟩
    exact hEq ▸ hR'N
  have hA₀H : A₀ ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 (mem_roCarrier.mp hA₀_ro).1 (hEl.1 hP₀N)
      (mem_roCarrier.mp hA₀_ro).2.1
  have hA₀N : A₀ ∈ N := by
    have hfm := HThetaFormula.all (HThetaFormula.iff
      (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
      ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 2)).and
        (HThetaFormula.all ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 3)).imp
          ((HThetaFormula.mem
              (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1))
              (HThetaTerm.var 4)).imp
            (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 8)).and
              (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 7)).and
                ((HThetaFormula.mem
                    (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 0))
                    (HThetaTerm.var 8)).and
                  (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 8)).and
                    ((HThetaFormula.mem
                        (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1))
                        (HThetaTerm.var 11)).and
                      (HThetaFormula.mem
                        (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 2))
                        (HThetaTerm.var 11)))))))))))))))
    have hcompat_eq : ∀ p' ∈ P₀.P, ∀ b ∈ Pₖ.P,
        Pₖ.Compat (apply emb.fn p') b ↔
        ∃ y ∈ heredCardLtIn M.carrier θ, y ∈ Pₖ.P ∧ ZFSet.pair p' y ∈ emb.fn ∧
          ∃ w ∈ heredCardLtIn M.carrier θ, w ∈ Pₖ.P ∧ Pₖ.Le w y ∧ Pₖ.Le w b :=
      fun p' hp' b _ ↦ by
        constructor
        · rintro ⟨w, hw, h1, h2⟩
          have hy := emb.apply_mem_P hp'
          exact ⟨apply emb.fn p', hH _ (hEl.1 hPₖN) hy, hy,
            pair_apply_mem (isFunction_of_isFunc emb.isFunc)
              ((dom_eq_of_isFunc emb.isFunc).symm ▸ hp'),
            w, hH _ (hEl.1 hPₖN) hw, hw, h1, h2⟩
        · rintro ⟨y, _, _, hay, w, _, hw, h1, h2⟩
          exact ⟨w, hw,
            (apply_eq_of_mem (isFunction_of_isFunc emb.isFunc) hay) ▸ h1, h2⟩
    obtain ⟨A', hA'N, hA'R⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
      (l := [P₀.P, P₀.le, Pₖ.P, emb.fn, R, Pₖ.le])
      (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
      ⟨P₀.P, hP₀N⟩
      ⟨A₀, hA₀H, fun p _ ↦ by
        dsimp only [envCons, envOfList]; rw [hA₀_mem]
        refine and_congr_right fun _ ↦ ⟨fun h p' _ hp' hle ↦ ?_, fun h p' hp' hle ↦ ?_⟩
        · obtain ⟨b, hbR, hc⟩ := h p' hp' hle
          have hbP := (mem_roCarrier.mp hR_ro).2.1 hbR
          exact ⟨b, hH _ hRH hbR, hbR, (hcompat_eq p' hp' b hbP).mp hc⟩
        · obtain ⟨b, _, hbR, hc⟩ := h p' (hH _ (hEl.1 hP₀N) hp') hp' hle
          have hbP := (mem_roCarrier.mp hR_ro).2.1 hbR
          exact ⟨b, hbR, (hcompat_eq p' hp' b hbP).mpr hc⟩⟩
    have hEq : A' = A₀ := ZFSet.ext fun p ↦ by
      by_cases hp : p ∈ heredCardLtIn M.carrier θ
      · have h := hA'R p hp; dsimp only [envCons, envOfList] at h
        rw [h, hA₀_mem]
        refine and_congr_right fun _ ↦ ⟨fun h' p' hp' hle ↦ ?_, fun h' p' _ hp' hle ↦ ?_⟩
        · obtain ⟨b, _, hbR, hc⟩ := h' p' (hH _ (hEl.1 hP₀N) hp') hp' hle
          have hbP := (mem_roCarrier.mp hR_ro).2.1 hbR
          exact ⟨b, hbR, (hcompat_eq p' hp' b hbP).mpr hc⟩
        · obtain ⟨b, hbR, hc⟩ := h' p' hp' hle
          have hbP := (mem_roCarrier.mp hR_ro).2.1 hbR
          exact ⟨b, hH _ hRH hbR, hbR, (hcompat_eq p' hp' b hbP).mp hc⟩
      · exact ⟨fun h ↦ (hp (hH _ (hEl.1 hA'N) h)).elim, fun h ↦ (hp (hH _ hA₀H h)).elim⟩
    exact hEq ▸ hA'N
  -- Show `A₀ ∈ G₀` via a countable maximal antichain in `N` deciding `p ∈ A₀ ∨ p ⊥ A₀`.
  let F₀ := roPreFilter P₀ G₀
  obtain ⟨hF₀, hF₀ro, _⟩ := roPreFilter_generic hG₀
  let D₀ := ZFSet.sep (fun p ↦ p ∈ A₀ ∨ ∀ q ∈ A₀, ¬ P₀.Compat p q) P₀.P
  have hD₀M : D₀ ∈ M.carrier := by
    have _ : A₀ ∈ M.carrier := (mem_roCarrier.mp hA₀_ro).1
    exact sep_mem_of_definable (by zfdef [compat_def P₀]) P₀.P_mem
  have hD₀H := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hD₀M (hEl.1 hP₀N) ZFSet.sep_subset
  have hD₀N : D₀ ∈ N := by
    have hfm := HThetaFormula.all (HThetaFormula.iff
      (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
      ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 2)).and
        ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 3)).or
          (HThetaFormula.all ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 4)).imp
            (HThetaFormula.not (HThetaFormula.ex
              ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 4)).and
                ((HThetaFormula.mem
                    (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 2))
                    (HThetaTerm.var 6)).and
                  (HThetaFormula.mem
                    (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1))
                    (HThetaTerm.var 6)))))))))))
    obtain ⟨D', hD'N, hD'R⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
      (l := [P₀.P, A₀, P₀.le])
      (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl <;> assumption)
      ⟨P₀.P, hP₀N⟩
      ⟨D₀, hD₀H, fun p _ ↦ by
        dsimp only [envCons, envOfList]; rw [ZFSet.mem_sep]
        refine and_congr_right fun _ ↦ or_congr_right
          ⟨fun h q _ hqA hc ↦ h q hqA (let ⟨w, _, hw, h1, h2⟩ := hc; ⟨w, hw, h1, h2⟩),
           fun h q hqA hc ↦ h q (hH _ hA₀H hqA) hqA
             (let ⟨w, hw, h1, h2⟩ := hc; ⟨w, hH _ (hEl.1 hP₀N) hw, hw, h1, h2⟩)⟩⟩
    have hEq : D' = D₀ := ZFSet.ext fun p ↦ by
      by_cases hp : p ∈ heredCardLtIn M.carrier θ
      · have h := hD'R p hp; dsimp only [envCons, envOfList] at h
        rw [h, ZFSet.mem_sep]
        refine and_congr_right fun _ ↦ or_congr_right
          ⟨fun h' q hqA hc ↦ h' q (hH _ hA₀H hqA) hqA
            (let ⟨w, hw, h1, h2⟩ := hc; ⟨w, hH _ (hEl.1 hP₀N) hw, hw, h1, h2⟩),
           fun h' q _ hqA hc ↦ h' q hqA (let ⟨w, _, hw, h1, h2⟩ := hc; ⟨w, hw, h1, h2⟩)⟩
      · exact ⟨fun h ↦ (hp (hH _ (hEl.1 hD'N) h)).elim, fun h ↦ (hp (hH _ hD₀H h)).elim⟩
    exact hEq ▸ hD'N
  have hD₀D : P₀.IsDense D₀ := fun p hp ↦ by
    by_cases hc : ∃ q ∈ A₀, P₀.Compat p q
    · obtain ⟨q, hqA, w, hw, hwp, hwq⟩ := hc
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inl (ro_down hA₀_ro hqA hwq)⟩, hwp⟩
    · push Not at hc
      exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr hc⟩, P₀.le_refl p hp⟩
  obtain ⟨M_D, hMDN, hMDsub, hMDsubN, _, hMDmax⟩ :=
    exists_elem_max_antichain_countable hccc hθM hθReg h1θ hEl hP₀N hL₀N hD₀N
      ZFSet.sep_subset hD₀D
  let D_M := ZFSet.sep (fun p ↦ ∃ a ∈ M_D, P₀.Le p a) P₀.P
  have hDMm : D_M ∈ M.carrier := by
    have _ : M_D ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hMDN)).1
    exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def P₀]) P₀.P_mem
  obtain ⟨p₁, hp₁F, hp₁D⟩ := hF₀.meets_dense D_M hDMm fun w hw ↦ by
    obtain ⟨a, haM, z, hz, hzw, hza⟩ := hMDmax.2 w hw
    exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, a, haM, hza⟩, hzw⟩
  obtain ⟨_, p, hpM, hp₁p⟩ := ZFSet.mem_sep.mp hp₁D
  have hpP : p ∈ P₀.P := ZFSet.sep_subset (hMDsub hpM)
  have hpN : p ∈ N := hMDsubN hpM
  have hpF : p ∈ F₀ := hF₀.upward hp₁F hpP hp₁p
  have hA₀_in_G₀ : A₀ ∈ G₀ := by
    rcases (ZFSet.mem_sep.mp (hMDsub hpM)).2 with hpA | hno
    · exact hF₀ro ▸ ⟨hA₀_ro, p, hpF, hpA⟩
    · exfalso
      obtain ⟨w₀, hw₀G, hw₀p⟩ := (hExt p hpP hpN).mp hpF
      obtain ⟨z, hzG, hzw₀, hzr⟩ := hGy.directed hw₀G hrG
      have hzP : z ∈ Pₖ.P := (hGy.subset z hzG).1
      obtain ⟨q₀, hq₀P, hred⟩ := emb.reduction z hzP
      have hq₀A : q₀ ∈ A₀ := (hA₀_mem q₀).mpr ⟨hq₀P, fun p' hp' hle ↦ by
        obtain ⟨v, hv, hv1, hv2⟩ := hred p' hp' hle
        exact ⟨r, mem_roCone_self hrP, v, hv, hv1, hv2.trans hzr⟩⟩
      have hc_pq : P₀.Compat p q₀ := by
        by_contra hnc
        obtain ⟨v, hv, hv1, hv2⟩ := hred q₀ hq₀P (P₀.le_refl q₀ hq₀P)
        exact emb.incompat p hpP q₀ hq₀P (fun ⟨u, hu, h1, h2⟩ ↦ hnc ⟨u, hu, h1, h2⟩)
          ⟨v, hv, hv2.trans (hzw₀.trans hw₀p), hv1⟩
      exact hno q₀ hq₀A hc_pq
  exact (mem_quotientCarrier (hπ := hπ) hG₀).mpr ⟨hR_ro, hA₀_in_G₀⟩

/-! ### 2. Lifting `n = 0` tuple-code laws from `CodeDecRel` + `IndGenAt` + `ElemExtAt` -/

set_option linter.longDeclaration false in
/-- Prove `TowerRO.code_nonpos_false` at `n = 0, k : ℕ` from a `CodeDecRel`
witness `(Hpos, Hneg) ∈ N` and `ElemExtAt` (no `read_tab`, no `HasPosExt`,
and no `code_pos_mem_quotient` needed). -/
theorem code_nonpos_false_zero_of_codeDec (S : RemapStageData s c P_tag δ)
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (h0N : (∅ : ZFSet.{u}) ∈ gm.middleSubmodel)
    {k : ℕ} {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀)
    {V₀ : ZFSet.{u}}
    (hExt_at : ElemExtAt S gm (roPreFilter (S.iters 0).poset G₀)
      (roPreFilter_generic hG₀).1 V₀)
    {C B : ZFSet.{u}}
    (_hCm : C ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
    (hEv : HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
      c.X (zfNat k) C B)
    (hnp : ¬ Positive (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
      c.X (zfNat k) B)
    {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric (roPoset (S.iters (0 + k)).poset) G₁)
    (hproj : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 k)) G₁ = G₀)
    {C_name p₀ Hpos Hneg E₀ α rk : ZFSet.{u}}
    (hCN : C_name ∈ gm.middleSubmodel) (hCName : IsName (S.iters 0).poset.P C_name)
    (hval_C : val (roPreFilter (S.iters 0).poset G₀) C_name = C)
    (hp₀G : p₀ ∈ roPreFilter (S.iters 0).poset G₀) (hp₀N : p₀ ∈ gm.middleSubmodel)
    (hEmb0N : (S.emb 0 k).fn ∈ gm.middleSubmodel)
    (hDec : CodeDecRel s c δ (S.emb 0 k) (0 + k)
      (niceOfCodeName (S.iters 0).poset (0 + k) C_name) p₀ Hpos Hneg)
    (hHposN : Hpos ∈ gm.middleSubmodel) (hHnegN : Hneg ∈ gm.middleSubmodel)
    (hEval_c : IsCodeEval (s.middle.extend (S.iters 0).poset (roPreFilter_generic hG₀).1).carrier
      (cantorRealsIn (s.middle.extend (S.iters 0).poset (roPreFilter_generic hG₀).1).carrier)
      (zfNat (0 + k)) C E₀ α rk)
    (hE₀m : E₀ ∈ (s.middle.extend (S.iters 0).poset (roPreFilter_generic hG₀).1).carrier)
    (hαm : α ∈ (s.middle.extend (S.iters 0).poset (roPreFilter_generic hG₀).1).carrier)
    (hrkm : rk ∈ (s.middle.extend (S.iters 0).poset (roPreFilter_generic hG₀).1).carrier)
    (hdom0 : ∅ ∈ dom E₀)
    (hC_sub : C ⊆ codeBase (zfNat (0 + k)))
    (hmem_tag_N : ∀ u ∈ C, u ∈ gm.middleSubmodel)
    (hsep_D₀ : ∀ u ∈ gm.middleSubmodel,
      ZFSet.sep (fun q ↦ (S.iters 0).poset.Le q p₀ ∧
        (ForcesInNice (S.iters 0).poset (niceOfCodeName (S.iters 0).poset (0 + k) C_name) q u ∨
         ∀ q' ∈ (S.iters 0).poset.P, (S.iters 0).poset.Le q' q →
           ¬ ForcesInNice (S.iters 0).poset
             (niceOfCodeName (S.iters 0).poset (0 + k) C_name) q' u) ∨
        ¬ (S.iters 0).poset.Compat q p₀) (S.iters 0).poset.P ∈ gm.middleSubmodel)
    (hsep_hit : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ ep ∈ gm.middleSubmodel,
      ZFSet.sep (fun r ↦ ¬ (S.iters (0 + k)).poset.Compat r ep ∨
        ZFSet.pair t r ∈ Hpos ∨ ZFSet.pair t r ∈ Hneg) (S.iters (0 + k)).poset.P ∈
        gm.middleSubmodel)
    (hsep_wit : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ w₀ ∈ gm.middleSubmodel,
      ZFSet.sep (fun q ↦ ¬ (S.iters (0 + k)).poset.Compat q w₀ ∨
        ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair (snocSeq t j) q ∈ Hpos) (S.iters (0 + k)).poset.P ∈
        gm.middleSubmodel)
    (hfull_iff : ∀ (F₁ : Set ZFSet.{u}) (hF₁ : IsGeneric (S.iters (0 + k)).poset F₁),
      (S.emb 0 k).preimage F₁ = roPreFilter (S.iters 0).poset G₀ →
      (evalCodeOn (s.middle.extend (S.iters (0 + k)).poset hF₁).carrier k C
        (dropFirst 0 k (val (roFilter (S.iters (0 + k)).poset F₁) (iterZName S (0 + k)))) ↔
       ∃ r ∈ F₁, ZFSet.pair ∅ r ∈ Hpos))
    (hev : evalCodeOn (s.middle.extend (roPoset (S.iters (0 + k)).poset) hG₁).carrier k C
      (dropFirst 0 k (val G₁ (iterZName S (0 + k))))) : False := by
  let N := gm.middleSubmodel
  let P₀ := (S.iters 0).poset
  let Pₖ := (S.iters (0 + k)).poset
  let F₀ := roPreFilter P₀ G₀
  obtain ⟨hF₀, hF₀ro, hCE₀⟩ := roPreFilter_generic hG₀
  let F₁ := roPreFilter Pₖ G₁
  obtain ⟨hF₁, hF₁ro, hCE₁⟩ := roPreFilter_generic hG₁
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hpre : (S.emb 0 k).preimage F₁ = F₀ := by
    have h1 := roProjImage_eq_roFilter_preimage (S.emb 0 k) hG₁
    rw [hproj, ← hF₀ro] at h1
    have h2 := congrArg (roPreFilter P₀) h1
    rw [roPreFilter_roFilter_eq ((S.emb 0 k).preimage_isGeneric hF₁),
        roPreFilter_roFilter_eq hF₀] at h2
    exact h2.symm
  -- Extract a countable cover `D₀ ∈ W₀` missing `B`, then cover it in `s.middle` by ccc.
  obtain ⟨D₀, hD₀m, hD₀X, hD₀c, hmiss⟩ :
      ∃ D₀ ∈ (s.middle.extend (roPoset P₀) hG₀).carrier, D₀ ⊆ c.X ∧
        IsCountableIn (s.middle.extend (roPoset P₀) hG₀).carrier D₀ ∧
        ∀ y ∈ tuples (s.middle.extend (roPoset P₀) hG₀).carrier c.X (zfNat k),
          Distinct (zfNat k) y → CaptureVertices.Avoids (zfNat k) y D₀ → y ∉ B := by
    by_contra hno; push Not at hno
    exact hnp fun D₀ hD₀m hD₀X hD₀c ↦ hno D₀ hD₀m hD₀X hD₀c
  have hXM : c.X ∈ s.middle.carrier := s.ground_sub c.mem_X
  obtain ⟨E₁, hE₁M, hD₀E₁, hE₁X, hE₁c⟩ :=
    hasCCC_cover_countable_subset (S.cccs 0) hF₀ hXM (hCE₀.symm ▸ hD₀m) hD₀X
      (by
        obtain ⟨f, hfm, hf⟩ := hD₀c
        exact ⟨f, hCE₀.symm ▸ hfm, hf⟩)
  -- Pick `r ∈ F₁ ∩ N` with `ZFSet.pair ∅ r ∈ Hpos`.
  have hev_F₁ : evalCodeOn (s.middle.extend Pₖ hF₁).carrier k C
      (dropFirst 0 k (val (roFilter Pₖ F₁) (iterZName S (0 + k)))) := by
    rw [hF₁ro]
    exact (show ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
      V₁ = V₂ → ∀ z, evalCodeOn V₁ k C z ↔ evalCodeOn V₂ k C z from
        by rintro _ _ _ _ rfl _; exact Iff.rfl) hCE₁.symm _ |>.mp hev
  obtain ⟨r₀, hr₀F, hr₀P⟩ := (hfull_iff F₁ hF₁ hpre).mp hev_F₁
  let D_pos := ZFSet.sep (fun r ↦ ZFSet.pair ∅ r ∈ Hpos ∨ ZFSet.pair ∅ r ∈ Hneg) Pₖ.P
  have hDpos_m : D_pos ∈ s.middle.carrier := by
    have _ : (∅ : ZFSet.{u}) ∈ s.middle.carrier := empty_mem _
    have _ : Hpos ∈ s.middle.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hHposN)).1
    have _ : Hneg ∈ s.middle.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hHnegN)).1
    exact sep_mem_of_definable (by zfdef) Pₖ.P_mem
  have hDpos_H := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hDpos_m (hEl.1 (mp.iterP_mem (0 + k)))
    ZFSet.sep_subset
  have hDpos_N : D_pos ∈ N := by
    have hfm := HThetaFormula.all (HThetaFormula.iff
      (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
      ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 2)).and
        ((HThetaFormula.mem
            (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 3) (HThetaTerm.var 0))
            (HThetaTerm.var 4)).or
          (HThetaFormula.mem
            (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 3) (HThetaTerm.var 0))
            (HThetaTerm.var 5)))))
    obtain ⟨D', hD'N, hD'R⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
      (l := [Pₖ.P, ∅, Hpos, Hneg])
      (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl
          · exact mp.iterP_mem (0 + k)
          · exact h0N
          · exact hHposN
          · exact hHnegN)
      ⟨Pₖ.P, mp.iterP_mem (0 + k)⟩
      ⟨D_pos, hDpos_H, fun r _ ↦ by
        dsimp only [envCons, envOfList]; rw [ZFSet.mem_sep]; exact Iff.rfl⟩
    have hEq : D' = D_pos := ZFSet.ext fun r ↦ by
      by_cases hr : r ∈ heredCardLtIn s.middle.carrier θ
      · have h := hD'R r hr; dsimp only [envCons, envOfList] at h
        rw [h, ZFSet.mem_sep]; exact Iff.rfl
      · exact ⟨fun h ↦ (hr (hH _ (hEl.1 hD'N) h)).elim,
          fun h ↦ (hr (hH _ hDpos_H h)).elim⟩
    exact hEq ▸ hD'N
  let D_below := ZFSet.sep (fun r ↦ ¬ Pₖ.Compat r (apply (S.emb 0 k).fn p₀) ∨
      ZFSet.pair ∅ r ∈ Hpos ∨ ZFSet.pair ∅ r ∈ Hneg) Pₖ.P
  have hDbel_m : D_below ∈ s.middle.carrier := by
    have _ : (∅ : ZFSet.{u}) ∈ s.middle.carrier := empty_mem _
    have _ : Hpos ∈ s.middle.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hHposN)).1
    have _ : Hneg ∈ s.middle.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hHnegN)).1
    have _ : apply (S.emb 0 k).fn p₀ ∈ s.middle.carrier :=
      TransitiveModel.trans Pₖ.P_mem ((S.emb 0 k).apply_mem_P (hF₀.subset hp₀G))
    exact sep_mem_of_definable (by zfdef [compat_def Pₖ]) Pₖ.P_mem
  have hDbel_D : Pₖ.IsDense D_below := fun r hr ↦ by
    by_cases hc : Pₖ.Compat r (apply (S.emb 0 k).fn p₀)
    · obtain ⟨w, hw, hwr, hwp⟩ := hc
      obtain ⟨r', hr', hr'w, hor⟩ := hDec.dense_root w hw hwp
      exact ⟨r', ZFSet.mem_sep.mpr ⟨hr', .inr hor⟩, hr'w.trans hwr⟩
    · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inl hc⟩, Pₖ.le_refl r hr⟩
  have hep₀_N : apply (S.emb 0 k).fn p₀ ∈ N := by
    have hp₀P := hF₀.subset hp₀G
    have hfm := HThetaFormula.mem
      (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)) (HThetaTerm.var 2)
    obtain ⟨y, hyN, hpy⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
      (l := [p₀, (S.emb 0 k).fn])
      (by intro w hw; rcases List.mem_cons.mp hw with rfl | hw
          · exact hp₀N
          · exact (List.mem_singleton.mp hw) ▸ hEmb0N)
      ⟨Pₖ.P, mp.iterP_mem (0 + k)⟩
      ⟨apply (S.emb 0 k).fn p₀,
        hH _ (hEl.1 (mp.iterP_mem (0 + k))) ((S.emb 0 k).apply_mem_P hp₀P),
        pair_apply_mem (isFunction_of_isFunc (S.emb 0 k).isFunc)
          ((dom_eq_of_isFunc (S.emb 0 k).isFunc).symm ▸ hp₀P)⟩
    exact (apply_eq_of_mem (isFunction_of_isFunc (S.emb 0 k).isFunc) hpy) ▸ hyN
  have hDbel_H := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hDbel_m (hEl.1 (mp.iterP_mem (0 + k)))
    ZFSet.sep_subset
  have hDbel_N : D_below ∈ N := by
    have hfm := HThetaFormula.all (HThetaFormula.iff
      (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
      ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 2)).and
        ((HThetaFormula.not (HThetaFormula.ex
          ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 3)).and
            ((HThetaFormula.mem
                (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1))
                (HThetaTerm.var 4)).and
              (HThetaFormula.mem
                (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 5))
                (HThetaTerm.var 4)))))).or
          ((HThetaFormula.mem
              (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 5) (HThetaTerm.var 0))
              (HThetaTerm.var 6)).or
            (HThetaFormula.mem
              (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 5) (HThetaTerm.var 0))
              (HThetaTerm.var 7))))))
    obtain ⟨D', hD'N, hD'R⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
      (l := [Pₖ.P, Pₖ.le, apply (S.emb 0 k).fn p₀, ∅, Hpos, Hneg])
      (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
          · exact mp.iterP_mem (0 + k)
          · exact mp.iterLe_mem (0 + k)
          · exact hep₀_N
          · exact h0N
          · exact hHposN
          · exact hHnegN)
      ⟨Pₖ.P, mp.iterP_mem (0 + k)⟩
      ⟨D_below, hDbel_H, fun r _ ↦ by
        dsimp only [envCons, envOfList]; rw [ZFSet.mem_sep]
        refine and_congr_right fun _ ↦ or_congr_left (not_congr ?_)
        exact ⟨fun ⟨w, hw, h1, h2⟩ ↦ ⟨w, hH _ (hEl.1 (mp.iterP_mem (0 + k))) hw, hw, h1, h2⟩,
               fun ⟨w, _, hw, h1, h2⟩ ↦ ⟨w, hw, h1, h2⟩⟩⟩
    have hEq : D' = D_below := ZFSet.ext fun r ↦ by
      by_cases hr : r ∈ heredCardLtIn s.middle.carrier θ
      · have h := hD'R r hr; dsimp only [envCons, envOfList] at h
        rw [h, ZFSet.mem_sep]
        refine and_congr_right fun _ ↦ or_congr_left (not_congr ?_)
        exact ⟨fun ⟨w, _, hw, h1, h2⟩ ↦ ⟨w, hw, h1, h2⟩,
               fun ⟨w, hw, h1, h2⟩ ↦ ⟨w, hH _ (hEl.1 (mp.iterP_mem (0 + k))) hw, hw, h1, h2⟩⟩
      · exact ⟨fun h ↦ (hr (hH _ (hEl.1 hD'N) h)).elim,
          fun h ↦ (hr (hH _ hDbel_H h)).elim⟩
    exact hEq ▸ hD'N
  -- Apply `hExt_at` with `n = 0, x = ∅, G_x = F₀ ∩ N, E₀ = E₁`.
  have h0_tup : (∅ : ZFSet.{u}) ∈ tuples s.middle.carrier c.X (zfNat 0) :=
    (mem_tuples hXM (zfNat_mem_omega 0)).mpr
      ⟨ZFSet.empty_subset _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  have h0_d : Distinct (zfNat 0) ∅ := fun _ h ↦ (ZFSet.notMem_empty _ h).elim
  have h0_N : CaptureVertices.Avoids (zfNat 0) ∅ N := fun _ h ↦ (ZFSet.notMem_empty _ h).elim
  have h0_V : CaptureVertices.Avoids (zfNat 0) ∅ V₀ := fun _ h ↦ (ZFSet.notMem_empty _ h).elim
  let G_empty : Set ZFSet.{u} := { p | p ∈ F₀ ∧ p ∈ N }
  have hGe_el : IsElemGeneric P₀ N G_empty :=
    elem_generic_inter hθM hθReg h1θ hEl (S.cccs 0)
      (mp.iterP_mem 0) (mp.iterLe_mem 0) (iter_one_mem_elem mp 0) hF₀
  have hGe_m : ∃ g ∈ (s.middle.extend P₀ hF₀).carrier, ∀ p, p ∈ G_empty ↔ p ∈ g := by
    refine ⟨ZFSet.sep (fun p ↦ p ∈ N) (genericSet P₀ F₀),
      sep_mem_of_definable (by
        have _ : N ∈ (s.middle.extend P₀ hF₀).carrier :=
          subset_genericExtension P₀ hF₀.one_mem mp.elem.1
        zfdef) (genericSet_mem_extend hF₀),
      fun p ↦ ?_⟩
    rw [ZFSet.mem_sep]; unfold genericSet; rw [ZFSet.mem_sep]
    exact ⟨fun ⟨hpF, hpN⟩ ↦ ⟨⟨hF₀.subset hpF, hpF⟩, hpN⟩, fun ⟨⟨_, hpF⟩, hpN⟩ ↦ ⟨hpF, hpN⟩⟩
  have hGe_mb : MatchesBase S 0 N ∅ G_empty := by
    intro a ha haN
    have hon : On (zfNat 0) ∅ a := fun _ h ↦ (ZFSet.notMem_empty _ h).elim
    refine iff_of_true ?_ hon
    have h0_pool : (∅ : ZFSet.{u}) ∈ s.base.pool δ := mem_pool.mpr (s.base.empty_valid δ)
    have hp0_P : ZFSet.pair a ∅ ∈ P₀.P := ZFSet.pair_mem_prod.mpr ⟨ha, h0_pool⟩
    have hp0_N : ZFSet.pair a ∅ ∈ N := elemSubmodel_pair_mem hθM hθReg hωθ hEl haN h0N
    refine ⟨?_, hp0_N⟩
    have ha_one : a = ∅ := by
      have haf := c.forest.mem_power.mp ha
      exact ZFSet.ext fun z ↦
        ⟨fun hz ↦ by
          obtain ⟨i, hi, _, _, rfl⟩ := ZFSet.mem_prod.mp (haf.1 hz)
          exact (ZFSet.notMem_empty i hi).elim,
         fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
    subst ha_one
    exact hF₀.one_mem
  have hGe_ext : ExtendsElem S 0 0 N F₀ G_empty := by
    intro p hpP hpN
    rw [S.apply_emb_zero 0 hpP]
    exact ⟨fun hpF ↦ ⟨p, ⟨hpF, hpN⟩, P₀.le_refl p hpP⟩,
      fun ⟨w, hw, hwp⟩ ↦ hF₀.upward hw.1 hpP hwp⟩
  have hcomp_r₀ : ∀ p ∈ G_empty, Pₖ.Compat (apply (S.emb 0 k).fn p) r₀ := fun p hp ↦ by
    have hep : apply (S.emb 0 k).fn p ∈ F₁ := (hpre.symm ▸ hp.1).2
    obtain ⟨w, hwF, hwp, hwr⟩ := hF₁.directed hep hr₀F
    exact ⟨w, hF₁.subset hwF, hwp, hwr⟩
  obtain ⟨r_hit, hr_hit_N, hr_hit_F, hr_hit_pos⟩ :
      ∃ r ∈ N, r ∈ F₁ ∧ ZFSet.pair ∅ r ∈ Hpos := by
    obtain ⟨A, hAN, hAsub, hAsubN, _, hAmax⟩ :=
      exists_elem_max_antichain_countable (S.cccs (0 + k)) hθM hθReg h1θ hEl
        (mp.iterP_mem (0 + k)) (mp.iterLe_mem (0 + k)) hDbel_N ZFSet.sep_subset hDbel_D
    let D_A := ZFSet.sep (fun w ↦ ∃ a ∈ A, Pₖ.Le w a) Pₖ.P
    have hDAm : D_A ∈ s.middle.carrier := by
      have _ : A ∈ s.middle.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hAN)).1
      exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def Pₖ]) Pₖ.P_mem
    obtain ⟨w, hwF, hwD⟩ := hF₁.meets_dense D_A hDAm fun u hu ↦ by
      obtain ⟨a, haA, z, hz, hzu, hza⟩ := hAmax.2 u hu
      exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, a, haA, hza⟩, hzu⟩
    obtain ⟨_, a, haA, hwa⟩ := ZFSet.mem_sep.mp hwD
    have haP : a ∈ Pₖ.P := ZFSet.sep_subset (hAsub haA)
    have haF : a ∈ F₁ := hF₁.upward hwF haP hwa
    have haN : a ∈ N := hAsubN haA
    have hep₀_F : apply (S.emb 0 k).fn p₀ ∈ F₁ :=
      (show p₀ ∈ (S.emb 0 k).preimage F₁ from hpre.symm ▸ hp₀G).2
    rcases (ZFSet.mem_sep.mp (hAsub haA)).2 with hnc | hpos | hneg
    · obtain ⟨z, hzF, hza, hzp⟩ := hF₁.directed haF hep₀_F
      exact (hnc ⟨z, hF₁.subset hzF, hza, hzp⟩).elim
    · exact ⟨a, haN, haF, hpos⟩
    · exfalso
      obtain ⟨z, hzF, hza, hzr₀⟩ := hF₁.directed haF hr₀F
      exact hDec.disj (ZFSet.pair ∅ z)
        (hDec.pos_down ∅ r₀ z hr₀P (hF₁.subset hzF) hzr₀)
        (hDec.neg_down ∅ a z hneg (hF₁.subset hzF) hza)
  have hcomp_hit : ∀ p ∈ G_empty, Pₖ.Compat (apply (S.emb 0 k).fn p) r_hit := fun p hp ↦ by
    have hep : apply (S.emb 0 k).fn p ∈ F₁ := (hpre.symm ▸ hp.1).2
    obtain ⟨w, hwF, hwp, hwr⟩ := hF₁.directed hep hr_hit_F
    exact ⟨w, hF₁.subset hwF, hwp, hwr⟩
  obtain ⟨y, hy, hyd, hyE, hyN, hyV, _, G_y, _, hGy_el, hGy_mb, hGy_ext, hr_Gy, _⟩ :=
    hExt_at 0 k r_hit (hF₁.subset hr_hit_F) hr_hit_N ∅ h0_tup h0_d h0_N h0_V
      G_empty hGe_m hGe_el hGe_mb hGe_ext hcomp_hit E₁ hE₁M hE₁X hE₁c
  have hy_concat : concatTuple 0 k ∅ y = y := by
    have hyf := (mem_tuples hXM (zfNat_mem_omega k)).mp hy
    have hcf : ZFSet.IsFunc (zfNat (0 + k)) c.X (concatTuple 0 k ∅ y) :=
      ⟨fun z hz ↦ by
        obtain ⟨i, rfl⟩ := mem_zfFinSeq_iff.mp hz
        refine ZFSet.pair_mem_prod.mpr ⟨index_mem i, ?_⟩
        rw [ite_eq_right (Nat.not_lt_zero _)]
        exact apply_mem_codomain hyf (index_mem ⟨i.val - 0, by omega⟩),
       fun i hi ↦ by
        obtain ⟨j, rfl⟩ := index_cases hi
        refine ⟨_, mem_zfFinSeq_iff.mpr ⟨j, rfl⟩, fun w hw ↦ ?_⟩
        obtain ⟨j', he⟩ := mem_zfFinSeq_iff.mp hw
        obtain ⟨hje, rfl⟩ := ZFSet.pair_inj.mp he
        rw [Fin.ext (zfNat_injective hje.symm)]⟩
    exact func_ext (by simpa only [Nat.zero_add] using hcf) hyf fun i hi ↦ by
      obtain ⟨j, rfl⟩ := index_cases hi
      have := tuple_apply (f := fun r : Fin (0 + k) ↦
        if r.val < 0 then apply ∅ (zfNat r.val) else apply y (zfNat (r.val - 0)))
        ⟨j.val, by omega⟩
      simpa only [concatTuple, Nat.not_lt_zero, ↓reduceIte, Nat.sub_zero] using this
  have hGy_mb' : MatchesBase S (0 + k) N y G_y := by
    simpa only [hy_concat] using hGy_mb
  have hGy_ext' : ∀ p ∈ P₀.P, p ∈ N →
      (p ∈ F₀ ↔ ∃ w ∈ G_y, (S.iters (0 + k)).poset.Le w (apply (S.emb 0 k).fn p)) := by
    intro p hpP hpN
    have h1 := hGy_ext p hpP hpN
    have haux : ∀ {a b : ℕ} (ha : a = 0 + k) (hb : b = k),
        (p ∈ F₀ ↔ ∃ w ∈ G_y, (S.iters a).poset.Le w (apply (S.emb 0 b).fn p)) →
        (p ∈ F₀ ↔ ∃ w ∈ G_y, (S.iters (0 + k)).poset.Le w (apply (S.emb 0 k).fn p)) := by
      rintro _ _ rfl rfl h; exact h
    exact haux (Nat.zero_add (0 + k)) (Nat.zero_add k) h1
  have hEval_c' : IsCodeEval (s.middle.extend P₀ hF₀).carrier
      (cantorRealsIn (s.middle.extend P₀ hF₀).carrier)
      (zfNat (0 + k)) (val F₀ C_name) E₀ α rk := hval_C.symm ▸ hEval_c
  have hy_0k : y ∈ tuples s.middle.carrier c.X (zfNat (0 + k)) := by
    simpa only [Nat.zero_add] using hy
  obtain ⟨hpos_iff, _⟩ :=
    codeDec_sound_and_elem_iff mp (iter_one_mem_elem mp 0) h0N hF₀ hy_0k hGy_el hGy_mb' hGy_ext'
      hCN hCName hp₀G hDec hEval_c' (hval_C.symm ▸ hC_sub) (hval_C.symm ▸ hmem_tag_N)
      hsep_D₀ hsep_hit hsep_wit ∅ hdom0 ⟨r_hit, hr_Gy, .inl hr_hit_pos⟩
  have hy_in_E0 : y ∈ apply E₀ ∅ := hpos_iff.mpr ⟨r_hit, hr_Gy, hr_hit_pos⟩
  have hEv_E0 : HasEval (s.middle.extend P₀ hF₀).carrier
      (cantorRealsIn (s.middle.extend P₀ hF₀).carrier) (zfNat k) C (apply E₀ ∅) :=
    ⟨by simpa only [Nat.zero_add] using hC_sub, hEv.2.1, E₀, hE₀m, α, hαm,
      rk, hrkm, by simpa only [Nat.zero_add] using hEval_c, hdom0, rfl⟩
  have hy_in_B : y ∈ B := by
    have hX_F : c.X ∈ (s.middle.extend P₀ hF₀).carrier :=
      subset_genericExtension P₀ hF₀.one_mem hXM
    have hEv_B_X : HasEval (s.middle.extend P₀ hF₀).carrier c.X (zfNat k) C B :=
      (show ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
        V₁ = V₂ → HasEval V₁ c.X (zfNat k) C B → HasEval V₂ c.X (zfNat k) C B from
          by rintro _ _ _ _ rfl h; exact h) hCE₀.symm hEv
    have hEv_E0_X := hasEval_trace hX_F
      (fun z hz ↦ by
        obtain ⟨hzm, hzf⟩ := mem_cantorRealsIn.mp ((baseTowerLift s c).X_sub_cantor hz)
        exact mem_cantorRealsIn.mpr ⟨subset_genericExtension P₀ hF₀.one_mem hzm, hzf⟩) hEv_E0
    have hEq := HasEval.unique hEv_B_X hEv_E0_X
    rw [hEq]
    have hy_t : y ∈ tuples (s.middle.extend P₀ hF₀).carrier c.X (zfNat k) :=
      (mem_tuples hX_F (zfNat_mem_omega k)).mpr ((mem_tuples hXM (zfNat_mem_omega k)).mp hy)
    exact ZFSet.mem_inter.mpr ⟨hy_in_E0, hy_t⟩
  have hX_R : c.X ∈ (s.middle.extend (roPoset P₀) hG₀).carrier :=
    subset_genericExtension (roPoset P₀) hG₀.one_mem hXM
  have hy_tW : y ∈ tuples (s.middle.extend (roPoset P₀) hG₀).carrier c.X (zfNat k) :=
    (mem_tuples (V := (s.middle.extend (roPoset P₀) hG₀).carrier) hX_R (zfNat_mem_omega k)).mpr
      ((mem_tuples hXM (zfNat_mem_omega k)).mp hy)
  exact hmiss y hy_tW hyd (fun i hi hm ↦ hyE i hi (hD₀E₁ hm)) hy_in_B

set_option linter.longDeclaration false in
/-- Prove `TowerRO.code_pos_mem_quotient` at `n = 0, k : ℕ` from a `CodeDecRel`
witness `(Hpos, Hneg) ∈ N`, `IndGenAt`, `codeDec_sound_and_elem_iff`, and
`elem_exists_ro_quotient_of_mem_elemGeneric`. -/
theorem code_pos_mem_quotient_zero_of_codeDec (S : RemapStageData s c P_tag δ)
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (h0N : (∅ : ZFSet.{u}) ∈ gm.middleSubmodel)
    {k : ℕ} {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀)
    {V₀ : ZFSet.{u}} (hV₀m : V₀ ∈ s.middle.carrier) (_hV₀X : V₀ ⊆ c.X)
    (hV₀c : IsCountableIn s.middle.carrier V₀)
    (hInd_at : IndGenAt S gm (roPreFilter (S.iters 0).poset G₀)
      (roPreFilter_generic hG₀).1 V₀)
    {C B : ZFSet.{u}}
    (hEv : HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
      c.X (zfNat k) C B)
    (hpos : Positive (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
      c.X (zfNat k) B)
    {C_name p₀ Hpos Hneg E₀ α rk : ZFSet.{u}}
    (hCN : C_name ∈ gm.middleSubmodel) (hCName : IsName (S.iters 0).poset.P C_name)
    (hval_C : val (roPreFilter (S.iters 0).poset G₀) C_name = C)
    (hp₀G : p₀ ∈ roPreFilter (S.iters 0).poset G₀) (hp₀N : p₀ ∈ gm.middleSubmodel)
    (hEmb0N : (S.emb 0 k).fn ∈ gm.middleSubmodel)
    (hDec : CodeDecRel s c δ (S.emb 0 k) (0 + k)
      (niceOfCodeName (S.iters 0).poset (0 + k) C_name) p₀ Hpos Hneg)
    (_hHposN : Hpos ∈ gm.middleSubmodel) (_hHnegN : Hneg ∈ gm.middleSubmodel)
    (hEval_c : IsCodeEval (s.middle.extend (S.iters 0).poset (roPreFilter_generic hG₀).1).carrier
      (cantorRealsIn (s.middle.extend (S.iters 0).poset (roPreFilter_generic hG₀).1).carrier)
      (zfNat (0 + k)) C E₀ α rk)
    (hE₀m : E₀ ∈ (s.middle.extend (S.iters 0).poset (roPreFilter_generic hG₀).1).carrier)
    (hαm : α ∈ (s.middle.extend (S.iters 0).poset (roPreFilter_generic hG₀).1).carrier)
    (hrkm : rk ∈ (s.middle.extend (S.iters 0).poset (roPreFilter_generic hG₀).1).carrier)
    (hdom0 : ∅ ∈ dom E₀)
    (hC_sub : C ⊆ codeBase (zfNat (0 + k)))
    (hmem_tag_N : ∀ u ∈ C, u ∈ gm.middleSubmodel)
    (hsep_D₀ : ∀ u ∈ gm.middleSubmodel,
      ZFSet.sep (fun q ↦ (S.iters 0).poset.Le q p₀ ∧
        (ForcesInNice (S.iters 0).poset (niceOfCodeName (S.iters 0).poset (0 + k) C_name) q u ∨
         ∀ q' ∈ (S.iters 0).poset.P, (S.iters 0).poset.Le q' q →
           ¬ ForcesInNice (S.iters 0).poset
             (niceOfCodeName (S.iters 0).poset (0 + k) C_name) q' u) ∨
        ¬ (S.iters 0).poset.Compat q p₀) (S.iters 0).poset.P ∈ gm.middleSubmodel)
    (hsep_hit : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ ep ∈ gm.middleSubmodel,
      ZFSet.sep (fun r ↦ ¬ (S.iters (0 + k)).poset.Compat r ep ∨
        ZFSet.pair t r ∈ Hpos ∨ ZFSet.pair t r ∈ Hneg) (S.iters (0 + k)).poset.P ∈
        gm.middleSubmodel)
    (hsep_wit : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ w₀ ∈ gm.middleSubmodel,
      ZFSet.sep (fun q ↦ ¬ (S.iters (0 + k)).poset.Compat q w₀ ∨
        ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair (snocSeq t j) q ∈ Hpos) (S.iters (0 + k)).poset.P ∈
        gm.middleSubmodel)
    (hfull_iff : ∀ (F₁ : Set ZFSet.{u}) (hF₁ : IsGeneric (S.iters (0 + k)).poset F₁),
      (S.emb 0 k).preimage F₁ = roPreFilter (S.iters 0).poset G₀ →
      (evalCodeOn (s.middle.extend (S.iters (0 + k)).poset hF₁).carrier k C
        (dropFirst 0 k (val (roFilter (S.iters (0 + k)).poset F₁) (iterZName S (0 + k)))) ↔
       ∃ r ∈ F₁, ZFSet.pair ∅ r ∈ Hpos)) :
    ∃ r ∈ quotientCarrier (roPoset (S.iters 0).poset) (roPoset (S.iters (0 + k)).poset)
        (roProjGraph (S.emb 0 k)) G₀,
      ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric (roPoset (S.iters (0 + k)).poset) G₁),
        r ∈ G₁ →
        projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 k)) G₁ = G₀ →
        evalCodeOn (s.middle.extend (roPoset (S.iters (0 + k)).poset) hG₁).carrier k C
          (dropFirst 0 k (val G₁ (iterZName S (0 + k)))) := by
  let N := gm.middleSubmodel
  let P₀ := (S.iters 0).poset
  let Pₖ := (S.iters (0 + k)).poset
  let F₀ := roPreFilter P₀ G₀
  obtain ⟨hF₀, hF₀ro, hCE₀⟩ := roPreFilter_generic hG₀
  let W₀ := (s.middle.extend (roPoset P₀) hG₀).carrier
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hXM : c.X ∈ s.middle.carrier := s.ground_sub c.mem_X
  have hMW₀ : s.middle.carrier ⊆ W₀ := subset_genericExtension _ hG₀.one_mem
  have hNM : N ∈ s.middle.carrier := mp.elem.1
  have hNc : IsCountableIn s.middle.carrier N := mp.elem.2.1
  let D_excl := ZFSet.sep (fun z ↦ z ∈ N ∨ z ∈ V₀) c.X
  have hDex_m : D_excl ∈ s.middle.carrier := sep_mem_of_definable (by zfdef) hXM
  have hDex_c : IsCountableIn s.middle.carrier D_excl :=
    isCountableIn_of_subset hDex_m (union_mem hNM hV₀m)
      (fun z hz ↦ (ZFSet.mem_sep.mp hz).2.elim
        (fun h ↦ ZFSet.mem_union.mpr (.inl h)) (fun h ↦ ZFSet.mem_union.mpr (.inr h)))
      (isCountableIn_union hNM hV₀m hNc hV₀c)
  obtain ⟨y, hyt, hyd, hya, hyB⟩ := hpos D_excl (hMW₀ hDex_m) ZFSet.sep_subset
    (let ⟨f, hfm, hf⟩ := hDex_c; ⟨f, hMW₀ hfm, hf⟩)
  have hy_M : y ∈ tuples s.middle.carrier c.X (zfNat k) := by
    have hteq : tuples W₀ c.X (zfNat k) = tuples s.middle.carrier c.X (zfNat k) :=
      CaptureEvents.tuples_ext hMW₀ hXM (zfNat_mem_omega k)
    exact hteq ▸ hyt
  have hyN : CaptureVertices.Avoids (zfNat k) y N := fun i hi hm ↦
    hya i hi (ZFSet.mem_sep.mpr
      ⟨apply_mem_codomain ((mem_tuples hXM (zfNat_mem_omega k)).mp hy_M) hi, .inl hm⟩)
  have hyV : CaptureVertices.Avoids (zfNat k) y V₀ := fun i hi hm ↦
    hya i hi (ZFSet.mem_sep.mpr
      ⟨apply_mem_codomain ((mem_tuples hXM (zfNat_mem_omega k)).mp hy_M) hi, .inr hm⟩)
  obtain ⟨G_y, _, hGy_el, hGy_mb, hGy_ext⟩ := hInd_at (0 + k) y
    (by simpa only [Nat.zero_add] using hy_M) (by simpa only [Nat.zero_add] using hyd)
    (by simpa only [Nat.zero_add] using hyN) (by simpa only [Nat.zero_add] using hyV)
  have hGy_ext' : ∀ p ∈ P₀.P, p ∈ N →
      (p ∈ F₀ ↔ ∃ w ∈ G_y, (S.iters (0 + k)).poset.Le w (apply (S.emb 0 k).fn p)) := by
    intro p hpP hpN
    have h1 := hGy_ext p hpP hpN
    have haux : ∀ {a b : ℕ} (ha : a = 0 + k) (hb : b = k),
        (p ∈ F₀ ↔ ∃ w ∈ G_y, (S.iters a).poset.Le w (apply (S.emb 0 b).fn p)) →
        (p ∈ F₀ ↔ ∃ w ∈ G_y, (S.iters (0 + k)).poset.Le w (apply (S.emb 0 k).fn p)) := by
      rintro _ _ rfl rfl h; exact h
    exact haux rfl (Nat.zero_add k) h1
  have hep₀_N : apply (S.emb 0 k).fn p₀ ∈ N := by
    have hp₀P := hF₀.subset hp₀G
    have hfm := HThetaFormula.mem
      (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)) (HThetaTerm.var 2)
    obtain ⟨w, hwN, hpw⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
      (l := [p₀, (S.emb 0 k).fn])
      (by intro z hz; rcases List.mem_cons.mp hz with rfl | hz
          · exact hp₀N
          · exact (List.mem_singleton.mp hz) ▸ hEmb0N)
      ⟨Pₖ.P, mp.iterP_mem (0 + k)⟩
      ⟨apply (S.emb 0 k).fn p₀,
        hH _ (hEl.1 (mp.iterP_mem (0 + k))) ((S.emb 0 k).apply_mem_P hp₀P),
        pair_apply_mem (isFunction_of_isFunc (S.emb 0 k).isFunc)
          ((dom_eq_of_isFunc (S.emb 0 k).isFunc).symm ▸ hp₀P)⟩
    exact (apply_eq_of_mem (isFunction_of_isFunc (S.emb 0 k).isFunc) hpw) ▸ hwN
  obtain ⟨rp, hrpG, hrp_le⟩ := (hGy_ext' p₀ (hF₀.subset hp₀G) hp₀N).mp hp₀G
  have hD_den : Pₖ.IsDense (ZFSet.sep (fun r ↦ ¬ Pₖ.Compat r (apply (S.emb 0 k).fn p₀) ∨
      ZFSet.pair ∅ r ∈ Hpos ∨ ZFSet.pair ∅ r ∈ Hneg) Pₖ.P) := fun r hr ↦ by
    by_cases hc : Pₖ.Compat r (apply (S.emb 0 k).fn p₀)
    · obtain ⟨w, hw, hwr, hwp⟩ := hc
      obtain ⟨r', hr', hr'w, hor⟩ := hDec.dense_root w hw hwp
      exact ⟨r', ZFSet.mem_sep.mpr ⟨hr', .inr hor⟩, hr'w.trans hwr⟩
    · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inl hc⟩, Pₖ.le_refl r hr⟩
  obtain ⟨r, hrG, hrD⟩ :=
    hGy_el.meets_dense _ (hsep_hit ∅ empty_mem_finSeqs_omega _ hep₀_N) hD_den
  have hr_dec : ZFSet.pair ∅ r ∈ Hpos ∨ ZFSet.pair ∅ r ∈ Hneg := by
    rcases (ZFSet.mem_sep.mp hrD).2 with hnc | hor
    · obtain ⟨z, hzG, hzr, hzp⟩ := hGy_el.directed hrG hrpG
      exact (hnc ⟨z, (hGy_el.subset z hzG).1, hzr, hzp.trans hrp_le⟩).elim
    · exact hor
  have hEval_c' : IsCodeEval (s.middle.extend P₀ hF₀).carrier
      (cantorRealsIn (s.middle.extend P₀ hF₀).carrier)
      (zfNat (0 + k)) (val F₀ C_name) E₀ α rk := hval_C.symm ▸ hEval_c
  have hy_0k : y ∈ tuples s.middle.carrier c.X (zfNat (0 + k)) := by
    simpa only [Nat.zero_add] using hy_M
  obtain ⟨hpos_iff, _⟩ :=
    codeDec_sound_and_elem_iff mp (iter_one_mem_elem mp 0) h0N hF₀ hy_0k hGy_el hGy_mb hGy_ext'
      hCN hCName hp₀G hDec hEval_c' (hval_C.symm ▸ hC_sub) (hval_C.symm ▸ hmem_tag_N)
      hsep_D₀ hsep_hit hsep_wit ∅ hdom0 ⟨r, hrG, hr_dec⟩
  have hy_in_E0 : y ∈ apply E₀ ∅ := by
    have hEv_E0 : HasEval (s.middle.extend P₀ hF₀).carrier
        (cantorRealsIn (s.middle.extend P₀ hF₀).carrier) (zfNat k) C (apply E₀ ∅) :=
      ⟨by simpa only [Nat.zero_add] using hC_sub, hEv.2.1, E₀, hE₀m, α, hαm,
        rk, hrkm, by simpa only [Nat.zero_add] using hEval_c, hdom0, rfl⟩
    have hX_F : c.X ∈ (s.middle.extend P₀ hF₀).carrier :=
      subset_genericExtension P₀ hF₀.one_mem hXM
    have hEv_B_X : HasEval (s.middle.extend P₀ hF₀).carrier c.X (zfNat k) C B :=
      (show ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
        V₁ = V₂ → HasEval V₁ c.X (zfNat k) C B → HasEval V₂ c.X (zfNat k) C B from
          by rintro _ _ _ _ rfl h; exact h) hCE₀.symm hEv
    have hEv_E0_X := hasEval_trace hX_F
      (fun z hz ↦ by
        obtain ⟨hzm, hzf⟩ := mem_cantorRealsIn.mp ((baseTowerLift s c).X_sub_cantor hz)
        exact mem_cantorRealsIn.mpr ⟨subset_genericExtension P₀ hF₀.one_mem hzm, hzf⟩) hEv_E0
    have hEq := HasEval.unique hEv_B_X hEv_E0_X
    rw [hEq] at hyB
    exact (ZFSet.mem_inter.mp hyB).1
  obtain ⟨r₁, hr₁G, hr₁P⟩ := hpos_iff.mp hy_in_E0
  have hr₁_q : roCone Pₖ r₁ ∈
      quotientCarrier (roPoset P₀) (roPoset (S.iters (0 + k)).poset) (roProjGraph (S.emb 0 k)) G₀ :=
    elem_exists_ro_quotient_of_mem_elemGeneric (S.emb 0 k) (S.cccs 0) hθM hθReg h1θ hEl
      (mp.iterP_mem 0) (mp.iterLe_mem 0) (mp.iterP_mem (0 + k)) (mp.iterLe_mem (0 + k)) hEmb0N
      hG₀ hGy_el hGy_ext' hr₁G
  refine ⟨roCone Pₖ r₁, hr₁_q, fun G₁ hG₁ hr₁G₁ hproj ↦ ?_⟩
  let F₁ := roPreFilter Pₖ G₁
  obtain ⟨hF₁, hF₁ro, hCE₁⟩ := roPreFilter_generic hG₁
  have hpre : (S.emb 0 k).preimage F₁ = F₀ := by
    have h1 := roProjImage_eq_roFilter_preimage (S.emb 0 k) hG₁
    rw [hproj, ← hF₀ro] at h1
    have h2 := congrArg (roPreFilter P₀) h1
    rw [roPreFilter_roFilter_eq ((S.emb 0 k).preimage_isGeneric hF₁),
        roPreFilter_roFilter_eq hF₀] at h2
    exact h2.symm
  have hr₁_F₁ : r₁ ∈ F₁ := by
    have hr₁P' : r₁ ∈ Pₖ.P := (hGy_el.subset r₁ hr₁G).1
    let D_r := ZFSet.sep (fun w ↦ Pₖ.Le w r₁ ∨ ¬ Pₖ.Compat w r₁) Pₖ.P
    have hDr_m : D_r ∈ s.middle.carrier := by
      have _ : r₁ ∈ s.middle.carrier := TransitiveModel.trans Pₖ.P_mem hr₁P'
      exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def Pₖ, compat_def Pₖ]) Pₖ.P_mem
    obtain ⟨w, hwF, hwD⟩ := hF₁.meets_dense D_r hDr_m fun u hu ↦ by
      by_cases hc : Pₖ.Compat u r₁
      · obtain ⟨z, hz, hzu, hzr⟩ := hc
        exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, Or.inl hzr⟩, hzu⟩
      · exact ⟨u, ZFSet.mem_sep.mpr ⟨hu, Or.inr hc⟩, Pₖ.le_refl u hu⟩
    rcases (ZFSet.mem_sep.mp hwD).2 with hwr | hnc
    · exact hF₁.upward hwF hr₁P' hwr
    · exfalso
      obtain ⟨_, p, hpF, hpA⟩ := hF₁ro.symm ▸ hr₁G₁
      obtain ⟨z, hzF, hzw, hzp⟩ := hF₁.directed hwF hpF
      obtain ⟨a, ha, u, hu, huz, hua⟩ := (mem_roClose.mp hpA).2 z (hF₁.subset hzF) hzp
      exact hnc ⟨u, hu, huz.trans hzw, ZFSet.mem_singleton.mp ha ▸ hua⟩
  have hev_F₁ := (hfull_iff F₁ hF₁ hpre).mpr ⟨r₁, hr₁_F₁, hr₁P⟩
  rw [hF₁ro] at hev_F₁
  exact (show ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
    V₁ = V₂ → ∀ z, evalCodeOn V₁ k C z ↔ evalCodeOn V₂ k C z from
      by rintro _ _ _ _ rfl _; exact Iff.rfl) hCE₁ _ |>.mp hev_F₁

end TopologyByExample.Forcing.CaptureWideModels
