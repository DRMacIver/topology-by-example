/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.TableNames

/-!
# Single preparation names for the iteration poset and order tables

Given the single `symPrep`-names `B_all`, `B_e`, `f`, `tok`, `tokSet`, and `tokB` from
`TableNames.lean`, we construct single `symPrep`-names for:
1. `(P_I, L_I)`: the real iteration poset at `κ`,
2. `E_table`: the horizontal order table across `insert κ κ`, and
3. `T_table`: the token-indexed pattern order table across `insert κ κ`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel PureDelta0 CapturePatterns CaptureHorizontal
open CaptureStages CaptureIteration CaptureIteration.Plan CaptureJoint

variable {M : CTM.{u}}

/-- `PureFormula` characterizing `P = { s ∈ patterns(D, B) | dom s ⊆ S }`. -/
theorem pf_isPatOnSet (P D B S ω : ℕ) :
    PureFormula fun (W : Set ZFSet.{u}) ρ ↦
      ∀ s ∈ W, s ∈ ρ P ↔
        (s ⊆ ZFSet.prod (ρ D) (ρ ω) ∧
          IsFunction s ∧
          (∃ d ∈ W, d = dom s ∧ HasInjectionIn W d (ρ ω)) ∧
          (∀ t ∈ ρ B, ∃ F ∈ W, F ⊆ ρ D ∧
            (∃ n ∈ ρ ω, HasInjectionIn W F n) ∧
            ∀ α ∈ ρ D, ∀ y ∈ ρ ω, ∀ z ∈ ρ ω, α ∉ F →
              ZFSet.pair α y ∈ s → ZFSet.pair α z ∈ t → y = z)) ∧
        ∀ z ∈ s, ∃ α ∈ ρ S, ∃ y ∈ ρ ω, z = ZFSet.pair α y := by
  have h1 := pf_inPatterns 0 (D + 1) (B + 1) (ω + 1)
  have h2 := (PureDelta0.ball 0 (PureDelta0.bex (S + 2)
    (PureDelta0.bex (ω + 3) (PureDelta0.isPair 1 0 2)))).toPureFormula
  exact (PureFormula.all ((PureDelta0.mem 0 (P + 1)).toPureFormula.iff (h1.and h2))).of_iff
    fun _ _ _ _ ↦ by simp only [envCons_zero, envCons_succ]

/-- Semantic equivalence for `pf_isPatOnSet`. -/
theorem isPatOnSet_iff {W : Set ZFSet.{u}} [TransitiveModel W]
    {D B S P : ZFSet.{u}} (H : System W D B false) (hPM : P ∈ W) :
    (∀ s ∈ W, s ∈ P ↔
      (s ⊆ ZFSet.prod D ZFSet.omega ∧
        IsFunction s ∧
        (∃ d ∈ W, d = dom s ∧ HasInjectionIn W d ZFSet.omega) ∧
        (∀ t ∈ B, ∃ F ∈ W, F ⊆ D ∧
          (∃ n ∈ ZFSet.omega, HasInjectionIn W F n) ∧
          ∀ α ∈ D, ∀ y ∈ ZFSet.omega, ∀ z ∈ ZFSet.omega, α ∉ F →
            ZFSet.pair α y ∈ s → ZFSet.pair α z ∈ t → y = z)) ∧
      ∀ z ∈ s, ∃ α ∈ S, ∃ y ∈ ZFSet.omega, z = ZFSet.pair α y) ↔
    P = ZFSet.sep (fun s ↦ dom s ⊆ S) (patterns W D B false) := by
  have hsub_iff {s : ZFSet.{u}} (hs : s ∈ patterns W D B false) :
      (∀ z ∈ s, ∃ α ∈ S, ∃ y ∈ ZFSet.omega, z = ZFSet.pair α y) ↔ dom s ⊆ S := by
    have hsp := ((mem_assignments H.coords).mp (H.mem_patterns.mp hs).1).2.1
    constructor
    · intro h α hα
      obtain ⟨y, hy⟩ := mem_dom.mp hα
      obtain ⟨α', hα', _, -, he⟩ := h _ hy
      exact (ZFSet.pair_inj.mp he).1 ▸ hα'
    · intro h z hz
      obtain ⟨α, hα, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsp hz)
      exact ⟨α, h (mem_dom.mpr ⟨y, hz⟩), y, hy, rfl⟩
  constructor
  · intro h
    ext s
    by_cases hs : s ∈ W
    · rw [h s hs, ZFSet.mem_sep]
      rw [inPatterns_iff H hs]
      exact and_congr_right fun hsp ↦ hsub_iff hsp
    · exact ⟨fun h' ↦ (hs (TransitiveModel.trans hPM h')).elim,
        fun h' ↦ (hs (H.internal (ZFSet.mem_sep.mp h').1)).elim⟩
  · rintro rfl s hs
    rw [ZFSet.mem_sep, inPatterns_iff H hs]
    exact and_congr_right fun hsp ↦ (hsub_iff hsp).symm

