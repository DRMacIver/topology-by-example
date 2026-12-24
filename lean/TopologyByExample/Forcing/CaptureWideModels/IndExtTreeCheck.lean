/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeHTheta
public import TopologyByExample.Forcing.CaptureWideModels.IndExtBase

/-!
# `H(θ)` helpers for `check`, `normPoset`, and `From` bounds at Case 1 `S` steps

Supplies the elementary-submodel reflection lemmas needed to prove
`coupleTreeFilter_isElemGeneric` and `elemExtAt_tree_step` cleanly:

1. `exists_formula_check_H`: exact `ZFFormula` realizing `y = check one x`
   inside `H(θ)^M` (for regular uncountable `θ ∈ M`).
2. `normPoset_P_mem_H`, `normPoset_le_mem_H`, `normPoset_P_mem_N`,
   `normPoset_le_mem_N`, `normElem_mem_N`, `check_mem_N`.
3. `from_mono_level`: `From Ω π R α → α ⊆ γ → From Ω π R γ`.
4. `exists_elem_from_bound`: for any countable `𝒜 ∈ N` of conditions
   `(a, u) ∈ (S'.iters n).poset.P`, finds a single level `γ ∈ N ∩ Ω` such
   that for every `(a, u) ∈ 𝒜` with `δ ∈ dom u`, forcing
   `D0F.fromD0` at level `γ` is dense in `(S.iters n).poset`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureGuides CaptureBranch ZFFormula
open CaptureIteration CaptureIteration.Plan CaptureWide CaptureTheta

/-! ### 1. `y = check one x` inside `H(θ)` and `N ≺ H(θ)` -/

/-- A function `F` computes `check one` on every element of `dom F` (which is
`∈`-downward closed). -/
private def IsCheckApprox (one F : ZFSet.{u}) : Prop :=
  IsFunction F ∧
  (∀ x ∈ dom F, x ⊆ dom F) ∧
  (∀ x ∈ dom F, ∀ y ∈ ran F, ZFSet.pair x y ∈ F →
    (∀ z ∈ y, ∃ a ∈ x, ∃ c ∈ ran F, ZFSet.pair a c ∈ F ∧ z = ZFSet.pair c one) ∧
    (∀ a ∈ x, ∀ c ∈ ran F, ZFSet.pair a c ∈ F → ZFSet.pair c one ∈ y))

/-- Uniqueness of `IsCheckApprox`: `apply F x = check one x` for all `x ∈ dom F`. -/
private theorem IsCheckApprox.apply_eq {one F : ZFSet.{u}} (hF : IsCheckApprox one F)
    {x : ZFSet.{u}} (hx : x ∈ dom F) : apply F x = check one x := by
  induction hr : x.rank using WellFoundedLT.induction generalizing x with
  | ind _ ih =>
    have hxy := pair_apply_mem hF.1 hx
    obtain ⟨h1, h2⟩ := hF.2.2 x hx (apply F x) (mem_ran.mpr ⟨x, hxy⟩) hxy
    refine ZFSet.ext fun z ↦ ?_
    rw [mem_check]
    constructor
    · intro hz
      obtain ⟨a, hax, c, _, hac, rfl⟩ := h1 z hz
      have hce : c = apply F a := (apply_eq_of_mem hF.1 hac).symm
      rw [hce, ih a.rank (hr ▸ ZFSet.rank_lt_of_mem hax) (hF.2.1 x hx hax) rfl]
      exact ⟨a, hax, rfl⟩
    · rintro ⟨a, hax, rfl⟩
      have had : a ∈ dom F := hF.2.1 x hx hax
      have hac := pair_apply_mem hF.1 had
      have hce := ih a.rank (hr ▸ ZFSet.rank_lt_of_mem hax) had rfl
      rw [← hce]
      exact h2 a hax (apply F a) (mem_ran.mpr ⟨a, hac⟩) hac

