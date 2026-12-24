/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeBound
public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeExt
public import TopologyByExample.Forcing.CaptureWideModels.IndExtBase

/-!
# Statements 2 & 3 (`IndGenAt`, `ElemExtAt`, `HasIndExt`) for Case 1 `S` steps

Completes the elementary genericity and extension proofs for a Case 1
Souslin-tree (`S`) successor step `δ → insert δ δ` of
`RemapStageData.push_tree_remap`, preserving the forbidden vertex set
`V₀' = V₀`:

1. `D0F.coneEqRecordD0`, `D0F.eval_coneEqRecordD0`: bounded forcing formula
   for `R = cone Ω (apply U Ω) γ l`.
2. `iter_one_mem_elem`, `empty_mem_elem`, `entries_mem_elem`: basic `N`
   closure helpers derived from `ModelParams`.
3. `elem_down_forced`: transfers `down (apply (U 0) Ω) α β k = l`
   (with `α, β ∈ Ω ∩ N`) from `G₀` to any `N`-generic `G_x` extending `G₀ ∩ N`.
4. `exists_entry_cone_in_gx`: finds `r_c ∈ G_x` and `e_c ∈ entries ∩ N`
   forcing `apply (X n) e_c = cone Ω (apply (U n) Ω) γ l`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBranch
open CreatureQSet TagPartition ZFFormula CaptureGuides

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. Additional `D0F` formulas and `H(θ)` closure helpers -/

/-- `D0F` formula for `ρ 2 = cone (ρ 0) (apply (ρ 1) (ρ 0)) (ρ 3) (ρ 4)`
with `ρ 5 = ω`. -/
def D0F.coneEqRecordD0 : D0F :=
  -- `0=Ω, 1=U, 2=R, 3=γ, 4=l, 5=ω`
  (D0F.ball 0 (D0F.ball 6
    -- `0=k, 1=β, 2=Ω, 3=U, 4=R, 5=γ, 6=l, 7=ω`
    (D0F.iff (D0F.pairMem 4 1 0)
      ((D0F.ball 5 (D0F.mem 0 2)).and
        (D0F.downRecordRel.reindex fun
          | 0 => 2 | 1 => 3 | 2 => 1 | 3 => 5 | 4 => 0 | _ => 6))))).and
  (D0F.ball 2
    -- `0=z, 1=Ω, 2=U, 3=R, 4=γ, 5=l, 6=ω`
    (D0F.bex 1 (D0F.bex 7 (D0F.isPair 2 1 0))))