/-- `PureFormula` characterizing `L = { (s, t) ∈ P × P | t ⊆ s }`. -/
theorem pf_isSubOrder (L P : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∀ z ∈ ρ L, ∃ s ∈ ρ P, ∃ t ∈ ρ P, z = ZFSet.pair s t ∧ t ⊆ s :=
  PureDelta0.ball L (PureDelta0.bex (P + 1) (PureDelta0.bex (P + 2)
    ((PureDelta0.isPair 1 0 2).and (PureDelta0.subset 0 1))))

/-- `PureFormula` characterizing `L = { (s, t) ∈ P × P | t ⊆ s }` completely (iff). -/
theorem pf_isSubOrder_all (L P : ℕ) :
    PureFormula fun (W : Set ZFSet.{u}) ρ ↦
      ∀ z ∈ W, z ∈ ρ L ↔ ∃ s ∈ ρ P, ∃ t ∈ ρ P, z = ZFSet.pair s t ∧ t ⊆ s :=
  (PureFormula.all ((PureDelta0.mem 0 (L + 1)).toPureFormula.iff
    (PureDelta0.bex (P + 1) (PureDelta0.bex (P + 2)
      ((PureDelta0.isPair 1 0 2).and (PureDelta0.subset 0 1)))).toPureFormula)).of_iff
    fun _ _ _ _ ↦ by simp only [envCons_zero, envCons_succ]

/-- Semantic equivalence for `pf_isSubOrder_all`. -/
theorem isSubOrder_all_iff {W : Set ZFSet.{u}} [TransitiveModel W]
    {L P : ZFSet.{u}} (hLM : L ∈ W) (hPM : P ∈ W) :
    (∀ z ∈ W, z ∈ L ↔ ∃ s ∈ P, ∃ t ∈ P, z = ZFSet.pair s t ∧ t ⊆ s) ↔
      L = ZFSet.pairSep (fun s t ↦ t ⊆ s) P P := by
  constructor
  · intro h; ext z
    by_cases hz : z ∈ W
    · rw [h z hz, ZFSet.mem_pairSep]
    · refine ⟨fun h' ↦ (hz (TransitiveModel.trans hLM h')).elim, fun h' ↦ ?_⟩
      obtain ⟨s, hs, t, ht, rfl, -⟩ := ZFSet.mem_pairSep.mp h'
      exact (hz (pair_mem (TransitiveModel.trans hPM hs) (TransitiveModel.trans hPM ht))).elim
  · rintro rfl z _
    rw [ZFSet.mem_pairSep]

