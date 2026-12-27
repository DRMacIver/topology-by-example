/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Submodels.Elementary

/-!
# Check names in `H(θ)`

For a regular uncountable cardinal `θ`, transitive closures and canonical names of sets in `H(θ)`
lie in `H(θ)`, and being the canonical name of a set is expressed by a formula over `H(θ)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

section ForcingAbsolutenessHTheta

/-- If `x ∈ H(θ)^M` (`θ` cardinal), then `tc x ∈ H(θ)^M`. -/
theorem tc_mem_heredCardLtIn {θ x : ZFSet.{u}} (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    (hx : x ∈ heredCardLtIn M θ) : tc x ∈ heredCardLtIn M θ := by
  obtain ⟨hxM, κ, hκθ, hinj⟩ := (mem_heredCardLtIn hθM hθCard).mp hx
  have htcEq : tc (tc x) = tc x := ZFSet.ext fun z =>
    ⟨fun hz => tc_subset_of_isTransitive (fun _ h => h) (isTransitive_tc x) hz,
     fun hz => subset_tc (tc x) hz⟩
  refine (mem_heredCardLtIn hθM hθCard).mpr ⟨tc_mem hxM, κ, hκθ, ?_⟩
  rw [htcEq]; exact hinj

/-- Check names stay in `H(θ)^M` for regular uncountable `θ ∈ M`. -/
theorem check_mem_heredCardLtIn {θ one x : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hone : one ∈ heredCardLtIn M θ) (hx : x ∈ heredCardLtIn M θ) :
    check one x ∈ heredCardLtIn M θ := by
  have hTrans := TransitiveModel.trans (M := M)
  have honeM := ((mem_heredCardLtIn hθM hθReg.1).mp hone).1
  induction x using ZFSet.inductionOn with
  | h x ih =>
    obtain ⟨hxM, κ, hκθ, htcInj⟩ := (mem_heredCardLtIn hθM hθReg.1).mp hx
    have hckM : check one x ∈ M := check_mem honeM hxM
    have hSubH : check one x ⊆ heredCardLtIn M θ := by
      intro z hz
      obtain ⟨y, hyx, rfl⟩ := mem_check.mp hz
      exact pair_mem_heredCardLtIn hθM hθReg hWθ
        (ih y hyx (heredCardLtIn_isTransitive hθM hθReg.1 x hx hyx)) hone
    -- Surjection `x ↠ check one x` (`y ↦ pair (check one y) one`) gives `|check one x| ≤ |x| < θ`.
    have hCkDef := definable2_check (M := M) honeM
    let f := ZFSet.sep (fun p => ∃ y ∈ x, ∃ c ∈ M, c = check one y ∧
        p = ZFSet.pair y (ZFSet.pair c one)) (ZFSet.prod x (check one x))
    have hfM : f ∈ M := by
      have hP : Definable1 M (fun p => ∃ y ∈ x, ∃ c ∈ M, c = check one y ∧
          ∃ u ∈ M, u = ZFSet.pair c one ∧ p = ZFSet.pair y u) :=
        (DefinablePred.bex_const hTrans hxM
          (DefinablePred.ex
            ((hCkDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
              (DefinablePred.ex
                (((Delta0Pred.isPair hTrans TransitiveModel.nonempty 2 0 1).spec
                    honeM).toDefinable.and
                  (Delta0Pred.isPair hTrans TransitiveModel.nonempty 2 0 3).toDefinable))))).of_iff
          fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
      have hP' : Definable1 M (fun p => ∃ y ∈ x, ∃ c ∈ M, c = check one y ∧
          p = ZFSet.pair y (ZFSet.pair c one)) :=
        hP.of_iff fun ρ _ => exists_congr fun y => and_congr_right fun hy =>
          exists_congr fun c => and_congr_right fun hcM => and_congr_right fun _ =>
          ⟨fun ⟨u, _, hu, hp⟩ => hu ▸ hp,
           fun hp => ⟨ZFSet.pair c one, TransitiveModel.pair_mem hcM honeM, rfl, hp⟩⟩
      exact TransitiveModel.sep_mem_of_definable hP' (TransitiveModel.prod_mem hxM hckM)
    have hSurj : HasSurjectionIn M x (check one x) := by
      refine ⟨f, hfM, ⟨ZFSet.sep_subset, fun y hy => ?_⟩, fun z hz => ?_⟩
      · have hyM := hTrans hxM hy
        refine ⟨ZFSet.pair (check one y) one, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hy, mem_check.mpr ⟨y, hy, rfl⟩⟩,
            y, hy, check one y, check_mem honeM hyM, rfl, rfl⟩, fun z' hz' => ?_⟩
        obtain ⟨_, y', _, _, _, rfl, hp⟩ := ZFSet.mem_sep.mp hz'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        rfl
      · obtain ⟨y, hyx, rfl⟩ := mem_check.mp hz
        exact ⟨y, hyx, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hyx, hz⟩, y, hyx, check one y,
            check_mem honeM (hTrans hxM hyx), rfl, rfl⟩⟩
    have hckInj : HasInjectionIn M (check one x) κ :=
      hasInjectionIn_trans hckM hxM (hTrans hθM hκθ)
        (hasInjectionIn_of_hasSurjectionIn hckM hxM hSurj)
        (hasInjectionIn_trans hxM (tc_mem hxM) (hTrans hθM hκθ)
          (hasInjectionIn_of_subset hxM (subset_tc x)) htcInj)
    exact mem_heredCardLtIn_of_subset hθM hθReg hWθ hckM hSubH ⟨κ, hκθ, hckInj⟩

/-- `Δ₀` witness predicate for a check-name approximation function `f` with parameter `one`. -/
def IsCheckApprox (one f : ZFSet.{u}) : Prop :=
  IsFunction f ∧ (dom f).IsTransitive ∧
  ∀ z ∈ dom f, ∀ w ∈ ran f, ZFSet.pair z w ∈ f →
    (∀ u ∈ w, ∃ a ∈ z, ∃ v ∈ ran f, ZFSet.pair a v ∈ f ∧ u = ZFSet.pair v one) ∧
    (∀ a ∈ z, ∃ v ∈ ran f, ZFSet.pair a v ∈ f ∧ ZFSet.pair v one ∈ w)

theorem IsCheckApprox.apply_eq {one f : ZFSet.{u}} (hf : IsCheckApprox one f)
    {x : ZFSet.{u}} (hx : x ∈ dom f) : apply f x = check one x := by
  induction x using ZFSet.inductionOn with
  | h x ih =>
    have hpx : ZFSet.pair x (apply f x) ∈ f := pair_apply_mem hf.1 hx
    obtain ⟨hfwd, hbwd⟩ := hf.2.2 x hx (apply f x) (mem_ran.mpr ⟨x, hpx⟩) hpx
    ext u
    rw [mem_check]
    constructor
    · intro hu
      obtain ⟨a, hax, v, _, hav, rfl⟩ := hfwd u hu
      have hveq : v = check one a :=
        (apply_eq_of_mem hf.1 hav).symm.trans (ih a hax (hf.2.1 x hx hax))
      exact ⟨a, hax, hveq ▸ rfl⟩
    · rintro ⟨a, hax, rfl⟩
      obtain ⟨v, _, hav, hvo⟩ := hbwd a hax
      have hveq : v = check one a :=
        (apply_eq_of_mem hf.1 hav).symm.trans (ih a hax (hf.2.1 x hx hax))
      exact hveq ▸ hvo

theorem pureDelta0_isCheckApprox (oneIdx fIdx : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsCheckApprox (ρ oneIdx) (ρ fIdx)) := by
  have hDomTrans : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => (dom (ρ fIdx)).IsTransitive) :=
    (PureDelta0.ball_dom fIdx (PureDelta0.ball 0 (PureDelta0.mem_dom 0 (fIdx + 2)))).of_iff
      fun _ => Iff.rfl
  have hStep : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ z ∈ dom (ρ fIdx), ∀ w ∈ ran (ρ fIdx), ZFSet.pair z w ∈ ρ fIdx →
        (∀ u ∈ w, ∃ a ∈ z, ∃ v ∈ ran (ρ fIdx),
          ZFSet.pair a v ∈ ρ fIdx ∧ u = ZFSet.pair v (ρ oneIdx)) ∧
        (∀ a ∈ z, ∃ v ∈ ran (ρ fIdx),
          ZFSet.pair a v ∈ ρ fIdx ∧ ZFSet.pair v (ρ oneIdx) ∈ w)) :=
    PureDelta0.ball_dom fIdx (PureDelta0.ball_ran (fIdx + 1)
      ((PureDelta0.pair_mem 1 0 (fIdx + 2)).imp
        ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.bex_ran (fIdx + 4)
            ((PureDelta0.pair_mem 1 0 (fIdx + 5)).and
              (PureDelta0.isPair 0 (oneIdx + 5) 2))))).and
         (PureDelta0.ball 1 (PureDelta0.bex_ran (fIdx + 3)
            ((PureDelta0.pair_mem 1 0 (fIdx + 4)).and
              (PureDelta0.pair_mem 0 (oneIdx + 4) 2)))))))
  exact ((pureDelta0_isFunction fIdx).and (hDomTrans.and hStep)).of_iff fun _ => Iff.rfl

/-- `y = check one x` is expressed by a `PureFormula` absolute to `H(θ)^M`. -/
theorem pureFormula_isCheck :
    PureFormula (fun T ρ => ∃ f ∈ T, IsCheckApprox (ρ 0) f ∧
      ρ 1 ∈ dom f ∧ ZFSet.pair (ρ 1) (ρ 2) ∈ f) :=
  ((pureDelta0_isCheckApprox 1 0).and
    ((PureDelta0.mem_dom 2 0).and (PureDelta0.pair_mem 2 3 0))).toPureFormula.ex

theorem exists_checkApprox_mem_heredCardLtIn {θ one x : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hone : one ∈ heredCardLtIn M θ) (hx : x ∈ heredCardLtIn M θ) :
    ∃ f ∈ heredCardLtIn M θ, IsCheckApprox one f ∧ x ∈ dom f ∧ ZFSet.pair x (check one x) ∈ f := by
  have hTrans := TransitiveModel.trans (M := M)
  have honeM := ((mem_heredCardLtIn hθM hθReg.1).mp hone).1
  have hxM := ((mem_heredCardLtIn hθM hθReg.1).mp hx).1
  let D := insert x (tc x)
  have hDH : D ∈ heredCardLtIn M θ :=
    insert_mem_heredCardLtIn hθM hθReg hWθ hx (tc_mem_heredCardLtIn hθM hθReg.1 hx)
  have hDM : D ∈ M := TransitiveModel.insert_mem hxM (tc_mem hxM)
  have hDTrans : D.IsTransitive := fun z hz w hwz => by
    rcases ZFSet.mem_insert_iff.mp hz with hzx | hztc
    · exact ZFSet.mem_insert_of_mem _ (subset_tc x (hzx ▸ hwz))
    · exact ZFSet.mem_insert_of_mem _ (isTransitive_tc x z hztc hwz)
  -- Build `f = { pair z (check one z) | z ∈ D } ∈ M` via Replacement!
  have hCkDef := definable2_check (M := M) honeM
  have hPairDef : Definable2 M (fun z p => p = ZFSet.pair z (check one z)) := by
    have h1 : DefinablePred M (fun ρ =>
        ∃ c ∈ M, c = check one (ρ 0) ∧ ρ 1 = ZFSet.pair (ρ 0) c) :=
      DefinablePred.ex ((hCkDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        (Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).toDefinable)
    exact h1.of_iff fun ρ hρ =>
      ⟨fun ⟨c, _, hc, hp⟩ => by dsimp only; rw [hp, hc],
       fun hp => ⟨check one (ρ 0), check_mem honeM (hρ 0), rfl, hp⟩⟩
  obtain ⟨f, hfM, hfMem⟩ := TransitiveModel.replacement_of_definable hPairDef hDM fun z hz =>
    ⟨ZFSet.pair z (check one z),
      ⟨TransitiveModel.pair_mem (hTrans hDM hz) (check_mem honeM (hTrans hDM hz)), rfl⟩,
      fun _ ⟨_, h⟩ => h⟩
  have hfSubH : f ⊆ heredCardLtIn M θ := fun p hp => by
    obtain ⟨_, z, hzD, rfl⟩ := (hfMem p).mp hp
    have hzH : z ∈ heredCardLtIn M θ := heredCardLtIn_isTransitive hθM hθReg.1 D hDH hzD
    exact pair_mem_heredCardLtIn hθM hθReg hWθ hzH
      (check_mem_heredCardLtIn hθM hθReg hWθ hone hzH)
  -- `|f| ≤ |D| < θ`, so `f ∈ H(θ)`!
  obtain ⟨_, κ, hκθ, hDInj⟩ := (mem_heredCardLtIn hθM hθReg.1).mp hDH
  have hfInjD : HasInjectionIn M f D := by
    let g := ZFSet.sep (fun pr => ∃ z ∈ D, ∃ p ∈ f, p = ZFSet.pair z (check one z) ∧
        pr = ZFSet.pair p z) (ZFSet.prod f D)
    have hgM : g ∈ M := by
      have hP : Definable1 M (fun pr => ∃ z ∈ D, ∃ p ∈ f, p = ZFSet.pair z (check one z) ∧
          pr = ZFSet.pair p z) :=
        (DefinablePred.bex_const hTrans hDM
          (DefinablePred.bex_const hTrans hfM
            ((hPairDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
              (Delta0Pred.isPair hTrans TransitiveModel.nonempty 0 1 2).toDefinable))).of_iff
          fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hfM hDM)
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun p₁ _ p₂ _ z _ h1 h2 => ?_⟩
    · obtain ⟨_, z, hzD, rfl⟩ := (hfMem p).mp hp
      refine ⟨z, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hzD⟩, z, hzD, _, hp, rfl, rfl⟩,
        fun z' hz' => ?_⟩
      obtain ⟨_, z'', _, _, _, hp1, hp2⟩ := ZFSet.mem_sep.mp hz'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      exact (ZFSet.pair_inj.mp hp1).1.symm
    · obtain ⟨_, z₁, _, _, _, hp₁, hpr₁⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, z₂, _, _, _, hp₂, hpr₂⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr₁
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr₂
      rw [hp₁, hp₂]
  have hfH : f ∈ heredCardLtIn M θ :=
    mem_heredCardLtIn_of_subset hθM hθReg hWθ hfM hfSubH
      ⟨κ, hκθ, hasInjectionIn_trans hfM hDM (hTrans hθM hκθ) hfInjD
        (hasInjectionIn_trans hDM (tc_mem hDM) (hTrans hθM hκθ)
          (hasInjectionIn_of_subset hDM (subset_tc D)) hDInj)⟩
  have hDomF : dom f = D := by
    ext z; rw [mem_dom]
    constructor
    · rintro ⟨w, hzw⟩
      obtain ⟨_, z', hz'D, hp⟩ := (hfMem _).mp hzw
      exact (ZFSet.pair_inj.mp hp).1 ▸ hz'D
    · intro hzD
      exact ⟨check one z, (hfMem _).mpr
        ⟨TransitiveModel.pair_mem (hTrans hDM hzD) (check_mem honeM (hTrans hDM hzD)),
          z, hzD, rfl⟩⟩
  have hfFunc : IsFunction f := by
    refine ⟨fun p hp => ?_, fun z w₁ w₂ h1 h2 => ?_⟩
    · obtain ⟨_, z, _, rfl⟩ := (hfMem p).mp hp; exact ⟨z, check one z, rfl⟩
    · obtain ⟨_, z₁, _, hp1⟩ := (hfMem _).mp h1
      obtain ⟨_, z₂, _, hp2⟩ := (hfMem _).mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      rfl
  have hfApprox : IsCheckApprox one f := by
    refine ⟨hfFunc, hDomF ▸ hDTrans, fun z hz w _ hzw => ?_⟩
    obtain ⟨_, z', hz'D, hp⟩ := (hfMem _).mp hzw
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    refine ⟨fun u hu => ?_, fun a haz => ?_⟩
    · obtain ⟨a, haz, rfl⟩ := mem_check.mp hu
      have haD : a ∈ D := hDTrans z hz'D haz
      have hpa : ZFSet.pair a (check one a) ∈ f := (hfMem _).mpr
        ⟨TransitiveModel.pair_mem (hTrans hDM haD) (check_mem honeM (hTrans hDM haD)),
          a, haD, rfl⟩
      exact ⟨a, haz, check one a, mem_ran.mpr ⟨a, hpa⟩, hpa, rfl⟩
    · have haD : a ∈ D := hDTrans z hz'D haz
      have hpa : ZFSet.pair a (check one a) ∈ f := (hfMem _).mpr
        ⟨TransitiveModel.pair_mem (hTrans hDM haD) (check_mem honeM (hTrans hDM haD)),
          a, haD, rfl⟩
      exact ⟨check one a, mem_ran.mpr ⟨a, hpa⟩, hpa, mem_check.mpr ⟨a, haz, rfl⟩⟩
  exact ⟨f, hfH, hfApprox, hDomF ▸ ZFSet.mem_insert _ _, (hfMem _).mpr
    ⟨TransitiveModel.pair_mem hxM (check_mem honeM hxM), x, ZFSet.mem_insert _ _, rfl⟩⟩

end ForcingAbsolutenessHTheta

end TopologyByExample.Forcing
