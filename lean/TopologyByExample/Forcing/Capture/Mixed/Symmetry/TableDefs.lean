/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.TableBuilt

/-!
# Constructing the single `symPrep`-names `E_name` and `T_name`

Applies `maximal_principle` to `pf_horRecord` and `pf_patRecord` to produce single
`symPrep`-names evaluating to `d.E_table` and `d.T_table` for every `symPrep`-generic `G`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel PureDelta0 CapturePatterns CaptureHorizontal
open CaptureStages CaptureIteration CaptureIteration.Plan CaptureJoint

variable {M : CTM.{u}}

/-- Build a single `R`-name `E_name` evaluating to `d.E_table` for any family of
`ChainData` matching the given `R`-names `(PI, LI, B_all)`. -/
theorem exists_E_table_name {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (_hκ_lim : IsLimitOrdinal κ)
    {PI LI B_all : ZFSet.{u}}
    (hPIm : PI ∈ M.carrier) (hPIn : IsName (symPrep M.carrier κ hκ).P PI)
    (hLIm : LI ∈ M.carrier) (hLIn : IsName (symPrep M.carrier κ hκ).P LI)
    (hBam : B_all ∈ M.carrier) (hBan : IsName (symPrep M.carrier κ hκ).P B_all)
    (hdata : ∀ G (hG : IsGeneric (symPrep M.carrier κ hκ) G),
      ∃ d : ChainData (M.extend (symPrep M.carrier κ hκ) hG),
        d.κ = κ ∧ d.B = val G B_all ∧
        d.I.poset.P = val G PI ∧ d.I.poset.le = val G LI) :
    let R := symPrep M.carrier κ hκ
    ∃ E_name ∈ M.carrier, IsName R.P E_name ∧
      ∀ G (hG : IsGeneric R G)
        (d : ChainData (M.extend R hG)),
        d.κ = κ → d.B = val G B_all →
        d.I.poset.P = val G PI → d.I.poset.le = val G LI →
        val G E_name = d.E_table := by
  let R := symPrep M.carrier κ hκ
  let cδ := check R.one (insert κ κ)
  let cκ := check R.one κ
  let co := check R.one (oddBijGraph κ)
  let cω := check R.one ZFSet.omega
  let cE := check R.one (entries M.carrier false)
  let c0 := check R.one ∅
  have h1P := R.one_mem_P
  have hδm : insert κ κ ∈ M.carrier := insert_mem hκ hκ
  have hom : oddBijGraph κ ∈ M.carrier := oddBijGraph_mem hκ
  have hEm : entries M.carrier false ∈ M.carrier := entries_mem false
  let ρ : ℕ → ZFSet.{u} := fun
    | 0 => cδ | 1 => PI | 2 => LI | 3 => B_all | 4 => cκ
    | 5 => co | 6 => cω | 7 => cE | _ => c0
  have hρm : ∀ i, ρ i ∈ M.carrier := fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | i
    exacts [check_mem R.one_mem hδm, hPIm, hLIm, hBam, check_mem R.one_mem hκ,
      check_mem R.one_mem hom, check_mem R.one_mem omega_mem, check_mem R.one_mem hEm,
      check_mem R.one_mem (empty_mem _)]
  have hρn : ∀ i, IsName R.P (ρ i) := fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | i
    exacts [isName_check h1P _, hPIn, hLIn, hBan, isName_check h1P _,
      isName_check h1P _, isName_check h1P _, isName_check h1P _, isName_check h1P _]
  have hE_eq {G : Set ZFSet.{u}} (hG : IsGeneric R G) :
      entries (M.extend R hG).carrier false = entries M.carrier false := by
    let : TransitiveModel (M.extend R hG).carrier := (M.extend R hG).model
    have h1 := countablyClosed_aleph1In_eq M R (symPrep_closed hκ) hG
    simp [entries, letters, h1]
  have harg_mem {G : Set ZFSet.{u}} (hG : IsGeneric R G) (E : ZFSet.{u})
      (hEM : E ∈ (M.extend R hG).carrier) :
      ∀ i, envCons E (val G ∘ ρ) i ∈ (M.extend R hG).carrier := fun i ↦ by
    let W := (M.extend R hG).carrier
    let : TransitiveModel W := (M.extend R hG).model
    have hMW : M.carrier ⊆ W := subset_genericExtension R hG.one_mem
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | i
    · exact hEM
    · change val G cδ ∈ W; rw [val_check hG.one_mem]; exact hMW hδm
    · exact ⟨PI, hPIm, hPIn, rfl⟩
    · exact ⟨LI, hLIm, hLIn, rfl⟩
    · exact ⟨B_all, hBam, hBan, rfl⟩
    · change val G cκ ∈ W; rw [val_check hG.one_mem]; exact hMW hκ
    · change val G co ∈ W; rw [val_check hG.one_mem]; exact hMW hom
    · change val G cω ∈ W; rw [val_check hG.one_mem]; exact hMW omega_mem
    · change val G cE ∈ W; rw [val_check hG.one_mem]; exact hMW hEm
    · change val G c0 ∈ W; rw [val_check hG.one_mem]; exact empty_mem _
  -- Under `envCons r (envCons i (envCons z (envCons E (val G ∘ ρ))))`:
  -- `0=r, 1=i, 2=z, 3=E, 4=δ, 5=PI, 6=LI, 7=B_all, 8=κ, 9=oBG, 10=ω, 11=Ent, 12=∅`.
  obtain ⟨φ, hφ⟩ := PureFormula.all ((PureDelta0.mem 0 1).toPureFormula.iff
    (PureFormula.bex 2 (PureFormula.ex
      ((PureDelta0.isPair 1 0 2).toPureFormula.and
        (pf_horRecord 1 0 5 6 7 8 9 10 11 12)))))
  have htable_iff {G : Set ZFSet.{u}} (hG : IsGeneric R G) (d : ChainData (M.extend R hG))
      (hdκ : d.κ = κ) (hdB : d.B = val G B_all)
      (hdP : d.I.poset.P = val G PI) (hdL : d.I.poset.le = val G LI)
      {E : ZFSet.{u}} (hEM : E ∈ (M.extend R hG).carrier) :
      Realize (M.extend R hG).carrier φ (envCons E (val G ∘ ρ)) ↔ E = d.E_table := by
    let W := (M.extend R hG).carrier
    let : TransitiveModel W := (M.extend R hG).model
    rw [hφ W trans _ (harg_mem hG E hEM)]
    have hδ_eq : d.δ = insert κ κ := by change insert d.κ d.κ = _; rw [hdκ]
    have hr_iff {i r : ZFSet.{u}} (hi : i ∈ d.δ) (hr : r ∈ W) :
        (∃ P₁ ∈ W, ∃ L₁ ∈ W, ∃ P₂ ∈ W, ∃ L₂ ∈ W, ∃ P ∈ W, ∃ L ∈ W, ∃ q ∈ W,
          (∀ p ∈ W, p ∈ P₁ ↔ p ∈ val G PI ∧ p ⊆ ZFSet.prod i (entries W false)) ∧
          (∀ z ∈ W, z ∈ L₁ ↔ z ∈ val G LI ∧ ∃ p ∈ P₁, ∃ q' ∈ P₁, z = ZFSet.pair p q') ∧
          (∀ s ∈ W, s ∈ P₂ ↔
            (s ⊆ ZFSet.prod κ ZFSet.omega ∧ IsFunction s ∧
              (∃ a ∈ W, a = dom s ∧ HasInjectionIn W a ZFSet.omega) ∧
              (∀ t ∈ val G B_all, ∃ F ∈ W, F ⊆ κ ∧ (∃ n ∈ ZFSet.omega, HasInjectionIn W F n) ∧
                ∀ α ∈ κ, ∀ y ∈ ZFSet.omega, ∀ w ∈ ZFSet.omega, α ∉ F →
                  ZFSet.pair α y ∈ s → ZFSet.pair α w ∈ t → y = w)) ∧
            ∀ z ∈ s, ∃ α ∈ κ, ∃ y ∈ ZFSet.omega, z = ZFSet.pair α y ∧
              ∃ β ∈ i, ZFSet.pair β α ∈ oddBijGraph κ) ∧
          (∀ z ∈ W, z ∈ L₂ ↔ ∃ s ∈ P₂, ∃ t ∈ P₂, z = ZFSet.pair s t ∧ t ⊆ s) ∧
          (∀ x ∈ W, x ∈ P ↔ ∃ p ∈ P₁, ∃ q' ∈ P₂,
            (p = ∅ ∧ q' = ∅ ∧ x = ∅) ∨ (¬(p = ∅ ∧ q' = ∅) ∧ x = ZFSet.pair p q')) ∧
          (∀ z ∈ W, z ∈ L ↔ ∃ p₁ ∈ P₁, ∃ q₁ ∈ P₂, ∃ p₂ ∈ P₁, ∃ q₂ ∈ P₂,
            ∃ x ∈ P, ∃ y ∈ P,
              ((p₁ = ∅ ∧ q₁ = ∅ ∧ x = ∅) ∨ (¬(p₁ = ∅ ∧ q₁ = ∅) ∧ x = ZFSet.pair p₁ q₁)) ∧
              ((p₂ = ∅ ∧ q₂ = ∅ ∧ y = ∅) ∨ (¬(p₂ = ∅ ∧ q₂ = ∅) ∧ y = ZFSet.pair p₂ q₂)) ∧
              z = ZFSet.pair x y ∧ ZFSet.pair p₁ p₂ ∈ L₁ ∧ ZFSet.pair q₁ q₂ ∈ L₂) ∧
          q = ZFSet.pair L ∅ ∧ r = ZFSet.pair P q) ↔ r = record (d.horPoset hi) := by
      have h := horRecord_iff (W := W) rfl d hi hr
      rw [hdP, hdL, hdB, hdκ] at h
      exact h
    have hz_iff {z : ZFSet.{u}} (hz : z ∈ W) :
        (∃ i ∈ insert κ κ, ∃ r ∈ W, z = ZFSet.pair i r ∧
          (∃ P₁ ∈ W, ∃ L₁ ∈ W, ∃ P₂ ∈ W, ∃ L₂ ∈ W, ∃ P ∈ W, ∃ L ∈ W, ∃ q ∈ W,
            (∀ p ∈ W, p ∈ P₁ ↔ p ∈ val G PI ∧ p ⊆ ZFSet.prod i (entries W false)) ∧
            (∀ z ∈ W, z ∈ L₁ ↔ z ∈ val G LI ∧ ∃ p ∈ P₁, ∃ q' ∈ P₁, z = ZFSet.pair p q') ∧
            (∀ s ∈ W, s ∈ P₂ ↔
              (s ⊆ ZFSet.prod κ ZFSet.omega ∧ IsFunction s ∧
                (∃ a ∈ W, a = dom s ∧ HasInjectionIn W a ZFSet.omega) ∧
                (∀ t ∈ val G B_all, ∃ F ∈ W, F ⊆ κ ∧ (∃ n ∈ ZFSet.omega, HasInjectionIn W F n) ∧
                  ∀ α ∈ κ, ∀ y ∈ ZFSet.omega, ∀ w ∈ ZFSet.omega, α ∉ F →
                    ZFSet.pair α y ∈ s → ZFSet.pair α w ∈ t → y = w)) ∧
              ∀ z ∈ s, ∃ α ∈ κ, ∃ y ∈ ZFSet.omega, z = ZFSet.pair α y ∧
                ∃ β ∈ i, ZFSet.pair β α ∈ oddBijGraph κ) ∧
            (∀ z ∈ W, z ∈ L₂ ↔ ∃ s ∈ P₂, ∃ t ∈ P₂, z = ZFSet.pair s t ∧ t ⊆ s) ∧
            (∀ x ∈ W, x ∈ P ↔ ∃ p ∈ P₁, ∃ q' ∈ P₂,
              (p = ∅ ∧ q' = ∅ ∧ x = ∅) ∨ (¬(p = ∅ ∧ q' = ∅) ∧ x = ZFSet.pair p q')) ∧
            (∀ z ∈ W, z ∈ L ↔ ∃ p₁ ∈ P₁, ∃ q₁ ∈ P₂, ∃ p₂ ∈ P₁, ∃ q₂ ∈ P₂,
              ∃ x ∈ P, ∃ y ∈ P,
                ((p₁ = ∅ ∧ q₁ = ∅ ∧ x = ∅) ∨ (¬(p₁ = ∅ ∧ q₁ = ∅) ∧ x = ZFSet.pair p₁ q₁)) ∧
                ((p₂ = ∅ ∧ q₂ = ∅ ∧ y = ∅) ∨ (¬(p₂ = ∅ ∧ q₂ = ∅) ∧ y = ZFSet.pair p₂ q₂)) ∧
                z = ZFSet.pair x y ∧ ZFSet.pair p₁ p₂ ∈ L₁ ∧ ZFSet.pair q₁ q₂ ∈ L₂) ∧
            q = ZFSet.pair L ∅ ∧ r = ZFSet.pair P q)) ↔ z ∈ d.E_table := by
      constructor
      · rintro ⟨i, hi', r, hrW, rfl, hrec⟩
        have hi : i ∈ d.δ := hδ_eq.symm ▸ hi'
        rw [(hr_iff hi hrW).mp hrec]
        exact Filling.pair_mem_pairSep.mpr
          ⟨hi, ZFSet.mem_range.mpr ⟨⟨i, hi⟩, rfl⟩, hi, rfl⟩
      · intro hzE
        obtain ⟨i, hi, r, -, rfl, hi', rfl⟩ := ZFSet.mem_pairSep.mp hzE
        exact ⟨i, hδ_eq ▸ hi, record (d.horPoset hi), record_mem (d.horPoset hi), rfl,
          (hr_iff hi (record_mem (d.horPoset hi))).mpr rfl⟩
    constructor
    · intro h; ext z
      by_cases hz : z ∈ W
      · have h1 := h z hz
        simp only [envCons_zero, envCons_succ, Function.comp_apply] at h1
        rw [show val G (ρ 0) = insert κ κ from val_check hG.one_mem _,
          show val G (ρ 1) = val G PI from rfl,
          show val G (ρ 2) = val G LI from rfl,
          show val G (ρ 3) = val G B_all from rfl,
          show val G (ρ 4) = κ from val_check hG.one_mem _,
          show val G (ρ 5) = oddBijGraph κ from val_check hG.one_mem _,
          show val G (ρ 6) = ZFSet.omega from val_check hG.one_mem _,
          show val G (ρ 7) = entries W false from (val_check hG.one_mem _).trans (hE_eq hG).symm,
          show val G (ρ 8) = ∅ from val_check hG.one_mem _] at h1
        exact h1.trans (hz_iff hz)
      · exact ⟨fun h' ↦ (hz (TransitiveModel.trans hEM h')).elim,
          fun h' ↦ (hz (TransitiveModel.trans d.E_table_mem h')).elim⟩
    · rintro rfl z hz
      simp only [envCons_zero, envCons_succ, Function.comp_apply]
      rw [show val G (ρ 0) = insert κ κ from val_check hG.one_mem _,
        show val G (ρ 1) = val G PI from rfl,
        show val G (ρ 2) = val G LI from rfl,
        show val G (ρ 3) = val G B_all from rfl,
        show val G (ρ 4) = κ from val_check hG.one_mem _,
        show val G (ρ 5) = oddBijGraph κ from val_check hG.one_mem _,
        show val G (ρ 6) = ZFSet.omega from val_check hG.one_mem _,
        show val G (ρ 7) = entries W false from (val_check hG.one_mem _).trans (hE_eq hG).symm,
        show val G (ρ 8) = ∅ from val_check hG.one_mem _]
      exact (hz_iff hz).symm
  obtain ⟨E_name, hEm', hEn', hEval⟩ := maximal_principle R φ hρm hρn fun G hG ↦ by
    obtain ⟨d, hdκ, hdB, hdP, hdL⟩ := hdata G hG
    exact ⟨d.E_table, d.E_table_mem, (htable_iff hG d hdκ hdB hdP hdL d.E_table_mem).mpr rfl⟩
  refine ⟨E_name, hEm', hEn', fun G hG d hdκ hdB hdP hdL ↦ ?_⟩
  let : TransitiveModel (M.extend R hG).carrier := (M.extend R hG).model
  exact (htable_iff hG d hdκ hdB hdP hdL ⟨E_name, hEm', hEn', rfl⟩).mp (hEval G hG)