/-- Single `R`-names `(P_I, L_I)` for the real iteration poset at `κ`. -/
theorem exists_iterPoset_names (_hP : PowerBase M)
    {B_e_name f_name : ZFSet.{u}}
    (hBem : B_e_name ∈ M.carrier)
    (hBen : IsName (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).P B_e_name)
    (hfm : f_name ∈ M.carrier)
    (hfn : IsName (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).P f_name)
    (hgb : ∀ G (hG : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G),
      GoodBookIn (M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hG).carrier
        (val G f_name) (val G B_e_name) (aleph2In M.carrier)) :
    let κ := aleph2In M.carrier
    let R := symPrep M.carrier κ aleph2In_mem
    ∃ P_name ∈ M.carrier, IsName R.P P_name ∧
    ∃ L_name ∈ M.carrier, IsName R.P L_name ∧
      ∀ G (hG : IsGeneric R G)
        {S : System (M.extend R hG).carrier κ (val G B_e_name) false}
        {ho : κ.IsOrdinal}
        (I : (⟨κ, val G B_e_name, S, ho⟩ : Plan (M.extend R hG).carrier false).Iter
          (val G f_name) κ),
        val G P_name = I.poset.P ∧ val G L_name = I.poset.le := by
  let κ := aleph2In M.carrier
  have hκ : κ ∈ M.carrier := aleph2In_mem
  let R := symPrep M.carrier κ hκ
  let cω := check R.one ZFSet.omega
  let cE := check R.one (entries M.carrier false)
  let cκ := check R.one κ
  have h1P := R.one_mem_P
  have hEm : entries M.carrier false ∈ M.carrier := entries_mem false
  let ρ : ℕ → ZFSet.{u} := fun
    | 0 => cω | 1 => cE | 2 => B_e_name | 3 => cκ | _ => f_name
  have hρm : ∀ i, ρ i ∈ M.carrier := fun i ↦ by
    rcases i with _ | _ | _ | _ | i
    exacts [check_mem R.one_mem omega_mem, check_mem R.one_mem hEm,
      hBem, check_mem R.one_mem hκ, hfm]
  have hρn : ∀ i, IsName R.P (ρ i) := fun i ↦ by
    rcases i with _ | _ | _ | _ | i
    exacts [isName_check h1P _, isName_check h1P _, hBen, isName_check h1P κ, hfn]
  have hE_eq {G : Set ZFSet.{u}} (hG : IsGeneric R G) :
      entries (M.extend R hG).carrier false = entries M.carrier false := by
    let : TransitiveModel (M.extend R hG).carrier := (M.extend R hG).model
    have h1 := countablyClosed_aleph1In_eq M R (symPrep_closed hκ) hG
    simp [entries, letters, h1]
  -- `P_name`: characterized by `∀ p, p ∈ P ↔ IsValidAt ω E κ B_e κ p`.
  obtain ⟨φP, hφP⟩ := PureFormula.all ((PureDelta0.mem 0 1).toPureFormula.iff
    (pf_isValid 2 3 5 4 5 0))
  obtain ⟨P_name, hPm, hPn, hPval⟩ := maximal_principle R φP hρm hρn fun G hG ↦ by
    let W := (M.extend R hG).carrier
    let : TransitiveModel W := (M.extend R hG).model
    obtain ⟨-, -, -, S, ho, I, -⟩ := hgb G hG
    have hMW : M.carrier ⊆ W := subset_genericExtension R hG.one_mem
    refine ⟨I.poset.P, I.poset.P_mem, ?_⟩
    have harg : ∀ i, envCons I.poset.P (val G ∘ ρ) i ∈ W := fun i ↦ by
      rcases i with _ | _ | _ | _ | _ | i
      · exact I.poset.P_mem
      · change val G cω ∈ W; rw [val_check hG.one_mem]; exact hMW omega_mem
      · change val G cE ∈ W; rw [val_check hG.one_mem]; exact hMW hEm
      · exact ⟨B_e_name, hBem, hBen, rfl⟩
      · change val G cκ ∈ W; rw [val_check hG.one_mem]; exact hMW hκ
      · exact ⟨f_name, hfm, hfn, rfl⟩
    rw [hφP W trans _ harg]
    intro p hp
    simp only [envCons_zero, envCons_succ, Function.comp_apply]
    rw [show val G (ρ 0) = ZFSet.omega from val_check hG.one_mem _,
      show val G (ρ 1) = entries W false from (val_check hG.one_mem _).trans (hE_eq hG).symm,
      show val G (ρ 2) = val G B_e_name from rfl,
      show val G (ρ 3) = κ from val_check hG.one_mem _,
      isValidAt_iff (C := ⟨κ, val G B_e_name, S, ho⟩) hp]
    exact I.mem_iff
  have hP_eq {G : Set ZFSet.{u}} (hG : IsGeneric R G)
      {S : System (M.extend R hG).carrier κ (val G B_e_name) false} {ho : κ.IsOrdinal}
      (I : (⟨κ, val G B_e_name, S, ho⟩ : Plan (M.extend R hG).carrier false).Iter
        (val G f_name) κ) :
      val G P_name = I.poset.P := by
    let W := (M.extend R hG).carrier
    let : TransitiveModel W := (M.extend R hG).model
    have hMW : M.carrier ⊆ W := subset_genericExtension R hG.one_mem
    have hv : val G P_name ∈ W := ⟨P_name, hPm, hPn, rfl⟩
    have harg : ∀ i, envCons (val G P_name) (val G ∘ ρ) i ∈ W := fun i ↦ by
      rcases i with _ | _ | _ | _ | _ | i
      · exact hv
      · change val G cω ∈ W; rw [val_check hG.one_mem]; exact hMW omega_mem
      · change val G cE ∈ W; rw [val_check hG.one_mem]; exact hMW hEm
      · exact ⟨B_e_name, hBem, hBen, rfl⟩
      · change val G cκ ∈ W; rw [val_check hG.one_mem]; exact hMW hκ
      · exact ⟨f_name, hfm, hfn, rfl⟩
    have hreal := (hφP W trans _ harg).mp (hPval G hG)
    ext p
    by_cases hp : p ∈ W
    · have h1 := hreal p hp
      simp only [envCons_zero, envCons_succ, Function.comp_apply] at h1
      rw [show val G (ρ 0) = ZFSet.omega from val_check hG.one_mem _,
        show val G (ρ 1) = entries W false from (val_check hG.one_mem _).trans (hE_eq hG).symm,
        show val G (ρ 2) = val G B_e_name from rfl,
        show val G (ρ 3) = κ from val_check hG.one_mem _,
        isValidAt_iff (C := ⟨κ, val G B_e_name, S, ho⟩) hp] at h1
      exact h1.trans I.mem_iff.symm
    · exact ⟨fun h ↦ (hp (TransitiveModel.trans hv h)).elim,
        fun h ↦ (hp (TransitiveModel.trans I.poset.P_mem h)).elim⟩
  -- `L_name`: characterized by `pf_isPlanPoset` given `P_name`.
  obtain ⟨φL, hφL⟩ := pf_isPlanPoset 1 2 3 4 5 6 0
  let ρL : ℕ → ZFSet.{u} := fun
    | 0 => cω | 1 => cE | 2 => B_e_name | 3 => cκ | 4 => f_name | _ => P_name
  have hρLm : ∀ i, ρL i ∈ M.carrier := fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | i
    exacts [check_mem R.one_mem omega_mem, check_mem R.one_mem hEm,
      hBem, check_mem R.one_mem hκ, hfm, hPm]
  have hρLn : ∀ i, IsName R.P (ρL i) := fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | i
    exacts [isName_check h1P _, isName_check h1P _, hBen, isName_check h1P κ, hfn, hPn]
  obtain ⟨L_name, hLm, hLn, hLval⟩ := maximal_principle R φL hρLm hρLn fun G hG ↦ by
    let W := (M.extend R hG).carrier
    let : TransitiveModel W := (M.extend R hG).model
    obtain ⟨-, -, -, S, ho, I, -⟩ := hgb G hG
    have hMW : M.carrier ⊆ W := subset_genericExtension R hG.one_mem
    refine ⟨I.poset.le, I.poset.le_mem, ?_⟩
    have harg : ∀ i, envCons I.poset.le (val G ∘ ρL) i ∈ W := fun i ↦ by
      rcases i with _ | _ | _ | _ | _ | _ | i
      · exact I.poset.le_mem
      · change val G cω ∈ W; rw [val_check hG.one_mem]; exact hMW omega_mem
      · change val G cE ∈ W; rw [val_check hG.one_mem]; exact hMW hEm
      · exact ⟨B_e_name, hBem, hBen, rfl⟩
      · change val G cκ ∈ W; rw [val_check hG.one_mem]; exact hMW hκ
      · exact ⟨f_name, hfm, hfn, rfl⟩
      · exact ⟨P_name, hPm, hPn, rfl⟩
    rw [hφL W trans _ harg]
    simp only [envCons_zero, envCons_succ, Function.comp_apply]
    rw [show val G (ρL 0) = ZFSet.omega from val_check hG.one_mem _,
      show val G (ρL 1) = entries W false from (val_check hG.one_mem _).trans (hE_eq hG).symm,
      show val G (ρL 3) = κ from val_check hG.one_mem _,
      show val G (ρL 5) = I.poset.P from hP_eq hG I]
    exact (isPlanPosetAt_iff (C := ⟨κ, val G B_e_name, S, ho⟩) I I.poset.P_mem I.poset.le_mem).mpr
      ⟨rfl, rfl⟩
  refine ⟨P_name, hPm, hPn, L_name, hLm, hLn, fun G hG S ho I ↦ ⟨hP_eq hG I, ?_⟩⟩
  let W := (M.extend R hG).carrier
  let : TransitiveModel W := (M.extend R hG).model
  have hMW : M.carrier ⊆ W := subset_genericExtension R hG.one_mem
  have hv : val G L_name ∈ W := ⟨L_name, hLm, hLn, rfl⟩
  have harg : ∀ i, envCons (val G L_name) (val G ∘ ρL) i ∈ W := fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _ | i
    · exact hv
    · change val G cω ∈ W; rw [val_check hG.one_mem]; exact hMW omega_mem
    · change val G cE ∈ W; rw [val_check hG.one_mem]; exact hMW hEm
    · exact ⟨B_e_name, hBem, hBen, rfl⟩
    · change val G cκ ∈ W; rw [val_check hG.one_mem]; exact hMW hκ
    · exact ⟨f_name, hfm, hfn, rfl⟩
    · exact ⟨P_name, hPm, hPn, rfl⟩
  have hreal := (hφL W trans _ harg).mp (hLval G hG)
  simp only [envCons_zero, envCons_succ, Function.comp_apply] at hreal
  rw [show val G (ρL 0) = ZFSet.omega from val_check hG.one_mem _,
    show val G (ρL 1) = entries W false from (val_check hG.one_mem _).trans (hE_eq hG).symm,
    show val G (ρL 3) = κ from val_check hG.one_mem _,
    show val G (ρL 5) = I.poset.P from hP_eq hG I] at hreal
  exact ((isPlanPosetAt_iff (C := ⟨κ, val G B_e_name, S, ho⟩) I I.poset.P_mem hv).mp hreal).2

end TopologyByExample.Forcing.CaptureSymmetry