/-- Semantic equivalence for `D0F.coneEqRecordD0`. -/
theorem D0F.eval_coneEqRecordD0 {W : Set ZFSet.{u}} [TransitiveModel W]
    {Ω U R γ l : ZFSet.{u}} (hL : Levels W Ω (apply U Ω))
    (hγ : γ ∈ Ω) (_hl : l ∈ ZFSet.omega.{u}) :
    D0F.coneEqRecordD0.eval
      (envCons Ω (envCons U (envCons R (envCons γ (envCons l (fun _ ↦ ZFSet.omega.{u})))))) ↔
      R = cone Ω (apply U Ω) γ l := by
  have hdown_eq : ∀ {β k}, β ∈ Ω → γ ⊆ β → k ∈ ZFSet.omega.{u} →
      ((∃ π, ZFSet.pair Ω π ∈ U ∧
        ∃ g, ZFSet.pair (ZFSet.pair β γ) g ∈ π ∧ ZFSet.pair k l ∈ g) ↔
        down (apply U Ω) β γ k = l) := fun {β k} hβ hγβ hk ↦ by
    have hf := hL.func β hβ γ hγ hγβ
    have hfn := isFunction_of_isFunc hf
    have hmem : (∃ π, ZFSet.pair Ω π ∈ U ∧
        ∃ g, ZFSet.pair (ZFSet.pair β γ) g ∈ π ∧ ZFSet.pair k l ∈ g) ↔
        ZFSet.pair k l ∈ apply (apply U Ω) (ZFSet.pair β γ) := by
      rw [apply, ZFSet.mem_sUnion]
      constructor
      · rintro ⟨π, hΩπ, g, hbg, hkl⟩
        have hbg' : ZFSet.pair (ZFSet.pair β γ) g ∈ apply U Ω := by
          rw [apply, ZFSet.mem_sUnion]
          exact ⟨π, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨Ω, hΩπ⟩, hΩπ⟩, hbg⟩
        exact ⟨g, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, hbg'⟩, hbg'⟩, hkl⟩
      · rintro ⟨g, hg, hkl⟩
        have hbg' := (ZFSet.mem_sep.mp hg).2
        rw [apply, ZFSet.mem_sUnion] at hbg'
        obtain ⟨π, hπ, hbg⟩ := hbg'
        exact ⟨π, (ZFSet.mem_sep.mp hπ).2, g, hbg, hkl⟩
    rw [hmem]
    exact ⟨fun h ↦ apply_eq_of_mem hfn h, fun h ↦ h ▸ pair_apply_mem hfn (by
      obtain ⟨y, hy, _⟩ := hf.2 k hk; exact mem_dom.mpr ⟨y, hy⟩)⟩
  simp only [D0F.coneEqRecordD0, D0F.eval, D0F.eval_ball, D0F.eval_iff, D0F.eval_pairMem,
    D0F.eval_reindex, D0F.eval_downRecordRel, D0F.eval_isPair, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨hiff, hsub⟩
    refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
    · obtain ⟨β, hβ, k, hk, rfl⟩ := hsub z hz
      have h := (hiff β hβ k hk).mp hz
      have hre : envCons k (envCons β (envCons Ω (envCons U (envCons R (envCons γ
          (envCons l (fun _ ↦ ZFSet.omega.{u}))))))) ∘
          (fun | 0 => 2 | 1 => 3 | 2 => 1 | 3 => 5 | 4 => 0 | _ => 6) =
          envCons Ω (envCons U (envCons β (envCons γ (envCons k (fun _ ↦ l))))) := by
        funext i; rcases i with _ | _ | _ | _ | _ | _ <;> rfl
      rw [hre] at h
      exact mem_cone.mpr ⟨hβ, hk, h.1, (hdown_eq hβ h.1 hk).mp h.2⟩
    · unfold cone above at hz
      obtain ⟨β, _, k, _, rfl, -, -⟩ := ZFSet.mem_pairSep.mp hz
      obtain ⟨hβ', hk', hγβ, hd⟩ := mem_cone.mp hz
      refine (hiff β hβ' k hk').mpr ⟨hγβ, ?_⟩
      have hre : envCons k (envCons β (envCons Ω (envCons U (envCons R (envCons γ
          (envCons l (fun _ ↦ ZFSet.omega.{u}))))))) ∘
          (fun | 0 => 2 | 1 => 3 | 2 => 1 | 3 => 5 | 4 => 0 | _ => 6) =
          envCons Ω (envCons U (envCons β (envCons γ (envCons k (fun _ ↦ l))))) := by
        funext i; rcases i with _ | _ | _ | _ | _ | _ <;> rfl
      rw [hre]; exact (hdown_eq hβ' hγβ hk').mpr hd
  · rintro rfl
    refine ⟨fun β hβ k hk ↦ ?_, fun z hz ↦ ?_⟩
    · rw [mem_cone]
      have hre : envCons k (envCons β (envCons Ω (envCons U (envCons (cone Ω (apply U Ω) γ l)
          (envCons γ (envCons l (fun _ ↦ ZFSet.omega.{u}))))))) ∘
          (fun | 0 => 2 | 1 => 3 | 2 => 1 | 3 => 5 | 4 => 0 | _ => 6) =
          envCons Ω (envCons U (envCons β (envCons γ (envCons k (fun _ ↦ l))))) := by
        funext i; rcases i with _ | _ | _ | _ | _ | _ <;> rfl
      rw [hre]
      exact ⟨fun ⟨_, _, hγβ, hd⟩ ↦ ⟨hγβ, (hdown_eq hβ hγβ hk).mpr hd⟩,
        fun ⟨hγβ, hrel⟩ ↦ ⟨hβ, hk, hγβ, (hdown_eq hβ hγβ hk).mp hrel⟩⟩
    · unfold cone above at hz
      obtain ⟨β, hβ, k, hk, rfl, -, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ⟨β, hβ, k, hk, rfl⟩

/-- `P.one ∈ N` for any `S.iters n` when `ModelParams S params gm`. -/
theorem iter_one_mem_elem {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm) (n : ℕ) :
    (S.iters n).poset.one ∈ gm.middleSubmodel := by
  let P := (S.iters n).poset
  let N := gm.middleSubmodel
  let Hr := heredCardLtIn s.middle.carrier θ
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hT : IsTransitiveClass { z | z ∈ Hr } := fun _ _ hu hv ↦ hHTrans _ hu hv
  have hEl := mp.elem.2.2
  have hPN : P.P ∈ N := mp.iterP_mem n
  have hLN : P.le ∈ N := mp.iterLe_mem n
  have h1H := hHTrans _ (hEl.1 hPN) P.one_mem_P
  let φ₁ : ZFFormula := .and (.mem 0 1)
    (.all (.imp (.mem 0 2) (.ex (.and (.mem 0 4) (isPair 1 2 0)))))
  obtain ⟨o, hoN, hoR⟩ := elemSubmodel_witness hEl (φ := φ₁)
    (ρ := envCons P.P (fun _ ↦ P.le))
    (fun i ↦ by cases i with | zero => exact hPN | succ _ => exact hLN)
    ⟨P.one, h1H, by
      simp only [φ₁, realize_and, realize_mem, realize_all, realize_imp, realize_ex,
        envCons_zero, envCons_succ]
      refine ⟨P.one_mem_P, fun q hqH hqP ↦ ?_⟩
      have hle := P.le_one q hqP
      have hleH := hHTrans _ (hEl.1 hLN) hle
      exact ⟨ZFSet.pair q P.one, hleH, hle,
        (realize_isPair hT hleH).mpr (by simp [envCons_zero, envCons_succ])⟩⟩
  simp only [φ₁, realize_and, realize_mem, realize_all, realize_imp, realize_ex,
    envCons_zero, envCons_succ] at hoR
  have h1_le_o : P.Le P.one o := by
    obtain ⟨pr, hpH, hple, hpr⟩ := hoR.2 P.one h1H P.one_mem_P
    have hpeq : pr = ZFSet.pair P.one o := by
      simpa [envCons_zero, envCons_succ] using (realize_isPair hT hpH).mp hpr
    change ZFSet.pair P.one o ∈ P.le; exact hpeq ▸ hple
  have ho_le_1 : P.Le o P.one := P.le_one o hoR.1
  have hoeq : o = P.one := by
    have h1_eq : P.one = ZFSet.pair (extraZeroLift s c n).one ∅ := rfl
    obtain ⟨a₁, _, u₁, _, he₂⟩ := ZFSet.mem_prod.mp hoR.1
    rw [h1_eq, he₂] at h1_le_o ho_le_1
    have ha1 := (S.iters n).le_iff.mp h1_le_o
    have ha2 := (S.iters n).le_iff.mp ho_le_1
    have hu1_e : u₁ = ∅ := ZFSet.ext fun z ↦
      ⟨fun hz ↦ by
          obtain ⟨l, v, rfl⟩ := (mem_pool.mp ha1.2.2.2.1).fn.1 z hz
          obtain ⟨y, hy⟩ := mem_dom.mp (ha1.2.2.2.2.2.1 (mem_dom.mpr ⟨v, hz⟩))
          exact (ZFSet.notMem_empty _ hy).elim,
       fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
    have ha1_e : a₁ = (extraZeroLift s c n).one :=
      CaptureTraces.func_ext (c.forest.mem_power.mp ha2.1) (c.forest.mem_power.mp ha1.1)
        fun i hi ↦ ZFSet.ext fun z ↦
          ⟨fun hz ↦ (c.forest.le_iff.mp ha2.2.2.2.2.1).2.2 i hi hz,
           fun hz ↦ (c.forest.le_iff.mp ha1.2.2.2.2.1).2.2 i hi hz⟩
    rw [he₂, h1_eq, ha1_e, hu1_e]
  exact hoeq ▸ hoN

/-- `∅ ∈ N` for any `ModelParams S params gm`. -/
theorem empty_mem_elem {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm) :
    (∅ : ZFSet.{u}) ∈ gm.middleSubmodel :=
  elemSubmodel_empty_mem (s.ground_sub gm.theta_mem) mp.theta_reg_M
    (omega_mem_of_aleph1_mem mp.theta_reg_M mp.aleph1_lt_theta)
    mp.elem.2.2 ⟨(S.iters 0).poset.P, mp.iterP_mem 0⟩

/-- `entries s.middle.carrier true ∈ heredCardLtIn s.middle.carrier θ` from `ModelParams`. -/
theorem entries_mem_Hr {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm) :
    entries s.middle.carrier true ∈ heredCardLtIn s.middle.carrier θ := by
  have hθM := s.ground_sub gm.theta_mem
  have hωθ := omega_mem_of_aleph1_mem mp.theta_reg_M mp.aleph1_lt_theta
  have hΩH := aleph1In_mem_heredCardLtIn hθM mp.theta_reg_M.1 mp.aleph1_lt_theta
  exact prod_mem_heredCardLtIn hθM mp.theta_reg_M hωθ hΩH hΩH

/-- `entries s.middle.carrier true ∈ N` for any `ModelParams S params gm`. -/
theorem entries_mem_elem {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm) :
    entries s.middle.carrier true ∈ gm.middleSubmodel := by
  let N := gm.middleSubmodel
  let Hr := heredCardLtIn s.middle.carrier θ
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hT : IsTransitiveClass { z | z ∈ Hr } := fun _ _ hu hv ↦ hHTrans _ hu hv
  have hEl := mp.elem.2.2
  have hΩN : aleph1In s.middle.carrier ∈ N :=
    elemSubmodel_aleph1In_mem hθM hθReg h1θ hEl ⟨(S.iters 0).poset.P, mp.iterP_mem 0⟩
  have hentH := entries_mem_Hr mp
  have hent_eq : entries s.middle.carrier true =
      ZFSet.prod (aleph1In s.middle.carrier) (aleph1In s.middle.carrier) := rfl
  rw [hent_eq] at hentH ⊢
  let φ : ZFFormula := .all (.iff (.mem 0 1) (.ex (.and (.mem 0 3) (.ex (.and (.mem 0 4)
    (isPair 1 0 2))))))
  obtain ⟨e, heN, heR⟩ := elemSubmodel_witness hEl (φ := φ)
    (ρ := envCons (aleph1In s.middle.carrier) (fun _ ↦ aleph1In s.middle.carrier))
    (fun i ↦ by cases i <;> exact hΩN)
    ⟨ZFSet.prod (aleph1In s.middle.carrier) (aleph1In s.middle.carrier), hentH, by
      simp only [φ, realize_all, realize_iff, realize_mem, realize_ex, realize_and,
        envCons_zero, envCons_succ]
      intro z hzH
      rw [ZFSet.mem_prod]
      constructor
      · rintro ⟨a, ha, b, hb, rfl⟩
        exact ⟨a, hHTrans _ (hEl.1 hΩN) ha, ha, b, hHTrans _ (hEl.1 hΩN) hb, hb,
          (realize_isPair hT hzH).mpr rfl⟩
      · rintro ⟨a, _, ha, b, _, hb, hp⟩
        exact ⟨a, ha, b, hb, (realize_isPair hT hzH).mp hp⟩⟩
  have he_eq : e = ZFSet.prod (aleph1In s.middle.carrier) (aleph1In s.middle.carrier) :=
    ZFSet.ext fun z ↦ by
      by_cases hzH : z ∈ Hr
      · have h := (realize_all { w | w ∈ Hr } _ _).mp heR z hzH
        simp only [realize_iff, realize_mem, realize_ex, realize_and,
          envCons_zero, envCons_succ] at h
        rw [h, ZFSet.mem_prod]
        constructor
        · rintro ⟨a, _, ha, b, _, hb, hp⟩
          exact ⟨a, ha, b, hb, (realize_isPair hT hzH).mp hp⟩
        · rintro ⟨a, ha, b, hb, rfl⟩
          exact ⟨a, hHTrans _ (hEl.1 hΩN) ha, ha, b, hHTrans _ (hEl.1 hΩN) hb, hb,
            (realize_isPair hT hzH).mpr rfl⟩
      · exact ⟨fun hz ↦ (hzH (hHTrans _ (hEl.1 heN) hz)).elim,
          fun hz ↦ (hzH (hHTrans _ hentH hz)).elim⟩
  exact he_eq ▸ heN

/-- `normElem P.one r ∈ Hr` whenever `r ∈ P.P ∈ Hr`. -/
theorem normElem_mem_Hr_tg {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (P : ForcingPoset M)
    (hP : P.P ∈ heredCardLtIn M θ) {r : ZFSet.{u}} (hr : r ∈ P.P) :
    normElem P.one r ∈ heredCardLtIn M θ := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  unfold normElem; split_ifs
  · exact empty_mem_heredCardLtIn hθM hθReg.1 hωθ
  · exact singleton_mem_heredCardLtIn hθM hθReg hωθ (hHTrans _ hP hr)

/-- `apply F x ∈ Hr` whenever `F, x ∈ Hr`. -/
theorem apply_mem_Hr_tg {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ F x : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hFH : F ∈ heredCardLtIn M θ) (hxH : x ∈ heredCardLtIn M θ) :
    apply F x ∈ heredCardLtIn M θ := by
  have hFM := ((mem_heredCardLtIn hθM hθReg.1).mp hFH).1
  have hxM := ((mem_heredCardLtIn hθM hθReg.1).mp hxH).1
  refine subset_mem_heredCardLtIn_of_mem hθM hθReg.1 (apply_mem hFM hxM)
    (tc_mem_heredCardLtIn hθM hθReg.1 hFH) fun z hz ↦ ?_
  obtain ⟨w, hw, hzw⟩ := ZFSet.mem_sUnion.mp hz
  have hxw := (ZFSet.mem_sep.mp hw).2
  have hwtc : w ∈ tc F :=
    isTransitive_tc F _ (isTransitive_tc F _ (subset_tc F hxw)
      (ZFSet.mem_pair.mpr (.inr rfl)))
      (ZFSet.mem_insert_of_mem x (ZFSet.mem_singleton.mpr rfl))
  exact isTransitive_tc F w hwtc hzw

/-- `Definable2 M fun x p ↦ x = normElem one p`. -/
theorem definable2_normElem_tg {M : Set ZFSet.{u}} [TransitiveModel M]
    (one : ZFSet.{u}) (hone : one ∈ M) :
    Definable2 M fun x p ↦ x = normElem one p := by
  have _ : (∅ : ZFSet.{u}) ∈ M := empty_mem M
  have hsing : Definable2 M fun x p ↦ ∀ z ∈ M, z ∈ x ↔ z = p := by zfdef
  have hd : Definable2 M fun x p ↦
      (p = one ∧ x = ∅) ∨ (p ≠ one ∧ ∀ z ∈ M, z ∈ x ↔ z = p) := by zfdef [hsing]
  exact hd.of_iff fun ρ hρ ↦ by
    have hs : (∀ z ∈ M, z ∈ ρ 0 ↔ z = ρ 1) ↔ ρ 0 = {ρ 1} :=
      ⟨fun h ↦ ZFSet.ext fun z ↦ by
          by_cases hz : z ∈ M
          · rw [ZFSet.mem_singleton]; exact h z hz
          · exact ⟨fun hm ↦ (hz (TransitiveModel.trans (hρ 0) hm)).elim,
              fun hm ↦ (hz ((ZFSet.mem_singleton.mp hm) ▸ hρ 1)).elim⟩,
       fun he z _ ↦ by rw [he, ZFSet.mem_singleton]⟩
    change (_ ∨ _) ↔ ρ 0 = normElem one (ρ 1)
    unfold normElem; split_ifs with h1 <;> simp [h1, hs]

/-- `PureFormula` for `y = apply F x` (args: `0=y, 1=F, 2=x`). -/
theorem pfAppTG : PureFormula (fun T ρ ↦
    ∀ z ∈ T, z ∈ ρ 0 ↔ ∃ _ ∈ ρ 1, ∃ w ∈ T, ZFSet.pair (ρ 2) w ∈ ρ 1 ∧ z ∈ w) :=
  (PureFormula.all (PureFormula.iff (PureDelta0.mem 0 1).toPureFormula
    (PureFormula.bex 2 (PureFormula.ex
      ((PureDelta0.pair_mem 5 0 4).toPureFormula.and
        (PureDelta0.mem 2 0).toPureFormula))))).of_iff fun _ _ _ _ ↦ by
    simp only [envCons_zero, envCons_succ]

/-- Equivalence between `pfAppTG` and `y = apply F x` in `heredCardLtIn M θ`. -/
theorem pfAppTG_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ y F x : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hyH : y ∈ heredCardLtIn M θ) (hFH : F ∈ heredCardLtIn M θ) (hxH : x ∈ heredCardLtIn M θ) :
    (∀ z ∈ heredCardLtIn M θ,
      z ∈ y ↔ ∃ _ ∈ F, ∃ w ∈ heredCardLtIn M θ, ZFSet.pair x w ∈ F ∧ z ∈ w) ↔
      y = apply F x := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have haH := apply_mem_Hr_tg hθM hθReg hFH hxH
  constructor
  · intro h; refine ZFSet.ext fun z ↦ ?_
    by_cases hzH : z ∈ heredCardLtIn M θ
    · rw [h z hzH, apply, ZFSet.mem_sUnion]
      exact ⟨fun ⟨_, _, w, _, hxw, hzw⟩ ↦
          ⟨w, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨x, hxw⟩, hxw⟩, hzw⟩,
        fun ⟨w, hw, hzw⟩ ↦ by
          have hxw := (ZFSet.mem_sep.mp hw).2
          have hwH := hHTrans _ (hHTrans _ (hHTrans _ hFH hxw) (ZFSet.mem_pair.mpr (.inr rfl)))
            (ZFSet.mem_insert_of_mem x (ZFSet.mem_singleton.mpr rfl))
          exact ⟨ZFSet.pair x w, hxw, w, hwH, hxw, hzw⟩⟩
    · exact ⟨fun hz ↦ (hzH (hHTrans _ hyH hz)).elim, fun hz ↦ (hzH (hHTrans _ haH hz)).elim⟩
  · intro he z hzH
    rw [he, apply, ZFSet.mem_sUnion]
    exact ⟨fun ⟨w, hw, hzw⟩ ↦ by
        have hxw := (ZFSet.mem_sep.mp hw).2
        have hwH := hHTrans _ (hHTrans _ (hHTrans _ hFH hxw) (ZFSet.mem_pair.mpr (.inr rfl)))
          (ZFSet.mem_insert_of_mem x (ZFSet.mem_singleton.mpr rfl))
        exact ⟨ZFSet.pair x w, hxw, w, hwH, hxw, hzw⟩,
      fun ⟨_, _, w, _, hxw, hzw⟩ ↦
        ⟨w, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨x, hxw⟩, hxw⟩, hzw⟩⟩

/-- `PureFormula` for `x = normElem one p` (args: `0=x, 1=∅, 2=p, 3=one`). -/
theorem pfNormElemTG : PureFormula (fun T ρ ↦
    (ρ 2 = ρ 3 ∧ ρ 0 = ρ 1) ∨ (ρ 2 ≠ ρ 3 ∧ ∀ z ∈ T, z ∈ ρ 0 ↔ z = ρ 2)) :=
  ((PureDelta0.eq 2 3).toPureFormula.and (PureDelta0.eq 0 1).toPureFormula).or
    ((PureDelta0.not (PureDelta0.eq 2 3)).toPureFormula.and
      (PureFormula.all (PureFormula.iff (PureDelta0.mem 0 1).toPureFormula
        (PureDelta0.eq 0 3).toPureFormula)))

/-- Equivalence between `pfNormElemTG` and `x = normElem one p` in `heredCardLtIn M θ`. -/
theorem pfNormElemTG_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ x p one : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hxH : x ∈ heredCardLtIn M θ) (hpH : p ∈ heredCardLtIn M θ) :
    ((p = one ∧ x = ∅) ∨ (p ≠ one ∧ ∀ z ∈ heredCardLtIn M θ, z ∈ x ↔ z = p)) ↔
      x = normElem one p := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  unfold normElem; split_ifs with h1
  · simp [h1]
  · simp only [h1, false_and, false_or, ne_eq, not_false_eq_true, true_and]
    exact ⟨fun h ↦ ZFSet.ext fun z ↦ by
        by_cases hz : z ∈ heredCardLtIn M θ
        · rw [ZFSet.mem_singleton]; exact h z hz
        · exact ⟨fun h' ↦ (hz (hHTrans _ hxH h')).elim,
            fun h' ↦ (hz ((ZFSet.mem_singleton.mp h') ▸ hpH)).elim⟩,
      fun h z _ ↦ by rw [h, ZFSet.mem_singleton]⟩