/-- Build a single `R`-name `T_name` evaluating to `d.T_table` for any family of
`ChainData` matching the given `R`-names `(tok, tokSet, tokB)`. -/
theorem exists_T_table_name {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hκ_lim : IsLimitOrdinal κ)
    {tok tokSet tokB : ZFSet.{u}}
    (htnm : tok ∈ M.carrier) (htnn : IsName (symPrep M.carrier κ hκ).P tok)
    (htsm : tokSet ∈ M.carrier) (htsn : IsName (symPrep M.carrier κ hκ).P tokSet)
    (htbm : tokB ∈ M.carrier) (htbn : IsName (symPrep M.carrier κ hκ).P tokB)
    (hdata : ∀ G (hG : IsGeneric (symPrep M.carrier κ hκ) G),
      ∃ d : ChainData (M.extend (symPrep M.carrier κ hκ) hG),
        d.κ = κ ∧ d.tok = val G tok ∧ d.tokSet = val G tokSet ∧
        Bij.relabelSet d.tok d.B = val G tokB) :
    let R := symPrep M.carrier κ hκ
    ∃ T_name ∈ M.carrier, IsName R.P T_name ∧
      ∀ G (hG : IsGeneric R G)
        (d : ChainData (M.extend R hG)),
        d.κ = κ → d.tok = val G tok → d.tokSet = val G tokSet →
        Bij.relabelSet d.tok d.B = val G tokB →
        val G T_name = d.T_table := by
  let R := symPrep M.carrier κ hκ
  let cδ := check R.one (insert κ κ)
  let cκ := check R.one κ
  let ce := check R.one (evenBijGraph κ)
  let co := check R.one (oddBijGraph κ)
  let cω := check R.one ZFSet.omega
  let c0 := check R.one ∅
  have h1P := R.one_mem_P
  have hδm : insert κ κ ∈ M.carrier := insert_mem hκ hκ
  have hem : evenBijGraph κ ∈ M.carrier := (evenBij hκ hκ_lim.1).mem
  have hom : oddBijGraph κ ∈ M.carrier := oddBijGraph_mem hκ
  let ρ : ℕ → ZFSet.{u} := fun
    | 0 => cδ | 1 => tok | 2 => tokSet | 3 => tokB | 4 => cκ
    | 5 => ce | 6 => co | 7 => cω | _ => c0
  have hρm : ∀ i, ρ i ∈ M.carrier := fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | i
    exacts [check_mem R.one_mem hδm, htnm, htsm, htbm, check_mem R.one_mem hκ,
      check_mem R.one_mem hem, check_mem R.one_mem hom, check_mem R.one_mem omega_mem,
      check_mem R.one_mem (empty_mem _)]
  have hρn : ∀ i, IsName R.P (ρ i) := fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | i
    exacts [isName_check h1P _, htnn, htsn, htbn, isName_check h1P _,
      isName_check h1P _, isName_check h1P _, isName_check h1P _, isName_check h1P _]
  have harg_mem {G : Set ZFSet.{u}} (hG : IsGeneric R G) (T : ZFSet.{u})
      (hTM : T ∈ (M.extend R hG).carrier) :
      ∀ i, envCons T (val G ∘ ρ) i ∈ (M.extend R hG).carrier := fun i ↦ by
    let W := (M.extend R hG).carrier
    let : TransitiveModel W := (M.extend R hG).model
    have hMW : M.carrier ⊆ W := subset_genericExtension R hG.one_mem
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | i
    · exact hTM
    · change val G cδ ∈ W; rw [val_check hG.one_mem]; exact hMW hδm
    · exact ⟨tok, htnm, htnn, rfl⟩
    · exact ⟨tokSet, htsm, htsn, rfl⟩
    · exact ⟨tokB, htbm, htbn, rfl⟩
    · change val G cκ ∈ W; rw [val_check hG.one_mem]; exact hMW hκ
    · change val G ce ∈ W; rw [val_check hG.one_mem]; exact hMW hem
    · change val G co ∈ W; rw [val_check hG.one_mem]; exact hMW hom
    · change val G cω ∈ W; rw [val_check hG.one_mem]; exact hMW omega_mem
    · change val G c0 ∈ W; rw [val_check hG.one_mem]; exact empty_mem _
  -- Under `envCons r (envCons i (envCons z (envCons T (val G ∘ ρ))))`:
  -- `0=r, 1=i, 2=z, 3=T, 4=δ, 5=tok, 6=tokSet, 7=tokB, 8=κ, 9=eBG, 10=oBG, 11=ω, 12=∅`.
  obtain ⟨φ, hφ⟩ := PureFormula.all ((PureDelta0.mem 0 1).toPureFormula.iff
    (PureFormula.bex 2 (PureFormula.ex
      ((PureDelta0.isPair 1 0 2).toPureFormula.and
        (pf_patRecord 1 0 5 6 7 8 9 10 11 12)))))
  have htable_iff {G : Set ZFSet.{u}} (hG : IsGeneric R G) (d : ChainData (M.extend R hG))
      (hdκ : d.κ = κ) (hdt : d.tok = val G tok) (hdts : d.tokSet = val G tokSet)
      (hdtb : Bij.relabelSet d.tok d.B = val G tokB)
      {T : ZFSet.{u}} (hTM : T ∈ (M.extend R hG).carrier) :
      Realize (M.extend R hG).carrier φ (envCons T (val G ∘ ρ)) ↔ T = d.T_table := by
    let W := (M.extend R hG).carrier
    let : TransitiveModel W := (M.extend R hG).model
    rw [hφ W trans _ (harg_mem hG T hTM)]
    have hδ_eq : d.δ = insert κ κ := by change insert d.κ d.κ = _; rw [hdκ]
    have hr_iff {i r : ZFSet.{u}} (hi : i ∈ d.δ) (hr : r ∈ W) :
        (∃ P ∈ W, ∃ L ∈ W, ∃ q ∈ W,
          (∀ s ∈ W, s ∈ P ↔
            (s ⊆ ZFSet.prod (val G tokSet) ZFSet.omega ∧ IsFunction s ∧
              (∃ a ∈ W, a = dom s ∧ HasInjectionIn W a ZFSet.omega) ∧
              (∀ t ∈ val G tokB, ∃ F ∈ W, F ⊆ val G tokSet ∧
                (∃ n ∈ ZFSet.omega, HasInjectionIn W F n) ∧
                ∀ α ∈ val G tokSet, ∀ y ∈ ZFSet.omega, ∀ w ∈ ZFSet.omega, α ∉ F →
                  ZFSet.pair α y ∈ s → ZFSet.pair α w ∈ t → y = w)) ∧
            ∀ z ∈ s, ∃ y ∈ val G tokSet, ∃ n ∈ ZFSet.omega, z = ZFSet.pair y n ∧
              ∃ α ∈ κ, (¬ ∃ β ∈ i, ZFSet.pair β α ∈ evenBijGraph κ) ∧
                (¬ ∃ β ∈ i, ZFSet.pair β α ∈ oddBijGraph κ) ∧ ZFSet.pair α y ∈ val G tok) ∧
          (∀ z ∈ W, z ∈ L ↔ ∃ s ∈ P, ∃ t ∈ P, z = ZFSet.pair s t ∧ t ⊆ s) ∧
          q = ZFSet.pair L ∅ ∧ r = ZFSet.pair P q) ↔ r = record (d.patPoset hi) := by
      have h := patRecord_iff (W := W) rfl d hi hr
      rw [hdtb, hdκ, hdt, hdts] at h
      exact h
    have hz_iff {z : ZFSet.{u}} (hz : z ∈ W) :
        (∃ i ∈ insert κ κ, ∃ r ∈ W, z = ZFSet.pair i r ∧
          (∃ P ∈ W, ∃ L ∈ W, ∃ q ∈ W,
            (∀ s ∈ W, s ∈ P ↔
              (s ⊆ ZFSet.prod (val G tokSet) ZFSet.omega ∧ IsFunction s ∧
                (∃ a ∈ W, a = dom s ∧ HasInjectionIn W a ZFSet.omega) ∧
                (∀ t ∈ val G tokB, ∃ F ∈ W, F ⊆ val G tokSet ∧
                  (∃ n ∈ ZFSet.omega, HasInjectionIn W F n) ∧
                  ∀ α ∈ val G tokSet, ∀ y ∈ ZFSet.omega, ∀ w ∈ ZFSet.omega, α ∉ F →
                    ZFSet.pair α y ∈ s → ZFSet.pair α w ∈ t → y = w)) ∧
              ∀ z ∈ s, ∃ y ∈ val G tokSet, ∃ n ∈ ZFSet.omega, z = ZFSet.pair y n ∧
                ∃ α ∈ κ, (¬ ∃ β ∈ i, ZFSet.pair β α ∈ evenBijGraph κ) ∧
                  (¬ ∃ β ∈ i, ZFSet.pair β α ∈ oddBijGraph κ) ∧ ZFSet.pair α y ∈ val G tok) ∧
            (∀ z ∈ W, z ∈ L ↔ ∃ s ∈ P, ∃ t ∈ P, z = ZFSet.pair s t ∧ t ⊆ s) ∧
            q = ZFSet.pair L ∅ ∧ r = ZFSet.pair P q)) ↔ z ∈ d.T_table := by
      constructor
      · rintro ⟨i, hi', r, hrW, rfl, hrec⟩
        have hi : i ∈ d.δ := hδ_eq.symm ▸ hi'
        rw [(hr_iff hi hrW).mp hrec]
        exact Filling.pair_mem_pairSep.mpr
          ⟨hi, ZFSet.mem_range.mpr ⟨⟨i, hi⟩, rfl⟩, hi, rfl⟩
      · intro hzT
        obtain ⟨i, hi, r, -, rfl, hi', rfl⟩ := ZFSet.mem_pairSep.mp hzT
        exact ⟨i, hδ_eq ▸ hi, record (d.patPoset hi), record_mem (d.patPoset hi), rfl,
          (hr_iff hi (record_mem (d.patPoset hi))).mpr rfl⟩
    constructor
    · intro h; ext z
      by_cases hz : z ∈ W
      · have h1 := h z hz
        simp only [envCons_zero, envCons_succ, Function.comp_apply] at h1
        rw [show val G (ρ 0) = insert κ κ from val_check hG.one_mem _,
          show val G (ρ 1) = val G tok from rfl,
          show val G (ρ 2) = val G tokSet from rfl,
          show val G (ρ 3) = val G tokB from rfl,
          show val G (ρ 4) = κ from val_check hG.one_mem _,
          show val G (ρ 5) = evenBijGraph κ from val_check hG.one_mem _,
          show val G (ρ 6) = oddBijGraph κ from val_check hG.one_mem _,
          show val G (ρ 7) = ZFSet.omega from val_check hG.one_mem _,
          show val G (ρ 8) = ∅ from val_check hG.one_mem _] at h1
        exact h1.trans (hz_iff hz)
      · exact ⟨fun h' ↦ (hz (TransitiveModel.trans hTM h')).elim,
          fun h' ↦ (hz (TransitiveModel.trans d.T_table_mem h')).elim⟩
    · rintro rfl z hz
      simp only [envCons_zero, envCons_succ, Function.comp_apply]
      rw [show val G (ρ 0) = insert κ κ from val_check hG.one_mem _,
        show val G (ρ 1) = val G tok from rfl,
        show val G (ρ 2) = val G tokSet from rfl,
        show val G (ρ 3) = val G tokB from rfl,
        show val G (ρ 4) = κ from val_check hG.one_mem _,
        show val G (ρ 5) = evenBijGraph κ from val_check hG.one_mem _,
        show val G (ρ 6) = oddBijGraph κ from val_check hG.one_mem _,
        show val G (ρ 7) = ZFSet.omega from val_check hG.one_mem _,
        show val G (ρ 8) = ∅ from val_check hG.one_mem _]
      exact (hz_iff hz).symm
  obtain ⟨T_name, hTm', hTn', hTval⟩ := maximal_principle R φ hρm hρn fun G hG ↦ by
    obtain ⟨d, hdκ, hdt, hdts, hdtb⟩ := hdata G hG
    exact ⟨d.T_table, d.T_table_mem, (htable_iff hG d hdκ hdt hdts hdtb d.T_table_mem).mpr rfl⟩
  refine ⟨T_name, hTm', hTn', fun G hG d hdκ hdt hdts hdtb ↦ ?_⟩
  let : TransitiveModel (M.extend R hG).carrier := (M.extend R hG).model
  exact (htable_iff hG d hdκ hdt hdts hdtb ⟨T_name, hTm', hTn', rfl⟩).mp (hTval G hG)

end TopologyByExample.Forcing.CaptureSymmetry