/-- Existence of a `check one` approximation table in `H(θ)^M` containing `x`. -/
private theorem exists_checkApprox_mem_H {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ one x : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hone : one ∈ heredCardLtIn M θ)
    (hx : x ∈ heredCardLtIn M θ) :
    ∃ F ∈ heredCardLtIn M θ, IsCheckApprox one F ∧ x ∈ dom F := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have honeM := ((mem_heredCardLtIn hθM hθReg.1).mp hone).1
  have hxM := ((mem_heredCardLtIn hθM hθReg.1).mp hx).1
  let D := insert x (tc x)
  have hDM : D ∈ M := insert_mem hxM (tc_mem hxM)
  have hDH : D ∈ heredCardLtIn M θ :=
    insert_mem_heredCardLtIn hθM hθReg hWθ hx (tc_mem_heredCardLtIn hθM hθReg.1 hx)
  have hD_down : ∀ a ∈ D, a ⊆ D := fun a ha b hb ↦ by
    refine ZFSet.mem_insert_of_mem _ ?_
    rcases ZFSet.mem_insert_iff.mp ha with he | hatc
    · exact subset_tc x (he ▸ hb)
    · exact isTransitive_tc x a hatc hb
  have hckDef := definable2_check (M := M) honeM
  let ranF := ZFSet.sep (fun c ↦ ∃ a ∈ D, c = check one a) (heredCardLtIn M θ)
  let F := ZFSet.pairSep (fun a c ↦ c = check one a) D ranF
  have hck_mem : ∀ a ∈ D, check one a ∈ heredCardLtIn M θ := fun a ha ↦
    check_mem_heredCardLtIn hθM hθReg hWθ hone (hHTrans _ hDH ha)
  have hFM : F ∈ M := by
    have huniq : ∀ a ∈ D, ∃! c, c ∈ M ∧ c = check one a := fun a ha ↦
      ⟨check one a, ⟨check_mem honeM (TransitiveModel.trans hDM ha), rfl⟩, fun _ ⟨_, he⟩ ↦ he⟩
    obtain ⟨G, hGM, hG⟩ := replacement_of_definable hckDef hDM huniq
    have hreq : ranF = G := ZFSet.ext fun c ↦ by
      rw [ZFSet.mem_sep]
      constructor
      · rintro ⟨_, a, ha, hc⟩
        exact (hG c).mpr ⟨hc ▸ check_mem honeM (TransitiveModel.trans hDM ha), a, ha, hc⟩
      · intro hc; obtain ⟨_, a, ha, hca⟩ := (hG c).mp hc
        exact ⟨hca ▸ hck_mem a ha, a, ha, hca⟩
    rw [show F = ZFSet.pairSep (fun a c ↦ c = check one a) D G by rw [← hreq]]
    have _ : one ∈ M := honeM
    exact pairSep_mem (by zfdef [hckDef]) hDM hGM
  have hF_dom : ∀ a, a ∈ dom F ↔ a ∈ D := fun a ↦ by
    constructor
    · intro h; obtain ⟨c, hc⟩ := mem_dom.mp h
      exact (ZFSet.pair_mem_prod.mp (Filling.pairSep_subset hc)).1
    · intro ha
      exact mem_dom.mpr ⟨check one a, Filling.pair_mem_pairSep.mpr
        ⟨ha, ZFSet.mem_sep.mpr ⟨hck_mem a ha, a, ha, rfl⟩, rfl⟩⟩
  have hFn : IsFunction F :=
    ⟨fun pr hpr ↦ by
        obtain ⟨a, _, c, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hpr
        exact ⟨a, c, rfl⟩,
     fun a c₁ c₂ h1 h2 ↦ (Filling.pair_mem_pairSep.mp h1).2.2.trans
        (Filling.pair_mem_pairSep.mp h2).2.2.symm⟩
  have hFSubH : F ⊆ heredCardLtIn M θ := fun pr hpr ↦ by
    obtain ⟨a, ha, c, hc, rfl, rfl⟩ := ZFSet.mem_pairSep.mp hpr
    exact pair_mem_heredCardLtIn hθM hθReg hWθ (hHTrans _ hDH ha) (hck_mem a ha)
  have hFcard : ∃ κ ∈ θ, HasInjectionIn M F κ := by
    obtain ⟨_, κ, hκθ, inj, hinjM, hinj⟩ := (mem_heredCardLtIn hθM hθReg.1).mp hDH
    have hκM := TransitiveModel.trans hθM hκθ
    let proj := ZFSet.pairSep (fun pr y ↦ ∃ a ∈ D, ∃ c ∈ ran F,
      pr = ZFSet.pair a c ∧ ZFSet.pair a y ∈ inj) F κ
    have hprojM : proj ∈ M := by
      have _ := hFM; have _ := hDM; have _ := ran_mem hFM; have _ := hinjM
      exact pairSep_mem (by zfdef) hFM hκM
    refine ⟨κ, hκθ, proj, hprojM, ⟨Filling.pairSep_subset, fun pr hpr ↦ ?_⟩, ?_⟩
    · obtain ⟨a, ha, c, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hpr
      obtain ⟨y, hy, huy⟩ := hinj.1.2 a (subset_tc D ha)
      have hyκ := (ZFSet.pair_mem_prod.mp (hinj.1.1 hy)).2
      exact ⟨y, Filling.pair_mem_pairSep.mpr
        ⟨hpr, hyκ, a, ha, c, mem_ran.mpr ⟨a, hpr⟩, rfl, hy⟩,
        fun y' hy' ↦ by
          obtain ⟨-, -, a', -, c', -, he, hay⟩ := Filling.pair_mem_pairSep.mp hy'
          obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp he
          exact huy y' hay⟩
    · intro pr₁ hpr₁ pr₂ hpr₂ y hy h1 h2
      obtain ⟨-, -, a₁, ha₁, c₁, -, rfl, ha₁y⟩ := Filling.pair_mem_pairSep.mp h1
      obtain ⟨-, -, a₂, ha₂, c₂, -, rfl, ha₂y⟩ := Filling.pair_mem_pairSep.mp h2
      obtain rfl := hinj.2 a₁ (subset_tc D ha₁) a₂ (subset_tc D ha₂) y hy ha₁y ha₂y
      exact congrArg (ZFSet.pair a₁) (hFn.2 a₁ c₁ c₂ hpr₁ hpr₂)
  have hFH : F ∈ heredCardLtIn M θ :=
    mem_heredCardLtIn_of_subset hθM hθReg hWθ hFM hFSubH hFcard
  refine ⟨F, hFH, ⟨hFn, fun a ha ↦ ?_, fun a ha y _ hay ↦ ?_⟩,
    (hF_dom x).mpr (ZFSet.mem_insert x _)⟩
  · intro b hb; exact (hF_dom b).mpr (hD_down a ((hF_dom a).mp ha) hb)
  · have hye := (Filling.pair_mem_pairSep.mp hay).2.2
    subst hye
    refine ⟨?_, ?_⟩
    · intro z hz
      obtain ⟨b, hba, rfl⟩ := mem_check.mp hz
      have hbd := hD_down a ((hF_dom a).mp ha) hba
      have hbp : ZFSet.pair b (check one b) ∈ F :=
        ZFSet.mem_pairSep.mpr ⟨b, hbd, check one b,
          ZFSet.mem_sep.mpr ⟨hck_mem b hbd, b, hbd, rfl⟩, rfl, rfl⟩
      exact ⟨b, hba, check one b, mem_ran.mpr ⟨b, hbp⟩, hbp, rfl⟩
    · intro b hba c _ hbc
      have hce := (Filling.pair_mem_pairSep.mp hbc).2.2
      rw [hce]; exact mem_check.mpr ⟨b, hba, rfl⟩