/-! ### 2. Concrete elementary helpers for `down` and `cone` -/

set_option linter.longDeclaration false in
/-- `down (apply (U 0) Ω) α β k = l` is decided inside `N` and transferred from
`G₀` to any `N`-generic `G_x` extending `G₀ ∩ N`. -/
theorem elem_down_forced {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    {U X : ℕ → ZFSet.{u}}
    (H : ∀ n, CaptureBranch.Table (normPoset (S.iters n).poset) (U n) (X n))
    (horder_eq : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      val (normFilter (S.iters (n + (k + 1))).poset G) (U (n + (k + 1))) =
      val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (U n))
    (hU0N : U 0 ∈ gm.middleSubmodel)
    {n : ℕ} {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {G_x : Set ZFSet.{u}} (hGx : IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x)
    (hExt : ExtendsElem S 0 n gm.middleSubmodel G₀ G_x)
    {α β k l : ZFSet.{u}} (hα : α ∈ aleph1In s.middle.carrier) (hαN : α ∈ gm.middleSubmodel)
    (hβ : β ∈ aleph1In s.middle.carrier) (hβN : β ∈ gm.middleSubmodel) (hβα : β ⊆ α)
    (hk : k ∈ ZFSet.omega.{u}) (hl : l ∈ ZFSet.omega.{u})
    (hdown : down (apply (val (normFilter (S.iters 0).poset G₀) (U 0))
      (aleph1In s.middle.carrier)) α β k = l) :
    ∃ q ∈ G_x, D0F.downRecordRel.Forces (normPoset (S.iters n).poset)
      (normElem (S.iters n).poset.one q)
      (envCons (check (normPoset (S.iters n).poset).one (aleph1In s.middle.carrier))
        (envCons (U n) (envCons (check (normPoset (S.iters n).poset).one α)
          (envCons (check (normPoset (S.iters n).poset).one β)
            (envCons (check (normPoset (S.iters n).poset).one k)
              (fun _ ↦ check (normPoset (S.iters n).poset).one l)))))) := by
  let P₀ := (S.iters 0).poset
  let PN₀ := normPoset P₀
  let P_n := (S.iters n).poset
  let PN_n := normPoset P_n
  let Ω := aleph1In s.middle.carrier
  let N := gm.middleSubmodel
  let Hr := heredCardLtIn s.middle.carrier θ
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hT : IsTransitiveClass { z | z ∈ Hr } := fun _ _ hu hv ↦ hHTrans _ hu hv
  have hEl := mp.elem.2.2
  have hP0N := mp.iterP_mem 0
  have hL0N := mp.iterLe_mem 0
  have h1P0N := iter_one_mem_elem mp 0
  have h0N := empty_mem_elem mp
  have hΩN := elemSubmodel_aleph1In_mem hθM hθReg h1θ hEl ⟨P₀.P, hP0N⟩
  have hωN := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨P₀.P, hP0N⟩
  have hkN : k ∈ N := elemSubmodel_countable_subset hθM hθReg hωθ hEl hωN isCountableIn_omega hk
  have hlN : l ∈ N := elemSubmodel_countable_subset hθM hθReg hωθ hEl hωN isCountableIn_omega hl
  have hQ0P := normPoset_P_mem_N hθM hθReg hωθ hEl P₀ hP0N h1P0N
  have hQ0L := normPoset_le_mem_N hθM hθReg hωθ hEl P₀ hP0N hL0N h1P0N
  have hckΩ := check_mem_N hθM hθReg hωθ hEl h0N hΩN
  have hckα := check_mem_N hθM hθReg hωθ hEl h0N hαN
  have hckβ := check_mem_N hθM hθReg hωθ hEl h0N hβN
  have hckk := check_mem_N hθM hθReg hωθ hEl h0N hkN
  have hckl := check_mem_N hθM hθReg hωθ hEl h0N hlN
  have h1eq₀ : PN₀.one = ∅ := normPoset_one P₀
  let ρ₀ := envCons (check PN₀.one Ω) (envCons (U 0) (envCons (check PN₀.one α)
    (envCons (check PN₀.one β) (envCons (check PN₀.one k) (fun _ ↦ check PN₀.one l)))))
  have hρM₀ : ∀ i, ρ₀ i ∈ s.middle.carrier := fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _
    · exact check_mem PN₀.one_mem aleph1In_mem
    · exact (H 0).tree.mem
    · exact check_mem PN₀.one_mem (TransitiveModel.trans aleph1In_mem hα)
    · exact check_mem PN₀.one_mem (TransitiveModel.trans aleph1In_mem hβ)
    · exact check_mem PN₀.one_mem (TransitiveModel.trans omega_mem hk)
    · exact check_mem PN₀.one_mem (TransitiveModel.trans omega_mem hl)
  have hρN₀ : ∀ i, IsName PN₀.P (ρ₀ i) := fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _
    · exact isName_check PN₀.one_mem_P Ω
    · exact (H 0).tree.isName
    · exact isName_check PN₀.one_mem_P α
    · exact isName_check PN₀.one_mem_P β
    · exact isName_check PN₀.one_mem_P k
    · exact isName_check PN₀.one_mem_P l
  have hρH₀ : ∀ i, ρ₀ i ∈ Hr := fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _ <;> simp only [ρ₀, envCons_zero, envCons_succ, h1eq₀]
    · exact hEl.1 hckΩ
    · exact hEl.1 hU0N
    · exact hEl.1 hckα
    · exact hEl.1 hckβ
    · exact hEl.1 hckk
    · exact hEl.1 hckl
  let D := ZFSet.sep (fun r ↦ D0F.downRecordRel.Forces PN₀ (normElem P₀.one r) ρ₀ ∨
    D0F.downRecordRel.not.Forces PN₀ (normElem P₀.one r) ρ₀) P₀.P
  have hDM : D ∈ s.middle.carrier := by
    have hne := definable2_normElem_tg P₀.one P₀.one_mem
    have hf1 := D0F.definable_forces PN₀ PN₀.P_mem PN₀.le_mem PN₀.one_mem D0F.downRecordRel
    have hf2 := D0F.definable_forces PN₀ PN₀.P_mem PN₀.le_mem PN₀.one_mem D0F.downRecordRel.not
    have hcore : DefinablePred s.middle.carrier fun env ↦
        D0F.downRecordRel.Forces PN₀ (normElem P₀.one (env 0)) (fun i ↦ env (i + 1)) ∨
        D0F.downRecordRel.not.Forces PN₀ (normElem P₀.one (env 0)) (fun i ↦ env (i + 1)) :=
      (DefinablePred.ex ((hne.reindex fun | 0 => 0 | 1 => 1 | m => m).and
        ((hf1.reindex fun | 0 => 0 | j + 1 => j + 2).or
         (hf2.reindex fun | 0 => 0 | j + 1 => j + 2)))).of_iff fun env henv ↦ by
        constructor
        · rintro ⟨x, _, hx, hf⟩; exact hx ▸ hf
        · intro hf
          have hxm : normElem P₀.one (env 0) ∈ s.middle.carrier := by
            unfold normElem; split_ifs
            · exact empty_mem _
            · exact singleton_mem (henv 0)
          exact ⟨normElem P₀.one (env 0), hxm, rfl, hf⟩
    exact sep_mem_of_definable (definable1_of_pred_params hcore hρM₀) P₀.P_mem
  have hDN : D ∈ N := by
    obtain ⟨φ₁, hφ₁⟩ := exists_formula_d0f_forces_H (M := s.middle.carrier) D0F.downRecordRel
    obtain ⟨φ₂, hφ₂⟩ := exists_formula_d0f_forces_H (M := s.middle.carrier) D0F.downRecordRel.not
    have hPF1 : PureFormula (fun T ρ ↦ Realize T φ₁ ρ) := ⟨φ₁, fun _ _ _ _ ↦ Iff.rfl⟩
    have hPF2 : PureFormula (fun T ρ ↦ Realize T φ₂ ρ) := ⟨φ₂, fun _ _ _ _ ↦ Iff.rfl⟩
    have hPF_d := PureFormula.ex
      ((pfNormElemTG.reindex fun | 0 => 0 | 1 => 4 | 2 => 1 | _ => 5).and
      ((hPF1.reindex fun
          | 0 => 2 | 1 => 3 | 2 => 0 | 3 => 6 | 4 => 7 | 5 => 8 | 6 => 9 | 7 => 10 | _ => 11).or
       (hPF2.reindex fun
          | 0 => 2 | 1 => 3 | 2 => 0 | 3 => 6 | 4 => 7 | 5 => 8 | 6 => 9 | 7 => 10 | _ => 11)))
    obtain ⟨φD, hφD⟩ := hPF_d
    let pvec : ℕ → ZFSet.{u} := fun i ↦ match i with
      | 0 => PN₀.P | 1 => PN₀.le | 2 => ∅ | 3 => P₀.one
      | 4 => check ∅ Ω | 5 => U 0 | 6 => check ∅ α | 7 => check ∅ β | 8 => check ∅ k
      | _ => check ∅ l
    have hpvN : ∀ i, pvec i ∈ N := fun i ↦ by
      rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ <;> assumption
    have hDH : D ∈ Hr :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hDM (hEl.1 hP0N) ZFSet.sep_subset
    refine elemSubmodel_sep_mem hEl hHTrans (φ := φD) (ρ := pvec) hpvN hP0N hDH
      ZFSet.sep_subset fun r hrP ↦ ?_
    have hrH := hHTrans _ (hEl.1 hP0N) hrP
    have hnrH := normElem_mem_Hr_tg hθM hθReg hωθ P₀ (hEl.1 hP0N) hrP
    rw [ZFSet.mem_sep, hφD { z | z ∈ Hr } hT (envCons r pvec)
      (fun i ↦ by cases i with | zero => exact hrH | succ j => exact hEl.1 (hpvN j))]
    simp only [pvec]
    have hrenF : ∀ x, envCons x (envCons r pvec) ∘
        (fun | 0 => 2 | 1 => 3 | 2 => 0 | 3 => 6 | 4 => 7 | 5 => 8 | 6 => 9 | 7 => 10 | _ => 11) =
        envCons PN₀.P (envCons PN₀.le (envCons x ρ₀)) := fun x ↦ by
      funext i; rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ <;> simp [ρ₀, h1eq₀, pvec]
    constructor
    · rintro ⟨_, hd⟩
      refine ⟨normElem P₀.one r, hnrH, (pfNormElemTG_iff hθM hθReg hnrH hrH).mpr rfl, ?_⟩
      rw [hrenF]
      have hallH : ∀ i, envCons PN₀.P (envCons PN₀.le (envCons (normElem P₀.one r) ρ₀)) i ∈ Hr :=
        fun i ↦ by rcases i with _ | _ | _ | j <;>
          first | exact hEl.1 hQ0P | exact hEl.1 hQ0L | exact hnrH | exact hρH₀ j
      exact hd.imp
        (fun h ↦ (hφ₁ hθM hθReg hωθ PN₀ (hEl.1 hQ0P) (hEl.1 hQ0L) _ rfl rfl hallH).mpr h)
        (fun h ↦ (hφ₂ hθM hθReg hωθ PN₀ (hEl.1 hQ0P) (hEl.1 hQ0L) _ rfl rfl hallH).mpr h)
    · rintro ⟨x, hxH, hxeq, hd⟩
      have heq := (pfNormElemTG_iff hθM hθReg hxH hrH).mp hxeq
      rw [heq] at hxH hd
      rw [hrenF] at hd
      have hallH : ∀ i, envCons PN₀.P (envCons PN₀.le (envCons (normElem P₀.one r) ρ₀)) i ∈ Hr :=
        fun i ↦ by rcases i with _ | _ | _ | j <;>
          first | exact hEl.1 hQ0P | exact hEl.1 hQ0L | exact hxH | exact hρH₀ j
      exact ⟨hrP, hd.imp
        (fun h ↦ (hφ₁ hθM hθReg hωθ PN₀ (hEl.1 hQ0P) (hEl.1 hQ0L) _ rfl rfl hallH).mp h)
        (fun h ↦ (hφ₂ hθM hθReg hωθ PN₀ (hEl.1 hQ0P) (hEl.1 hQ0L) _ rfl rfl hallH).mp h)⟩
  have hDD : P₀.IsDense D := fun q hq ↦ by
    obtain ⟨G, hG, hqG⟩ := exists_generic s.middle P₀ hq
    have hGn := normFilter_generic hG
    by_cases hev : D0F.downRecordRel.eval (val (normFilter P₀ G) ∘ ρ₀)
    · obtain ⟨w, hwG, hwf⟩ := (D0F.truth_lemma hGn D0F.downRecordRel hρM₀ hρN₀).mp hev
      obtain ⟨z, hzG, hzq, hzw⟩ := hGn.directed ⟨q, hqG, rfl⟩ hwG
      obtain ⟨r, hrG, rfl⟩ := hzG
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hG.subset hrG, .inl (hwf.mono hzw)⟩,
        (normPoset_le (hG.subset hrG) hq).mp hzq⟩
    · obtain ⟨w, hwG, hwf⟩ := (D0F.truth_lemma hGn D0F.downRecordRel.not hρM₀ hρN₀).mp hev
      obtain ⟨z, hzG, hzq, hzw⟩ := hGn.directed ⟨q, hqG, rfl⟩ hwG
      obtain ⟨r, hrG, rfl⟩ := hzG
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hG.subset hrG, .inr (hwf.mono hzw)⟩,
        (normPoset_le (hG.subset hrG) hq).mp hzq⟩
  obtain ⟨𝒜, h𝒜N, h𝒜D, h𝒜subN, -, -, h𝒜max⟩ :=
    exists_elem_max_antichain_countable (S.cccs 0) hθM hθReg h1θ hEl hP0N hL0N hDN
      ZFSet.sep_subset hDD
  have h𝒜_hit : ∃ p₀ ∈ G₀, p₀ ∈ 𝒜 := by
    let D' := ZFSet.sep (fun q ↦ ∃ a ∈ 𝒜, P₀.Le q a) P₀.P
    have hD'M : D' ∈ s.middle.carrier := by
      have _ := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 h𝒜N)).1
      exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def P₀]) P₀.P_mem
    obtain ⟨q, hqG, hqD'⟩ := hG₀.meets_dense D' hD'M fun r hr ↦ by
      obtain ⟨a, ha𝒜, w, hw, hwr, hwa⟩ := h𝒜max r hr
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, a, ha𝒜, hwa⟩, hwr⟩
    obtain ⟨_, a, ha𝒜, hqa⟩ := ZFSet.mem_sep.mp hqD'
    exact ⟨a, hG₀.upward hqG (ZFSet.sep_subset (h𝒜D ha𝒜)) hqa, ha𝒜⟩
  obtain ⟨p₀, hp₀G, hp₀𝒜⟩ := h𝒜_hit
  have hp₀N : p₀ ∈ N := h𝒜subN hp₀𝒜
  have hp₀P : p₀ ∈ P₀.P := ZFSet.sep_subset (h𝒜D hp₀𝒜)
  have hp₀_pos : D0F.downRecordRel.Forces PN₀ (normElem P₀.one p₀) ρ₀ := by
    rcases (ZFSet.mem_sep.mp (h𝒜D hp₀𝒜)).2 with h1 | h2
    · exact h1
    · exfalso
      have hne := (D0F.truth_lemma (normFilter_generic hG₀) D0F.downRecordRel.not hρM₀ hρN₀).mpr
        ⟨_, ⟨p₀, hp₀G, rfl⟩, h2⟩
      apply hne
      have hce : val (normFilter P₀ G₀) ∘ ρ₀ =
          envCons Ω (envCons (val (normFilter P₀ G₀) (U 0))
            (envCons α (envCons β (envCons k (fun _ ↦ l))))) := by
        funext i; rcases i with _ | _ | _ | _ | _ | _ <;>
          simp only [Function.comp_apply, ρ₀, envCons_zero, envCons_succ] <;>
          exact val_check (one := PN₀.one) (normFilter_generic hG₀).one_mem _
      rw [hce, D0F.eval_downRecordRel]; simp only [envCons_zero, envCons_succ]
      have hf := ((H 0).tree.system (normFilter_generic hG₀)).levels.func α hα β hβ hβα
      have hkl : ZFSet.pair k l ∈
          apply (apply (val (normFilter P₀ G₀) (U 0)) Ω) (ZFSet.pair α β) := by
        have hdom_k : k ∈
            dom (apply (apply (val (normFilter P₀ G₀) (U 0)) Ω) (ZFSet.pair α β)) := by
          obtain ⟨y, hy, _⟩ := hf.2 k hk; exact mem_dom.mpr ⟨y, hy⟩
        rw [← hdown]
        exact pair_apply_mem (isFunction_of_isFunc hf) hdom_k
      rw [apply, ZFSet.mem_sUnion] at hkl
      obtain ⟨g, hg, hkl'⟩ := hkl
      have hbg := (ZFSet.mem_sep.mp hg).2
      rw [apply, ZFSet.mem_sUnion] at hbg
      obtain ⟨π, hπ, hbg'⟩ := hbg
      exact ⟨π, (ZFSet.mem_sep.mp hπ).2, g, hbg', hkl'⟩
  obtain ⟨q, hqGx, hqle⟩ := (hExt p₀ hp₀P hp₀N).mp hp₀G
  have hqP : q ∈ P_n.P := (hGx.subset q hqGx).1
  refine ⟨q, hqGx, D0F.Forces.of_dense (mem_normDom.mpr ⟨q, hqP, rfl⟩) fun z hz hzq ↦ ?_⟩
  obtain ⟨t, ht, rfl⟩ := mem_normDom.mp hz
  have htq : P_n.Le t q := (normPoset_le ht hqP).mp hzq
  obtain ⟨G₁, hG₁, htG₁⟩ := exists_generic s.middle P_n ht
  have hG₁n := normFilter_generic hG₁
  have hG₁' : IsGeneric (S.iters (0 + n)).poset G₁ := by simpa only [Nat.zero_add] using hG₁
  let G₀' := (S.emb 0 n).preimage G₁
  have hG₀' : IsGeneric P₀ G₀' := (S.emb 0 n).preimage_isGeneric hG₁'
  have hp₀G₀' : p₀ ∈ G₀' := by
    refine ⟨hp₀P, hG₁'.upward (by simpa only [Nat.zero_add] using htG₁) hqle.mem_right ?_⟩
    exact (by simpa only [Nat.zero_add] using htq : (S.iters (0 + n)).poset.Le t q).trans hqle
  have hev₀ := (D0F.truth_lemma (normFilter_generic hG₀') D0F.downRecordRel hρM₀ hρN₀).mpr
    ⟨_, ⟨p₀, hp₀G₀', rfl⟩, hp₀_pos⟩
  have hUeq : val (normFilter P_n G₁) (U n) = val (normFilter P₀ G₀') (U 0) := by
    cases n with
    | zero =>
      have hGeq : G₀' = G₁ := Set.ext fun p ↦ ⟨fun h ↦ by
          have := h.2; rw [S.apply_emb_zero 0 h.1] at this; exact this,
        fun h ↦ ⟨hG₁.subset h, by rw [S.apply_emb_zero 0 (hG₁.subset h)]; exact h⟩⟩
      rw [hGeq]
    | succ m => simpa only [Nat.zero_add] using horder_eq 0 m G₁ hG₁'
  let ρ_n := envCons (check PN_n.one Ω) (envCons (U n) (envCons (check PN_n.one α)
    (envCons (check PN_n.one β) (envCons (check PN_n.one k) (fun _ ↦ check PN_n.one l)))))
  have hρMn : ∀ i, ρ_n i ∈ s.middle.carrier := fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _
    · exact check_mem PN_n.one_mem aleph1In_mem
    · exact (H n).tree.mem
    · exact check_mem PN_n.one_mem (TransitiveModel.trans aleph1In_mem hα)
    · exact check_mem PN_n.one_mem (TransitiveModel.trans aleph1In_mem hβ)
    · exact check_mem PN_n.one_mem (TransitiveModel.trans omega_mem hk)
    · exact check_mem PN_n.one_mem (TransitiveModel.trans omega_mem hl)
  have hρNn : ∀ i, IsName PN_n.P (ρ_n i) := fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _
    · exact isName_check PN_n.one_mem_P Ω
    · exact (H n).tree.isName
    · exact isName_check PN_n.one_mem_P α
    · exact isName_check PN_n.one_mem_P β
    · exact isName_check PN_n.one_mem_P k
    · exact isName_check PN_n.one_mem_P l
  have hev_n : D0F.downRecordRel.eval (val (normFilter P_n G₁) ∘ ρ_n) := by
    have hc1 : val (normFilter P_n G₁) ∘ ρ_n = val (normFilter P₀ G₀') ∘ ρ₀ := by
      funext i; rcases i with _ | _ | _ | _ | _ | _ <;>
        simp only [Function.comp_apply, ρ_n, ρ₀, envCons_zero, envCons_succ]
      · exact (val_check (one := PN_n.one) hG₁n.one_mem _).trans
          (val_check (one := PN₀.one) (normFilter_generic hG₀').one_mem _).symm
      · exact hUeq
      · exact (val_check (one := PN_n.one) hG₁n.one_mem _).trans
          (val_check (one := PN₀.one) (normFilter_generic hG₀').one_mem _).symm
      · exact (val_check (one := PN_n.one) hG₁n.one_mem _).trans
          (val_check (one := PN₀.one) (normFilter_generic hG₀').one_mem _).symm
      · exact (val_check (one := PN_n.one) hG₁n.one_mem _).trans
          (val_check (one := PN₀.one) (normFilter_generic hG₀').one_mem _).symm
      · exact (val_check (one := PN_n.one) hG₁n.one_mem _).trans
          (val_check (one := PN₀.one) (normFilter_generic hG₀').one_mem _).symm
    rwa [hc1]
  obtain ⟨v, hvG, hvf⟩ := (D0F.truth_lemma hG₁n D0F.downRecordRel hρMn hρNn).mp hev_n
  obtain ⟨w, hwG, hwt, hwv⟩ := hG₁n.directed ⟨t, htG₁, rfl⟩ hvG
  exact ⟨w, hG₁n.subset hwG, hwt, hvf.mono hwv⟩

set_option linter.longDeclaration false in
/-- For any `(γ, l) ∈ Ω × ω` lying in `N`, `G_x` contains a condition `r_c`
and there is `e_c ∈ entries s.middle.carrier true ∩ N` such that `r_c` forces
`apply (X n) e_c = cone Ω (apply (U n) Ω) γ l`. -/
theorem exists_entry_cone_in_gx {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    {U X : ℕ → ZFSet.{u}} {n : ℕ}
    (H : CaptureBranch.Table (normPoset (S.iters n).poset) (U n) (X n))
    (hUN : U n ∈ gm.middleSubmodel) (hXN : X n ∈ gm.middleSubmodel)
    {G_x : Set ZFSet.{u}} (hGx : IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x)
    {γ l : ZFSet.{u}} (hγ : γ ∈ aleph1In s.middle.carrier) (hγN : γ ∈ gm.middleSubmodel)
    (hl : l ∈ ZFSet.omega.{u}) :
    ∃ r_c ∈ G_x, ∃ e_c ∈ entries s.middle.carrier true, e_c ∈ gm.middleSubmodel ∧
      D0F.coneEqRecordD0.Forces (normPoset (S.iters n).poset)
        (normElem (S.iters n).poset.one r_c)
        (envCons (check (normPoset (S.iters n).poset).one (aleph1In s.middle.carrier))
          (envCons (U n) (envCons (apply (X n) e_c)
            (envCons (check (normPoset (S.iters n).poset).one γ)
              (envCons (check (normPoset (S.iters n).poset).one l)
                (fun _ ↦ check (normPoset (S.iters n).poset).one ZFSet.omega.{u})))))) := by
  let P := (S.iters n).poset
  let PN := normPoset P
  let Ω := aleph1In s.middle.carrier
  let N := gm.middleSubmodel
  let Hr := heredCardLtIn s.middle.carrier θ
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hT : IsTransitiveClass { z | z ∈ Hr } := fun _ _ hu hv ↦ hHTrans _ hu hv
  have hEl := mp.elem.2.2
  have hPN := mp.iterP_mem n
  have h1PN := iter_one_mem_elem mp n
  have h0N := empty_mem_elem mp
  have hΩN := elemSubmodel_aleph1In_mem hθM hθReg h1θ hEl ⟨P.P, hPN⟩
  have hωN := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨P.P, hPN⟩
  have hlN : l ∈ N := elemSubmodel_countable_subset hθM hθReg hωθ hEl hωN isCountableIn_omega hl
  have hentH := entries_mem_Hr mp
  have hentN := entries_mem_elem mp
  have hQPN := normPoset_P_mem_N hθM hθReg hωθ hEl P hPN h1PN
  have hQLN := normPoset_le_mem_N hθM hθReg hωθ hEl P hPN (mp.iterLe_mem n) h1PN
  have hckΩ := check_mem_N hθM hθReg hωθ hEl h0N hΩN
  have hckγ := check_mem_N hθM hθReg hωθ hEl h0N hγN
  have hckl := check_mem_N hθM hθReg hωθ hEl h0N hlN
  have hckω := check_mem_N hθM hθReg hωθ hEl h0N hωN
  have h1eq : PN.one = ∅ := normPoset_one P
  let ρ_c (e : ZFSet.{u}) :=
    envCons (check PN.one Ω) (envCons (U n) (envCons (apply (X n) e)
      (envCons (check PN.one γ) (envCons (check PN.one l) (fun _ ↦ check PN.one ZFSet.omega.{u})))))
  let D := ZFSet.sep (fun r ↦ ∃ e ∈ entries s.middle.carrier true,
    D0F.coneEqRecordD0.Forces PN (normElem P.one r) (ρ_c e)) P.P
  have hfc_def : Definable2 s.middle.carrier fun r R ↦
      D0F.coneEqRecordD0.Forces PN (normElem P.one r)
        (envCons (check PN.one Ω) (envCons (U n) (envCons R
          (envCons (check PN.one γ) (envCons (check PN.one l)
            (fun _ ↦ check PN.one ZFSet.omega.{u})))))) := by
    have hfm := D0F.definable_forces PN PN.P_mem PN.le_mem PN.one_mem D0F.coneEqRecordD0
    have hne := definable2_normElem_tg P.one P.one_mem
    have hcΩ : check PN.one Ω ∈ s.middle.carrier := check_mem PN.one_mem aleph1In_mem
    have hcγ : check PN.one γ ∈ s.middle.carrier :=
      check_mem PN.one_mem (TransitiveModel.trans aleph1In_mem hγ)
    have hcl : check PN.one l ∈ s.middle.carrier :=
      check_mem PN.one_mem (TransitiveModel.trans omega_mem hl)
    have hcω : check PN.one ZFSet.omega.{u} ∈ s.middle.carrier := check_mem PN.one_mem omega_mem
    have _ := H.tree.mem
    have hcore : DefinablePred s.middle.carrier fun env ↦
        env 0 = normElem P.one (env 6) ∧
        env 1 = check PN.one Ω ∧
        env 2 = U n ∧
        env 3 = check PN.one γ ∧
        env 4 = check PN.one l ∧
        env 5 = check PN.one ZFSet.omega.{u} ∧
        D0F.coneEqRecordD0.Forces PN (env 0)
          (envCons (env 1) (envCons (env 2) (envCons (env 7)
            (envCons (env 3) (envCons (env 4) (fun _ ↦ env 5)))))) := by
      have h2 := hfm.reindex (fun
        | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 7 | 4 => 3 | 5 => 4 | _ => 5)
      refine (hne.reindex fun | 0 => 0 | 1 => 6 | m => m).and
        ((DefinablePred.eq_const hcΩ 1).and
        ((DefinablePred.eq_const H.tree.mem 2).and
        ((DefinablePred.eq_const hcγ 3).and
        ((DefinablePred.eq_const hcl 4).and
        ((DefinablePred.eq_const hcω 5).and
        (h2.of_iff fun env _ ↦ by
          have he : (fun i ↦ (env ∘ fun
              | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 7 | 4 => 3 | 5 => 4 | _ => 5) (i + 1)) =
              envCons (env 1) (envCons (env 2) (envCons (env 7)
                (envCons (env 3) (envCons (env 4) (fun _ ↦ env 5))))) := by
            funext i; rcases i with _ | _ | _ | _ | _ | _ <;> rfl
          change D0F.coneEqRecordD0.Forces PN (env 0) _ ↔ _
          rw [he]))))))
    have hex := DefinablePred.ex (DefinablePred.ex (DefinablePred.ex
      (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex hcore)))))
    refine hex.of_iff fun env henv ↦ ?_
    simp only [envCons_zero, envCons_succ]
    constructor
    · rintro ⟨cω, _, cl, _, cγ, _, u, _, cΩ, _, nr, _, hnr, hcΩ', hu, hcγ', hcl', hcω', hf⟩
      rwa [hnr, hcΩ', hu, hcγ', hcl', hcω'] at hf
    · intro hf
      have hnm : normElem P.one (env 0) ∈ s.middle.carrier := by
        unfold normElem; split_ifs
        · exact empty_mem _
        · exact singleton_mem (henv 0)
      exact ⟨check PN.one ZFSet.omega.{u}, hcω, check PN.one l, hcl, check PN.one γ, hcγ,
        U n, H.tree.mem, check PN.one Ω, hcΩ, normElem P.one (env 0), hnm,
        rfl, rfl, rfl, rfl, rfl, rfl, hf⟩
  have hDM : D ∈ s.middle.carrier := by
    have _ := H.mem; have _ : entries s.middle.carrier true ∈ s.middle.carrier := entries_mem true
    have hD_d : Definable1 s.middle.carrier fun r ↦
        ∃ e ∈ entries s.middle.carrier true,
          ∃ R ∈ s.middle.carrier, R = apply (X n) e ∧
            D0F.coneEqRecordD0.Forces PN (normElem P.one r)
              (envCons (check PN.one Ω) (envCons (U n) (envCons R
                (envCons (check PN.one γ) (envCons (check PN.one l)
                  (fun _ ↦ check PN.one ZFSet.omega.{u})))))) := by
      zfdef [hfc_def, def_app]
    exact sep_mem_of_definable (M := s.middle.carrier) (hD_d.of_iff fun ρ _ ↦
      exists_congr fun e ↦ and_congr_right fun he ↦
        ⟨fun ⟨_, _, hR, hf⟩ ↦ by dsimp only [ρ_c]; rwa [← hR],
         fun hf ↦ ⟨_, apply_mem H.mem (TransitiveModel.trans (entries_mem true) he), rfl, hf⟩⟩)
      P.P_mem
  have hDD : P.IsDense D := fun q hq ↦ by
    obtain ⟨G, hG, hqG⟩ := exists_generic s.middle P hq
    have hGn := normFilter_generic hG
    have hL := (H.tree.system hGn).levels
    obtain ⟨e, he, he_eq⟩ := H.entry hGn (CaptureBranch.mem_cones hL hγ hl)
    have hρM : ∀ i, ρ_c e i ∈ s.middle.carrier := fun i ↦ by
      rcases i with _ | _ | _ | _ | _ | _
      · exact check_mem PN.one_mem aleph1In_mem
      · exact H.tree.mem
      · exact apply_mem H.mem (TransitiveModel.trans (entries_mem true) he)
      · exact check_mem PN.one_mem (TransitiveModel.trans aleph1In_mem hγ)
      · exact check_mem PN.one_mem (TransitiveModel.trans omega_mem hl)
      · exact check_mem PN.one_mem omega_mem
    have hρN : ∀ i, IsName PN.P (ρ_c e i) := fun i ↦ by
      rcases i with _ | _ | _ | _ | _ | _
      · exact isName_check PN.one_mem_P Ω
      · exact H.tree.isName
      · exact (H.name he).isName
      · exact isName_check PN.one_mem_P γ
      · exact isName_check PN.one_mem_P l
      · exact isName_check PN.one_mem_P ZFSet.omega.{u}
    have hev : D0F.coneEqRecordD0.eval (val (normFilter P G) ∘ ρ_c e) := by
      have hc : val (normFilter P G) ∘ ρ_c e =
          envCons Ω (envCons (val (normFilter P G) (U n))
            (envCons (val (normFilter P G) (apply (X n) e))
              (envCons γ (envCons l (fun _ ↦ ZFSet.omega.{u}))))) := by
        funext i; rcases i with _ | _ | _ | _ | _ | _ <;>
          simp only [Function.comp_apply, ρ_c, envCons_zero, envCons_succ] <;>
          exact val_check (one := PN.one) hGn.one_mem _
      rw [hc]; exact (D0F.eval_coneEqRecordD0 hL hγ hl).mpr he_eq
    obtain ⟨w, hwG, hwf⟩ := (D0F.truth_lemma hGn D0F.coneEqRecordD0 hρM hρN).mp hev
    obtain ⟨z, hzG, hzq, hzw⟩ := hGn.directed ⟨q, hqG, rfl⟩ hwG
    obtain ⟨r, hrG, rfl⟩ := hzG
    exact ⟨r, ZFSet.mem_sep.mpr ⟨hG.subset hrG, e, he, hwf.mono hzw⟩,
      (normPoset_le (hG.subset hrG) hq).mp hzq⟩
  obtain ⟨φF, hφF⟩ := exists_formula_d0f_forces_H (M := s.middle.carrier) D0F.coneEqRecordD0
  have hPF_F : PureFormula (fun T ρ ↦ Realize T φF ρ) := ⟨φF, fun _ _ _ _ ↦ Iff.rfl⟩
  let hPF_D := PureFormula.bex 1 (PureFormula.ex
    ((pfAppTG.reindex fun | 0 => 0 | 1 => 10 | _ => 1).and
    (PureFormula.ex ((pfNormElemTG.reindex fun | 0 => 0 | 1 => 7 | 2 => 3 | _ => 8).and
    (hPF_F.reindex fun
      | 0 => 5 | 1 => 6 | 2 => 0 | 3 => 9 | 4 => 10 | 5 => 1 | 6 => 12 | 7 => 13 | _ => 14)))))
  obtain ⟨φD, hφD⟩ := hPF_D
  let pvec : ℕ → ZFSet.{u} := fun i ↦ match i with
    | 0 => entries s.middle.carrier true | 1 => PN.P | 2 => PN.le | 3 => ∅ | 4 => P.one
    | 5 => check ∅ Ω | 6 => U n | 7 => X n | 8 => check ∅ γ | 9 => check ∅ l
    | _ => check ∅ ZFSet.omega.{u}
  have hpvN : ∀ i, pvec i ∈ N := fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ <;> assumption
  have hDH : D ∈ Hr :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hDM (hEl.1 hPN) ZFSet.sep_subset
  have hDN : D ∈ N := by
    refine elemSubmodel_sep_mem hEl hHTrans (φ := φD) (ρ := pvec) hpvN hPN hDH
      ZFSet.sep_subset fun r hrP ↦ ?_
    have hrH := hHTrans _ (hEl.1 hPN) hrP
    have hnrH := normElem_mem_Hr_tg hθM hθReg hωθ P (hEl.1 hPN) hrP
    rw [ZFSet.mem_sep, hφD { z | z ∈ Hr } hT (envCons r pvec)
      (fun i ↦ by cases i with | zero => exact hrH | succ j => exact hEl.1 (hpvN j))]
    simp only [pvec]
    have hre_ne : ∀ nr e R, envCons nr (envCons R (envCons e (envCons r pvec))) ∘
        (fun | 0 => 0 | 1 => 7 | 2 => 3 | _ => 8) =
        envCons nr (envCons ∅ (envCons r (fun _ ↦ P.one))) := fun _ _ _ ↦ by
      funext i; rcases i with _ | _ | _ | _ <;> rfl
    have hre_app : ∀ e R, envCons R (envCons e (envCons r pvec)) ∘
        (fun | 0 => 0 | 1 => 10 | _ => 1) =
        envCons R (envCons (X n) (fun _ ↦ e)) := fun _ _ ↦ by
      funext i; rcases i with _ | _ | _ <;> rfl
    have hre_F : ∀ nr e R, envCons nr (envCons R (envCons e (envCons r pvec))) ∘
        (fun | 0 => 5 | 1 => 6 | 2 => 0 | 3 => 9 | 4 => 10 | 5 => 1 | 6 => 12 | 7 => 13 | _ => 14) =
        envCons PN.P (envCons PN.le (envCons nr
          (envCons (check ∅ Ω) (envCons (U n) (envCons R
            (envCons (check ∅ γ) (envCons (check ∅ l) (fun _ ↦ check ∅ ZFSet.omega.{u})))))))) :=
      fun _ _ _ ↦ by funext i; rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ <;> rfl
    constructor
    · rintro ⟨_, e, he, hf⟩
      have heH := hHTrans _ (hEl.1 hentN) he
      have hRH := apply_mem_Hr_tg hθM hθReg (hEl.1 hXN) heH
      refine ⟨e, he, apply (X n) e, hRH, ?_, normElem P.one r, hnrH, ?_, ?_⟩
      · change ∀ z ∈ Hr, z ∈ _ ↔ _; rw [hre_app]
        exact (pfAppTG_iff hθM hθReg hRH (hEl.1 hXN) heH).mpr rfl
      · have h := (pfNormElemTG_iff hθM hθReg hnrH hrH).mpr rfl
        rw [hre_ne]; simpa only [envCons_zero, envCons_succ, Set.mem_ofPred_eq] using h
      · rw [hre_F]
        exact (hφF hθM hθReg hωθ PN (hEl.1 hQPN) (hEl.1 hQLN) _ rfl rfl
          (fun i ↦ by rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ <;>
            first | exact hEl.1 hQPN | exact hEl.1 hQLN | exact hnrH | exact hEl.1 hckΩ
                  | exact hEl.1 hUN | exact hRH | exact hEl.1 hckγ | exact hEl.1 hckl
                  | exact hEl.1 hckω)).mpr
          (by simpa only [ρ_c, h1eq, envCons_zero, envCons_succ] using hf)
    · rintro ⟨e, he, R, hRH, hRapp, nr, hnrH', hnrE, hf⟩
      have heH := hHTrans _ (hEl.1 hentN) he
      have hRapp' : ∀ z ∈ Hr, z ∈ R ↔ ∃ _ ∈ X n, ∃ w ∈ Hr, ZFSet.pair e w ∈ X n ∧ z ∈ w := by
        change ∀ z ∈ Hr, z ∈ _ ↔ _ at hRapp; rw [hre_app] at hRapp
        simpa only [envCons_zero, envCons_succ, Set.mem_ofPred_eq] using hRapp
      have hReq := (pfAppTG_iff hθM hθReg hRH (hEl.1 hXN) heH).mp hRapp'
      have hnrE' : (r = P.one ∧ nr = ∅) ∨ (r ≠ P.one ∧ ∀ z ∈ Hr, z ∈ nr ↔ z = r) := by
        rw [hre_ne] at hnrE; simpa only [envCons_zero, envCons_succ, Set.mem_ofPred_eq] using hnrE
      have hnreq := (pfNormElemTG_iff hθM hθReg hnrH' hrH).mp hnrE'
      rw [hReq] at hRH hf; rw [hnreq] at hnrH' hf
      rw [hre_F] at hf
      exact ⟨hrP, e, he, by
        simpa only [ρ_c, h1eq, envCons_zero, envCons_succ] using
          (hφF hθM hθReg hωθ PN (hEl.1 hQPN) (hEl.1 hQLN) _ rfl rfl
            (fun i ↦ by rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ <;>
              first | exact hEl.1 hQPN | exact hEl.1 hQLN | exact hnrH' | exact hEl.1 hckΩ
                    | exact hEl.1 hUN | exact hRH | exact hEl.1 hckγ | exact hEl.1 hckl
                    | exact hEl.1 hckω)).mp hf⟩
  obtain ⟨r_c, hr_cG, hr_cD⟩ := hGx.meets_dense D hDN hDD
  have hr_cN : r_c ∈ N := (hGx.subset r_c hr_cG).2
  have hr_cH := hHTrans _ (hEl.1 hPN) (hGx.subset r_c hr_cG).1
  have hnr_cH := normElem_mem_Hr_tg hθM hθReg hωθ P (hEl.1 hPN) (hGx.subset r_c hr_cG).1
  have hnr_cN : normElem P.one r_c ∈ N := by
    unfold normElem; split_ifs
    · exact h0N
    · exact elemSubmodel_insert_mem_h hθM hθReg hωθ hEl hr_cN h0N
  let hPF_e := (PureDelta0.mem 0 1).toPureFormula.and (PureFormula.ex
    ((pfAppTG.reindex fun | 0 => 0 | 1 => 8 | _ => 1).and
    (hPF_F.reindex fun
      | 0 => 3 | 1 => 4 | 2 => 5 | 3 => 6 | 4 => 7 | 5 => 0 | 6 => 9 | 7 => 10 | _ => 11)))
  obtain ⟨φe, hφe⟩ := hPF_e
  let pe : ℕ → ZFSet.{u} := fun i ↦ match i with
    | 0 => entries s.middle.carrier true | 1 => PN.P | 2 => PN.le | 3 => normElem P.one r_c
    | 4 => check ∅ Ω | 5 => U n | 6 => X n | 7 => check ∅ γ | 8 => check ∅ l
    | _ => check ∅ ZFSet.omega.{u}
  have hpeN : ∀ i, pe i ∈ N := fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ <;> assumption
  have hpe_iff : ∀ e ∈ Hr, Realize { z | z ∈ Hr } φe (envCons e pe) ↔
      e ∈ entries s.middle.carrier true ∧
        D0F.coneEqRecordD0.Forces PN (normElem P.one r_c) (ρ_c e) := by
    intro e heH
    rw [hφe { z | z ∈ Hr } hT (envCons e pe)
      (fun i ↦ by cases i with | zero => exact heH | succ j => exact hEl.1 (hpeN j))]
    simp only [envCons_zero, envCons_succ, pe]
    refine and_congr_right fun _ ↦ ?_
    have hre_app : ∀ R, envCons R (envCons e pe) ∘ (fun | 0 => 0 | 1 => 8 | _ => 1) =
        envCons R (envCons (X n) (fun _ ↦ e)) := fun _ ↦ by
      funext i; rcases i with _ | _ | _ <;> rfl
    have hre_F : ∀ R, envCons R (envCons e pe) ∘
        (fun | 0 => 3 | 1 => 4 | 2 => 5 | 3 => 6 | 4 => 7 | 5 => 0 | 6 => 9 | 7 => 10 | _ => 11) =
        envCons PN.P (envCons PN.le (envCons (normElem P.one r_c)
          (envCons (check ∅ Ω) (envCons (U n) (envCons R
            (envCons (check ∅ γ) (envCons (check ∅ l) (fun _ ↦ check ∅ ZFSet.omega.{u})))))))) :=
      fun _ ↦ by funext i; rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ <;> rfl
    constructor
    · rintro ⟨R, hRH, hRapp, hf⟩
      have hRapp' : ∀ z ∈ Hr, z ∈ R ↔ ∃ _ ∈ X n, ∃ w ∈ Hr, ZFSet.pair e w ∈ X n ∧ z ∈ w := by
        change ∀ z ∈ Hr, z ∈ _ ↔ _ at hRapp; rw [hre_app] at hRapp
        simpa only [envCons_zero, envCons_succ, Set.mem_ofPred_eq] using hRapp
      have hReq := (pfAppTG_iff hθM hθReg hRH (hEl.1 hXN) heH).mp hRapp'
      rw [hReq] at hRH hf; rw [hre_F] at hf
      simpa only [ρ_c, h1eq, envCons_zero, envCons_succ] using
        (hφF hθM hθReg hωθ PN (hEl.1 hQPN) (hEl.1 hQLN) _ rfl rfl
          (fun i ↦ by rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ <;>
            first | exact hEl.1 hQPN | exact hEl.1 hQLN | exact hnr_cH | exact hEl.1 hckΩ
                  | exact hEl.1 hUN | exact hRH | exact hEl.1 hckγ | exact hEl.1 hckl
                  | exact hEl.1 hckω)).mp hf
    · intro hf
      have hRH := apply_mem_Hr_tg hθM hθReg (hEl.1 hXN) heH
      refine ⟨apply (X n) e, hRH, ?_, ?_⟩
      · change ∀ z ∈ Hr, z ∈ _ ↔ _; rw [hre_app]
        exact (pfAppTG_iff hθM hθReg hRH (hEl.1 hXN) heH).mpr rfl
      · rw [hre_F]
        refine (hφF hθM hθReg hωθ PN (hEl.1 hQPN) (hEl.1 hQLN) _ rfl rfl
          (fun i ↦ by rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ <;>
            first | exact hEl.1 hQPN | exact hEl.1 hQLN | exact hnr_cH | exact hEl.1 hckΩ
                  | exact hEl.1 hUN | exact hRH | exact hEl.1 hckγ | exact hEl.1 hckl
                  | exact hEl.1 hckω)).mpr ?_
        simpa only [ρ_c, h1eq, envCons_zero, envCons_succ] using hf
  obtain ⟨_, e₀, he₀, hf₀⟩ := ZFSet.mem_sep.mp hr_cD
  obtain ⟨e_c, he_cN, he_cR⟩ := elemSubmodel_witness hEl hpeN
    ⟨e₀, hHTrans _ (hEl.1 hentN) he₀, (hpe_iff e₀ (hHTrans _ (hEl.1 hentN) he₀)).mpr ⟨he₀, hf₀⟩⟩
  obtain ⟨he_c, hf_c⟩ := (hpe_iff e_c (hEl.1 he_cN)).mp he_cR
  exact ⟨r_c, hr_cG, e_c, he_c, he_cN, hf_c⟩

end TopologyByExample.Forcing.CaptureWideModels