/-- `ZFFormula` realizing `y = check one x` inside `H(θ)^M`
(environment: `0 = one, 1 = x, 2 = y`). -/
theorem exists_formula_check_H {M : Set ZFSet.{u}} [TransitiveModel M] :
    ∃ φ : ZFFormula, ∀ {θ : ZFSet.{u}}, θ ∈ M → IsRegularCardinalIn M θ →
      ZFSet.omega.{u} ∈ θ → ∀ {one x y : ZFSet.{u}},
      one ∈ heredCardLtIn M θ → x ∈ heredCardLtIn M θ → y ∈ heredCardLtIn M θ →
      ∀ (ρ : ℕ → ZFSet.{u}), ρ 0 = one → ρ 1 = x → ρ 2 = y →
      (∀ i, ρ i ∈ heredCardLtIn M θ) →
      (Realize { z | z ∈ heredCardLtIn M θ } φ ρ ↔ y = check one x) := by
  have hPD_fn : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsFunction (ρ 0)) :=
    ((PureDelta0.ball 0 (PureDelta0.bex_dom 1 (PureDelta0.bex_ran 2 (PureDelta0.isPair 1 0 2)))).and
      (PureDelta0.ball_dom 0 (PureDelta0.ball_ran 1 (PureDelta0.ball_ran 2
        (PureDelta0.imp (PureDelta0.pair_mem 2 1 3)
          (PureDelta0.imp (PureDelta0.pair_mem 2 0 3) (PureDelta0.eq 1 0))))))).of_iff fun ρ ↦ by
      simp only [envCons_zero, envCons_succ]
      constructor
      · rintro ⟨h1, h2⟩
        exact ⟨fun p hp ↦ by
            obtain ⟨a, _, b, _, hab⟩ := h1 p hp; exact ⟨a, b, hab⟩,
          fun a b₁ b₂ hb₁ hb₂ ↦ h2 a (mem_dom.mpr ⟨b₁, hb₁⟩)
            b₁ (mem_ran.mpr ⟨a, hb₁⟩) b₂ (mem_ran.mpr ⟨a, hb₂⟩) hb₁ hb₂⟩
      · intro hf
        exact ⟨fun p hp ↦ by
            obtain ⟨a, b, rfl⟩ := hf.1 p hp
            exact ⟨a, mem_dom.mpr ⟨b, hp⟩, b, mem_ran.mpr ⟨a, hp⟩, rfl⟩,
          fun a _ b₁ _ b₂ _ hb₁ hb₂ ↦ hf.2 a b₁ b₂ hb₁ hb₂⟩
  have hPD : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      IsFunction (ρ 0) ∧
      (∀ x ∈ dom (ρ 0), ∀ a ∈ x, a ∈ dom (ρ 0)) ∧
      (∀ x ∈ dom (ρ 0), ∀ y ∈ ran (ρ 0), ZFSet.pair x y ∈ ρ 0 →
        (∀ z ∈ y, ∃ a ∈ x, ∃ c ∈ ran (ρ 0),
          ZFSet.pair a c ∈ ρ 0 ∧ z = ZFSet.pair c (ρ 1)) ∧
        (∀ a ∈ x, ∀ c ∈ ran (ρ 0), ZFSet.pair a c ∈ ρ 0 →
          ZFSet.pair c (ρ 1) ∈ y)) ∧
      ZFSet.pair (ρ 2) (ρ 3) ∈ ρ 0) :=
    (hPD_fn.and
      ((PureDelta0.ball_dom 0 (PureDelta0.ball 0 (PureDelta0.mem_dom 0 2))).and
        ((PureDelta0.ball_dom 0 (PureDelta0.ball_ran 1
          (PureDelta0.imp (PureDelta0.pair_mem 1 0 2)
            ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.bex_ran 4
              ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.isPair 0 6 2))))).and
             (PureDelta0.ball 1 (PureDelta0.ball_ran 3
              (PureDelta0.imp (PureDelta0.pair_mem 1 0 4)
                (PureDelta0.pair_mem 0 5 2)))))))).and
         (PureDelta0.pair_mem 2 3 0)))).of_iff fun _ ↦ by
      simp only [envCons_zero, envCons_succ]
  obtain ⟨φ, hφ⟩ := hPD.toPureFormula.ex
  refine ⟨φ, fun {θ} hθM hθReg hWθ {one x y} hone hx _ ρ h0 h1 h2 hρH ↦ ?_⟩
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv ↦ hHTrans _ hu hv) ρ hρH]
  change (∃ F ∈ heredCardLtIn M θ, _ ∧ _) ↔ _
  simp only [h0, h1, h2, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨F, _, hFn, hdown, hstep, hxyF⟩
    have hA : IsCheckApprox one F := ⟨hFn, hdown, hstep⟩
    have hxd : x ∈ dom F := mem_dom.mpr ⟨y, hxyF⟩
    exact (apply_eq_of_mem hFn hxyF).symm.trans (hA.apply_eq hxd)
  · intro heq
    obtain ⟨F, hFH, hA, hxd⟩ := exists_checkApprox_mem_H hθM hθReg hWθ hone hx
    exact ⟨F, hFH, hA.1, hA.2.1, hA.2.2, heq ▸ hA.apply_eq hxd ▸ pair_apply_mem hA.1 hxd⟩

/-- `check one x ∈ N` whenever `N ≺ H(θ)^M` contains `one` and `x`. -/
theorem check_mem_N {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N one x : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (h1N : one ∈ N) (hxN : x ∈ N) :
    check one x ∈ N := by
  obtain ⟨φ, hφ⟩ := exists_formula_check_H (M := M)
  have h1H := hEl.1 h1N
  have hxH := hEl.1 hxN
  have hckH := check_mem_heredCardLtIn hθM hθReg hωθ h1H hxH
  obtain ⟨y, hyN, hyR⟩ := elemSubmodel_witness hEl (φ := φ.reindex fun | 0 => 1 | 1 => 2 | _ => 0)
    (ρ := envCons one (fun _ ↦ x))
    (fun i ↦ by cases i with | zero => exact h1N | succ _ => exact hxN)
    ⟨check one x, hckH, by
      rw [realize_reindex]
      exact (hφ hθM hθReg hωθ h1H hxH hckH
        (envCons (check one x) (envCons one (fun _ ↦ x)) ∘ fun | 0 => 1 | 1 => 2 | _ => 0)
        rfl rfl rfl
        (fun i ↦ by rcases i with _ | _ | _ <;> first | exact hckH | exact h1H | exact hxH)).mpr
        rfl⟩
  rw [realize_reindex] at hyR
  have hye := (hφ hθM hθReg hωθ h1H hxH (hEl.1 hyN)
    (envCons y (envCons one (fun _ ↦ x)) ∘ fun | 0 => 1 | 1 => 2 | _ => 0) rfl rfl rfl
    (fun i ↦ by rcases i with _ | _ | _ <;> first | exact hEl.1 hyN | exact h1H | exact hxH)).mp hyR
  exact hye ▸ hyN

/-! ### 2. `normPoset` and `normElem` membership in `H(θ)` and `N` -/

/-- `(normPoset P).P ∈ H(θ)^M` whenever `P.P ∈ H(θ)^M`. -/
theorem normPoset_P_mem_H {M : CTM.{u}}
    {θ : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (P : ForcingPoset M.carrier)
    (hPH : P.P ∈ heredCardLtIn M.carrier θ) :
    (normPoset P).P ∈ heredCardLtIn M.carrier θ := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hsub : (normPoset P).P ⊆ heredCardLtIn M.carrier θ := fun q hq ↦ by
    obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hq
    unfold normElem
    split_ifs
    · exact empty_mem_heredCardLtIn hθM hθReg.1 hωθ
    · exact singleton_mem_heredCardLtIn hθM hθReg hωθ (hHTrans _ hPH hp)
  obtain ⟨_, κ, hκθ, inj, hinjM, hinj⟩ := (mem_heredCardLtIn hθM hθReg.1).mp hPH
  have hκM := TransitiveModel.trans hθM hκθ
  let proj := ZFSet.pairSep (fun q y ↦ ∃ p ∈ P.P, q = normElem P.one p ∧ ZFSet.pair p y ∈ inj)
    (normPoset P).P κ
  have hprojM : proj ∈ M.carrier := by
    have _ := (normPoset P).P_mem; have _ := P.P_mem; have _ := P.one_mem; have _ := hinjM
    have hne : Definable2 M.carrier fun q p ↦ q = normElem P.one p :=
      def_normElem_eq_rf P.one P.one_mem
    exact pairSep_mem (by zfdef [hne]) (normPoset P).P_mem hκM
  refine mem_heredCardLtIn_of_subset hθM hθReg hωθ (normPoset P).P_mem hsub
    ⟨κ, hκθ, proj, hprojM, ⟨Filling.pairSep_subset, fun q hq ↦ ?_⟩, ?_⟩
  · obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hq
    obtain ⟨y, hy, huy⟩ := hinj.1.2 p (subset_tc P.P hp)
    have hyκ := (ZFSet.pair_mem_prod.mp (hinj.1.1 hy)).2
    exact ⟨y, Filling.pair_mem_pairSep.mpr ⟨hq, hyκ, p, hp, rfl, hy⟩, fun y' hy' ↦ by
      obtain ⟨-, -, p', -, he, hpy⟩ := Filling.pair_mem_pairSep.mp hy'
      rw [← normElem_inj he] at hpy; exact huy y' hpy⟩
  · intro q₁ hq₁ q₂ hq₂ y hy h1 h2
    obtain ⟨-, -, p₁, hp₁, rfl, hp₁y⟩ := Filling.pair_mem_pairSep.mp h1
    obtain ⟨-, -, p₂, hp₂, rfl, hp₂y⟩ := Filling.pair_mem_pairSep.mp h2
    exact congrArg (normElem P.one)
      (hinj.2 p₁ (subset_tc P.P hp₁) p₂ (subset_tc P.P hp₂) y hy hp₁y hp₂y)

/-- `(normPoset P).le ∈ H(θ)^M` whenever `P.P ∈ H(θ)^M`. -/
theorem normPoset_le_mem_H {M : CTM.{u}}
    {θ : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (P : ForcingPoset M.carrier)
    (hPH : P.P ∈ heredCardLtIn M.carrier θ) :
    (normPoset P).le ∈ heredCardLtIn M.carrier θ := by
  have hQ := normPoset_P_mem_H hθM hθReg hωθ P hPH
  exact subset_mem_heredCardLtIn_of_mem hθM hθReg.1 (normPoset P).le_mem
    (prod_mem_heredCardLtIn hθM hθReg hωθ hQ hQ) (normPoset P).le_subset

/-- `(normPoset P).P ∈ N` whenever `N ≺ H(θ)^M` contains `P.P` and `P.one`. -/
theorem normPoset_P_mem_N {M : CTM.{u}}
    {θ N : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (P : ForcingPoset M.carrier) (hPN : P.P ∈ N) (h1N : P.one ∈ N) :
    (normPoset P).P ∈ N := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hQH := normPoset_P_mem_H hθM hθReg hωθ P (hEl.1 hPN)
  have h0N : (∅ : ZFSet.{u}) ∈ N :=
    elemSubmodel_empty_mem hθM hθReg hωθ hEl ⟨P.P, hPN⟩
  let φ : ZFFormula := .all (.iff (.mem 0 1)
    (.or (.eq 0 2) (.ex (.and (.mem 0 4) (.and (.not (.eq 0 5))
      (.all (.iff (.mem 0 2) (.eq 0 1))))))))
  -- `0=Q, 1=∅, 2=P.P, 3=P.one`
  obtain ⟨Q, hQN, hQR⟩ := elemSubmodel_witness hEl (φ := φ)
    (ρ := envCons ∅ (envCons P.P (fun _ ↦ P.one)))
    (fun i ↦ by rcases i with _ | _ | _ <;> first | exact h0N | exact hPN | exact h1N)
    ⟨(normPoset P).P, hQH, by
      simp only [φ, realize_all, realize_iff, realize_mem, realize_or, realize_eq,
        realize_ex, realize_and, realize_not, envCons_zero, envCons_succ]
      intro q hqH
      change q ∈ normDom P ↔ _
      rw [mem_normDom]
      constructor
      · rintro ⟨p, hp, rfl⟩
        unfold normElem
        split_ifs with h1
        · exact .inl rfl
        · exact .inr ⟨p, hHTrans _ (hEl.1 hPN) hp, hp, h1, fun z _ ↦ ZFSet.mem_singleton⟩
      · rintro (rfl | ⟨p, hpH, hp, hne, hs⟩)
        · exact ⟨P.one, P.one_mem_P, by simp [normElem]⟩
        · refine ⟨p, hp, ?_⟩
          have hqe : q = {p} := ZFSet.ext fun z ↦ by
            by_cases hz : z ∈ heredCardLtIn M.carrier θ
            · rw [ZFSet.mem_singleton]; exact hs z hz
            · exact ⟨fun h1 ↦ (hz (hHTrans _ hqH h1)).elim,
                fun h1 ↦ (hz ((ZFSet.mem_singleton.mp h1) ▸ hpH)).elim⟩
          simp [normElem, hne, hqe]⟩
  have hQeq : Q = (normPoset P).P := ZFSet.ext fun q ↦ by
    by_cases hqH : q ∈ heredCardLtIn M.carrier θ
    · have h := (realize_all { z | z ∈ heredCardLtIn M.carrier θ } _ _).mp hQR q hqH
      simp only [realize_iff, realize_mem, realize_or, realize_eq, realize_ex, realize_and,
        realize_not, envCons_zero, envCons_succ] at h
      rw [h]
      change _ ↔ q ∈ normDom P
      rw [mem_normDom]
      constructor
      · rintro (rfl | ⟨p, hpH, hp, hne, hs⟩)
        · exact ⟨P.one, P.one_mem_P, by simp [normElem]⟩
        · refine ⟨p, hp, ?_⟩
          have hqe : q = {p} := ZFSet.ext fun z ↦ by
            by_cases hz : z ∈ heredCardLtIn M.carrier θ
            · rw [ZFSet.mem_singleton]
              have hsz := (realize_all { z | z ∈ heredCardLtIn M.carrier θ } _ _).mp hs z hz
              simpa [realize_iff, realize_mem, realize_eq, envCons_zero, envCons_succ] using hsz
            · exact ⟨fun h1 ↦ (hz (hHTrans _ hqH h1)).elim,
                fun h1 ↦ (hz ((ZFSet.mem_singleton.mp h1) ▸ hpH)).elim⟩
          simp [normElem, hne, hqe]
      · rintro ⟨p, hp, rfl⟩
        unfold normElem
        split_ifs with h1
        · exact .inl rfl
        · exact .inr ⟨p, hHTrans _ (hEl.1 hPN) hp, hp, h1, by
            simp only [realize_all, realize_iff, realize_mem, realize_eq,
              envCons_zero, envCons_succ]
            exact fun z _ ↦ ZFSet.mem_singleton⟩
    · exact ⟨fun h1 ↦ (hqH (hHTrans _ (hEl.1 hQN) h1)).elim,
        fun h1 ↦ (hqH (hHTrans _ hQH h1)).elim⟩
  exact hQeq ▸ hQN

/-- `(normPoset P).le ∈ N` whenever `N ≺ H(θ)^M` contains `P.P`, `P.le`, `P.one`. -/
theorem normPoset_le_mem_N {M : CTM.{u}}
    {θ N : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (P : ForcingPoset M.carrier) (hPN : P.P ∈ N) (hLN : P.le ∈ N) (h1N : P.one ∈ N) :
    (normPoset P).le ∈ N := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hT : IsTransitiveClass { z | z ∈ heredCardLtIn M.carrier θ } :=
    fun _ _ hu hv ↦ hHTrans _ hu hv
  have hQN := normPoset_P_mem_N hθM hθReg hωθ hEl P hPN h1N
  have h0N : (∅ : ZFSet.{u}) ∈ N := elemSubmodel_empty_mem hθM hθReg hωθ hEl ⟨P.P, hPN⟩
  have hQH := hEl.1 hQN
  have hLH := normPoset_le_mem_H hθM hθReg hωθ P (hEl.1 hPN)
  have hne_f : ∀ {q p : ZFSet.{u}}, q ∈ heredCardLtIn M.carrier θ →
      p ∈ heredCardLtIn M.carrier θ →
      (Realize { z | z ∈ heredCardLtIn M.carrier θ }
        (.or (.and (.eq 2 3) (.eq 0 1))
             (.and (.not (.eq 2 3)) (.all (.iff (.mem 0 1) (.eq 0 3)))))
        (envCons q (envCons ∅ (envCons p (fun _ ↦ P.one)))) ↔
        q = normElem P.one p) := fun {q p} hqH hpH ↦ by
    simp only [realize_or, realize_and, realize_eq, realize_not, realize_all, realize_iff,
      realize_mem, envCons_zero, envCons_succ]
    unfold normElem
    split_ifs with h1
    · simp [h1]
    · simp only [h1, false_and, false_or, not_false_eq_true, true_and]
      constructor
      · intro h; refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ heredCardLtIn M.carrier θ
        · rw [ZFSet.mem_singleton]; exact h z hz
        · exact ⟨fun h' ↦ (hz (hHTrans _ hqH h')).elim,
            fun h' ↦ (hz ((ZFSet.mem_singleton.mp h') ▸ hpH)).elim⟩
      · intro h z _; rw [h, ZFSet.mem_singleton]
  let hne_sub : ZFFormula :=
    .or (.and (.eq 2 3) (.eq 0 1))
        (.and (.not (.eq 2 3)) (.all (.iff (.mem 0 1) (.eq 0 3))))
  let φ : ZFFormula :=
    .ex (.ex (.and (isPair 1 0 2)
      (.ex (.ex (.and (.mem 1 7) (.and (.mem 0 7)
        (.and (hne_sub.reindex fun | 0 => 3 | 1 => 5 | 2 => 1 | _ => 6)
          (.and (hne_sub.reindex fun | 0 => 2 | 1 => 5 | 2 => 0 | _ => 6)
            (.ex (.and (isPair 2 1 0) (.mem 0 9)))))))))))
  -- env: `0=z, 1=∅, 2=P.one, 3=P.P, 4=P.le`
  have hprodH := prod_mem_heredCardLtIn hθM hθReg hωθ hQH hQH
  have hprodN : ZFSet.prod (normPoset P).P (normPoset P).P ∈ N := by
    obtain ⟨pr, hprN, hprR⟩ := elemSubmodel_witness hEl
      (φ := .all (.iff (.mem 0 1) (.ex (.and (.mem 0 3)
        (.ex (.and (.mem 0 4) (isPair 1 0 2)))))))
      (ρ := fun _ ↦ (normPoset P).P) (fun _ ↦ hQN)
      ⟨ZFSet.prod (normPoset P).P (normPoset P).P, hprodH, by
        simp only [realize_all, realize_iff, realize_mem, realize_ex, realize_and,
          envCons_zero, envCons_succ]
        intro z hzH
        rw [ZFSet.mem_prod]
        constructor
        · rintro ⟨a, ha, b, hb, rfl⟩
          exact ⟨a, hHTrans _ hQH ha, ha, b, hHTrans _ hQH hb, hb,
            (realize_isPair hT hzH).mpr rfl⟩
        · rintro ⟨a, _, ha, b, _, hb, he⟩
          exact ⟨a, ha, b, hb, (realize_isPair hT hzH).mp he⟩⟩
    have heq : pr = ZFSet.prod (normPoset P).P (normPoset P).P := ZFSet.ext fun z ↦ by
      by_cases hzH : z ∈ heredCardLtIn M.carrier θ
      · have h := (realize_all { z | z ∈ heredCardLtIn M.carrier θ } _ _).mp hprR z hzH
        simp only [realize_iff, realize_mem, realize_ex, realize_and,
          envCons_zero, envCons_succ] at h
        rw [h, ZFSet.mem_prod]
        constructor
        · rintro ⟨a, _, ha, b, _, hb, he⟩
          exact ⟨a, ha, b, hb, (realize_isPair hT hzH).mp he⟩
        · rintro ⟨a, ha, b, hb, rfl⟩
          exact ⟨a, hHTrans _ hQH ha, ha, b, hHTrans _ hQH hb, hb,
            (realize_isPair hT hzH).mpr rfl⟩
      · exact ⟨fun h1 ↦ (hzH (hHTrans _ (hEl.1 hprN) h1)).elim,
          fun h1 ↦ (hzH (hHTrans _ hprodH h1)).elim⟩
    exact heq ▸ hprN
  refine elemSubmodel_sep_mem hEl hHTrans (φ := φ)
    (ρ := envCons ∅ (envCons P.one (envCons P.P (fun _ ↦ P.le))))
    (fun i ↦ by rcases i with _ | _ | _ | _ <;>
      first | exact h0N | exact h1N | exact hPN | exact hLN)
    hprodN hLH (normPoset P).le_subset fun z hz ↦ ?_
  obtain ⟨q₁, hq₁, q₂, hq₂, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨p₁, hp₁, rfl⟩ := mem_normDom.mp hq₁
  obtain ⟨p₂, hp₂, rfl⟩ := mem_normDom.mp hq₂
  have hzH := hHTrans _ hprodH hz
  have hq₁H := hHTrans _ hQH hq₁
  have hq₂H := hHTrans _ hQH hq₂
  have hp₁H := hHTrans _ (hEl.1 hPN) hp₁
  have hp₂H := hHTrans _ (hEl.1 hPN) hp₂
  have hle_iff := normPoset_le hp₁ hp₂
  unfold ForcingPoset.Le at hle_iff
  rw [hle_iff]
  simp only [φ, realize_ex, realize_and, realize_mem, envCons_zero, envCons_succ]
  constructor
  · intro hle
    refine ⟨normElem P.one p₁, hq₁H, normElem P.one p₂, hq₂H, (realize_isPair hT hzH).mpr rfl,
      p₁, hp₁H, p₂, hp₂H, hp₁, hp₂, ?_, ?_, ZFSet.pair p₁ p₂,
      pair_mem_heredCardLtIn hθM hθReg hωθ hp₁H hp₂H,
      (realize_isPair hT (pair_mem_heredCardLtIn hθM hθReg hωθ hp₁H hp₂H)).mpr rfl, hle⟩
    · rw [realize_reindex]; exact (hne_f hq₁H hp₁H).mpr rfl
    · rw [realize_reindex]; exact (hne_f hq₂H hp₂H).mpr rfl
  · rintro ⟨a, _, b, _, hab, p₁', hp₁'H, p₂', hp₂'H, _, _, h1, h2, pr, hprH, hpr, hle⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((realize_isPair hT hzH).mp hab)
    rw [realize_reindex] at h1 h2
    have e1 := normElem_inj ((hne_f hq₁H hp₁'H).mp h1)
    have e2 := normElem_inj ((hne_f hq₂H hp₂'H).mp h2)
    have hpreq : pr = ZFSet.pair p₁' p₂' := (realize_isPair hT hprH).mp hpr
    rw [hpreq, ← e1, ← e2] at hle
    exact hle

/-- `normElem one p ∈ N` whenever `N ≺ H(θ)^M` contains `one` and `p`. -/
theorem normElem_mem_N {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N one p : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (_h1N : one ∈ N) (hpN : p ∈ N) :
    normElem one p ∈ N := by
  unfold normElem
  split_ifs
  · exact elemSubmodel_empty_mem hθM hθReg hωθ hEl ⟨p, hpN⟩
  · have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
    have hsH := singleton_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 hpN)
    obtain ⟨y, hyN, hyR⟩ := elemSubmodel_witness hEl
      (φ := .all (.iff (.mem 0 1) (.eq 0 2))) (ρ := fun _ ↦ p) (fun _ ↦ hpN)
      ⟨{p}, hsH, by simp [realize_all, realize_iff, realize_mem, realize_eq, ZFSet.mem_singleton]⟩
    have heq : y = {p} := ZFSet.ext fun z ↦ by
      by_cases hz : z ∈ heredCardLtIn M θ
      · have h := (realize_all { z | z ∈ heredCardLtIn M θ } _ _).mp hyR z hz
        simpa [realize_iff, realize_mem, realize_eq, ZFSet.mem_singleton] using h
      · exact ⟨fun h ↦ (hz (hHTrans _ (hEl.1 hyN) h)).elim,
          fun h ↦ (hz ((ZFSet.mem_singleton.mp h) ▸ hEl.1 hpN)).elim⟩
    exact heq ▸ hyN

/-! ### 3. `FromAbove`, monotonicity in the level, and `D0F.fromAboveD0` -/

/-- Agreement of a tree region `R` with its section at level `γ` for all levels
`β ≥ γ` (unlike `From`, `FromAbove` is genuinely monotone in `γ`). -/
def FromAbove (Ω π R γ : ZFSet.{u}) : Prop :=
  ∀ β ∈ Ω, γ ⊆ β → ∀ l ∈ ZFSet.omega.{u},
    ZFSet.pair β l ∈ R ↔ ZFSet.pair γ (down π β γ l) ∈ R

/-- Every `From` witness yields a `FromAbove` witness at the same level. -/
theorem fromAbove_of_from {Ω π R α : ZFSet.{u}}
    (hfrom : CaptureBranch.From Ω π R α) : FromAbove Ω π R α :=
  fun β hβ hαβ l hl ↦ by rw [hfrom β hβ l hl]; simp [hαβ]

/-- `FromAbove` is upward monotone in the level `γ`. -/
theorem fromAbove_mono_level {W : Set ZFSet.{u}} [TransitiveModel W]
    {Ω π R α γ : ZFSet.{u}} (hL : Levels W Ω π)
    (hα : α ∈ Ω) (hγ : γ ∈ Ω) (hle : α ⊆ γ)
    (hfrom : FromAbove Ω π R α) : FromAbove Ω π R γ := by
  intro β hβ hγβ l hl
  have hcomp := hL.comp β hβ γ hγ α hα hle hγβ l hl
  have h1 := hfrom β hβ (hle.trans hγβ) l hl
  have h2 := hfrom γ hγ hle (down π β γ l) (apply_mem_codomain (hL.func β hβ γ hγ hγβ) hl)
  exact h1.trans (hcomp ▸ h2.symm)

/-- `D0F` formula for `FromAbove (ρ 0) (ρ 1) (ρ 2) (ρ 3)` (with `ρ 4 = ω`). -/
def D0F.fromAboveD0 : D0F :=
  -- ∀ β ∈ Ω (0=β, 1=Ω, 2=π, 3=R, 4=γ, 5=ω)
  D0F.ball 0
    (D0F.imp (D0F.ball 4 (D0F.mem 0 1))
      (D0F.ball 5
        -- `0=l, 1=β, 2=Ω, 3=π, 4=R, 5=γ, 6=ω`
        (D0F.iff (D0F.pairMem 4 1 0)
          (D0F.bex 6
            ((D0F.downRel.reindex fun | 0 => 4 | 1 => 2 | 2 => 6 | 3 => 1 | _ => 0).and
              (D0F.pairMem 5 6 0))))))

/-- Exact semantic equivalence between `D0F.fromAboveD0` and `FromAbove`. -/
theorem D0F.eval_fromAboveD0 {W : Set ZFSet.{u}} [TransitiveModel W]
    {Ω π R γ : ZFSet.{u}} (hL : Levels W Ω π) (hγ : γ ∈ Ω) :
    D0F.fromAboveD0.eval
      (envCons Ω (envCons π (envCons R (envCons γ (fun _ ↦ ZFSet.omega.{u}))))) ↔
      FromAbove Ω π R γ := by
  simp only [D0F.fromAboveD0, D0F.eval_ball, D0F.eval_imp, D0F.eval_iff, D0F.eval_pairMem,
    D0F.eval, D0F.eval_reindex, D0F.eval_downRel, envCons_zero, envCons_succ]
  refine forall₂_congr fun β hβ ↦ imp_congr_right fun hγβ ↦ forall₂_congr fun l hl ↦ ?_
  have hf := hL.func β hβ γ hγ hγβ
  have hfn := isFunction_of_isFunc hf
  have hdown_mem : ∀ k, (∃ g, ZFSet.pair (ZFSet.pair β γ) g ∈ π ∧ ZFSet.pair l k ∈ g) ↔
      ZFSet.pair l k ∈ apply π (ZFSet.pair β γ) := fun k ↦ by
    rw [apply, ZFSet.mem_sUnion]
    exact ⟨fun ⟨g, hp, hlk⟩ ↦ ⟨g, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, hp⟩, hp⟩, hlk⟩,
      fun ⟨g, hg, hlk⟩ ↦ ⟨g, (ZFSet.mem_sep.mp hg).2, hlk⟩⟩
  have hren : ∀ k,
      (envCons k (envCons l (envCons β (envCons Ω (envCons π (envCons R (envCons γ
        (fun _ ↦ ZFSet.omega.{u})))))))) ∘
        (fun | 0 => 4 | 1 => 2 | 2 => 6 | 3 => 1 | _ => 0) =
      envCons π (envCons β (envCons γ (envCons l (fun _ ↦ k)))) := fun _ ↦ by
    funext i; rcases i with _ | _ | _ | _ | _ <;> rfl
  refine iff_congr Iff.rfl ?_
  constructor
  · rintro ⟨k, -, hrel, hkR⟩
    rw [hren k] at hrel
    have hkeq : down π β γ l = k := apply_eq_of_mem hfn ((hdown_mem k).mp hrel)
    rwa [hkeq]
  · intro hR
    have hdk : down π β γ l ∈ ZFSet.omega.{u} := apply_mem_codomain hf hl
    refine ⟨down π β γ l, hdk, ?_, hR⟩
    rw [hren (down π β γ l)]
    exact (hdown_mem (down π β γ l)).mpr (pair_apply_mem hfn (by
      obtain ⟨y, hy, _⟩ := hf.2 l hl; exact mem_dom.mpr ⟨y, hy⟩))

end TopologyByExample.Forcing.CaptureWideModels
