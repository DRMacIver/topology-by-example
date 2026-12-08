/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.HTheta
public import TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals

/-!
# Proper Forcing, Axiom A, and Preservation of `ω₁`

This file develops the core theory of proper forcing inside any transitive model
`[TransitiveModel M]` (and over countable transitive models `M : CTM`):

1. **Absoluteness of Check Names and Forcing to `H(θ)^M`**:
   whenever `θ ∈ M` is a regular uncountable cardinal with `𝒫^M(poset.P) ∈ H(θ)^M`, the predicates
   `y = check one x`, `op = opairName one σ τ`, `ForcesEq poset p a b`, and
   `ForcesMem poset p σ τ` are expressed by parameter-free first-order formulas (`PureFormula`)
   absolute between `H(θ)^M` and `M`, yielding reflection of ordinal-name deciding dense sets
   (`elemSubmodel_decides_ordinal_name_mem`, `elemSubmodel_decides_fun_value_mem`).
2. **Core Definitions**:
   - `IsPredenseBelow poset A q`: every `r ≤ q` is compatible with some `a ∈ A`.
   - `IsNGenericIn M poset N q`: `q ∈ poset.P` and for every dense `D ∈ N` (`D ⊆ poset.P`),
     `D ∩ N` is predense below `q`.
   - `IsProperIn M poset`: for every regular cardinal `θ ∈ M` with `ω₁^M ∈ θ` and
     `𝒫^M(poset.P) ∈ H(θ)^M`, every countable `N ≺ H(θ)^M` with `poset.P, poset.le ∈ N`, and
     every `p ∈ poset.P ∩ N`, there exists an `(N, poset)`-generic `q ≤ p`.
   - `IsAxiomAWitnessIn` and `IsAxiomAIn`: Baumgartner's Axiom A.
3. **The Four Flagship Theorems of Proper Forcing**:
   - `isProperIn_of_hasCCC`: every ccc forcing poset is proper.
   - `isProperIn_of_isCountablyClosed`: every countably closed forcing poset is proper.
   - `isProperIn_of_isAxiomA`: every Axiom A forcing poset is proper.
   - `proper_preserves_aleph1`: proper forcing preserves `ω₁^M`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ## Section 1: Absoluteness of `check`, `opairName`, `ForcesEq`, and `ForcesMem` to `H(θ)^M` -/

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

theorem pureDelta0_isFunction (fIdx : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsFunction (ρ fIdx)) := by
  have h1 : PureDelta0 (fun ρ => ∀ p ∈ ρ fIdx, ∃ a b, p = ZFSet.pair a b ∧ b = b) :=
    PureDelta0.ball fIdx (PureDelta0.bex_pair 0 (PureDelta0.eq 0 0))
  have h2 : PureDelta0 (fun ρ => ∀ p₁ ∈ ρ fIdx, ∀ p₂ ∈ ρ fIdx,
      ∀ a₁ b₁, p₁ = ZFSet.pair a₁ b₁ → ∀ a₂ b₂, p₂ = ZFSet.pair a₂ b₂ → a₁ = a₂ → b₁ = b₂) :=
    PureDelta0.ball fIdx (PureDelta0.ball (fIdx + 1)
      (PureDelta0.ball_pair 1 (PureDelta0.ball_pair 2
        ((PureDelta0.eq 3 1).imp (PureDelta0.eq 2 0)))))
  refine (h1.and h2).of_iff fun ρ => ?_
  constructor
  · rintro ⟨hp, hu⟩
    refine ⟨fun p h => let ⟨a, b, hab, _⟩ := hp p h; ⟨a, b, hab⟩, fun a b₁ b₂ h1 h2 => ?_⟩
    exact hu _ h1 _ h2 a b₁ rfl a b₂ rfl rfl
  · rintro ⟨hp, hu⟩
    refine ⟨fun p h => let ⟨a, b, hab⟩ := hp p h; ⟨a, b, hab, rfl⟩,
      fun p₁ h1 p₂ h2 a₁ b₁ heq1 a₂ b₂ heq2 ha => ?_⟩
    subst heq1; subst heq2; subst ha; exact hu a₁ b₁ b₂ h1 h2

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

/-- `op = opairName one σ τ` is `PureDelta0`! -/
theorem pureDelta0_isOpairName (oneIdx σIdx τIdx opIdx : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ opIdx = opairName (ρ oneIdx) (ρ σIdx) (ρ τIdx)) := by
  have hUpairName (o a b u : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ u = upairName (ρ o) (ρ a) (ρ b)) :=
    ((PureDelta0.ball u
        ((PureDelta0.isPair (a + 1) (o + 1) 0).or (PureDelta0.isPair (b + 1) (o + 1) 0))).and
      ((PureDelta0.pair_mem a o u).and (PureDelta0.pair_mem b o u))).of_iff fun ρ => by
      unfold upairName
      constructor
      · rintro ⟨h1, h2, h3⟩; ext z; rw [ZFSet.mem_pair]
        exact ⟨h1 z, fun h => h.elim (fun h => h ▸ h2) (fun h => h ▸ h3)⟩
      · intro heq; rw [heq]
        exact ⟨fun z hz => ZFSet.mem_pair.mp hz, ZFSet.mem_pair.mpr (Or.inl rfl),
          ZFSet.mem_pair.mpr (Or.inr rfl)⟩
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ u₁ ∈ dom (ρ opIdx), ∃ u₂ ∈ dom (ρ opIdx),
        u₁ = upairName (ρ oneIdx) (ρ σIdx) (ρ σIdx) ∧
        u₂ = upairName (ρ oneIdx) (ρ σIdx) (ρ τIdx) ∧
        ρ opIdx = upairName (ρ oneIdx) u₁ u₂) :=
    PureDelta0.bex_dom opIdx (PureDelta0.bex_dom (opIdx + 1)
      ((hUpairName (oneIdx + 2) (σIdx + 2) (σIdx + 2) 1).and
        ((hUpairName (oneIdx + 2) (σIdx + 2) (τIdx + 2) 0).and
          (hUpairName (oneIdx + 2) 1 0 (opIdx + 2)))))
  refine hRaw.of_iff fun ρ => ?_
  unfold opairName
  constructor
  · rintro ⟨u₁, _, u₂, _, rfl, rfl, h⟩; exact h
  · intro heq
    refine ⟨upairName (ρ oneIdx) (ρ σIdx) (ρ σIdx), ?_,
      upairName (ρ oneIdx) (ρ σIdx) (ρ τIdx), ?_, rfl, rfl, heq⟩
    · exact mem_dom.mpr ⟨ρ oneIdx, heq ▸ ZFSet.mem_pair.mpr (Or.inl rfl)⟩
    · exact mem_dom.mpr ⟨ρ oneIdx, heq ▸ ZFSet.mem_pair.mpr (Or.inr rfl)⟩

/-- `PureDelta0` characterization of `ForcesEqStep` (parametric in `P, le`). -/
theorem pureDelta0_forcesEqStep :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=F, 1=a, 2=b, 3=p, 4=P, 5=le`
      ρ 3 ∈ ρ 4 ∧
      (∀ π s, ZFSet.pair π s ∈ ρ 1 → s ∈ ρ 4 →
        ∀ q ∈ ρ 4, ZFSet.pair q (ρ 3) ∈ ρ 5 → ZFSet.pair q s ∈ ρ 5 →
          ∃ r ∈ ρ 4, ZFSet.pair r q ∈ ρ 5 ∧
            ∃ η t, ZFSet.pair η t ∈ ρ 2 ∧ t ∈ ρ 4 ∧ ZFSet.pair r t ∈ ρ 5 ∧
              ∃ w ∈ ran (ρ 0), ZFSet.pair (ZFSet.pair π η) w ∈ ρ 0 ∧ r ∈ w) ∧
      (∀ η t, ZFSet.pair η t ∈ ρ 2 → t ∈ ρ 4 →
        ∀ q ∈ ρ 4, ZFSet.pair q (ρ 3) ∈ ρ 5 → ZFSet.pair q t ∈ ρ 5 →
          ∃ r ∈ ρ 4, ZFSet.pair r q ∈ ρ 5 ∧
            ∃ π s, ZFSet.pair π s ∈ ρ 1 ∧ s ∈ ρ 4 ∧ ZFSet.pair r s ∈ ρ 5 ∧
              ∃ w ∈ ran (ρ 0), ZFSet.pair (ZFSet.pair π η) w ∈ ρ 0 ∧ r ∈ w)) := by
  have hPairInF (aIdx bIdx wIdx fIdx : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ aIdx) (ρ bIdx)) (ρ wIdx) ∈ ρ fIdx) :=
    (PureDelta0.bex_pair_mem fIdx
      ((PureDelta0.isPair (aIdx + 2) (bIdx + 2) 1).and (PureDelta0.eq 0 (wIdx + 2)))).of_iff
      fun ρ =>
        ⟨fun ⟨u, v, huv, hu, hv⟩ => by
          simp only [envCons_zero, envCons_succ] at hu hv; rw [hu, hv] at huv; exact huv,
         fun h => ⟨ZFSet.pair (ρ aIdx) (ρ bIdx), ρ wIdx, h, rfl, rfl⟩⟩
  -- Half 1: `ball_pair_mem 1` (`0=s, 1=π, 2=F, 3=a, 4=b, 5=p, 6=P, 7=le`)
  -- `ball 6` (`0=q, 1=s, 2=π, 3=F, 4=a, 5=b, 6=p, 7=P, 8=le`)
  -- `bex 7` (`0=r, 1=q, 2=s, 3=π, 4=F, 5=a, 6=b, 7=p, 8=P, 9=le`)
  -- `bex_pair_mem 6` (`0=t, 1=η, 2=r, 3=q, 4=s, 5=π, 6=F, 7=a, 8=b, 9=p, 10=P, 11=le`)
  -- `bex_ran 6` (`0=w, 1=t, 2=η, 3=r, 4=q, 5=s, 6=π, 7=F, 8=a, 9=b, 10=p, 11=P, 12=le`)
  have h1 := PureDelta0.ball_pair_mem 1 ((PureDelta0.mem 0 6).imp
    (PureDelta0.ball 6 ((PureDelta0.pair_mem 0 6 8).imp ((PureDelta0.pair_mem 0 1 8).imp
      (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 1 9).and
        (PureDelta0.bex_pair_mem 6 ((PureDelta0.mem 0 10).and ((PureDelta0.pair_mem 2 0 11).and
          (PureDelta0.bex_ran 6 ((hPairInF 6 2 0 7).and (PureDelta0.mem 3 0))))))))))))
  -- Half 2: `ball_pair_mem 2` (`0=t, 1=η, 2=F, 3=a, 4=b, 5=p, 6=P, 7=le`)
  -- `bex_pair_mem 5` (`0=s, 1=π, 2=r, 3=q, 4=t, 5=η, 6=F, 7=a, 8=b, 9=p, 10=P, 11=le`)
  -- `bex_ran 6` (`0=w, 1=s, 2=π, 3=r, 4=q, 5=t, 6=η, 7=F, 8=a, 9=b, 10=p, 11=P, 12=le`)
  have h2 := PureDelta0.ball_pair_mem 2 ((PureDelta0.mem 0 6).imp
    (PureDelta0.ball 6 ((PureDelta0.pair_mem 0 6 8).imp ((PureDelta0.pair_mem 0 1 8).imp
      (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 1 9).and
        (PureDelta0.bex_pair_mem 5 ((PureDelta0.mem 0 10).and ((PureDelta0.pair_mem 2 0 11).and
          (PureDelta0.bex_ran 6 ((hPairInF 2 6 0 7).and (PureDelta0.mem 3 0))))))))))))
  exact (PureDelta0.mem 3 4).and (h1.and h2)

/-- `IsForcesEqApprox` (parametric in `P, le`) is `PureDelta0`! -/
theorem pureDelta0_isForcesEqApprox :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=F, 1=P, 2=le`
      IsFunction (ρ 0) ∧
      (∀ z ∈ dom (ρ 0), ∃ a b, z = ZFSet.pair a b) ∧
      (∀ z ∈ dom (ρ 0), ∀ a b, z = ZFSet.pair a b →
        (∀ π ∈ dom a, ∀ η ∈ dom b, ZFSet.pair π η ∈ dom (ρ 0)) ∧
        ∀ w ∈ ran (ρ 0), ZFSet.pair z w ∈ ρ 0 →
          (∀ p ∈ w, p ∈ ρ 1 ∧
            (∀ π s, ZFSet.pair π s ∈ a → s ∈ ρ 1 →
              ∀ q ∈ ρ 1, ZFSet.pair q p ∈ ρ 2 → ZFSet.pair q s ∈ ρ 2 →
                ∃ r ∈ ρ 1, ZFSet.pair r q ∈ ρ 2 ∧
                  ∃ η t, ZFSet.pair η t ∈ b ∧ t ∈ ρ 1 ∧ ZFSet.pair r t ∈ ρ 2 ∧
                    ∃ w' ∈ ran (ρ 0), ZFSet.pair (ZFSet.pair π η) w' ∈ ρ 0 ∧ r ∈ w') ∧
            (∀ η t, ZFSet.pair η t ∈ b → t ∈ ρ 1 →
              ∀ q ∈ ρ 1, ZFSet.pair q p ∈ ρ 2 → ZFSet.pair q t ∈ ρ 2 →
                ∃ r ∈ ρ 1, ZFSet.pair r q ∈ ρ 2 ∧
                  ∃ π s, ZFSet.pair π s ∈ a ∧ s ∈ ρ 1 ∧ ZFSet.pair r s ∈ ρ 2 ∧
                    ∃ w' ∈ ran (ρ 0), ZFSet.pair (ZFSet.pair π η) w' ∈ ρ 0 ∧ r ∈ w')) ∧
          (∀ p ∈ ρ 1,
            (p ∈ ρ 1 ∧
              (∀ π s, ZFSet.pair π s ∈ a → s ∈ ρ 1 →
                ∀ q ∈ ρ 1, ZFSet.pair q p ∈ ρ 2 → ZFSet.pair q s ∈ ρ 2 →
                  ∃ r ∈ ρ 1, ZFSet.pair r q ∈ ρ 2 ∧
                    ∃ η t, ZFSet.pair η t ∈ b ∧ t ∈ ρ 1 ∧ ZFSet.pair r t ∈ ρ 2 ∧
                      ∃ w' ∈ ran (ρ 0), ZFSet.pair (ZFSet.pair π η) w' ∈ ρ 0 ∧ r ∈ w') ∧
              (∀ η t, ZFSet.pair η t ∈ b → t ∈ ρ 1 →
                ∀ q ∈ ρ 1, ZFSet.pair q p ∈ ρ 2 → ZFSet.pair q t ∈ ρ 2 →
                  ∃ r ∈ ρ 1, ZFSet.pair r q ∈ ρ 2 ∧
                    ∃ π s, ZFSet.pair π s ∈ a ∧ s ∈ ρ 1 ∧ ZFSet.pair r s ∈ ρ 2 ∧
                      ∃ w' ∈ ran (ρ 0), ZFSet.pair (ZFSet.pair π η) w' ∈ ρ 0 ∧ r ∈ w')) →
            p ∈ w))) := by
  have hPairs := PureDelta0.ball_dom 0 (PureDelta0.bex_pair 0 (PureDelta0.eq 0 0))
  have hPairs' : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ z ∈ dom (ρ 0), ∃ a b, z = ZFSet.pair a b) :=
    hPairs.of_iff fun _ => forall_congr' fun _ => imp_congr_right fun _ =>
      ⟨fun ⟨a, b, h, _⟩ => ⟨a, b, h⟩, fun ⟨a, b, h⟩ => ⟨a, b, h, rfl⟩⟩
  -- Inside `ball_dom 0` (`z=0, F=1, P=2, le=3`), `ball_pair 0` (`b=0, a=1, z=2, F=3, P=4, le=5`):
  -- Closure: `∀ π ∈ dom a, ∀ η ∈ dom b, pair π η ∈ dom F`
  have hPairDom : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ u ∈ dom (ρ 5), u = ZFSet.pair (ρ 1) (ρ 0)) :=
    PureDelta0.bex_dom 5 (PureDelta0.isPair 2 1 0)
  have hClosed := (PureDelta0.ball_dom 1 (PureDelta0.ball_dom 1 hPairDom)).of_iff fun ρ =>
    forall_congr' fun π => imp_congr_right fun _ =>
    forall_congr' fun η => imp_congr_right fun _ =>
      ⟨fun ⟨u, hu, heq⟩ => heq ▸ hu, fun h => ⟨ZFSet.pair π η, h, rfl⟩⟩
  -- Inside `ball_ran 3` (`w=0, b=1, a=2, z=3, F=4, P=5, le=6`):
  -- Inside `ball 0` (`p=0, w=1, b=2, a=3, z=4, F=5, P=6, le=7`) or `ball 5`:
  let sh : ℕ → ℕ := fun | 0 => 5 | 1 => 3 | 2 => 2 | 3 => 0 | 4 => 6 | _ => 7
  have hStepW := PureDelta0.ball 0 (pureDelta0_forcesEqStep.reindex sh)
  have hStepP := PureDelta0.ball 5
    ((pureDelta0_forcesEqStep.reindex sh).imp (PureDelta0.mem 0 1))
  have hBody := PureDelta0.ball_dom 0 (PureDelta0.ball_pair 0
    (hClosed.and (PureDelta0.ball_ran 3
      ((PureDelta0.pair_mem 3 0 4).imp (hStepW.and hStepP)))))
  exact (pureDelta0_isFunction 0).and (hPairs'.and hBody)

theorem isForcesEqApprox_iff_pureDelta0 (poset : ForcingPoset M) (F : ZFSet.{u}) :
    IsForcesEqApprox poset F ↔
      IsFunction F ∧
      (∀ z ∈ dom F, ∃ a b, z = ZFSet.pair a b) ∧
      (∀ z ∈ dom F, ∀ a b, z = ZFSet.pair a b →
        (∀ π ∈ dom a, ∀ η ∈ dom b, ZFSet.pair π η ∈ dom F) ∧
        ∀ w ∈ ran F, ZFSet.pair z w ∈ F →
          (∀ p ∈ w, p ∈ poset.P ∧
            (∀ π s, ZFSet.pair π s ∈ a → s ∈ poset.P →
              ∀ q ∈ poset.P, poset.Le q p → poset.Le q s →
                ∃ r ∈ poset.P, poset.Le r q ∧
                  ∃ η t, ZFSet.pair η t ∈ b ∧ t ∈ poset.P ∧ poset.Le r t ∧
                    ∃ w' ∈ ran F, ZFSet.pair (ZFSet.pair π η) w' ∈ F ∧ r ∈ w') ∧
            (∀ η t, ZFSet.pair η t ∈ b → t ∈ poset.P →
              ∀ q ∈ poset.P, poset.Le q p → poset.Le q t →
                ∃ r ∈ poset.P, poset.Le r q ∧
                  ∃ π s, ZFSet.pair π s ∈ a ∧ s ∈ poset.P ∧ poset.Le r s ∧
                    ∃ w' ∈ ran F, ZFSet.pair (ZFSet.pair π η) w' ∈ F ∧ r ∈ w')) ∧
          (∀ p ∈ poset.P,
            (p ∈ poset.P ∧
              (∀ π s, ZFSet.pair π s ∈ a → s ∈ poset.P →
                ∀ q ∈ poset.P, poset.Le q p → poset.Le q s →
                  ∃ r ∈ poset.P, poset.Le r q ∧
                    ∃ η t, ZFSet.pair η t ∈ b ∧ t ∈ poset.P ∧ poset.Le r t ∧
                      ∃ w' ∈ ran F, ZFSet.pair (ZFSet.pair π η) w' ∈ F ∧ r ∈ w') ∧
              (∀ η t, ZFSet.pair η t ∈ b → t ∈ poset.P →
                ∀ q ∈ poset.P, poset.Le q p → poset.Le q t →
                  ∃ r ∈ poset.P, poset.Le r q ∧
                    ∃ π s, ZFSet.pair π s ∈ a ∧ s ∈ poset.P ∧ poset.Le r s ∧
                      ∃ w' ∈ ran F, ZFSet.pair (ZFSet.pair π η) w' ∈ F ∧ r ∈ w')) →
            p ∈ w)) := by
  have hMemApp : ∀ (hFn : IsFunction F) {u r : ZFSet.{u}}, u ∈ dom F →
      ((∃ w' ∈ ran F, ZFSet.pair u w' ∈ F ∧ r ∈ w') ↔ r ∈ apply F u) := by
    intro hFn u r hu
    constructor
    · rintro ⟨w', _, huw', hr⟩; rwa [apply_eq_of_mem hFn huw']
    · intro hr; exact ⟨apply F u, mem_ran.mpr ⟨u, pair_apply_mem hFn hu⟩,
        pair_apply_mem hFn hu, hr⟩
  constructor
  · rintro ⟨hFn, hPairs, hDom⟩
    refine ⟨hFn, hPairs, fun z hz a b hab => ?_⟩
    subst hab
    obtain ⟨hcl, hstep⟩ := hDom a b hz
    refine ⟨hcl, fun w _ hzw => ?_⟩
    have hweq : apply F (ZFSet.pair a b) = w := apply_eq_of_mem hFn hzw
    have hStepIff : ∀ p, ForcesEqStep poset F a b p ↔ (p ∈ poset.P ∧
        (∀ π s, ZFSet.pair π s ∈ a → s ∈ poset.P →
          ∀ q ∈ poset.P, poset.Le q p → poset.Le q s →
            ∃ r ∈ poset.P, poset.Le r q ∧
              ∃ η t, ZFSet.pair η t ∈ b ∧ t ∈ poset.P ∧ poset.Le r t ∧
                ∃ w' ∈ ran F, ZFSet.pair (ZFSet.pair π η) w' ∈ F ∧ r ∈ w') ∧
        (∀ η t, ZFSet.pair η t ∈ b → t ∈ poset.P →
          ∀ q ∈ poset.P, poset.Le q p → poset.Le q t →
            ∃ r ∈ poset.P, poset.Le r q ∧
              ∃ π s, ZFSet.pair π s ∈ a ∧ s ∈ poset.P ∧ poset.Le r s ∧
                ∃ w' ∈ ran F, ZFSet.pair (ZFSet.pair π η) w' ∈ F ∧ r ∈ w')) := fun p => by
      unfold ForcesEqStep
      refine and_congr_right fun _ => and_congr ?_ ?_
      · constructor
        · intro h π s hπs hs q hq hqp hqs
          have hπd : π ∈ dom a := mem_dom.mpr ⟨s, hπs⟩
          obtain ⟨r, hr, hrq, η, hηd, t, ht, hηt, hrt, hrap⟩ := h π hπd s hs hπs q hq hqp hqs
          exact ⟨r, hr, hrq, η, t, hηt, ht, hrt, (hMemApp hFn (hcl π hπd η hηd)).mpr hrap⟩
        · intro h π hπd s hs hπs q hq hqp hqs
          obtain ⟨r, hr, hrq, η, t, hηt, ht, hrt, hw'⟩ := h π s hπs hs q hq hqp hqs
          have hηd : η ∈ dom b := mem_dom.mpr ⟨t, hηt⟩
          exact ⟨r, hr, hrq, η, hηd, t, ht, hηt, hrt, (hMemApp hFn (hcl π hπd η hηd)).mp hw'⟩
      · constructor
        · intro h η t hηt ht q hq hqp hqt
          have hηd : η ∈ dom b := mem_dom.mpr ⟨t, hηt⟩
          obtain ⟨r, hr, hrq, π, hπd, s, hs, hπs, hrs, hrap⟩ := h η hηd t ht hηt q hq hqp hqt
          exact ⟨r, hr, hrq, π, s, hπs, hs, hrs, (hMemApp hFn (hcl π hπd η hηd)).mpr hrap⟩
        · intro h η hηd t ht hηt q hq hqp hqt
          obtain ⟨r, hr, hrq, π, s, hπs, hs, hrs, hw'⟩ := h η t hηt ht q hq hqp hqt
          have hπd : π ∈ dom a := mem_dom.mpr ⟨s, hπs⟩
          exact ⟨r, hr, hrq, π, hπd, s, hs, hπs, hrs, (hMemApp hFn (hcl π hπd η hηd)).mp hw'⟩
    exact ⟨fun p hp => (hStepIff p).mp ((hstep p).mp (hweq ▸ hp)),
      fun p _ hp => hweq ▸ (hstep p).mpr ((hStepIff p).mpr hp)⟩
  · rintro ⟨hFn, hPairs, hDom⟩
    refine ⟨hFn, hPairs, fun a b hab => ?_⟩
    obtain ⟨hcl, hwAll⟩ := hDom (ZFSet.pair a b) hab a b rfl
    have hpa : ZFSet.pair (ZFSet.pair a b) (apply F (ZFSet.pair a b)) ∈ F :=
      pair_apply_mem hFn hab
    obtain ⟨hfwd, hbwd⟩ := hwAll _ (mem_ran.mpr ⟨_, hpa⟩) hpa
    refine ⟨hcl, fun p => ?_⟩
    have hStepIff : ForcesEqStep poset F a b p ↔ (p ∈ poset.P ∧
        (∀ π s, ZFSet.pair π s ∈ a → s ∈ poset.P →
          ∀ q ∈ poset.P, poset.Le q p → poset.Le q s →
            ∃ r ∈ poset.P, poset.Le r q ∧
              ∃ η t, ZFSet.pair η t ∈ b ∧ t ∈ poset.P ∧ poset.Le r t ∧
                ∃ w' ∈ ran F, ZFSet.pair (ZFSet.pair π η) w' ∈ F ∧ r ∈ w') ∧
        (∀ η t, ZFSet.pair η t ∈ b → t ∈ poset.P →
          ∀ q ∈ poset.P, poset.Le q p → poset.Le q t →
            ∃ r ∈ poset.P, poset.Le r q ∧
              ∃ π s, ZFSet.pair π s ∈ a ∧ s ∈ poset.P ∧ poset.Le r s ∧
                ∃ w' ∈ ran F, ZFSet.pair (ZFSet.pair π η) w' ∈ F ∧ r ∈ w')) := by
      unfold ForcesEqStep
      refine and_congr_right fun _ => and_congr ?_ ?_
      · constructor
        · intro h π s hπs hs q hq hqp hqs
          have hπd : π ∈ dom a := mem_dom.mpr ⟨s, hπs⟩
          obtain ⟨r, hr, hrq, η, hηd, t, ht, hηt, hrt, hrap⟩ := h π hπd s hs hπs q hq hqp hqs
          exact ⟨r, hr, hrq, η, t, hηt, ht, hrt, (hMemApp hFn (hcl π hπd η hηd)).mpr hrap⟩
        · intro h π hπd s hs hπs q hq hqp hqs
          obtain ⟨r, hr, hrq, η, t, hηt, ht, hrt, hw'⟩ := h π s hπs hs q hq hqp hqs
          have hηd : η ∈ dom b := mem_dom.mpr ⟨t, hηt⟩
          exact ⟨r, hr, hrq, η, hηd, t, ht, hηt, hrt, (hMemApp hFn (hcl π hπd η hηd)).mp hw'⟩
      · constructor
        · intro h η t hηt ht q hq hqp hqt
          have hηd : η ∈ dom b := mem_dom.mpr ⟨t, hηt⟩
          obtain ⟨r, hr, hrq, π, hπd, s, hs, hπs, hrs, hrap⟩ := h η hηd t ht hηt q hq hqp hqt
          exact ⟨r, hr, hrq, π, s, hπs, hs, hrs, (hMemApp hFn (hcl π hπd η hηd)).mpr hrap⟩
        · intro h η hηd t ht hηt q hq hqp hqt
          obtain ⟨r, hr, hrq, π, s, hπs, hs, hrs, hw'⟩ := h η t hηt ht q hq hqp hqt
          have hπd : π ∈ dom a := mem_dom.mpr ⟨s, hπs⟩
          exact ⟨r, hr, hrq, π, hπd, s, hs, hπs, hrs, (hMemApp hFn (hcl π hπd η hηd)).mp hw'⟩
    exact ⟨fun hp => hStepIff.mpr (hfwd p hp), fun hp => hbwd p hp.1 (hStepIff.mp hp)⟩

/-- Whenever `𝒫^M(poset.P) ∈ H(θ)^M` and `a, b ∈ H(θ)^M`, there exists a `ForcesEq` approximation
table `F ∈ H(θ)^M` with `⟨a, b⟩ ∈ dom F`. -/
theorem exists_forcesEqApprox_mem_heredCardLtIn {θ : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (poset : ForcingPoset M) (hPowH : TransitiveModel.powersetIn M poset.P ∈ heredCardLtIn M θ)
    {a b : ZFSet.{u}} (ha : a ∈ heredCardLtIn M θ) (hb : b ∈ heredCardLtIn M θ) :
    ∃ F ∈ heredCardLtIn M θ, IsForcesEqApprox poset F ∧ ZFSet.pair a b ∈ dom F := by
  have haM := ((mem_heredCardLtIn hθM hθReg.1).mp ha).1
  have hbM := ((mem_heredCardLtIn hθM hθReg.1).mp hb).1
  obtain ⟨F₀, hF₀M, hF₀Approx, habF₀⟩ := exists_forcesEqApprox_mem poset haM hbM
  let D := ZFSet.prod (insert a (tc a)) (insert b (tc b))
  have hDM : D ∈ M := TransitiveModel.prod_mem (TransitiveModel.insert_mem haM (tc_mem haM))
    (TransitiveModel.insert_mem hbM (tc_mem hbM))
  have hDH : D ∈ heredCardLtIn M θ :=
    prod_mem_heredCardLtIn hθM hθReg hWθ
      (insert_mem_heredCardLtIn hθM hθReg hWθ ha (tc_mem_heredCardLtIn hθM hθReg.1 ha))
      (insert_mem_heredCardLtIn hθM hθReg hWθ hb (tc_mem_heredCardLtIn hθM hθReg.1 hb))
  let F := restrict F₀ D
  have hFM : F ∈ M := restrict_mem hF₀M hDM
  have hFSub : F ⊆ ZFSet.prod D (TransitiveModel.powersetIn M poset.P) := by
    intro pr hpr
    obtain ⟨hprF₀, z, hzD, w, rfl⟩ := mem_restrict.mp hpr
    have hzDom : z ∈ dom F₀ := mem_dom.mpr ⟨w, hprF₀⟩
    obtain ⟨x, y, rfl⟩ := hF₀Approx.2.1 z hzDom
    have hweq : w = apply F₀ (ZFSet.pair x y) := (apply_eq_of_mem hF₀Approx.1 hprF₀).symm
    have hwM : w ∈ M := TransitiveModel.trans (ran_mem hF₀M) (mem_ran.mpr ⟨_, hprF₀⟩)
    have hwSub : w ⊆ poset.P := fun p hp =>
      ((hF₀Approx.2.2 x y hzDom).2 p |>.mp (hweq ▸ hp)).1
    exact ZFSet.pair_mem_prod.mpr
      ⟨hzD, (TransitiveModel.mem_powersetIn poset.P_mem).mpr ⟨hwM, hwSub⟩⟩
  have hFH : F ∈ heredCardLtIn M θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hFM
      (prod_mem_heredCardLtIn hθM hθReg hWθ hDH hPowH) hFSub
  have hFn : IsFunction F :=
    ⟨fun pr hpr => hF₀Approx.1.1 pr (mem_restrict.mp hpr).1,
     fun z w₁ w₂ h1 h2 => hF₀Approx.1.2 z w₁ w₂ (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩
  have hDomF : ∀ z, z ∈ dom F ↔ z ∈ D ∧ z ∈ dom F₀ := fun z => by
    simp only [mem_dom, F, mem_restrict]
    constructor
    · rintro ⟨w, hzw, z', hz'D, w', hp⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨hz'D, w, hzw⟩
    · rintro ⟨hzD, w, hzw⟩
      exact ⟨w, hzw, z, hzD, w, rfl⟩
  have hAppEq : ∀ z ∈ dom F, apply F z = apply F₀ z := fun z hz => by
    have hzw : ZFSet.pair z (apply F z) ∈ F := pair_apply_mem hFn hz
    exact (apply_eq_of_mem hF₀Approx.1 (mem_restrict.mp hzw).1).symm
  have hFApprox : IsForcesEqApprox poset F := by
    refine ⟨hFn, fun z hz => hF₀Approx.2.1 z ((hDomF z).mp hz).2, fun x y hxy => ?_⟩
    obtain ⟨hxyD, hxyF₀⟩ := (hDomF _).mp hxy
    obtain ⟨hxIns, hyIns⟩ := ZFSet.pair_mem_prod.mp hxyD
    obtain ⟨hcl₀, hstep₀⟩ := hF₀Approx.2.2 x y hxyF₀
    have hcl : ∀ π ∈ dom x, ∀ η ∈ dom y, ZFSet.pair π η ∈ dom F := fun π hπ η hη => by
      refine (hDomF _).mpr ⟨ZFSet.pair_mem_prod.mpr ⟨?_, ?_⟩, hcl₀ π hπ η hη⟩
      · obtain ⟨s, hπs⟩ := mem_dom.mp hπ
        have hπtc : π ∈ tc x :=
          isTransitive_tc x _ (isTransitive_tc x _ (subset_tc x hπs)
            (ZFSet.mem_pair.mpr (Or.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
        rcases ZFSet.mem_insert_iff.mp hxIns with rfl | hxtc
        · exact ZFSet.mem_insert_of_mem _ hπtc
        · exact ZFSet.mem_insert_of_mem _ (tc_subset_of_isTransitive
            (isTransitive_tc a x hxtc) (isTransitive_tc a) hπtc)
      · obtain ⟨t, hηt⟩ := mem_dom.mp hη
        have hηtc : η ∈ tc y :=
          isTransitive_tc y _ (isTransitive_tc y _ (subset_tc y hηt)
            (ZFSet.mem_pair.mpr (Or.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
        rcases ZFSet.mem_insert_iff.mp hyIns with rfl | hytc
        · exact ZFSet.mem_insert_of_mem _ hηtc
        · exact ZFSet.mem_insert_of_mem _ (tc_subset_of_isTransitive
            (isTransitive_tc b y hytc) (isTransitive_tc b) hηtc)
    refine ⟨hcl, fun p => ?_⟩
    rw [hAppEq _ hxy, hstep₀ p]
    unfold ForcesEqStep
    refine and_congr_right fun _ => and_congr ?_ ?_
    · refine forall_congr' fun π => imp_congr_right fun hπ =>
        forall_congr' fun s => imp_congr_right fun _ => imp_congr_right fun _ =>
        forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
        imp_congr_right fun _ => exists_congr fun r => and_congr_right fun _ =>
        and_congr_right fun _ => exists_congr fun η => and_congr_right fun hη =>
        exists_congr fun t => and_congr_right fun _ => and_congr_right fun _ =>
        and_congr_right fun _ => ?_
      rw [hAppEq _ (hcl π hπ η hη)]
    · refine forall_congr' fun η => imp_congr_right fun hη =>
        forall_congr' fun t => imp_congr_right fun _ => imp_congr_right fun _ =>
        forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
        imp_congr_right fun _ => exists_congr fun r => and_congr_right fun _ =>
        and_congr_right fun _ => exists_congr fun π => and_congr_right fun hπ =>
        exists_congr fun s => and_congr_right fun _ => and_congr_right fun _ =>
        and_congr_right fun _ => ?_
      rw [hAppEq _ (hcl π hπ η hη)]
  exact ⟨F, hFH, hFApprox, (hDomF _).mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩, habF₀⟩⟩

/-- `PureFormula` expressing `ForcesEq poset p a b` over `H(θ)^M`
(indices: `0=P, 1=le, 2=p, 3=a, 4=b`). -/
theorem exists_formula_forcesEq :
    ∃ φ : ZFFormula, ∀ {θ : ZFSet.{u}}, θ ∈ M → IsRegularCardinalIn M θ →
      ZFSet.omega.{u} ∈ θ → ∀ (poset : ForcingPoset M),
      TransitiveModel.powersetIn M poset.P ∈ heredCardLtIn M θ →
      poset.le ∈ heredCardLtIn M θ →
      ∀ {p a b : ZFSet.{u}}, p ∈ heredCardLtIn M θ → a ∈ heredCardLtIn M θ →
      b ∈ heredCardLtIn M θ → ∀ (ρ : ℕ → ZFSet.{u}),
      ρ 0 = poset.P → ρ 1 = poset.le → ρ 2 = p → ρ 3 = a → ρ 4 = b →
      (∀ i, ρ i ∈ heredCardLtIn M θ) →
      (Realize { z | z ∈ heredCardLtIn M θ } φ ρ ↔ ForcesEq poset p a b) := by
  have hPairInF : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ w ∈ ran (ρ 0), ZFSet.pair (ZFSet.pair (ρ 4) (ρ 5)) w ∈ ρ 0 ∧ ρ 3 ∈ w) :=
    PureDelta0.bex_ran 0
      (((PureDelta0.bex_pair_mem 1
          ((PureDelta0.isPair 7 8 1).and (PureDelta0.eq 0 2))).of_iff fun ρ =>
          ⟨fun ⟨u, v, huv, hu, hv⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hv; rw [hu, hv] at huv; exact huv,
           fun h => ⟨ZFSet.pair (ρ 5) (ρ 6), ρ 0, h, rfl, rfl⟩⟩).and
        (PureDelta0.mem 4 0))
  have hPF : PureFormula (fun T ρ => ∃ F ∈ T,
      (IsFunction F ∧ (∀ z ∈ dom F, ∃ a b, z = ZFSet.pair a b) ∧
       ∀ z ∈ dom F, ∀ a b, z = ZFSet.pair a b →
        (∀ π ∈ dom a, ∀ η ∈ dom b, ZFSet.pair π η ∈ dom F) ∧
        ∀ w ∈ ran F, ZFSet.pair z w ∈ F →
          (∀ p ∈ w, p ∈ ρ 0 ∧
            (∀ π s, ZFSet.pair π s ∈ a → s ∈ ρ 0 →
              ∀ q ∈ ρ 0, ZFSet.pair q p ∈ ρ 1 → ZFSet.pair q s ∈ ρ 1 →
                ∃ r ∈ ρ 0, ZFSet.pair r q ∈ ρ 1 ∧
                  ∃ η t, ZFSet.pair η t ∈ b ∧ t ∈ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1 ∧
                    ∃ w' ∈ ran F, ZFSet.pair (ZFSet.pair π η) w' ∈ F ∧ r ∈ w') ∧
            (∀ η t, ZFSet.pair η t ∈ b → t ∈ ρ 0 →
              ∀ q ∈ ρ 0, ZFSet.pair q p ∈ ρ 1 → ZFSet.pair q t ∈ ρ 1 →
                ∃ r ∈ ρ 0, ZFSet.pair r q ∈ ρ 1 ∧
                  ∃ π s, ZFSet.pair π s ∈ a ∧ s ∈ ρ 0 ∧ ZFSet.pair r s ∈ ρ 1 ∧
                    ∃ w' ∈ ran F, ZFSet.pair (ZFSet.pair π η) w' ∈ F ∧ r ∈ w')) ∧
          (∀ p ∈ ρ 0,
            (p ∈ ρ 0 ∧
              (∀ π s, ZFSet.pair π s ∈ a → s ∈ ρ 0 →
                ∀ q ∈ ρ 0, ZFSet.pair q p ∈ ρ 1 → ZFSet.pair q s ∈ ρ 1 →
                  ∃ r ∈ ρ 0, ZFSet.pair r q ∈ ρ 1 ∧
                    ∃ η t, ZFSet.pair η t ∈ b ∧ t ∈ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1 ∧
                      ∃ w' ∈ ran F, ZFSet.pair (ZFSet.pair π η) w' ∈ F ∧ r ∈ w') ∧
              (∀ η t, ZFSet.pair η t ∈ b → t ∈ ρ 0 →
                ∀ q ∈ ρ 0, ZFSet.pair q p ∈ ρ 1 → ZFSet.pair q t ∈ ρ 1 →
                  ∃ r ∈ ρ 0, ZFSet.pair r q ∈ ρ 1 ∧
                    ∃ π s, ZFSet.pair π s ∈ a ∧ s ∈ ρ 0 ∧ ZFSet.pair r s ∈ ρ 1 ∧
                      ∃ w' ∈ ran F, ZFSet.pair (ZFSet.pair π η) w' ∈ F ∧ r ∈ w')) →
            p ∈ w)) ∧
      ∃ w ∈ ran F, ZFSet.pair (ZFSet.pair (ρ 3) (ρ 4)) w ∈ F ∧ ρ 2 ∈ w) :=
    ((pureDelta0_isForcesEqApprox.reindex
      (fun | 0 => 0 | 1 => 1 | _ => 2)).and hPairInF).toPureFormula.ex
  obtain ⟨φ, hφ⟩ := hPF
  refine ⟨φ, fun {θ} hθM hθReg hWθ poset hPowH _ {p a b} hp ha hb ρ h0 h1 h2 h3 h4 hρH => ?_⟩
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) ρ hρH]
  simp only [h0, h1, h2, h3, h4, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨F, _, hApproxRaw, w, _, habw, hpw⟩
    have hApprox : IsForcesEqApprox poset F :=
      (isForcesEqApprox_iff_pureDelta0 poset F).mpr hApproxRaw
    have hdom : ZFSet.pair a b ∈ dom F := mem_dom.mpr ⟨w, habw⟩
    exact (hApprox.mem_apply_iff hdom).mp ((apply_eq_of_mem hApprox.1 habw).symm ▸ hpw)
  · intro hFEq
    obtain ⟨F, hFH, hApprox, habF⟩ :=
      exists_forcesEqApprox_mem_heredCardLtIn hθM hθReg hWθ poset hPowH ha hb
    refine ⟨F, hFH, (isForcesEqApprox_iff_pureDelta0 poset F).mp hApprox,
      apply F (ZFSet.pair a b), mem_ran.mpr ⟨_, pair_apply_mem hApprox.1 habF⟩,
      pair_apply_mem hApprox.1 habF, (hApprox.mem_apply_iff habF).mpr hFEq⟩

/-- `PureFormula` expressing `ForcesMem poset p σ τ` over `H(θ)^M`
(indices: `0=P, 1=le, 2=p, 3=σ, 4=τ`). -/
theorem exists_formula_forcesMem :
    ∃ φ : ZFFormula, ∀ {θ : ZFSet.{u}}, θ ∈ M → IsRegularCardinalIn M θ →
      ZFSet.omega.{u} ∈ θ → ∀ (poset : ForcingPoset M),
      TransitiveModel.powersetIn M poset.P ∈ heredCardLtIn M θ →
      poset.le ∈ heredCardLtIn M θ →
      ∀ {p σ τ : ZFSet.{u}}, p ∈ heredCardLtIn M θ → σ ∈ heredCardLtIn M θ →
      τ ∈ heredCardLtIn M θ → ∀ (ρ : ℕ → ZFSet.{u}),
      ρ 0 = poset.P → ρ 1 = poset.le → ρ 2 = p → ρ 3 = σ → ρ 4 = τ →
      (∀ i, ρ i ∈ heredCardLtIn M θ) →
      (Realize { z | z ∈ heredCardLtIn M θ } φ ρ ↔ ForcesMem poset p σ τ) := by
  obtain ⟨φEq, hφEq⟩ := exists_formula_forcesEq (M := M)
  have hPF_eq : PureFormula (fun T ρ => Realize T φEq ρ) := ⟨φEq, fun _ _ _ _ => Iff.rfl⟩
  -- `0=P, 1=le, 2=p, 3=σ, 4=τ`:
  -- `ball 0` (`0=q, 1=P, 2=le, 3=p, 4=σ, 5=τ`),
  -- `bex 1` (`0=r, 1=q, 2=P, 3=le, 4=p, 5=σ, 6=τ`),
  -- `bex_pair_mem 6` (`0=t, 1=η, 2=r, 3=q, 4=P, 5=le, 6=p, 7=σ, 8=τ`)
  let sh : ℕ → ℕ := fun | 0 => 4 | 1 => 5 | 2 => 2 | 3 => 7 | _ => 1
  have hPF : PureFormula (fun T ρ =>
      ρ 2 ∈ ρ 0 ∧
      ∀ q ∈ ρ 0, ZFSet.pair q (ρ 2) ∈ ρ 1 →
        ∃ r ∈ ρ 0, ZFSet.pair r q ∈ ρ 1 ∧
          ∃ η t, ZFSet.pair η t ∈ ρ 4 ∧ t ∈ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1 ∧
            Realize T φEq (envCons t (envCons η (envCons r (envCons q ρ))) ∘ sh)) :=
    (PureDelta0.mem 2 0).toPureFormula.and
      (PureFormula.ball 0 ((PureDelta0.pair_mem 0 3 2).toPureFormula.imp
        (PureFormula.bex 1 ((PureDelta0.pair_mem 0 1 3).toPureFormula.and
          (PureFormula.bex_pair_mem 6 ((PureDelta0.mem 0 4).toPureFormula.and
            ((PureDelta0.pair_mem 2 0 5).toPureFormula.and (hPF_eq.reindex sh))))))))
  obtain ⟨φ, hφ⟩ := hPF
  refine ⟨φ, fun {θ} hθM hθReg hWθ poset hPowH hLeH {p σ τ} hp hσ hτ ρ h0 h1 h2 h3 h4 hρH => ?_⟩
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hPH : poset.P ∈ heredCardLtIn M θ := h0 ▸ hρH 0
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) ρ hρH]
  simp only [h0, h1, h2, h4]
  unfold ForcesMem
  refine and_congr_right fun _ => forall_congr' fun q => imp_congr_right fun hq =>
    imp_congr_right fun _ => exists_congr fun r => and_congr_right fun hr =>
    and_congr_right fun _ => exists_congr fun η => exists_congr fun t =>
    and_congr_right fun hηt => and_congr_right fun ht => and_congr_right fun _ => ?_
  have hηH : η ∈ heredCardLtIn M θ :=
    hHTrans _ (hHTrans _ (hHTrans _ hτ hηt) (ZFSet.mem_pair.mpr (Or.inl rfl)))
      (ZFSet.mem_singleton.mpr rfl)
  have hrH : r ∈ heredCardLtIn M θ := hHTrans _ hPH hr
  have hqH : q ∈ heredCardLtIn M θ := hHTrans _ hPH hq
  have htH : t ∈ heredCardLtIn M θ := hHTrans _ hPH ht
  exact hφEq hθM hθReg hWθ poset hPowH hLeH hrH hσ hηH
    (envCons t (envCons η (envCons r (envCons q ρ))) ∘ sh) h0 h1 rfl h3 rfl fun i => by
    rcases i with _ | _ | _ | _ | _
    · exact hρH 0
    · exact hρH 1
    · exact hrH
    · exact hρH 3
    · exact hηH

/-- **Reflection of Ordinal-Name Deciding Dense Set**: if `N ≺ H(θ)^M` (`θ` regular, `ω₁^M ∈ θ`,
`𝒫^M(poset.P) ∈ H(θ)^M`) contains `poset.P, poset.le, poset.one, τ`, then
`D_τ = {r ∈ poset.P | ∃ α ∈ ω₁^M, r ⊩* τ = check α}` belongs to `N`. -/
theorem elemSubmodel_decides_ordinal_name_mem {θ N : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (h1θ : aleph1In M ∈ θ)
    (poset : ForcingPoset M) (hPowH : TransitiveModel.powersetIn M poset.P ∈ heredCardLtIn M θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (hPN : poset.P ∈ N) (hLeN : poset.le ∈ N) (hOneN : poset.one ∈ N)
    {τ : ZFSet.{u}} (hτN : τ ∈ N) :
    ZFSet.sep (fun r => ∃ α ∈ aleph1In M, ForcesEq poset r τ (check poset.one α)) poset.P ∈ N := by
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have h1N : aleph1In M ∈ N := elemSubmodel_aleph1In_mem hθM hθReg h1θ hEl ⟨poset.P, hPN⟩
  have hτM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hτN)).1
  -- Show `D_τ ∈ M` so `D_τ ∈ H(θ)` (since `D_τ ⊆ poset.P ∈ H(θ)`).
  let D := ZFSet.sep (fun r => ∃ α ∈ aleph1In M, ForcesEq poset r τ (check poset.one α)) poset.P
  have hDM : D ∈ M := by
    have hCk := definable2_check (M := M) poset.one_mem
    have hFEq := definable3_forcesEq poset
    have hFEqτ : Definable2 M (fun r c => ForcesEq poset r τ c) :=
      ((hFEq.reindex (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n)).spec hτM).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hP : Definable1 M (fun r =>
        ∃ α ∈ aleph1In M, ∃ c ∈ M, c = check poset.one α ∧ ForcesEq poset r τ c) :=
      (DefinablePred.bex_const TransitiveModel.trans aleph1In_mem
        (DefinablePred.ex
          ((hCk.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
            (hFEqτ.reindex (fun | 0 => 2 | 1 => 0 | n => n))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hP' : Definable1 M (fun r => ∃ α ∈ aleph1In M, ForcesEq poset r τ (check poset.one α)) :=
      hP.of_iff fun _ _ => exists_congr fun α => and_congr_right fun hα =>
        ⟨fun ⟨_, _, rfl, h⟩ => h,
         fun h => ⟨check poset.one α,
           check_mem poset.one_mem (TransitiveModel.trans aleph1In_mem hα), rfl, h⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP' poset.P_mem
  have hDH : D ∈ heredCardLtIn M θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hDM (hEl.1 hPN) ZFSet.sep_subset
  -- Express `r ∈ D` over `H(θ)` with parameters `ρ = [P, le, one, τ, ω₁^M] ∈ N`.
  obtain ⟨φEq, hφEq⟩ := exists_formula_forcesEq (M := M)
  have hPF_eq : PureFormula (fun T ρ => Realize T φEq ρ) := ⟨φEq, fun _ _ _ _ => Iff.rfl⟩
  -- Free variables: `0=r, 1=P, 2=le, 3=one, 4=τ, 5=ω₁`.
  -- Inside `bex 5` (`α=0, r=1, P=2, le=3, one=4, τ=5, ω₁=6`),
  -- inside `ex` (`c=0, α=1, r=2, P=3, le=4, one=5, τ=6, ω₁=7`):
  let shCk : ℕ → ℕ := fun | 0 => 5 | 1 => 1 | _ => 0
  let shEq : ℕ → ℕ := fun | 0 => 3 | 1 => 4 | 2 => 2 | 3 => 6 | _ => 0
  have hBody : PureFormula (fun T ρ =>
      ∃ α ∈ ρ 5, ∃ c ∈ T,
        (∃ f ∈ T, IsCheckApprox (ρ 3) f ∧ α ∈ dom f ∧ ZFSet.pair α c ∈ f) ∧
        Realize T φEq (envCons c (envCons α ρ) ∘ shEq)) :=
    PureFormula.bex 5 (PureFormula.ex
      ((pureFormula_isCheck.reindex shCk).and (hPF_eq.reindex shEq)))
  obtain ⟨ψ, hψ⟩ := hBody
  let params : ℕ → ZFSet.{u} := fun
    | 0 => poset.P | 1 => poset.le | 2 => poset.one | 3 => τ | _ => aleph1In M
  have hParamsN : ∀ i, params i ∈ N := fun i => by
    rcases i with _ | _ | _ | _ | _ <;> assumption
  refine elemSubmodel_sep_mem hEl hHTrans (φ := ψ) hParamsN hPN hDH ZFSet.sep_subset fun r hrP => ?_
  have hrH : r ∈ heredCardLtIn M θ := hHTrans _ (hEl.1 hPN) hrP
  rw [ZFSet.mem_sep, and_iff_right hrP,
    hψ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) (envCons r params)
      (fun i => by cases i <;> [exact hrH; exact hEl.1 (hParamsN _)])]
  simp only [envCons_succ, params]
  refine exists_congr fun α => and_congr_right fun hα1 => ?_
  have hαH : α ∈ heredCardLtIn M θ := hHTrans _ (hEl.1 h1N) hα1
  constructor
  · intro hFEq
    have hcH : check poset.one α ∈ heredCardLtIn M θ :=
      check_mem_heredCardLtIn hθM hθReg hWθ (hEl.1 hOneN) hαH
    obtain ⟨f, hfH, hfApprox, hαdom, hαc⟩ :=
      exists_checkApprox_mem_heredCardLtIn hθM hθReg hWθ (hEl.1 hOneN) hαH
    refine ⟨check poset.one α, hcH, ⟨f, hfH, hfApprox, hαdom, hαc⟩, ?_⟩
    exact (hφEq hθM hθReg hWθ poset hPowH (hEl.1 hLeN) hrH (hEl.1 hτN) hcH _
      rfl rfl rfl rfl rfl fun i => by
        rcases i with _ | _ | _ | _ | _ <;>
          first | exact hEl.1 hPN | exact hEl.1 hLeN | exact hrH |
            exact hEl.1 hτN | exact hcH).mpr hFEq
  · rintro ⟨c, hcH, ⟨f, _, hfApprox, hαdom, hαc⟩, hRealEq⟩
    have hcEq : c = check poset.one α :=
      (apply_eq_of_mem hfApprox.1 hαc).symm.trans (hfApprox.apply_eq hαdom)
    rw [← hcEq]
    exact (hφEq hθM hθReg hWθ poset hPowH (hEl.1 hLeN) hrH (hEl.1 hτN) hcH _
      rfl rfl rfl rfl rfl fun i => by
        rcases i with _ | _ | _ | _ | _ <;>
          first | exact hEl.1 hPN | exact hEl.1 hLeN | exact hrH |
            exact hEl.1 hτN | exact hcH).mp hRealEq

/-- `PureFormula` expressing `ForcesMem poset r (opairName one (check one n) (check one β)) τ`
over `H(θ)^M` (indices: `0=P, 1=le, 2=one, 3=r, 4=n, 5=β, 6=τ`). -/
theorem exists_formula_forcesPairMem :
    ∃ φ : ZFFormula, ∀ {θ : ZFSet.{u}}, θ ∈ M → IsRegularCardinalIn M θ →
      ZFSet.omega.{u} ∈ θ → ∀ (poset : ForcingPoset M),
      TransitiveModel.powersetIn M poset.P ∈ heredCardLtIn M θ →
      poset.le ∈ heredCardLtIn M θ → poset.one ∈ heredCardLtIn M θ →
      ∀ {r n β τ : ZFSet.{u}}, r ∈ heredCardLtIn M θ → n ∈ heredCardLtIn M θ →
      β ∈ heredCardLtIn M θ → τ ∈ heredCardLtIn M θ → ∀ (ρ : ℕ → ZFSet.{u}),
      ρ 0 = poset.P → ρ 1 = poset.le → ρ 2 = poset.one → ρ 3 = r →
      ρ 4 = n → ρ 5 = β → ρ 6 = τ → (∀ i, ρ i ∈ heredCardLtIn M θ) →
      (Realize { z | z ∈ heredCardLtIn M θ } φ ρ ↔
        ForcesMem poset r (opairName poset.one (check poset.one n) (check poset.one β)) τ) := by
  obtain ⟨φMem, hφMem⟩ := exists_formula_forcesMem (M := M)
  have hPF_mem : PureFormula (fun T ρ => Realize T φMem ρ) := ⟨φMem, fun _ _ _ _ => Iff.rfl⟩
  -- `0=P, 1=le, 2=one, 3=r, 4=n, 5=β, 6=τ`
  -- `ex` (`cn=0`), `ex` (`cβ=0, cn=1`),
  -- `ex` (`op=0, cβ=1, cn=2, P=3, le=4, one=5, r=6, n=7, β=8, τ=9`):
  let shCn : ℕ → ℕ := fun | 0 => 3 | 1 => 5 | _ => 0
  let shCβ : ℕ → ℕ := fun | 0 => 4 | 1 => 7 | _ => 0
  let shMem : ℕ → ℕ := fun | 0 => 3 | 1 => 4 | 2 => 6 | 3 => 0 | _ => 9
  have hPF : PureFormula (fun T ρ =>
      ∃ cn ∈ T, (∃ f ∈ T, IsCheckApprox (ρ 2) f ∧ ρ 4 ∈ dom f ∧ ZFSet.pair (ρ 4) cn ∈ f) ∧
      ∃ cβ ∈ T, (∃ f ∈ T, IsCheckApprox (ρ 2) f ∧ ρ 5 ∈ dom f ∧ ZFSet.pair (ρ 5) cβ ∈ f) ∧
      ∃ op ∈ T, op = opairName (ρ 2) cn cβ ∧
        Realize T φMem (envCons op (envCons cβ (envCons cn ρ)) ∘ shMem)) :=
    PureFormula.ex ((pureFormula_isCheck.reindex shCn).and
      (PureFormula.ex ((pureFormula_isCheck.reindex shCβ).and
        (PureFormula.ex ((pureDelta0_isOpairName 5 2 1 0).toPureFormula.and
          (hPF_mem.reindex shMem))))))
  obtain ⟨φ, hφ⟩ := hPF
  refine ⟨φ, fun {θ} hθM hθReg hWθ poset hPowH hLeH hOneH {r n β τ} hr hn hβ hτ ρ
      h0 h1 h2 h3 h4 h5 h6 hρH => ?_⟩
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hPH : poset.P ∈ heredCardLtIn M θ := h0 ▸ hρH 0
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) ρ hρH]
  simp only [h2, h4, h5, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨cn, _, ⟨f₁, _, hf₁, hnd, hncn⟩, cβ, _, ⟨f₂, _, hf₂, hβd, hβcβ⟩, op, hopH, rfl, hReal⟩
    have hcnEq : cn = check poset.one n :=
      (apply_eq_of_mem hf₁.1 hncn).symm.trans (hf₁.apply_eq hnd)
    have hcβEq : cβ = check poset.one β :=
      (apply_eq_of_mem hf₂.1 hβcβ).symm.trans (hf₂.apply_eq hβd)
    subst hcnEq; subst hcβEq
    exact (hφMem hθM hθReg hWθ poset hPowH hLeH hr hopH hτ
      (envCons (opairName poset.one (check poset.one n) (check poset.one β))
        (envCons (check poset.one β) (envCons (check poset.one n) ρ)) ∘ shMem)
      h0 h1 h3 rfl h6 fun i => by
      rcases i with _ | _ | _ | _ | _
      · exact hρH 0
      · exact hρH 1
      · exact hρH 3
      · exact hopH
      · exact hρH 6).mp hReal
  · intro hFM
    have hcnH := check_mem_heredCardLtIn hθM hθReg hWθ hOneH hn
    have hcβH := check_mem_heredCardLtIn hθM hθReg hWθ hOneH hβ
    have hopH : opairName poset.one (check poset.one n) (check poset.one β) ∈ heredCardLtIn M θ :=
      upair_mem_heredCardLtIn hθM hθReg hWθ
        (pair_mem_heredCardLtIn hθM hθReg hWθ
          (upair_mem_heredCardLtIn hθM hθReg hWθ
            (pair_mem_heredCardLtIn hθM hθReg hWθ hcnH hOneH)
            (pair_mem_heredCardLtIn hθM hθReg hWθ hcnH hOneH)) hOneH)
        (pair_mem_heredCardLtIn hθM hθReg hWθ
          (upair_mem_heredCardLtIn hθM hθReg hWθ
            (pair_mem_heredCardLtIn hθM hθReg hWθ hcnH hOneH)
            (pair_mem_heredCardLtIn hθM hθReg hWθ hcβH hOneH)) hOneH)
    obtain ⟨f₁, hf₁H, hf₁, hnd, hncn⟩ :=
      exists_checkApprox_mem_heredCardLtIn hθM hθReg hWθ hOneH hn
    obtain ⟨f₂, hf₂H, hf₂, hβd, hβcβ⟩ :=
      exists_checkApprox_mem_heredCardLtIn hθM hθReg hWθ hOneH hβ
    refine ⟨check poset.one n, hcnH, ⟨f₁, hf₁H, hf₁, hnd, hncn⟩,
      check poset.one β, hcβH, ⟨f₂, hf₂H, hf₂, hβd, hβcβ⟩,
      opairName poset.one (check poset.one n) (check poset.one β), hopH, rfl, ?_⟩
    exact (hφMem hθM hθReg hWθ poset hPowH hLeH hr hopH hτ
      (envCons (opairName poset.one (check poset.one n) (check poset.one β))
        (envCons (check poset.one β) (envCons (check poset.one n) ρ)) ∘ shMem)
      h0 h1 h3 rfl h6 fun i => by
      rcases i with _ | _ | _ | _ | _
      · exact hρH 0
      · exact hρH 1
      · exact hρH 3
      · exact hopH
      · exact hρH 6).mpr hFM

/-- Definability of `ForcesMem poset r (opairName one (check one n) (check one β)) τ`
inside `M` as a 3-ary predicate on `(r, n, β)`. -/
theorem definable3_forcesPairMem_public (poset : ForcingPoset M) {τ : ZFSet.{u}} (hτM : τ ∈ M) :
    Definable3 M (fun r n β =>
      ForcesMem poset r (opairName poset.one (check poset.one n) (check poset.one β)) τ) := by
  have hCk := definable2_check (M := M) poset.one_mem
  have hOp := definable3_opairName (M := M) poset.one_mem
  have hFM := definable3_forcesMem poset
  have hFMτ : Definable2 M (fun q op => ForcesMem poset q op τ) :=
    ((hFM.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hτM).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hEx : DefinablePred M (fun ρ =>
      ∃ cx ∈ M, cx = check poset.one (ρ 1) ∧
      ∃ cy ∈ M, cy = check poset.one (ρ 2) ∧
      ∃ op ∈ M, op = opairName poset.one cx cy ∧
      ForcesMem poset (ρ 0) op τ) :=
    (DefinablePred.ex
      ((hCk.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
        (DefinablePred.ex
          ((hCk.reindex (fun | 0 => 4 | 1 => 0 | n => n)).and
            (DefinablePred.ex
              ((hOp.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)).and
                (hFMτ.reindex (fun | 0 => 3 | 1 => 0 | n => n)))))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hEx.of_iff fun ρ hρ => ?_
  constructor
  · rintro ⟨cx, _, rfl, cy, _, rfl, op, _, rfl, hF⟩; exact hF
  · intro hF
    have hcxM := check_mem poset.one_mem (hρ 1)
    have hcyM := check_mem poset.one_mem (hρ 2)
    have hopM := opairName_mem poset.one_mem hcxM hcyM
    exact ⟨_, hcxM, rfl, _, hcyM, rfl, _, hopM, rfl, hF⟩

/-- **Reflection of Function-Value Deciding Dense Set**: if `N ≺ H(θ)^M` contains
`poset.P, poset.le, poset.one, p, τ` and `n ∈ ω`, then the set
`D_n = {r ∈ poset.P | (∃ β ∈ ω₁^M, r ⊩* (ň, β̌) ∈ τ) ∨ poset.Incompat r p}` belongs to `N`. -/
theorem elemSubmodel_decides_fun_value_mem {θ N : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (h1θ : aleph1In M ∈ θ)
    (poset : ForcingPoset M) (hPowH : TransitiveModel.powersetIn M poset.P ∈ heredCardLtIn M θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (hPN : poset.P ∈ N) (hLeN : poset.le ∈ N) (hOneN : poset.one ∈ N)
    {p τ n : ZFSet.{u}} (hpN : p ∈ N) (hτN : τ ∈ N) (hnW : n ∈ ZFSet.omega.{u}) :
    ZFSet.sep (fun r =>
      (∃ β ∈ aleph1In M,
        ForcesMem poset r (opairName poset.one (check poset.one n) (check poset.one β)) τ) ∨
      poset.Incompat r p) poset.P ∈ N := by
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have h1N : aleph1In M ∈ N := elemSubmodel_aleph1In_mem hθM hθReg h1θ hEl ⟨poset.P, hPN⟩
  have hnN : n ∈ N := elemSubmodel_omega_subset hθM hθReg hWθ hEl ⟨poset.P, hPN⟩ hnW
  have hpM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hpN)).1
  have hτM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hτN)).1
  have hnM : n ∈ M := TransitiveModel.trans TransitiveModel.omega_mem hnW
  let D := ZFSet.sep (fun r =>
    (∃ β ∈ aleph1In M,
      ForcesMem poset r (opairName poset.one (check poset.one n) (check poset.one β)) τ) ∨
    poset.Incompat r p) poset.P
  have hDM : D ∈ M := by
    have hFPM := definable3_forcesPairMem_public poset hτM
    have hFPMn : Definable2 M (fun r β =>
        ForcesMem poset r (opairName poset.one (check poset.one n) (check poset.one β)) τ) :=
      ((hFPM.reindex (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n)).spec hnM).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hInc : Definable1 M (fun r => poset.Incompat r p) :=
      ((poset.delta0_incompat 1 0).spec hpM).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hP : Definable1 M (fun r =>
        (∃ β ∈ aleph1In M,
          ForcesMem poset r (opairName poset.one (check poset.one n) (check poset.one β)) τ) ∨
        poset.Incompat r p) :=
      ((DefinablePred.bex_const TransitiveModel.trans aleph1In_mem
          (hFPMn.reindex (fun | 0 => 1 | 1 => 0 | n => n))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]).or hInc
    exact TransitiveModel.sep_mem_of_definable hP poset.P_mem
  have hDH : D ∈ heredCardLtIn M θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hDM (hEl.1 hPN) ZFSet.sep_subset
  obtain ⟨φFPM, hφFPM⟩ := exists_formula_forcesPairMem (M := M)
  have hPF_fpm : PureFormula (fun T ρ => Realize T φFPM ρ) := ⟨φFPM, fun _ _ _ _ => Iff.rfl⟩
  -- Free variables: `0=r, 1=P, 2=le, 3=one, 4=p, 5=n, 6=τ, 7=ω₁`.
  -- Inside `bex 7` (`β=0, r=1, P=2, le=3, one=4, p=5, n=6, τ=7, ω₁=8`):
  let shFPM : ℕ → ℕ := fun | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 1 | 4 => 6 | 5 => 0 | _ => 7
  have hIncompat : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ¬ ∃ w ∈ ρ 1, ZFSet.pair w (ρ 0) ∈ ρ 2 ∧ ZFSet.pair w (ρ 4) ∈ ρ 2) :=
    (PureDelta0.bex 1 ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 5 3))).not
  have hBody : PureFormula (fun T ρ =>
      (∃ β ∈ ρ 7, Realize T φFPM (envCons β ρ ∘ shFPM)) ∨
      ¬ ∃ w ∈ ρ 1, ZFSet.pair w (ρ 0) ∈ ρ 2 ∧ ZFSet.pair w (ρ 4) ∈ ρ 2) :=
    (PureFormula.bex 7 (hPF_fpm.reindex shFPM)).or hIncompat.toPureFormula
  obtain ⟨ψ, hψ⟩ := hBody
  let params : ℕ → ZFSet.{u} := fun
    | 0 => poset.P | 1 => poset.le | 2 => poset.one | 3 => p | 4 => n | 5 => τ | _ => aleph1In M
  have hParamsN : ∀ i, params i ∈ N := fun i => by
    rcases i with _ | _ | _ | _ | _ | _ | _ <;> assumption
  refine elemSubmodel_sep_mem hEl hHTrans (φ := ψ) hParamsN hPN hDH ZFSet.sep_subset fun r hrP => ?_
  have hrH : r ∈ heredCardLtIn M θ := hHTrans _ (hEl.1 hPN) hrP
  rw [ZFSet.mem_sep, and_iff_right hrP,
    hψ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) (envCons r params)
      (fun i => by cases i <;> [exact hrH; exact hEl.1 (hParamsN _)])]
  simp only [envCons_zero, envCons_succ, params]
  refine or_congr (exists_congr fun β => and_congr_right fun hβ1 => ?_) Iff.rfl
  have hβH : β ∈ heredCardLtIn M θ := hHTrans _ (hEl.1 h1N) hβ1
  exact (hφFPM hθM hθReg hWθ poset hPowH (hEl.1 hLeN) (hEl.1 hOneN) hrH (hEl.1 hnN) hβH
    (hEl.1 hτN) _ rfl rfl rfl rfl rfl rfl rfl fun i => by
      rcases i with _ | _ | _ | _ | _ | _ | _ <;>
        first | exact hEl.1 hPN | exact hEl.1 hLeN | exact hEl.1 hOneN |
          exact hrH | exact hEl.1 hnN | exact hβH | exact hEl.1 hτN).symm

/-- **Witness Reflection for Forced Function Values**: if `a ∈ N` forces `(ň, β̌) ∈ τ` for some
`β ∈ ω₁^M`, then there exists `β ∈ N ∩ ω₁^M` such that `a` forces `(ň, β̌) ∈ τ`. -/
theorem elemSubmodel_forces_fun_value_witness {θ N : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (h1θ : aleph1In M ∈ θ)
    (poset : ForcingPoset M) (hPowH : TransitiveModel.powersetIn M poset.P ∈ heredCardLtIn M θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (hPN : poset.P ∈ N) (hLeN : poset.le ∈ N) (hOneN : poset.one ∈ N)
    {a τ n : ZFSet.{u}} (haN : a ∈ N) (hτN : τ ∈ N) (hnW : n ∈ ZFSet.omega.{u})
    (hex : ∃ β ∈ aleph1In M,
      ForcesMem poset a (opairName poset.one (check poset.one n) (check poset.one β)) τ) :
    ∃ β ∈ N ∩ aleph1In M,
      ForcesMem poset a (opairName poset.one (check poset.one n) (check poset.one β)) τ := by
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have h1N : aleph1In M ∈ N := elemSubmodel_aleph1In_mem hθM hθReg h1θ hEl ⟨poset.P, hPN⟩
  have hnN : n ∈ N := elemSubmodel_omega_subset hθM hθReg hWθ hEl ⟨poset.P, hPN⟩ hnW
  obtain ⟨φFPM, hφFPM⟩ := exists_formula_forcesPairMem (M := M)
  -- `0=β, 1=P, 2=le, 3=one, 4=a, 5=n, 6=τ, 7=ω₁`
  let sh : ℕ → ℕ := fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 5 | 5 => 0 | _ => 6
  let φ : ZFFormula := (ZFFormula.mem 0 7).and (φFPM.reindex sh)
  let ρ : ℕ → ZFSet.{u} := fun
    | 0 => poset.P | 1 => poset.le | 2 => poset.one | 3 => a | 4 => n | 5 => τ | _ => aleph1In M
  have hρN : ∀ i, ρ i ∈ N := fun i => by rcases i with _ | _ | _ | _ | _ | _ | _ <;> assumption
  have hRealIff : ∀ β ∈ heredCardLtIn M θ,
      Realize { z | z ∈ heredCardLtIn M θ } φ (envCons β ρ) ↔
        β ∈ aleph1In M ∧
        ForcesMem poset a (opairName poset.one (check poset.one n) (check poset.one β)) τ := by
    intro β hβH
    simp only [φ, realize_and, realize_mem, realize_reindex, envCons_zero, envCons_succ, ρ]
    refine and_congr_right fun _ => ?_
    exact hφFPM hθM hθReg hWθ poset hPowH (hEl.1 hLeN) (hEl.1 hOneN) (hEl.1 haN)
      (hEl.1 hnN) hβH (hEl.1 hτN) _ rfl rfl rfl rfl rfl rfl rfl fun i => by
        rcases i with _ | _ | _ | _ | _ | _ | _ <;>
          first | exact hEl.1 hPN | exact hEl.1 hLeN | exact hEl.1 hOneN |
            exact hEl.1 haN | exact hEl.1 hnN | exact hβH | exact hEl.1 hτN
  obtain ⟨β₀, hβ₀1, hβ₀F⟩ := hex
  have hExH : ∃ β ∈ heredCardLtIn M θ, Realize { z | z ∈ heredCardLtIn M θ } φ (envCons β ρ) :=
    ⟨β₀, hHTrans _ (hEl.1 h1N) hβ₀1, (hRealIff β₀ (hHTrans _ (hEl.1 h1N) hβ₀1)).mpr ⟨hβ₀1, hβ₀F⟩⟩
  obtain ⟨β, hβN, hβReal⟩ := elemSubmodel_witness hEl hρN hExH
  obtain ⟨hβ1, hβF⟩ := (hRealIff β (hEl.1 hβN)).mp hβReal
  exact ⟨β, ZFSet.mem_inter.mpr ⟨hβN, hβ1⟩, hβF⟩

end ForcingAbsolutenessHTheta

/-! ## Section 2: Properness (`IsPredenseBelow`, `IsNGenericIn`, `IsProperIn`) and Axiom A -/

section ProperAndAxiomADefs

/-- A set `A` is **predense below `q`** in `poset` if every `r ≤ q` is compatible with some
`a ∈ A`. -/
def IsPredenseBelow (poset : ForcingPoset M) (A q : ZFSet.{u}) : Prop :=
  ∀ r, poset.Le r q → ∃ a ∈ A, poset.Compat r a

/-- A condition `q ∈ poset.P` is **`(N, poset)`-generic** if for every dense `D ∈ N` with
`D ⊆ poset.P`, `D ∩ N` is predense below `q`. -/
def IsNGenericIn (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M)
    (N q : ZFSet.{u}) : Prop :=
  q ∈ poset.P ∧ ∀ D ∈ N, D ⊆ poset.P → poset.IsDense D → IsPredenseBelow poset (D ∩ N) q

/-- A forcing poset `poset` in `M` is **proper** (`IsProperIn M poset`) if for every regular
cardinal `θ ∈ M` with `ω₁^M ∈ θ` and `𝒫^M(poset.P) ∈ H(θ)^M`, every countable elementary
submodel `N ≺ H(θ)^M` with `poset.P, poset.le ∈ N`, and every `p ∈ poset.P ∩ N`, there exists
an `(N, poset)`-generic condition `q ≤ p`. -/
def IsProperIn (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M) : Prop :=
  ∀ θ ∈ M, IsRegularCardinalIn M θ → aleph1In M ∈ θ →
    TransitiveModel.powersetIn M poset.P ∈ heredCardLtIn M θ →
    ∀ N, IsCountableElemSubmodel M N (heredCardLtIn M θ) →
      poset.P ∈ N → poset.le ∈ N →
      ∀ p ∈ poset.P, p ∈ N →
        ∃ q ∈ poset.P, poset.Le q p ∧ IsNGenericIn M poset N q

/-- A sequence `leSeq ∈ M` of relations `≤_n = apply leSeq n ⊆ poset.P × poset.P` (`n ∈ ω`)
witnesses Baumgartner's **Axiom A** for `poset` inside `M`. -/
def IsAxiomAWitnessIn (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M)
    (leSeq : ZFSet.{u}) : Prop :=
  IsFunction leSeq ∧ dom leSeq = ZFSet.omega.{u} ∧
  (∀ n ∈ ZFSet.omega.{u},
    apply leSeq n ⊆ ZFSet.prod poset.P poset.P ∧
    (∀ p ∈ poset.P, ZFSet.pair p p ∈ apply leSeq n) ∧
    (∀ p q r, ZFSet.pair p q ∈ apply leSeq n → ZFSet.pair q r ∈ apply leSeq n →
      ZFSet.pair p r ∈ apply leSeq n) ∧
    (∀ p q, ZFSet.pair p q ∈ apply leSeq n → poset.Le p q) ∧
    (∀ p q, ZFSet.pair p q ∈ apply leSeq (insert n n) → ZFSet.pair p q ∈ apply leSeq n)) ∧
  (∀ s ∈ M, ZFSet.IsFunc ZFSet.omega.{u} poset.P s →
    (∀ n ∈ ZFSet.omega.{u}, ZFSet.pair (apply s (insert n n)) (apply s n) ∈ apply leSeq n) →
    ∃ q ∈ poset.P, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair q (apply s n) ∈ apply leSeq n) ∧
  (∀ p ∈ poset.P, ∀ n ∈ ZFSet.omega.{u}, ∀ A ∈ M, poset.IsAntichain A →
    ∃ q ∈ poset.P, ZFSet.pair q p ∈ apply leSeq n ∧
      IsCountableIn M (ZFSet.sep (fun a => poset.Compat q a) A))

/-- Baumgartner's **Axiom A** inside `M`: there exists a sequence `leSeq ∈ M` witnessing Axiom A
for `poset`. -/
def IsAxiomAIn (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M) : Prop :=
  ∃ leSeq ∈ M, IsAxiomAWitnessIn M poset leSeq

end ProperAndAxiomADefs

/-! ## Section 3: Flagship Theorems 1 & 2 — CCC and Countably Closed Imply Proper -/

section CCCAndCountablyClosed

/-- **Flagship Theorem 1**: every ccc forcing poset in `M` is proper (every `p ∈ poset.P ∩ N`
is already `(N, poset)`-generic). -/
theorem isProperIn_of_hasCCC (poset : ForcingPoset M) (hccc : HasCCC M poset) :
    IsProperIn M poset := by
  intro θ hθM hθReg h1θ _ N hEl hPN hLeN p hpP _
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  refine ⟨p, hpP, poset.le_refl p hpP, hpP, fun D hDN hDSub hDense r hrp => ?_⟩
  obtain ⟨A, hAN, hAMax, hASubD⟩ :=
    elemSubmodel_exists_maxAntichain_in hθM hθReg hEl.2.2 poset hPN hLeN hDN hDSub hDense
  have hAM : A ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hAN)).1
  have hACnt : IsCountableIn M A := hccc A hAM hAMax.1
  have hASubN : A ⊆ N := elemSubmodel_countable_subset hθM hθReg hWθ hEl.2.2 hAN hACnt
  obtain ⟨a, haA, hCompat⟩ := hAMax.2 r hrp.mem_left
  exact ⟨a, ZFSet.mem_inter.mpr ⟨hASubD haA, hASubN haA⟩, hCompat⟩

/-- Helper: `PureDelta0` predicate for picking the `e`-least condition in `N ∩ enumD(n)` below
the previous condition. -/
private theorem pureDelta0_ccStep :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=q, 1=n, 2=r, 3=p, 4=N, 5=enumD, 6=le, 7=γ, 8=e, 9=P`
      (ρ 1 = ∅ ∧ ρ 0 = ρ 3) ∨
      (∃ k ∈ ρ 1, ρ 1 = insert k k ∧ ∃ prev ∈ ran (ρ 2), ZFSet.pair k prev ∈ ρ 2 ∧
        ∃ D ∈ ran (ρ 5), ZFSet.pair k D ∈ ρ 5 ∧
        ρ 0 ∈ ρ 4 ∧ ρ 0 ∈ D ∧ ZFSet.pair (ρ 0) prev ∈ ρ 6 ∧
        ∃ ξ ∈ ρ 7, ZFSet.pair ξ (ρ 0) ∈ ρ 8 ∧
          ∀ η ∈ ξ, ∀ q' ∈ ρ 9, ZFSet.pair η q' ∈ ρ 8 →
            ¬ (q' ∈ ρ 4 ∧ q' ∈ D ∧ ZFSet.pair q' prev ∈ ρ 6))) :=
  ((PureDelta0.isEmpty 1).and (PureDelta0.eq 0 3)).or
    (PureDelta0.bex 1 ((PureDelta0.isSucc 0 2).and
      (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
        (PureDelta0.bex_ran 7 ((PureDelta0.pair_mem 2 0 8).and
          ((PureDelta0.mem 3 7).and ((PureDelta0.mem 3 0).and
            ((PureDelta0.pair_mem 3 1 9).and
              (PureDelta0.bex 10 ((PureDelta0.pair_mem 0 4 12).and
                (PureDelta0.ball 0 (PureDelta0.ball 14
                  ((PureDelta0.pair_mem 1 0 14).imp
                    ((PureDelta0.mem 0 10).and ((PureDelta0.mem 0 3).and
                      (PureDelta0.pair_mem 0 4 12))).not))))))))))))))

/-- **Flagship Theorem 2**: every countably closed forcing poset in `M` is proper. -/
theorem isProperIn_of_isCountablyClosed (poset : ForcingPoset M)
    (hClosed : IsCountablyClosedIn M poset) :
    IsProperIn M poset := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  intro θ hθM hθReg _ _ N hEl hPN hLeN p hpP hpN
  have hpM : p ∈ M := hTrans poset.P_mem hpP
  -- Collect `𝒟 = { D ∈ N | D ⊆ poset.P ∧ poset.IsDense D } ∈ M`.
  let 𝒟 := ZFSet.sep (fun D => D ⊆ poset.P ∧ poset.IsDense D) N
  have h𝒟M : 𝒟 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ 0 ⊆ ρ 1 ∧ ∀ u ∈ ρ 1, ∃ d ∈ ρ 0, ZFSet.pair d u ∈ ρ 2) :=
      (PureDelta0.subset 0 1).and (PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 4)))
    have hD1 := hRaw.toDefinable1 (M := M) [poset.P, poset.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> [exact poset.P_mem; exact poset.le_mem])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ, ForcingPoset.IsDense, ForcingPoset.Le]) hEl.1
  rcases ZFSet.eq_empty_or_nonempty 𝒟 with h𝒟0 | ⟨D₀, hD₀𝒟⟩
  · refine ⟨p, hpP, poset.le_refl p hpP, hpP, fun D hDN hDSub hDense => ?_⟩
    exfalso; exact ZFSet.notMem_empty D (h𝒟0 ▸ ZFSet.mem_sep.mpr ⟨hDN, hDSub, hDense⟩)
  · have h𝒟Cnt : IsCountableIn M 𝒟 :=
      isCountableIn_of_subset h𝒟M hEl.1 ZFSet.sep_subset hEl.2.1
    obtain ⟨enumD, hEnumM, hEnumSurj⟩ :=
      hasSurjectionIn_of_hasInjectionIn h𝒟M hW hD₀𝒟 h𝒟Cnt
    obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice poset.P_mem
    let l := [p, N, enumD, poset.le, γ, e, poset.P]
    have hl : ∀ z ∈ l, z ∈ M := fun z hz => by
      simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hpM
      · exact hEl.1
      · exact hEnumM
      · exact poset.le_mem
      · exact hγM
      · exact heM
      · exact poset.P_mem
    obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def pureDelta0_ccStep poset.P_mem l hl
    let G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r =>
      ZFSet.sep (fun q =>
        (n = ∅ ∧ q = p) ∨
        (∃ k ∈ n, n = insert k k ∧ ∃ prev ∈ ran r, ZFSet.pair k prev ∈ r ∧
          ∃ D ∈ ran enumD, ZFSet.pair k D ∈ enumD ∧
          q ∈ N ∧ q ∈ D ∧ poset.Le q prev ∧
          ∃ ξ ∈ γ, ZFSet.pair ξ q ∈ e ∧
            ∀ η ∈ ξ, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e →
              ¬ (q' ∈ N ∧ q' ∈ D ∧ poset.Le q' prev))) poset.P
    -- Define `step(n, r) = ⋃₀ (G n r)` so each stage is a single condition in `poset.P ∩ N`!
    let H : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r => ZFSet.sUnion (G n r)
    have hHM : ∀ n ∈ M, ∀ r ∈ M, H n r ∈ M := fun n hn r hr =>
      TransitiveModel.sUnion_mem (hGM n hn r hr)
    have hHDef : Definable3 M (fun n r y => y = H n r) := by
      have hEx : DefinablePred M (fun ρ =>
          ∃ s ∈ M, s = G (ρ 0) (ρ 1) ∧ ρ 2 = ZFSet.sUnion s) :=
        DefinablePred.ex ((hGDef.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).and
          (PureDelta0.isSUnion 0 3).toDefinablePred)
      exact hEx.of_iff fun ρ hρ =>
        ⟨fun ⟨s, _, hs, hy⟩ => by dsimp only [H]; rw [hy, hs],
         fun hy => ⟨G (ρ 0) (ρ 1), hGM _ (hρ 0) _ (hρ 1), rfl, hy⟩⟩
    let s := wfRecGraph H ZFSet.omega.{u}
    have hsM : s ∈ M := wfRecGraph_mem hHM hHDef hW
    have hStage : ∀ k : ℕ,
        wfRec H (zfNat.{u} k) ∈ poset.P ∧ wfRec H (zfNat.{u} k) ∈ N ∧
        (k = 0 → wfRec H (zfNat.{u} 0) = p) ∧
        (∀ m : ℕ, k = m + 1 →
          wfRec H (zfNat.{u} (m + 1)) ∈ apply enumD (zfNat.{u} m) ∧
          poset.Le (wfRec H (zfNat.{u} (m + 1))) (wfRec H (zfNat.{u} m))) := by
      intro k; induction k with
      | zero =>
        have hG0 : G (zfNat.{u} 0) (wfRecGraph H (zfNat.{u} 0)) = {p} := by
          ext q; simp only [G, ZFSet.mem_sep, ZFSet.mem_singleton, zfNat]
          exact ⟨fun ⟨_, h⟩ => by
              rcases h with ⟨_, hq⟩ | ⟨k, hk, _⟩
              · exact hq
              · exact (ZFSet.notMem_empty _ hk).elim,
            fun hq => ⟨hq ▸ hpP, Or.inl ⟨trivial, hq⟩⟩⟩
        have h0 : wfRec H (zfNat.{u} 0) = p := by
          rw [wfRec_eq]; change ZFSet.sUnion (G (zfNat.{u} 0) _) = p
          rw [hG0, ZFSet.sUnion_singleton]
        exact ⟨h0.symm ▸ hpP, h0.symm ▸ hpN, fun _ => h0, fun _ h => by omega⟩
      | succ m ih =>
        obtain ⟨hmP, hmN, _, _⟩ := ih
        have hDmIn : apply enumD (zfNat.{u} m) ∈ 𝒟 :=
          apply_mem_codomain hEnumSurj.1 (zfNat_mem_omega m)
        obtain ⟨hDmN, hDmSub, hDmDense⟩ := ZFSet.mem_sep.mp hDmIn
        obtain ⟨d₀, hd₀D, hd₀N, hd₀Le⟩ :=
          elemSubmodel_dense_witness hθM hθReg hEl.2.2 poset hPN hLeN hDmN hDmDense hmP hmN
        obtain ⟨ξ₀, hξ₀γ, hξ₀d₀⟩ := heSurj d₀ (hDmSub hd₀D)
        let S : Set Ordinal.{u} :=
          { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ q ∈ poset.P, ZFSet.pair ξ q ∈ e ∧
            q ∈ N ∧ q ∈ apply enumD (zfNat.{u} m) ∧ poset.Le q (wfRec H (zfNat.{u} m)) }
        obtain ⟨ξ, hξγ, hξrk, q₀, hq₀P, hξq₀, hq₀N, hq₀D, hq₀Le⟩ :=
          WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
            ⟨ξ₀.rank, ξ₀, hξ₀γ, rfl, d₀, hDmSub hd₀D, hξ₀d₀, hd₀N, hd₀D, hd₀Le⟩
        have hMin : ∀ η ∈ ξ, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e →
            ¬ (q' ∈ N ∧ q' ∈ apply enumD (zfNat.{u} m) ∧ poset.Le q' (wfRec H (zfNat.{u} m))) :=
          fun η hη q' hq' hηq' ⟨h1, h2, h3⟩ =>
            WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
              ⟨η, hγOrd.isTransitive _ hξγ hη, rfl, q', hq', hηq', h1, h2, h3⟩
              (hξrk ▸ ZFSet.rank_lt_of_mem hη)
        have hGsucc : G (zfNat.{u} (m + 1)) (wfRecGraph H (zfNat.{u} (m + 1))) = {q₀} := by
          ext q; simp only [G, ZFSet.mem_sep, ZFSet.mem_singleton]
          have hne0 : zfNat.{u} (m + 1) ≠ ∅ := fun h =>
            ZFSet.notMem_empty (zfNat m) (h ▸ ZFSet.mem_insert _ _)
          have hDpair : ZFSet.pair (zfNat.{u} m) (apply enumD (zfNat.{u} m)) ∈ enumD :=
            pair_apply_mem (isFunction_of_isFunc hEnumSurj.1)
              ((dom_eq_of_isFunc hEnumSurj.1).symm ▸ zfNat_mem_omega m)
          constructor
          · rintro ⟨hqP, ⟨h0, _⟩ | ⟨k, hk, hkeq, prev, _, hkp, D, _, hkD, hqN, hqD, hqLe,
                ξ', hξ'γ, hξ'q, hMin'⟩⟩
            · exact (hne0 h0).elim
            · obtain ⟨j, rfl⟩ := mem_omega_iff.mp
                (isOrdinal_omega.isTransitive.mem_trans hk (zfNat_mem_omega (m + 1)))
              have hjm : j = m := Nat.succ.inj (zfNat_injective hkeq.symm)
              subst j
              obtain ⟨k', _, hpk⟩ := mem_wfRecGraph.mp hkp
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpk
              have hDeq : D = apply enumD (zfNat.{u} m) :=
                (isFunction_of_isFunc hEnumSurj.1).2 _ D _ hkD hDpair
              subst hDeq
              have hξEq : ξ' = ξ := by
                rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξγ) with
                  hlt | heq | hgt
                · exact (hMin ξ' hlt q hqP hξ'q ⟨hqN, hqD, hqLe⟩).elim
                · exact heq
                · exact (hMin' ξ hgt q₀ hq₀P hξq₀ ⟨hq₀N, hq₀D, hq₀Le⟩).elim
              subst hξEq
              exact (isFunction_of_isFunc heFunc).2 ξ' q q₀ hξ'q hξq₀
          · rintro rfl
            exact ⟨hq₀P, Or.inr ⟨zfNat m, ZFSet.mem_insert _ _, rfl, wfRec H (zfNat m),
              mem_ran.mpr ⟨zfNat m, mem_wfRecGraph.mpr ⟨zfNat m, ZFSet.mem_insert _ _, rfl⟩⟩,
              mem_wfRecGraph.mpr ⟨zfNat m, ZFSet.mem_insert _ _, rfl⟩,
              apply enumD (zfNat m), mem_ran.mpr ⟨zfNat m, hDpair⟩, hDpair,
              hq₀N, hq₀D, hq₀Le, ξ, hξγ, hξq₀, hMin⟩⟩
        have hEq : wfRec H (zfNat.{u} (m + 1)) = q₀ := by
          rw [wfRec_eq]; change ZFSet.sUnion (G (zfNat.{u} (m + 1)) _) = q₀
          rw [hGsucc, ZFSet.sUnion_singleton]
        refine ⟨hEq.symm ▸ hq₀P, hEq.symm ▸ hq₀N, fun h => by omega, fun m' hm' => ?_⟩
        have hmm : m' = m := Nat.succ.inj hm'.symm
        subst hmm; exact ⟨hEq.symm ▸ hq₀D, hEq.symm ▸ hq₀Le⟩
    have hsFunc : ZFSet.IsFunc ZFSet.omega.{u} poset.P s := by
      refine ⟨fun pr hpr => ?_, fun k hk => ?_⟩
      · obtain ⟨k, hkW, rfl⟩ := mem_wfRecGraph.mp hpr
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hkW
        exact ZFSet.pair_mem_prod.mpr ⟨hkW, (hStage m).1⟩
      · refine ⟨wfRec H k, mem_wfRecGraph.mpr ⟨k, hk, rfl⟩, fun y hy => ?_⟩
        obtain ⟨k', _, hp'⟩ := mem_wfRecGraph.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        rfl
    have hsApp : ∀ m : ℕ, apply s (zfNat.{u} m) = wfRec H (zfNat.{u} m) := fun m =>
      apply_eq_of_mem (isFunction_of_isFunc hsFunc)
        (mem_wfRecGraph.mpr ⟨zfNat m, zfNat_mem_omega m, rfl⟩)
    obtain ⟨q, hqP, hqLe⟩ :=
      (isCountablyClosedIn_iff_isSigmaClosed poset).mp hClosed s hsM hsFunc fun m => by
        rw [hsApp (m + 1), hsApp m]; exact ((hStage (m + 1)).2.2.2 m rfl).2
    refine ⟨q, hqP, ?_, hqP, fun D hDN hDSub hDense r hrq => ?_⟩
    · have h0 := hqLe 0; rw [hsApp 0, (hStage 0).2.2.1 rfl] at h0; exact h0
    · obtain ⟨k, hkW, hkD⟩ := hEnumSurj.2 D (ZFSet.mem_sep.mpr ⟨hDN, hDSub, hDense⟩)
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hkW
      have hDeq : D = apply enumD (zfNat.{u} m) :=
        (apply_eq_of_mem (isFunction_of_isFunc hEnumSurj.1) hkD).symm
      have hm1 := hqLe (m + 1)
      rw [hsApp (m + 1)] at hm1
      refine ⟨wfRec H (zfNat (m + 1)),
        ZFSet.mem_inter.mpr ⟨hDeq ▸ ((hStage (m + 1)).2.2.2 m rfl).1, (hStage (m + 1)).2.1⟩,
        r, hrq.mem_left, poset.le_refl r hrq.mem_left, hrq.trans hm1⟩

theorem isProperIn_of_isSigmaClosed (poset : ForcingPoset M) (hClosed : IsSigmaClosed M poset) :
    IsProperIn M poset :=
  isProperIn_of_isCountablyClosed poset ((isCountablyClosedIn_iff_isSigmaClosed poset).mpr hClosed)

end CCCAndCountablyClosed

/-! ## Section 4: Flagship Theorem 3 — Axiom A Implies Proper -/

section AxiomAImpliesProper

/-- `PureFormula` characterizing `IsAxiomAWitnessIn M poset leSeq` over `H(θ)^M`
(indices: `0=leSeq, 1=P, 2=le, 3=ω`). -/
private theorem exists_formula_isAxiomAWitness :
    ∃ φ : ZFFormula, ∀ {θ : ZFSet.{u}}, θ ∈ M → IsRegularCardinalIn M θ →
      ZFSet.omega.{u} ∈ θ → ∀ (poset : ForcingPoset M),
      poset.P ∈ heredCardLtIn M θ → poset.le ∈ heredCardLtIn M θ →
      ∀ {leSeq : ZFSet.{u}}, leSeq ∈ heredCardLtIn M θ → ∀ (ρ : ℕ → ZFSet.{u}),
      ρ 0 = leSeq → ρ 1 = poset.P → ρ 2 = poset.le → ρ 3 = ZFSet.omega.{u} →
      (∀ i, ρ i ∈ heredCardLtIn M θ) →
      (Realize { z | z ∈ heredCardLtIn M θ } φ ρ ↔ IsAxiomAWitnessIn M poset leSeq) := by
  -- Helper: `ρ a ∈ apply (ρ f) (ρ k)` via `∃ R ∈ ran (ρ f), pair (ρ k) R ∈ ρ f ∧ ρ a ∈ R`.
  -- 1. `IsFunction (ρ 0) ∧ dom (ρ 0) = ρ 3`
  have hDomEq : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ k ∈ dom (ρ 0), k ∈ ρ 3) ∧ (∀ k ∈ ρ 3, k ∈ dom (ρ 0))) :=
    (PureDelta0.ball_dom 0 (PureDelta0.mem 0 4)).and (PureDelta0.ball 3 (PureDelta0.mem_dom 0 1))
  -- 2. For all `n ∈ ω`, `R = apply leSeq n` and `R' = apply leSeq (insert n n)` satisfy preorder,
  --    refining `le`, and `R' ⊆ R`:
  have hOrder : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ n ∈ ρ 3, ∀ R ∈ ran (ρ 0), ZFSet.pair n R ∈ ρ 0 →
        (∀ pr ∈ R, ∃ p q, pr = ZFSet.pair p q ∧ p ∈ ρ 1 ∧ q ∈ ρ 1) ∧
        (∀ p ∈ ρ 1, ZFSet.pair p p ∈ R) ∧
        (∀ p ∈ ρ 1, ∀ q ∈ ρ 1, ∀ r ∈ ρ 1,
          ZFSet.pair p q ∈ R → ZFSet.pair q r ∈ R → ZFSet.pair p r ∈ R) ∧
        (∀ p q, ZFSet.pair p q ∈ R → ZFSet.pair p q ∈ ρ 2) ∧
        (∀ sn ∈ ρ 3, sn = insert n n → ∀ R' ∈ ran (ρ 0), ZFSet.pair sn R' ∈ ρ 0 → R' ⊆ R)) :=
    PureDelta0.ball 3 (PureDelta0.ball_ran 1 ((PureDelta0.pair_mem 1 0 2).imp
      ((PureDelta0.ball 0 (PureDelta0.bex_pair 0
          ((PureDelta0.mem 1 6).and (PureDelta0.mem 0 6)))).and
       ((PureDelta0.ball 3 (PureDelta0.pair_mem 0 0 1)).and
        ((PureDelta0.ball 3 (PureDelta0.ball 4 (PureDelta0.ball 5
          ((PureDelta0.pair_mem 2 1 3).imp
            ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.pair_mem 2 0 3)))))).and
         ((PureDelta0.ball_pair_mem 0 (PureDelta0.pair_mem 1 0 6)).and
          (PureDelta0.ball 5 ((PureDelta0.isSucc 2 0).imp
            (PureDelta0.ball_ran 3 ((PureDelta0.pair_mem 1 0 4).imp
              (PureDelta0.subset 0 2)))))))))))
  -- 3. Fusion: `∀ s ∈ T, IsFunc ω P s → (∀ n ∈ ω, ...) → ∃ q ∈ P, ∀ n ∈ ω, ...`
  have hFusionBody : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=s, 1=leSeq, 2=P, 3=le, 4=ω`
      ZFSet.IsFunc (ρ 4) (ρ 2) (ρ 0) →
      (∀ n ∈ ρ 4, ∀ sn ∈ ρ 4, sn = insert n n →
        ∀ a ∈ ρ 2, ZFSet.pair n a ∈ ρ 0 →
        ∀ b ∈ ρ 2, ZFSet.pair sn b ∈ ρ 0 →
        ∀ R ∈ ran (ρ 1), ZFSet.pair n R ∈ ρ 1 → ZFSet.pair b a ∈ R) →
      ∃ q ∈ ρ 2, ∀ n ∈ ρ 4, ∀ a ∈ ρ 2, ZFSet.pair n a ∈ ρ 0 →
        ∀ R ∈ ran (ρ 1), ZFSet.pair n R ∈ ρ 1 → ZFSet.pair q a ∈ R) :=
    (PureDelta0.isFunc 4 2 0).imp
      ((PureDelta0.ball 4 (PureDelta0.ball 5 ((PureDelta0.isSucc 1 0).imp
        (PureDelta0.ball 4 ((PureDelta0.pair_mem 2 0 3).imp
          (PureDelta0.ball 5 ((PureDelta0.pair_mem 2 0 4).imp
            (PureDelta0.ball_ran 5 ((PureDelta0.pair_mem 4 0 6).imp
              (PureDelta0.pair_mem 1 2 0)))))))))).imp
       (PureDelta0.bex 2 (PureDelta0.ball 5 (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 3).imp
         (PureDelta0.ball_ran 4 ((PureDelta0.pair_mem 2 0 5).imp
           (PureDelta0.pair_mem 3 1 0))))))))
  -- 4. Countable compatibility:
  -- `∀ A ∈ T, IsAntichain(P, le, A) → ∀ p ∈ P, ∀ n ∈ ω, ∃ q ∈ P, (q,p) ∈ apply leSeq n ∧
  --   ∃ B ∈ T, (∀ a ∈ A, a ∈ B ↔ Compat q a) ∧ B ⊆ A ∧ ∃ f ∈ T, IsInjection B ω f`
  have hCompat (a b pIdx leIdx : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ w ∈ ρ pIdx, ZFSet.pair w (ρ a) ∈ ρ leIdx ∧ ZFSet.pair w (ρ b) ∈ ρ leIdx) :=
    PureDelta0.bex pIdx
      ((PureDelta0.pair_mem 0 (a + 1) (leIdx + 1)).and (PureDelta0.pair_mem 0 (b + 1) (leIdx + 1)))
  have hInj (bIdx wIdx fIdx : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      IsInjection (ρ bIdx) (ρ wIdx) (ρ fIdx)) :=
    ((PureDelta0.isFunc bIdx wIdx fIdx).and
      (PureDelta0.ball bIdx (PureDelta0.ball (bIdx + 1) (PureDelta0.ball (wIdx + 2)
        ((PureDelta0.pair_mem 2 0 (fIdx + 3)).imp
          ((PureDelta0.pair_mem 1 0 (fIdx + 3)).imp (PureDelta0.eq 2 1))))))).of_iff
      fun _ => Iff.rfl
  -- Inside `all` (`0=A, 1=leSeq, 2=P, 3=le, 4=ω`),
  -- `ball 2` (`0=p, 1=A, 2=leSeq, 3=P, 4=le, 5=ω`),
  -- `ball 5` (`0=n, 1=p, 2=A, 3=leSeq, 4=P, 5=le, 6=ω`),
  -- `bex 4` (`0=q, 1=n, 2=p, 3=A, 4=leSeq, 5=P, 6=le, 7=ω`),
  -- `ex` (`0=B, 1=q, 2=n, 3=p, 4=A, 5=leSeq, 6=P, 7=le, 8=ω`),
  -- `ex` (`0=f, 1=B, 2=q, 3=n, 4=p, 5=A, 6=leSeq, 7=P, 8=le, 9=ω`)
  have hAnti : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 ⊆ ρ 2 ∧ ∀ u ∈ ρ 0, ∀ v ∈ ρ 0, u ≠ v →
        ¬ ∃ w ∈ ρ 2, ZFSet.pair w u ∈ ρ 3 ∧ ZFSet.pair w v ∈ ρ 3) :=
    (PureDelta0.subset 0 2).and (PureDelta0.ball 0 (PureDelta0.ball 1
      ((PureDelta0.eq 1 0).not.imp (hCompat 1 0 4 5).not)))
  have hBSpec : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 ⊆ ρ 4 ∧ ∀ a ∈ ρ 4, a ∈ ρ 0 ↔
        ∃ w ∈ ρ 6, ZFSet.pair w (ρ 1) ∈ ρ 7 ∧ ZFSet.pair w a ∈ ρ 7) :=
    (PureDelta0.subset 0 4).and
      (PureDelta0.ball 4 ((PureDelta0.mem 0 1).iff (hCompat 2 0 7 8)))
  have hCountCompat : PureFormula (fun T ρ =>
      ∀ A ∈ T, (A ⊆ ρ 1 ∧ ∀ u ∈ A, ∀ v ∈ A, u ≠ v →
        ¬ ∃ w ∈ ρ 1, ZFSet.pair w u ∈ ρ 2 ∧ ZFSet.pair w v ∈ ρ 2) →
      ∀ p ∈ ρ 1, ∀ n ∈ ρ 3, ∃ q ∈ ρ 1,
        (∃ R ∈ ran (ρ 0), ZFSet.pair n R ∈ ρ 0 ∧ ZFSet.pair q p ∈ R) ∧
        ∃ B ∈ T, (B ⊆ A ∧ ∀ a ∈ A, a ∈ B ↔
            ∃ w ∈ ρ 1, ZFSet.pair w q ∈ ρ 2 ∧ ZFSet.pair w a ∈ ρ 2) ∧
          ∃ f ∈ T, IsInjection B (ρ 3) f) :=
    PureFormula.all (hAnti.toPureFormula.imp
      (PureFormula.ball 2 (PureFormula.ball 5 (PureFormula.bex 4
        ((PureDelta0.bex_ran 4 ((PureDelta0.pair_mem 2 0 5).and
            (PureDelta0.pair_mem 1 3 0))).toPureFormula.and
          (PureFormula.ex (hBSpec.toPureFormula.and (hInj 1 9 0).toPureFormula.ex)))))))
  have hFull := ((pureDelta0_isFunction 0).and (hDomEq.and hOrder)).toPureFormula.and
    ((PureFormula.all hFusionBody.toPureFormula).and hCountCompat)
  obtain ⟨φ, hφ⟩ := hFull
  refine ⟨φ, fun {θ} hθM hθReg hWθ poset hPH hLeH {leSeq} hleSeqH ρ h0 h1 h2 h3 hρH => ?_⟩
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hWH : ZFSet.omega.{u} ∈ heredCardLtIn M θ := omega_mem_heredCardLtIn hθM hθReg.1 hWθ
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) ρ hρH]
  simp only [envCons_zero, envCons_succ, h0, h1, h2, h3, Set.mem_ofPred_eq]
  -- Helper: any subset of `poset.P` in `M`, any `s : ω → poset.P` in `M`, and any `f : B ↪ ω`
  -- (`B ⊆ poset.P`) in `M` automatically belongs to `H(θ)^M`!
  have hSubH : ∀ A ∈ M, A ⊆ poset.P → A ∈ heredCardLtIn M θ := fun A hAM hAP =>
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hAM hPH hAP
  have hSeqH : ∀ s ∈ M, ZFSet.IsFunc ZFSet.omega.{u} poset.P s → s ∈ heredCardLtIn M θ :=
    fun s hsM hsF => subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hsM
      (prod_mem_heredCardLtIn hθM hθReg hWθ hWH hPH) hsF.1
  have hCntAbs : ∀ B ∈ heredCardLtIn M θ,
      (∃ f ∈ heredCardLtIn M θ, IsInjection B ZFSet.omega.{u} f) ↔ IsCountableIn M B :=
    fun B hBH =>
      ⟨fun ⟨f, hfH, hf⟩ => ⟨f, ((mem_heredCardLtIn hθM hθReg.1).mp hfH).1, hf⟩,
       fun ⟨f, hfM, hf⟩ => ⟨f, subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hfM
         (prod_mem_heredCardLtIn hθM hθReg hWθ hBH hWH) hf.1.1, hf⟩⟩
  unfold IsAxiomAWitnessIn
  constructor
  · rintro ⟨⟨hFn, ⟨hDom1, hDom2⟩, hOrd⟩, hFus, hCC⟩
    have hDom : dom leSeq = ZFSet.omega.{u} := ZFSet.ext fun k => ⟨hDom1 k, hDom2 k⟩
    refine ⟨hFn, hDom, fun n hn => ?_, fun s hsM hsF hDesc => ?_, fun p hp n hn A hAM hAAnti => ?_⟩
    · have hnp : ZFSet.pair n (apply leSeq n) ∈ leSeq := pair_apply_mem hFn (hDom ▸ hn)
      obtain ⟨hSub, hRefl, hTr, hRef, hMon⟩ := hOrd n hn _ (mem_ran.mpr ⟨n, hnp⟩) hnp
      have hsn : ZFSet.pair (insert n n) (apply leSeq (insert n n)) ∈ leSeq :=
        pair_apply_mem hFn (hDom ▸ ZFSet.omega_succ hn)
      refine ⟨fun pr hpr => ?_, hRefl, fun a b c hab hbc => ?_, hRef, fun a b hab =>
          hMon (insert n n) (ZFSet.omega_succ hn) rfl _ (mem_ran.mpr ⟨_, hsn⟩) hsn hab⟩
      · obtain ⟨a, b, rfl, ha, hb⟩ := hSub pr hpr
        exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
      · obtain ⟨u, v, hp1, haP, hbP⟩ := hSub _ hab
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
        obtain ⟨u', v', hp2, _, hcP⟩ := hSub _ hbc
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
        exact hTr a haP b hbP c hcP hab hbc
    · obtain ⟨q, hqP, hqAll⟩ := hFus s (hSeqH s hsM hsF) hsF fun n hn sn _ hEq a _ hna b _ hsnb
          R _ hnR => by
        subst hEq
        have haEq : a = apply s n := (apply_eq_of_mem (isFunction_of_isFunc hsF) hna).symm
        have hbEq : b = apply s (insert n n) :=
          (apply_eq_of_mem (isFunction_of_isFunc hsF) hsnb).symm
        have hREq : R = apply leSeq n := (apply_eq_of_mem hFn hnR).symm
        subst haEq; subst hbEq; subst hREq; exact hDesc n hn
      refine ⟨q, hqP, fun n hn => ?_⟩
      exact hqAll n hn (apply s n) (apply_mem_codomain hsF hn)
        (pair_apply_mem (isFunction_of_isFunc hsF) ((dom_eq_of_isFunc hsF).symm ▸ hn))
        (apply leSeq n) (mem_ran.mpr ⟨n, pair_apply_mem hFn (hDom ▸ hn)⟩)
        (pair_apply_mem hFn (hDom ▸ hn))
    · obtain ⟨q, hqP, ⟨R, _, hnR, hqp⟩, B, hBH, ⟨hBA, hBiff⟩, hf⟩ :=
        hCC A (hSubH A hAM hAAnti.1) hAAnti p hp n hn
      have hBEq : B = ZFSet.sep (fun a => poset.Compat q a) A := by
        ext a; rw [ZFSet.mem_sep]
        exact ⟨fun haB => ⟨hBA haB, (hBiff a (hBA haB)).mp haB⟩,
          fun ⟨haA, hC⟩ => (hBiff a haA).mpr hC⟩
      have hREq : R = apply leSeq n := (apply_eq_of_mem hFn hnR).symm
      exact ⟨q, hqP, hREq ▸ hqp, hBEq ▸ (hCntAbs B hBH).mp hf⟩
  · rintro ⟨hFn, hDom, hOrd, hFus, hCC⟩
    refine ⟨⟨hFn, ⟨fun k hk => hDom ▸ hk, fun k hk => hDom.symm ▸ hk⟩, fun n hn R _ hnR => ?_⟩,
      fun s hsH hsF hDesc => ?_, fun A hAH hAAnti p hp n hn => ?_⟩
    · have hREq : R = apply leSeq n := (apply_eq_of_mem hFn hnR).symm
      subst hREq
      obtain ⟨hSub, hRefl, hTr, hRef, hMon⟩ := hOrd n hn
      refine ⟨fun pr hpr => let ⟨a, ha, b, hb, hEq⟩ := ZFSet.mem_prod.mp (hSub hpr);
          ⟨a, b, hEq, ha, hb⟩, hRefl, fun a _ b _ c _ => hTr a b c, hRef,
        fun sn _ hEq R' _ hsnR' => ?_⟩
      subst hEq
      have hR'Eq : R' = apply leSeq (insert n n) := (apply_eq_of_mem hFn hsnR').symm
      subst hR'Eq
      intro pr hpr
      obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp ((hOrd _ (ZFSet.omega_succ hn)).1 hpr)
      exact hMon a b hpr
    · have hsM := ((mem_heredCardLtIn hθM hθReg.1).mp hsH).1
      obtain ⟨q, hqP, hqAll⟩ := hFus s hsM hsF fun n hn => by
        exact hDesc n hn (insert n n) (ZFSet.omega_succ hn) rfl
          (apply s n) (apply_mem_codomain hsF hn)
          (pair_apply_mem (isFunction_of_isFunc hsF) ((dom_eq_of_isFunc hsF).symm ▸ hn))
          (apply s (insert n n)) (apply_mem_codomain hsF (ZFSet.omega_succ hn))
          (pair_apply_mem (isFunction_of_isFunc hsF)
            ((dom_eq_of_isFunc hsF).symm ▸ ZFSet.omega_succ hn))
          (apply leSeq n) (mem_ran.mpr ⟨n, pair_apply_mem hFn (hDom ▸ hn)⟩)
          (pair_apply_mem hFn (hDom ▸ hn))
      refine ⟨q, hqP, fun n hn a _ hna R _ hnR => ?_⟩
      have haEq : a = apply s n := (apply_eq_of_mem (isFunction_of_isFunc hsF) hna).symm
      have hREq : R = apply leSeq n := (apply_eq_of_mem hFn hnR).symm
      subst haEq; subst hREq; exact hqAll n hn
    · have hAM := ((mem_heredCardLtIn hθM hθReg.1).mp hAH).1
      obtain ⟨q, hqP, hqp, hBCnt⟩ := hCC p hp n hn A hAM hAAnti
      let B := ZFSet.sep (fun a => poset.Compat q a) A
      have hBM : B ∈ M := by
        have hqM := TransitiveModel.trans poset.P_mem hqP
        have hP : Definable1 M (fun a => poset.Compat q a) :=
          ((poset.delta0_compat 0 1).spec hqM).toDefinable.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ]
        exact TransitiveModel.sep_mem_of_definable hP hAM
      have hBH : B ∈ heredCardLtIn M θ :=
        hSubH B hBM (fun a ha => hAAnti.1 (ZFSet.mem_sep.mp ha).1)
      exact ⟨q, hqP, ⟨apply leSeq n, mem_ran.mpr ⟨n, pair_apply_mem hFn (hDom ▸ hn)⟩,
          pair_apply_mem hFn (hDom ▸ hn), hqp⟩,
        B, hBH, ⟨ZFSet.sep_subset, fun a haA => by rw [ZFSet.mem_sep]; exact and_iff_right haA⟩,
        (hCntAbs B hBH).mpr hBCnt⟩

/-- Helper: given an Axiom A witness `leSeq ∈ N` and a maximal antichain `A ∈ N` and `p ∈ P ∩ N`,
there exists `q ∈ N` with `q ≤_n p` such that `{a ∈ A | poset.Compat q a}` is countable in `M`. -/
private theorem axiomA_step_witness_in_N {θ N : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (h1θ : aleph1In M ∈ θ)
    (poset : ForcingPoset M) (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (hPN : poset.P ∈ N) (hLeN : poset.le ∈ N)
    {leSeq : ZFSet.{u}} (hleSeqN : leSeq ∈ N) (hWit : IsAxiomAWitnessIn M poset leSeq)
    {p A n : ZFSet.{u}} (hpP : p ∈ poset.P) (hpN : p ∈ N)
    (hAN : A ∈ N) (hAAnti : poset.IsAntichain A) (hnW : n ∈ ZFSet.omega.{u}) :
    ∃ q ∈ poset.P, q ∈ N ∧ ZFSet.pair q p ∈ apply leSeq n ∧
      IsCountableIn M (ZFSet.sep (fun a => poset.Compat q a) A) := by
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hWN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hWθ hEl ⟨poset.P, hPN⟩
  have hnN : n ∈ N := elemSubmodel_omega_subset hθM hθReg hWθ hEl ⟨poset.P, hPN⟩ hnW
  have hAM : A ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hAN)).1
  -- Build a `PureFormula` in `(q, P, le, leSeq, p, n, A, ω)`:
  -- `q ∈ P ∧ (∃ R ∈ ran leSeq, (n,R) ∈ leSeq ∧ (q,p) ∈ R) ∧
  --  ∃ B ∈ T, (B ⊆ A ∧ ∀ a ∈ A, a ∈ B ↔ Compat q a) ∧ ∃ f ∈ T, IsInjection B ω f`
  have hCompat (a b pIdx leIdx : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ w ∈ ρ pIdx, ZFSet.pair w (ρ a) ∈ ρ leIdx ∧ ZFSet.pair w (ρ b) ∈ ρ leIdx) :=
    PureDelta0.bex pIdx
      ((PureDelta0.pair_mem 0 (a + 1) (leIdx + 1)).and (PureDelta0.pair_mem 0 (b + 1) (leIdx + 1)))
  have hInj (bIdx wIdx fIdx : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      IsInjection (ρ bIdx) (ρ wIdx) (ρ fIdx)) :=
    ((PureDelta0.isFunc bIdx wIdx fIdx).and
      (PureDelta0.ball bIdx (PureDelta0.ball (bIdx + 1) (PureDelta0.ball (wIdx + 2)
        ((PureDelta0.pair_mem 2 0 (fIdx + 3)).imp
          ((PureDelta0.pair_mem 1 0 (fIdx + 3)).imp (PureDelta0.eq 2 1))))))).of_iff
      fun _ => Iff.rfl
  -- `0=q, 1=P, 2=le, 3=leSeq, 4=p, 5=n, 6=A, 7=ω`
  -- inside `ex B` (`0=B, 1=q, 2=P, 3=le, 4=leSeq, 5=p, 6=n, 7=A, 8=ω`)
  have hBSpec : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 ⊆ ρ 7 ∧ ∀ a ∈ ρ 7, a ∈ ρ 0 ↔
        ∃ w ∈ ρ 2, ZFSet.pair w (ρ 1) ∈ ρ 3 ∧ ZFSet.pair w a ∈ ρ 3) :=
    (PureDelta0.subset 0 7).and (PureDelta0.ball 7 ((PureDelta0.mem 0 1).iff (hCompat 2 0 3 4)))
  have hPF : PureFormula (fun T ρ =>
      ρ 0 ∈ ρ 1 ∧
      (∃ R ∈ ran (ρ 3), ZFSet.pair (ρ 5) R ∈ ρ 3 ∧ ZFSet.pair (ρ 0) (ρ 4) ∈ R) ∧
      ∃ B ∈ T, (B ⊆ ρ 6 ∧ ∀ a ∈ ρ 6, a ∈ B ↔
          ∃ w ∈ ρ 1, ZFSet.pair w (ρ 0) ∈ ρ 2 ∧ ZFSet.pair w a ∈ ρ 2) ∧
        ∃ f ∈ T, IsInjection B (ρ 7) f) :=
    (PureDelta0.mem 0 1).toPureFormula.and
      ((PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 6 0 4).and
          (PureDelta0.pair_mem 1 5 0))).toPureFormula.and
        (PureFormula.ex (hBSpec.toPureFormula.and (hInj 1 9 0).toPureFormula.ex)))
  obtain ⟨φ, hφ⟩ := hPF
  let ρ : ℕ → ZFSet.{u} := fun
    | 0 => poset.P | 1 => poset.le | 2 => leSeq | 3 => p | 4 => n | 5 => A | _ => ZFSet.omega.{u}
  have hρN : ∀ i, ρ i ∈ N := fun i => by rcases i with _ | _ | _ | _ | _ | _ | _ <;> assumption
  obtain ⟨q₀, hq₀P, hq₀p, hB₀Cnt⟩ := hWit.2.2.2.2 p hpP n hnW A hAM hAAnti
  have hq₀H : q₀ ∈ heredCardLtIn M θ := hHTrans _ (hEl.1 hPN) hq₀P
  let B₀ := ZFSet.sep (fun a => poset.Compat q₀ a) A
  have hB₀M : B₀ ∈ M := by
    have hP : Definable1 M (fun a => poset.Compat q₀ a) :=
      ((poset.delta0_compat 0 1).spec (TransitiveModel.trans poset.P_mem hq₀P)).toDefinable.of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP hAM
  have hB₀H : B₀ ∈ heredCardLtIn M θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hB₀M (hEl.1 hPN)
      (fun a ha => hAAnti.1 (ZFSet.mem_sep.mp ha).1)
  obtain ⟨f₀, hf₀M, hf₀Inj⟩ := hB₀Cnt
  have hf₀H : f₀ ∈ heredCardLtIn M θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hf₀M
      (prod_mem_heredCardLtIn hθM hθReg hWθ hB₀H (omega_mem_heredCardLtIn hθM hθReg.1 hWθ))
      hf₀Inj.1.1
  have hExH : ∃ q ∈ heredCardLtIn M θ, Realize { z | z ∈ heredCardLtIn M θ } φ (envCons q ρ) := by
    refine ⟨q₀, hq₀H, (hφ _ (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by cases i <;> [exact hq₀H; exact hEl.1 (hρN _)])).mpr ?_⟩
    simp only [envCons_zero, envCons_succ, ρ]
    exact ⟨hq₀P, ⟨apply leSeq n, mem_ran.mpr ⟨n, pair_apply_mem hWit.1 (hWit.2.1 ▸ hnW)⟩,
        pair_apply_mem hWit.1 (hWit.2.1 ▸ hnW), hq₀p⟩,
      B₀, hB₀H, ⟨ZFSet.sep_subset, fun a haA => by rw [ZFSet.mem_sep]; exact and_iff_right haA⟩,
      f₀, hf₀H, hf₀Inj⟩
  obtain ⟨q, hqN, hqReal⟩ := elemSubmodel_witness hEl hρN hExH
  have hqSpec := (hφ _ (fun _ _ hu hv => hHTrans _ hu hv) _
    (fun i => by cases i <;> [exact hEl.1 hqN; exact hEl.1 (hρN _)])).mp hqReal
  simp only [envCons_zero, envCons_succ, ρ] at hqSpec
  obtain ⟨hqP, ⟨R, _, hnR, hqp⟩, B, _, ⟨hBA, hBiff⟩, f, hfH, hfInj⟩ := hqSpec
  have hREq : R = apply leSeq n := (apply_eq_of_mem hWit.1 hnR).symm
  have hBEq : B = ZFSet.sep (fun a => poset.Compat q a) A := by
    ext a; rw [ZFSet.mem_sep]
    exact ⟨fun haB => ⟨hBA haB, (hBiff a (hBA haB)).mp haB⟩,
      fun ⟨haA, hC⟩ => (hBiff a haA).mpr hC⟩
  exact ⟨q, hqP, hqN, hREq ▸ hqp, hBEq ▸ ⟨f, ((mem_heredCardLtIn hθM hθReg.1).mp hfH).1, hfInj⟩⟩

/-- Definability of the single-step Axiom A goodness predicate inside `M`:
`q ∈ N ∧ (q, prev) ∈ apply leSeq k ∧ ∃ A ∈ N, IsMaxAntichain A ∧ A ⊆ D ∧
 IsCountableIn M {a ∈ A | Compat q a}`. -/
private theorem definable_axiomAGood (poset : ForcingPoset M)
    {N leSeq : ZFSet.{u}} (hNM : N ∈ M) (hleSeqM : leSeq ∈ M) :
    DefinablePred M (fun ρ =>
      -- `0=q, 1=k, 2=prev, 3=D`
      ρ 0 ∈ N ∧ (∃ R ∈ ran leSeq, ZFSet.pair (ρ 1) R ∈ leSeq ∧ ZFSet.pair (ρ 0) (ρ 2) ∈ R) ∧
      ∃ A ∈ N, poset.IsMaxAntichain A ∧ A ⊆ ρ 3 ∧
        ∃ B ∈ M, B ⊆ A ∧ (∀ a ∈ A, a ∈ B ↔ poset.Compat (ρ 0) a) ∧ IsCountableIn M B) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hCompat (a b pIdx leIdx : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ w ∈ ρ pIdx, ZFSet.pair w (ρ a) ∈ ρ leIdx ∧ ZFSet.pair w (ρ b) ∈ ρ leIdx) :=
    PureDelta0.bex pIdx
      ((PureDelta0.pair_mem 0 (a + 1) (leIdx + 1)).and (PureDelta0.pair_mem 0 (b + 1) (leIdx + 1)))
  -- `0=A, 1=q, 2=k, 3=prev, 4=D, 5=P, 6=le`
  have hMaxRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 ⊆ ρ 5 ∧
      (∀ u ∈ ρ 0, ∀ v ∈ ρ 0, u ≠ v →
        ¬ ∃ w ∈ ρ 5, ZFSet.pair w u ∈ ρ 6 ∧ ZFSet.pair w v ∈ ρ 6) ∧
      (∀ u ∈ ρ 5, ∃ a ∈ ρ 0, ∃ w ∈ ρ 5, ZFSet.pair w u ∈ ρ 6 ∧ ZFSet.pair w a ∈ ρ 6) ∧
      ρ 0 ⊆ ρ 4) :=
    (PureDelta0.subset 0 5).and
      ((PureDelta0.ball 0 (PureDelta0.ball 1
        ((PureDelta0.eq 1 0).not.imp (hCompat 1 0 7 8).not))).and
       ((PureDelta0.ball 5 (PureDelta0.bex 1 (hCompat 1 0 7 8))).and
        (PureDelta0.subset 0 4)))
  have hMaxDef : DefinablePred M (fun ρ => poset.IsMaxAntichain (ρ 0) ∧ ρ 0 ⊆ ρ 4) := by
    have hD := (hMaxRaw.toDefinablePred (M := M)).reindex
      (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | 4 => 4 | 5 => 5 | _ => 6)
    have h5 : DefinablePred M (fun ρ =>
        poset.IsMaxAntichain (ρ 0) ∧ ρ 0 ⊆ ρ 4) := by
      -- Specialize `5=poset.P, 6=poset.le` via `DefinablePred.spec`!
      have h1 := (hMaxRaw.toDefinablePred (M := M)).reindex
        (fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 5 | 5 => 0 | _ => 6)
      have h2 := h1.spec poset.P_mem
      have h3 := (h2.reindex
        (fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 5 | _ => 0)).spec poset.le_mem
      exact h3.of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, ForcingPoset.IsMaxAntichain,
          ForcingPoset.IsAntichain, ForcingPoset.Incompat, ForcingPoset.Compat, ForcingPoset.Le,
          and_assoc]
    exact h5
  -- `0=B, 1=A, 2=q, 3=k, 4=prev, 5=D`
  have hBSpec : DefinablePred M (fun ρ =>
      ρ 0 ⊆ ρ 1 ∧ (∀ a ∈ ρ 1, a ∈ ρ 0 ↔ poset.Compat (ρ 2) a) ∧ IsCountableIn M (ρ 0)) :=
    ((Delta0Pred.subset hTrans TransitiveModel.nonempty 0 1).toDefinable).and
      (((Delta0Pred.ball hTrans 1
          ((Delta0Pred.mem TransitiveModel.nonempty 0 1).iff
            (poset.delta0_compat 3 0))).toDefinable).and
        (definable1_isCountableIn (M := M)))
  have hStep : DefinablePred M (fun ρ =>
      ∃ R ∈ ran leSeq, ZFSet.pair (ρ 1) R ∈ leSeq ∧ ZFSet.pair (ρ 0) (ρ 2) ∈ R) :=
    (Delta0Pred.bex_const hTrans (ran_mem hleSeqM)
      ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hleSeqM 2 0).and
        (Delta0Pred.pair_mem hTrans TransitiveModel.nonempty 1 3 0))).toDefinable
  exact ((Delta0Pred.mem_const hNM 0).toDefinable.and
    (hStep.and (DefinablePred.bex_const hTrans hNM
      (hMaxDef.and (DefinablePred.ex hBSpec))))).of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, and_assoc]

private theorem axiomA_reflect_witness_in_N {θ : ZFSet.{u}}
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (h1θ : aleph1In M ∈ θ)
    (poset : ForcingPoset M) (hAxA : IsAxiomAIn M poset)
    {N : ZFSet.{u}} (hEl : IsCountableElemSubmodel M N (heredCardLtIn M θ))
    (hPN : poset.P ∈ N) (hLeN : poset.le ∈ N) :
    ∃ leSeq ∈ N, IsAxiomAWitnessIn M poset leSeq := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hWN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hWθ hEl.2.2 ⟨poset.P, hPN⟩
  obtain ⟨leSeq₀, hleSeq₀M, hWit₀⟩ := hAxA
  have hleSeq₀H : leSeq₀ ∈ heredCardLtIn M θ := by
    have hPP : ZFSet.prod poset.P poset.P ∈ heredCardLtIn M θ :=
      prod_mem_heredCardLtIn hθM hθReg hWθ (hEl.2.2.1 hPN) (hEl.2.2.1 hPN)
    have hSubH : leSeq₀ ⊆ heredCardLtIn M θ := fun pr hpr => by
      obtain ⟨k, R, rfl⟩ := hWit₀.1.1 pr hpr
      have hkW : k ∈ ZFSet.omega.{u} := hWit₀.2.1 ▸ mem_dom.mpr ⟨R, hpr⟩
      have hRM : R ∈ M := hTrans (ran_mem hleSeq₀M) (mem_ran.mpr ⟨k, hpr⟩)
      have hREq : R = apply leSeq₀ k := (apply_eq_of_mem hWit₀.1 hpr).symm
      exact pair_mem_heredCardLtIn hθM hθReg hWθ
        (hHTrans _ (omega_mem_heredCardLtIn hθM hθReg.1 hWθ) hkW)
        (subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hRM hPP (hREq ▸ (hWit₀.2.2.1 k hkW).1))
    have hCnt : IsCountableIn M leSeq₀ := by
      have hSurj : HasSurjectionIn M ZFSet.omega.{u} leSeq₀ := by
        let g := ZFSet.sep (fun pr => ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ ran leSeq₀,
            ZFSet.pair k R ∈ leSeq₀ ∧ pr = ZFSet.pair k (ZFSet.pair k R))
          (ZFSet.prod ZFSet.omega.{u} leSeq₀)
        have hgM : g ∈ M := by
          have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
              ∃ k ∈ ρ 1, ∃ R ∈ ran (ρ 2), ZFSet.pair k R ∈ ρ 2 ∧
                ∃ a b, ρ 0 = ZFSet.pair a b ∧ a = k ∧ b = ZFSet.pair k R) :=
            PureDelta0.bex 1 (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
              (PureDelta0.bex_pair 2 ((PureDelta0.eq 1 3).and (PureDelta0.isPair 3 2 0)))))
          have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, leSeq₀] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl <;> assumption)
          exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
            simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
              List.getD_cons_succ]
            refine exists_congr fun k => and_congr_right fun _ =>
              exists_congr fun R => and_congr_right fun _ => and_congr_right fun _ =>
              ⟨fun ⟨a, b, h0, h1, h2⟩ => by rw [h1, h2] at h0; exact h0,
               fun h0 => ⟨k, ZFSet.pair k R, h0, rfl, rfl⟩⟩)
            (TransitiveModel.prod_mem hW hleSeq₀M)
        refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun k hk => ?_⟩, fun pr hpr => ?_⟩
        · have hkp := pair_apply_mem hWit₀.1 (hWit₀.2.1 ▸ hk)
          refine ⟨ZFSet.pair k (apply leSeq₀ k), ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hkp⟩, k, hk, apply leSeq₀ k,
              mem_ran.mpr ⟨k, hkp⟩, hkp, rfl⟩, fun y hy => ?_⟩
          obtain ⟨_, k', _, R', _, hk'R', hp⟩ := ZFSet.mem_sep.mp hy
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          rw [hWit₀.1.2 k R' (apply leSeq₀ k) hk'R' hkp]
        · obtain ⟨k, R, rfl⟩ := hWit₀.1.1 pr hpr
          have hkW : k ∈ ZFSet.omega.{u} := hWit₀.2.1 ▸ mem_dom.mpr ⟨R, hpr⟩
          exact ⟨k, hkW, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hkW, hpr⟩,
            k, hkW, R, mem_ran.mpr ⟨k, hpr⟩, hpr, rfl⟩⟩
      exact hasInjectionIn_of_hasSurjectionIn hleSeq₀M hW hSurj
    exact mem_heredCardLtIn_of_subset hθM hθReg hWθ hleSeq₀M hSubH ⟨ZFSet.omega.{u}, hWθ, hCnt⟩
  obtain ⟨φAxA, hφAxA⟩ := exists_formula_isAxiomAWitness (M := M)
  let ρAx : ℕ → ZFSet.{u} := fun | 0 => poset.P | 1 => poset.le | _ => ZFSet.omega.{u}
  have hρAxN : ∀ i, ρAx i ∈ N := fun i => by rcases i with _ | _ | _ <;> assumption
  have hExLeSeq : ∃ ls ∈ heredCardLtIn M θ,
      Realize { z | z ∈ heredCardLtIn M θ } φAxA (envCons ls ρAx) :=
    ⟨leSeq₀, hleSeq₀H, (hφAxA hθM hθReg hWθ poset (hEl.2.2.1 hPN) (hEl.2.2.1 hLeN) hleSeq₀H _
      rfl rfl rfl rfl fun i => by
        cases i <;> [exact hleSeq₀H; exact hEl.2.2.1 (hρAxN _)]).mpr hWit₀⟩
  obtain ⟨leSeq, hleSeqN, hleSeqReal⟩ := elemSubmodel_witness hEl.2.2 hρAxN hExLeSeq
  exact ⟨leSeq, hleSeqN,
    (hφAxA hθM hθReg hWθ poset (hEl.2.2.1 hPN) (hEl.2.2.1 hLeN) (hEl.2.2.1 hleSeqN) _
      rfl rfl rfl rfl fun i => by
        cases i <;> [exact hEl.2.2.1 hleSeqN; exact hEl.2.2.1 (hρAxN _)]).mp hleSeqReal⟩

private def AxiomAGood (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M)
    (N leSeq q k prev D : ZFSet.{u}) : Prop :=
  q ∈ N ∧ (∃ R ∈ ran leSeq, ZFSet.pair k R ∈ leSeq ∧ ZFSet.pair q prev ∈ R) ∧
  ∃ A ∈ N, poset.IsMaxAntichain A ∧ A ⊆ D ∧
    ∃ B ∈ M, B ⊆ A ∧ (∀ a ∈ A, a ∈ B ↔ poset.Compat q a) ∧ IsCountableIn M B

private theorem definable_axiomAStep (poset : ForcingPoset M)
    {N leSeq enumD p γ e : ZFSet.{u}}
    (hNM : N ∈ M) (hleSeqM : leSeq ∈ M) (hEnumM : enumD ∈ M)
    (hpM : p ∈ M) (hγM : γ ∈ M) (heM : e ∈ M) :
    DefinablePred M (fun ρ =>
      (ρ 1 = ∅ ∧ ρ 0 = p) ∨
      (∃ k ∈ ρ 1, ρ 1 = insert k k ∧ ∃ prev ∈ ran (ρ 2), ZFSet.pair k prev ∈ ρ 2 ∧
        ∃ D ∈ ran enumD, ZFSet.pair k D ∈ enumD ∧
        AxiomAGood M poset N leSeq (ρ 0) k prev D ∧
        ∃ ξ ∈ γ, ZFSet.pair ξ (ρ 0) ∈ e ∧
          ∀ η ∈ ξ, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e →
            ¬ AxiomAGood M poset N leSeq q' k prev D)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hGoodDef := definable_axiomAGood poset hNM hleSeqM
  have hBase : DefinablePred M (fun ρ => ρ 1 = ∅ ∧ ρ 0 = p) :=
    ((Delta0Pred.isEmpty hTrans TransitiveModel.nonempty 1).and
      ((Delta0Pred.eq TransitiveModel.nonempty 1 0).spec hpM)).toDefinable.of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]
  have hRanPrev : DefinablePred M (fun ρ =>
      ∃ prev ∈ ran (ρ 3), ZFSet.pair (ρ 0) prev ∈ ρ 3 ∧
      ∃ D ∈ ran enumD, ZFSet.pair (ρ 0) D ∈ enumD ∧
        AxiomAGood M poset N leSeq (ρ 1) (ρ 0) prev D ∧
        ∃ ξ ∈ γ, ZFSet.pair ξ (ρ 1) ∈ e ∧
          ∀ η ∈ ξ, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e →
            ¬ AxiomAGood M poset N leSeq q' (ρ 0) prev D) :=
    (DefinablePred.bex hTrans 3
      (DefinablePred.bex hTrans 0
        (DefinablePred.bex hTrans 0
          ((Delta0Pred.pair_mem hTrans TransitiveModel.nonempty 3 0 6).toDefinable.and
            (DefinablePred.bex_const hTrans (ran_mem hEnumM)
              ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty
                  hEnumM 4 0).toDefinable.and
                ((hGoodDef.reindex (fun | 0 => 5 | 1 => 4 | 2 => 1 | _ => 0)).and
                  (DefinablePred.bex_const hTrans hγM
                    ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty
                        heM 0 6).toDefinable.and
                      (DefinablePred.ball hTrans 0 (DefinablePred.ball_const hTrans poset.P_mem
                        ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty
                            heM 1 0).toDefinable.imp
                          (hGoodDef.reindex
                            (fun | 0 => 0 | 1 => 7 | 2 => 4 | _ => 3)).not)))))))))))).of_iff
      fun ρ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        constructor
        · rintro ⟨pr, _, u, _, prev, _, hkp, rest⟩
          exact ⟨prev, mem_ran.mpr ⟨ρ 0, hkp⟩, hkp, rest⟩
        · rintro ⟨prev, _, hkp, rest⟩
          exact ⟨ZFSet.pair (ρ 0) prev, hkp, {ρ 0, prev}, ZFSet.mem_pair.mpr (Or.inr rfl),
            prev, ZFSet.mem_pair.mpr (Or.inr rfl), hkp, rest⟩
  have hSucc := DefinablePred.bex hTrans 1
    ((Delta0Pred.isSucc hTrans TransitiveModel.nonempty 0 2).toDefinable.and hRanPrev)
  exact hBase.or hSucc

private theorem axiomA_build_fusion_seq {θ : ZFSet.{u}}
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (h1θ : aleph1In M ∈ θ)
    (poset : ForcingPoset M) {N leSeq 𝒟 enumD p : ZFSet.{u}}
    (hEl : IsCountableElemSubmodel M N (heredCardLtIn M θ))
    (hPN : poset.P ∈ N) (hLeN : poset.le ∈ N)
    (hleSeqN : leSeq ∈ N) (hWit : IsAxiomAWitnessIn M poset leSeq)
    (h𝒟Eq : 𝒟 = ZFSet.sep (fun D => D ⊆ poset.P ∧ poset.IsDense D) N)
    (hEnumM : enumD ∈ M) (hEnumSurj : IsSurjection ZFSet.omega.{u} 𝒟 enumD)
    (hpP : p ∈ poset.P) (hpN : p ∈ N) :
    ∃ s ∈ M, ZFSet.IsFunc ZFSet.omega.{u} poset.P s ∧
      apply s (zfNat.{u} 0) = p ∧
      ∀ m : ℕ, AxiomAGood M poset N leSeq (apply s (zfNat.{u} (m + 1))) (zfNat.{u} m)
        (apply s (zfNat.{u} m)) (apply enumD (zfNat.{u} m)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hpM : p ∈ M := hTrans poset.P_mem hpP
  have hleSeqM : leSeq ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hleSeqN)).1
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice poset.P_mem
  let Good := AxiomAGood M poset N leSeq
  let G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r =>
    ZFSet.sep (fun q =>
      (n = ∅ ∧ q = p) ∨
      (∃ k ∈ n, n = insert k k ∧ ∃ prev ∈ ran r, ZFSet.pair k prev ∈ r ∧
        ∃ D ∈ ran enumD, ZFSet.pair k D ∈ enumD ∧
        Good q k prev D ∧
        ∃ ξ ∈ γ, ZFSet.pair ξ q ∈ e ∧
          ∀ η ∈ ξ, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e → ¬ Good q' k prev D)) poset.P
  have hStepPred := definable_axiomAStep poset hEl.1 hleSeqM hEnumM hpM hγM heM
  have hGM : ∀ n ∈ M, ∀ r ∈ M, G n r ∈ M := fun n hn r hr => by
    have hD1 : Definable1 M (fun q =>
        (n = ∅ ∧ q = p) ∨
        (∃ k ∈ n, n = insert k k ∧ ∃ prev ∈ ran r, ZFSet.pair k prev ∈ r ∧
          ∃ D ∈ ran enumD, ZFSet.pair k D ∈ enumD ∧ Good q k prev D ∧
          ∃ ξ ∈ γ, ZFSet.pair ξ q ∈ e ∧
            ∀ η ∈ ξ, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e → ¬ Good q' k prev D)) :=
      (((hStepPred.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hn).reindex
        (fun | 0 => 1 | _ => 0)).spec hr |>.of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]; rfl
    exact TransitiveModel.sep_mem_of_definable hD1 poset.P_mem
  have hGDef : Definable3 M (fun n r y => y = G n r) := by
    have h1 :=
      (DefinablePred.ball hTrans 2
        ((Delta0Pred.mem_const poset.P_mem 0).toDefinable.and
          (hStepPred.reindex (fun | 0 => 0 | 1 => 1 | _ => 2)))).and
      (DefinablePred.ball_const hTrans poset.P_mem
        ((hStepPred.reindex (fun | 0 => 0 | 1 => 1 | _ => 2)).imp
          (Delta0Pred.mem TransitiveModel.nonempty 0 3).toDefinable))
    refine h1.of_iff fun ρ _ => ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    constructor
    · rintro ⟨ha, hb⟩; ext q; rw [ZFSet.mem_sep]; exact ⟨ha q, fun ⟨h1, h2⟩ => hb q h1 h2⟩
    · intro h; rw [h]; exact ⟨fun q hq => ZFSet.mem_sep.mp hq,
        fun q hq1 hq2 => ZFSet.mem_sep.mpr ⟨hq1, hq2⟩⟩
  let H : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r => ZFSet.sUnion (G n r)
  have hHM : ∀ n ∈ M, ∀ r ∈ M, H n r ∈ M := fun n hn r hr =>
    TransitiveModel.sUnion_mem (hGM n hn r hr)
  have hHDef : Definable3 M (fun n r y => y = H n r) := by
    have hEx : DefinablePred M (fun ρ =>
        ∃ s ∈ M, s = G (ρ 0) (ρ 1) ∧ ρ 2 = ZFSet.sUnion s) :=
      DefinablePred.ex ((hGDef.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).and
        (PureDelta0.isSUnion 0 3).toDefinablePred)
    exact hEx.of_iff fun ρ hρ =>
      ⟨fun ⟨s, _, hs, hy⟩ => by dsimp only [H]; rw [hy, hs],
       fun hy => ⟨G (ρ 0) (ρ 1), hGM _ (hρ 0) _ (hρ 1), rfl, hy⟩⟩
  let s := wfRecGraph H ZFSet.omega.{u}
  have hsM : s ∈ M := wfRecGraph_mem hHM hHDef hW
  have hStage : ∀ k : ℕ,
      wfRec H (zfNat.{u} k) ∈ poset.P ∧ wfRec H (zfNat.{u} k) ∈ N ∧
      (k = 0 → wfRec H (zfNat.{u} 0) = p) ∧
      (∀ m : ℕ, k = m + 1 →
        Good (wfRec H (zfNat.{u} (m + 1))) (zfNat.{u} m)
          (wfRec H (zfNat.{u} m)) (apply enumD (zfNat.{u} m))) := by
    intro k; induction k with
    | zero =>
      have hG0 : G (zfNat.{u} 0) (wfRecGraph H (zfNat.{u} 0)) = {p} := by
        ext q; simp only [G, ZFSet.mem_sep, ZFSet.mem_singleton, zfNat]
        exact ⟨fun ⟨_, h⟩ => by
            rcases h with ⟨_, hq⟩ | ⟨k, hk, _⟩
            · exact hq
            · exact (ZFSet.notMem_empty _ hk).elim,
          fun hq => ⟨hq ▸ hpP, Or.inl ⟨trivial, hq⟩⟩⟩
      have h0 : wfRec H (zfNat.{u} 0) = p := by
        rw [wfRec_eq]; change ZFSet.sUnion (G (zfNat.{u} 0) _) = p
        rw [hG0, ZFSet.sUnion_singleton]
      exact ⟨h0.symm ▸ hpP, h0.symm ▸ hpN, fun _ => h0, fun _ h => by omega⟩
    | succ m ih =>
      obtain ⟨hmP, hmN, _, _⟩ := ih
      have hDmIn : apply enumD (zfNat.{u} m) ∈ 𝒟 :=
        apply_mem_codomain hEnumSurj.1 (zfNat_mem_omega m)
      obtain ⟨hDmN, hDmSub, hDmDense⟩ := ZFSet.mem_sep.mp (h𝒟Eq ▸ hDmIn)
      obtain ⟨A₀, hA₀N, hA₀Max, hA₀SubD⟩ :=
        elemSubmodel_exists_maxAntichain_in hθM hθReg hEl.2.2 poset hPN hLeN hDmN hDmSub hDmDense
      obtain ⟨q₁, hq₁P, hq₁N, hq₁Le, hB₁Cnt⟩ :=
        axiomA_step_witness_in_N hθM hθReg h1θ poset hEl.2.2 hPN hLeN hleSeqN hWit
          hmP hmN hA₀N hA₀Max.1 (zfNat_mem_omega m)
      have hB₁M : ZFSet.sep (fun a => poset.Compat q₁ a) A₀ ∈ M := by
        have hP : Definable1 M (fun a => poset.Compat q₁ a) :=
          ((poset.delta0_compat 0 1).spec (hTrans poset.P_mem hq₁P)).toDefinable.of_iff
            fun _ _ => by simp only [envCons_zero, envCons_succ]
        exact TransitiveModel.sep_mem_of_definable hP
          ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hA₀N)).1
      have hGood1 : Good q₁ (zfNat.{u} m) (wfRec H (zfNat.{u} m)) (apply enumD (zfNat.{u} m)) :=
        ⟨hq₁N, ⟨apply leSeq (zfNat m),
            mem_ran.mpr ⟨zfNat m, pair_apply_mem hWit.1 (hWit.2.1 ▸ zfNat_mem_omega m)⟩,
            pair_apply_mem hWit.1 (hWit.2.1 ▸ zfNat_mem_omega m), hq₁Le⟩,
          A₀, hA₀N, hA₀Max, hA₀SubD, ZFSet.sep (fun a => poset.Compat q₁ a) A₀, hB₁M,
          ZFSet.sep_subset, fun a haA => by rw [ZFSet.mem_sep]; exact and_iff_right haA, hB₁Cnt⟩
      obtain ⟨ξ₀, hξ₀γ, hξ₀q₁⟩ := heSurj q₁ hq₁P
      let S : Set Ordinal.{u} :=
        { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ q ∈ poset.P, ZFSet.pair ξ q ∈ e ∧
          Good q (zfNat.{u} m) (wfRec H (zfNat.{u} m)) (apply enumD (zfNat.{u} m)) }
      obtain ⟨ξ, hξγ, hξrk, q₀, hq₀P, hξq₀, hq₀Good⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
          ⟨ξ₀.rank, ξ₀, hξ₀γ, rfl, q₁, hq₁P, hξ₀q₁, hGood1⟩
      have hMin : ∀ η ∈ ξ, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e →
          ¬ Good q' (zfNat.{u} m) (wfRec H (zfNat.{u} m)) (apply enumD (zfNat.{u} m)) :=
        fun η hη q' hq' hηq' hG' =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
            ⟨η, hγOrd.isTransitive _ hξγ hη, rfl, q', hq', hηq', hG'⟩
            (hξrk ▸ ZFSet.rank_lt_of_mem hη)
      have hGsucc : G (zfNat.{u} (m + 1)) (wfRecGraph H (zfNat.{u} (m + 1))) = {q₀} := by
        ext q; simp only [G, ZFSet.mem_sep, ZFSet.mem_singleton]
        have hne0 : zfNat.{u} (m + 1) ≠ ∅ := fun h =>
          ZFSet.notMem_empty (zfNat m) (h ▸ ZFSet.mem_insert _ _)
        have hDpair : ZFSet.pair (zfNat.{u} m) (apply enumD (zfNat.{u} m)) ∈ enumD :=
          pair_apply_mem (isFunction_of_isFunc hEnumSurj.1)
            ((dom_eq_of_isFunc hEnumSurj.1).symm ▸ zfNat_mem_omega m)
        constructor
        · rintro ⟨hqP, ⟨h0, _⟩ | ⟨k, hk, hkeq, prev, _, hkp, D, _, hkD, hqG,
              ξ', hξ'γ, hξ'q, hMin'⟩⟩
          · exact (hne0 h0).elim
          · obtain ⟨j, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive.mem_trans hk (zfNat_mem_omega (m + 1)))
            have hjm : j = m := Nat.succ.inj (zfNat_injective hkeq.symm)
            subst j
            obtain ⟨k', _, hpk⟩ := mem_wfRecGraph.mp hkp
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpk
            have hDeq : D = apply enumD (zfNat.{u} m) :=
              (isFunction_of_isFunc hEnumSurj.1).2 _ D _ hkD hDpair
            subst hDeq
            have hξEq : ξ' = ξ := by
              rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξγ) with
                hlt | heq | hgt
              · exact (hMin ξ' hlt q hqP hξ'q hqG).elim
              · exact heq
              · exact (hMin' ξ hgt q₀ hq₀P hξq₀ hq₀Good).elim
            subst hξEq
            exact (isFunction_of_isFunc heFunc).2 ξ' q q₀ hξ'q hξq₀
        · rintro rfl
          exact ⟨hq₀P, Or.inr ⟨zfNat m, ZFSet.mem_insert _ _, rfl, wfRec H (zfNat m),
            mem_ran.mpr ⟨zfNat m, mem_wfRecGraph.mpr ⟨zfNat m, ZFSet.mem_insert _ _, rfl⟩⟩,
            mem_wfRecGraph.mpr ⟨zfNat m, ZFSet.mem_insert _ _, rfl⟩,
            apply enumD (zfNat m), mem_ran.mpr ⟨zfNat m, hDpair⟩, hDpair,
            hq₀Good, ξ, hξγ, hξq₀, hMin⟩⟩
      have hEq : wfRec H (zfNat.{u} (m + 1)) = q₀ := by
        rw [wfRec_eq]; change ZFSet.sUnion (G (zfNat.{u} (m + 1)) _) = q₀
        rw [hGsucc, ZFSet.sUnion_singleton]
      refine ⟨hEq.symm ▸ hq₀P, hEq.symm ▸ hq₀Good.1, fun h => by omega, fun m' hm' => ?_⟩
      have hmm : m' = m := Nat.succ.inj hm'.symm
      subst hmm; exact hEq.symm ▸ hq₀Good
  have hsFunc : ZFSet.IsFunc ZFSet.omega.{u} poset.P s := by
    refine ⟨fun pr hpr => ?_, fun k hk => ?_⟩
    · obtain ⟨k, hkW, rfl⟩ := mem_wfRecGraph.mp hpr
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hkW
      exact ZFSet.pair_mem_prod.mpr ⟨hkW, (hStage m).1⟩
    · refine ⟨wfRec H k, mem_wfRecGraph.mpr ⟨k, hk, rfl⟩, fun y hy => ?_⟩
      obtain ⟨k', _, hp'⟩ := mem_wfRecGraph.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      rfl
  have hsApp : ∀ m : ℕ, apply s (zfNat.{u} m) = wfRec H (zfNat.{u} m) := fun m =>
    apply_eq_of_mem (isFunction_of_isFunc hsFunc)
      (mem_wfRecGraph.mpr ⟨zfNat m, zfNat_mem_omega m, rfl⟩)
  exact ⟨s, hsM, hsFunc, by rw [hsApp 0]; exact (hStage 0).2.2.1 rfl,
    fun m => by rw [hsApp (m + 1), hsApp m]; exact (hStage (m + 1)).2.2.2 m rfl⟩

/-- **Flagship Theorem 3**: every Axiom A forcing poset in `M` is proper! -/
theorem isProperIn_of_isAxiomA (poset : ForcingPoset M) (hAxA : IsAxiomAIn M poset) :
    IsProperIn M poset := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  intro θ hθM hθReg h1θ _ N hEl hPN hLeN p hpP hpN
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  obtain ⟨leSeq, hleSeqN, hWit⟩ :=
    axiomA_reflect_witness_in_N hθM hθReg h1θ poset hAxA hEl hPN hLeN
  let 𝒟 := ZFSet.sep (fun D => D ⊆ poset.P ∧ poset.IsDense D) N
  have h𝒟M : 𝒟 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ 0 ⊆ ρ 1 ∧ ∀ u ∈ ρ 1, ∃ d ∈ ρ 0, ZFSet.pair d u ∈ ρ 2) :=
      (PureDelta0.subset 0 1).and (PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 4)))
    have hD1 := hRaw.toDefinable1 (M := M) [poset.P, poset.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> [exact poset.P_mem; exact poset.le_mem])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ, ForcingPoset.IsDense, ForcingPoset.Le]) hEl.1
  rcases ZFSet.eq_empty_or_nonempty 𝒟 with h𝒟0 | ⟨D₀, hD₀𝒟⟩
  · refine ⟨p, hpP, poset.le_refl p hpP, hpP, fun D hDN hDSub hDense => ?_⟩
    exfalso; exact ZFSet.notMem_empty D (h𝒟0 ▸ ZFSet.mem_sep.mpr ⟨hDN, hDSub, hDense⟩)
  · have h𝒟Cnt : IsCountableIn M 𝒟 :=
      isCountableIn_of_subset h𝒟M hEl.1 ZFSet.sep_subset hEl.2.1
    obtain ⟨enumD, hEnumM, hEnumSurj⟩ :=
      hasSurjectionIn_of_hasInjectionIn h𝒟M hW hD₀𝒟 h𝒟Cnt
    obtain ⟨s, hsM, hsFunc, hs0, hsStep⟩ :=
      axiomA_build_fusion_seq hθM hθReg h1θ poset hEl hPN hLeN hleSeqN hWit
        rfl hEnumM hEnumSurj hpP hpN
    obtain ⟨q, hqP, hqFus⟩ := hWit.2.2.2.1 s hsM hsFunc fun n hn => by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨R, _, hmR, hLe⟩ := (hsStep m).2.1
      have hREq : R = apply leSeq (zfNat m) := (apply_eq_of_mem hWit.1 hmR).symm
      exact hREq ▸ hLe
    have hqLeP : poset.Le q p := by
      have h0 := (hWit.2.2.1 (zfNat 0) (zfNat_mem_omega 0)).2.2.2.1 _ _
        (hqFus (zfNat 0) (zfNat_mem_omega 0))
      rwa [hs0] at h0
    refine ⟨q, hqP, hqLeP, hqP, fun D hDN hDSub hDense r hrq => ?_⟩
    obtain ⟨k, hkW, hkD⟩ := hEnumSurj.2 D (ZFSet.mem_sep.mpr ⟨hDN, hDSub, hDense⟩)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hkW
    have hDeq : D = apply enumD (zfNat.{u} m) :=
      (apply_eq_of_mem (isFunction_of_isFunc hEnumSurj.1) hkD).symm
    obtain ⟨hqm1N, _, A, hAN, hAMax, hASubD, B, hBM, hBA, hBiff, hBCnt⟩ := hsStep m
    have hBN : B ∈ N := by
      have hBH : B ∈ heredCardLtIn M θ :=
        subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hBM (hEl.2.2.1 hPN)
          (fun a ha => hAMax.1.1 (hBA ha))
      have hCompatP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ w ∈ ρ 2, ZFSet.pair w (ρ 1) ∈ ρ 3 ∧ ZFSet.pair w (ρ 0) ∈ ρ 3) :=
        PureDelta0.bex 2 ((PureDelta0.pair_mem 0 2 4).and (PureDelta0.pair_mem 0 1 4))
      obtain ⟨φC, _, hφC⟩ := hCompatP
      let ρC : ℕ → ZFSet.{u} := fun | 0 => apply s (zfNat (m + 1)) | 1 => poset.P | _ => poset.le
      have hρCN : ∀ i, ρC i ∈ N := fun i => by rcases i with _ | _ | _ <;> assumption
      refine elemSubmodel_sep_mem hEl.2.2 hHTrans (φ := φC) hρCN hAN hBH hBA fun a haA => ?_
      rw [hBiff a haA, hφC { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) _
        (fun i => by rcases i with _ | _ | _ | _ <;>
          [exact hHTrans _ (hEl.2.2.1 hAN) haA; exact hEl.2.2.1 hqm1N;
           exact hEl.2.2.1 hPN; exact hEl.2.2.1 hLeN])]
      rfl
    have hBSubN : B ⊆ N := elemSubmodel_countable_subset hθM hθReg hWθ hEl.2.2 hBN hBCnt
    obtain ⟨a, haA, w, hwP, hwr, hwa⟩ := hAMax.2 r hrq.mem_left
    have hqLem1 : poset.Le q (apply s (zfNat.{u} (m + 1))) :=
      (hWit.2.2.1 (zfNat (m + 1)) (zfNat_mem_omega (m + 1))).2.2.2.1 _ _
        (hqFus (zfNat (m + 1)) (zfNat_mem_omega (m + 1)))
    have haB : a ∈ B := (hBiff a haA).mpr ⟨w, hwP, (hwr.trans hrq).trans hqLem1, hwa⟩
    exact ⟨a, ZFSet.mem_inter.mpr ⟨hDeq.symm ▸ hASubD haA, hBSubN haB⟩, w, hwP, hwr, hwa⟩

end AxiomAImpliesProper

/-! ## Section 5: Flagship Theorem 4 — Proper Forcing Preserves `ω₁` -/

section ProperPreservesAleph1

private theorem proper_surj_omega_aleph1_dense_bound (M : CTM.{u})
    (poset : ForcingPoset M.carrier) (hProp : IsProperIn M.carrier poset)
    {φSurj : ZFFormula}
    (hφSurj : ∀ (N : Set ZFSet.{u}), (∀ x y, x ∈ N → y ∈ x → y ∈ N) →
      ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ N) →
        (Realize N φSurj ρ ↔ IsSurjection (ρ 0) (ρ 1) (ρ 2)))
    {τ p : ZFSet.{u}} (hτM : τ ∈ M.carrier) (hτName : IsName poset.P τ)
    (hpP : p ∈ poset.P)
    (hpF : Forces poset φSurj p (fun
      | 0 => check poset.one ZFSet.omega.{u}
      | 1 => check poset.one (aleph1In M.carrier)
      | _ => τ)) :
    poset.IsDenseBelow p (ZFSet.sep (fun q => ∃ δ ∈ aleph1In M.carrier,
      ∀ r ∈ poset.P, poset.Le r q → ∀ n ∈ ZFSet.omega.{u}, ∀ α ∈ aleph1In M.carrier,
        ForcesMem poset r (opairName poset.one (check poset.one n) (check poset.one α)) τ →
        α ∈ δ) poset.P) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hpM : p ∈ M.carrier := hTrans poset.P_mem hpP
  let ρNames : ℕ → ZFSet.{u} := fun
    | 0 => check poset.one ZFSet.omega.{u}
    | 1 => check poset.one (aleph1In M.carrier)
    | _ => τ
  have hρM : ∀ i, ρNames i ∈ M.carrier := fun i => by
    rcases i with _ | _ | _
    · exact check_mem poset.one_mem hW
    · exact check_mem poset.one_mem aleph1In_mem
    · exact hτM
  have hρName : ∀ i, IsName poset.P (ρNames i) := fun i => by
    rcases i with _ | _ | _
    · exact isName_check poset.one_mem_P _
    · exact isName_check poset.one_mem_P _
    · exact hτName
  intro p' hp'P hp'p
  have hp'M : p' ∈ M.carrier := hTrans poset.P_mem hp'P
  let S_par := insert (TransitiveModel.powersetIn M.carrier poset.P)
    (insert poset.le (insert poset.one (insert p (insert p' ({τ} : ZFSet.{u})))))
  have hS_parM : S_par ∈ M.carrier :=
    TransitiveModel.insert_mem (TransitiveModel.powersetIn_mem poset.P_mem)
      (TransitiveModel.insert_mem poset.le_mem
        (TransitiveModel.insert_mem poset.one_mem
          (TransitiveModel.insert_mem hpM
            (TransitiveModel.insert_mem hp'M (TransitiveModel.singleton_mem hτM)))))
  obtain ⟨θ, hθM, hθReg, h1θ, hS_parH⟩ :=
    exists_regular_uncountable_cardinal_with (M := M.carrier) hS_parM
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hPowH : TransitiveModel.powersetIn M.carrier poset.P ∈ heredCardLtIn M.carrier θ :=
    hHTrans _ hS_parH (ZFSet.mem_insert _ _)
  have hPH : poset.P ∈ heredCardLtIn M.carrier θ :=
    hHTrans _ hPowH ((TransitiveModel.mem_powersetIn poset.P_mem).mpr ⟨poset.P_mem, fun _ h => h⟩)
  have hLeH : poset.le ∈ heredCardLtIn M.carrier θ :=
    hHTrans _ hS_parH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  have hOneH : poset.one ∈ heredCardLtIn M.carrier θ :=
    hHTrans _ hS_parH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert _ _)))
  have hpH : p ∈ heredCardLtIn M.carrier θ :=
    hHTrans _ hS_parH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))))
  have hp'H : p' ∈ heredCardLtIn M.carrier θ :=
    hHTrans _ hS_parH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))))
  have hτH : τ ∈ heredCardLtIn M.carrier θ :=
    hHTrans _ hS_parH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))))))
  let X := insert poset.P (insert poset.le (insert poset.one
    (insert p (insert p' ({τ} : ZFSet.{u})))))
  have hXM : X ∈ M.carrier :=
    TransitiveModel.insert_mem poset.P_mem
      (TransitiveModel.insert_mem poset.le_mem
        (TransitiveModel.insert_mem poset.one_mem
          (TransitiveModel.insert_mem hpM
            (TransitiveModel.insert_mem hp'M (TransitiveModel.singleton_mem hτM)))))
  have hXSub : X ⊆ heredCardLtIn M.carrier θ := fun z hz => by
    simp only [X, ZFSet.mem_insert_iff, ZFSet.mem_singleton] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  have hXCnt : IsCountableIn M.carrier X :=
    isCountableIn_insert poset.P_mem (TransitiveModel.insert_mem poset.le_mem
      (TransitiveModel.insert_mem poset.one_mem (TransitiveModel.insert_mem hpM
        (TransitiveModel.insert_mem hp'M (TransitiveModel.singleton_mem hτM)))))
      (isCountableIn_insert poset.le_mem (TransitiveModel.insert_mem poset.one_mem
        (TransitiveModel.insert_mem hpM (TransitiveModel.insert_mem hp'M
          (TransitiveModel.singleton_mem hτM))))
        (isCountableIn_insert poset.one_mem (TransitiveModel.insert_mem hpM
          (TransitiveModel.insert_mem hp'M (TransitiveModel.singleton_mem hτM)))
          (isCountableIn_insert hpM
            (TransitiveModel.insert_mem hp'M (TransitiveModel.singleton_mem hτM))
            (isCountableIn_insert hp'M (TransitiveModel.singleton_mem hτM)
              (isCountableIn_singleton hτM)))))
  obtain ⟨N, _, hXSubN, hNEl⟩ :=
    exists_countable_elemSubmodel (heredCardLtIn_mem hθM) hXM hXSub hXCnt
  have hPN : poset.P ∈ N := hXSubN (ZFSet.mem_insert _ _)
  have hLeN : poset.le ∈ N := hXSubN (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  have hOneN : poset.one ∈ N := hXSubN (ZFSet.mem_insert_of_mem _
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))
  have hpN : p ∈ N := hXSubN (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))))
  have hp'N : p' ∈ N := hXSubN (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))))
  have hτN : τ ∈ N := hXSubN (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))))))
  obtain ⟨q, hqP, hqp', hqGen⟩ :=
    hProp θ hθM hθReg h1θ hPowH N hNEl hPN hLeN p' hp'P hp'N
  let δ := N ∩ aleph1In M.carrier
  have hδ1 : δ ∈ aleph1In M.carrier :=
    (elemSubmodel_inter_aleph1In_isOrdinal hθM hθReg h1θ hNEl).2
  refine ⟨q, ZFSet.mem_sep.mpr ⟨hqP, δ, hδ1, fun r hrP hrq n hnW α hα1 hFM => ?_⟩, hqp'⟩
  let Dn := ZFSet.sep (fun u =>
    (∃ β ∈ aleph1In M.carrier,
      ForcesMem poset u (opairName poset.one (check poset.one n) (check poset.one β)) τ) ∨
    poset.Incompat u p) poset.P
  have hDnN : Dn ∈ N :=
    elemSubmodel_decides_fun_value_mem hθM hθReg h1θ poset hPowH hNEl.2.2
      hPN hLeN hOneN hpN hτN hnW
  have hDnDense : poset.IsDense Dn := by
    intro u huP
    by_cases hComp : poset.Compat u p
    · obtain ⟨v, hvP, hvu, hvp⟩ := hComp
      obtain ⟨H, hH, hvH⟩ := exists_generic M poset hvP
      have hpH' : p ∈ H := hH.upward hvH hpP hvp
      have hSurjH : IsSurjection ZFSet.omega.{u} (aleph1In M.carrier) (val H τ) := by
        have hR := (truth_lemma hH φSurj hρM hρName).mpr ⟨p, hpH', hpF⟩
        have hR' := (hφSurj _ (M.extend poset hH).model.trans (val H ∘ ρNames)
          fun i => ⟨ρNames i, hρM i, hρName i, rfl⟩).mp hR
        simpa only [Function.comp_apply, ρNames, val_check hH.one_mem] using hR'
      obtain ⟨β, hnm, _⟩ := hSurjH.1.2 n hnW
      have hβ1 : β ∈ aleph1In M.carrier := (ZFSet.pair_mem_prod.mp (hSurjH.1.1 hnm)).2
      have hOpName := isName_opairName poset.one_mem_P (isName_check poset.one_mem_P n)
        (isName_check poset.one_mem_P β)
      have hOpM := opairName_mem poset.one_mem (check_mem poset.one_mem (hTrans hW hnW))
        (check_mem poset.one_mem (hTrans aleph1In_mem hβ1))
      have hValOp : val H (opairName poset.one (check poset.one n) (check poset.one β)) ∈
          val H τ := by
        rw [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem]; exact hnm
      obtain ⟨w, hwH, hwFM⟩ := (truth_mem hH hOpM hτM hOpName hτName).mp hValOp
      obtain ⟨w', hw'H, hw'v, hw'w⟩ := hH.directed hvH hwH
      exact ⟨w', ZFSet.mem_sep.mpr ⟨hH.subset hw'H,
        Or.inl ⟨β, hβ1, hwFM.mono hw'w⟩⟩, hw'v.trans hvu⟩
    · exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inr hComp⟩, poset.le_refl u huP⟩
  obtain ⟨a, haDnN, w, hwP, hwr, hwa⟩ := hqGen.2 Dn hDnN ZFSet.sep_subset hDnDense r hrq
  obtain ⟨haDn, haN⟩ := ZFSet.mem_inter.mp haDnN
  obtain ⟨_, hDisj⟩ := ZFSet.mem_sep.mp haDn
  have hCompAP : poset.Compat a p := ⟨w, hwP, hwa, ((hwr.trans hrq).trans hqp').trans hp'p⟩
  have hExβ : ∃ β ∈ aleph1In M.carrier,
      ForcesMem poset a (opairName poset.one (check poset.one n) (check poset.one β)) τ :=
    hDisj.resolve_right fun hInc => hInc hCompAP
  obtain ⟨β, hβδ, haFM⟩ :=
    elemSubmodel_forces_fun_value_witness hθM hθReg h1θ poset hPowH hNEl.2.2
      hPN hLeN hOneN haN hτN hnW hExβ
  obtain ⟨H, hH, hwH⟩ := exists_generic M poset hwP
  have hrH : r ∈ H := hH.upward hwH hrP hwr
  have haH : a ∈ H := hH.upward hwH hwa.mem_right hwa
  have hpH' : p ∈ H := hH.upward hwH hpP (((hwr.trans hrq).trans hqp').trans hp'p)
  have hSurjH : IsSurjection ZFSet.omega.{u} (aleph1In M.carrier) (val H τ) := by
    have hR := (truth_lemma hH φSurj hρM hρName).mpr ⟨p, hpH', hpF⟩
    have hR' := (hφSurj _ (M.extend poset hH).model.trans (val H ∘ ρNames)
      fun i => ⟨ρNames i, hρM i, hρName i, rfl⟩).mp hR
    simpa only [Function.comp_apply, ρNames, val_check hH.one_mem] using hR'
  have hβ1 : β ∈ aleph1In M.carrier := (ZFSet.mem_inter.mp hβδ).2
  have hαIn : ZFSet.pair n α ∈ val H τ := by
    have hVal := (truth_mem hH (opairName_mem poset.one_mem (check_mem poset.one_mem
        (hTrans hW hnW)) (check_mem poset.one_mem (hTrans aleph1In_mem hα1))) hτM
      (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P n)
        (isName_check poset.one_mem_P α)) hτName).mpr ⟨r, hrH, hFM⟩
    rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem] at hVal
  have hβIn : ZFSet.pair n β ∈ val H τ := by
    have hVal := (truth_mem hH (opairName_mem poset.one_mem (check_mem poset.one_mem
        (hTrans hW hnW)) (check_mem poset.one_mem (hTrans aleph1In_mem hβ1))) hτM
      (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P n)
        (isName_check poset.one_mem_P β)) hτName).mpr ⟨a, haH, haFM⟩
    rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem] at hVal
  have hαβ : α = β := (isFunction_of_isFunc hSurjH.1).2 n α β hαIn hβIn
  exact hαβ ▸ hβδ

/-- **Flagship Theorem 4**: proper forcing preserves `ω₁^M`! -/
theorem proper_preserves_aleph1 (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hProp : IsProperIn M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    aleph1In (M.extend poset hG).carrier = aleph1In M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  let M' := (M.extend poset hG).carrier
  refine (eq_aleph1In_of_char (M := M')
    (subset_genericExtension poset hG.one_mem aleph1In_mem) isOrdinal_aleph1In
    ?_ fun α hα => ?_).symm
  · intro hCnt
    have h0_1 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
    obtain ⟨f, hfM', hfSurj⟩ := hasSurjectionIn_of_hasInjectionIn (M := M')
      (subset_genericExtension poset hG.one_mem aleph1In_mem)
      (subset_genericExtension poset hG.one_mem hW) h0_1 hCnt
    obtain ⟨τ, hτM, hτName, hτVal⟩ := hfM'
    have hSurjP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsSurjection (ρ 0) (ρ 1) (ρ 2)) :=
      ((PureDelta0.isFunc 0 1 2).and
        (PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 4)))).of_iff fun _ => Iff.rfl
    obtain ⟨φSurj, _, hφSurj⟩ := hSurjP
    let ρNames : ℕ → ZFSet.{u} := fun
      | 0 => check poset.one ZFSet.omega.{u}
      | 1 => check poset.one (aleph1In M.carrier)
      | _ => τ
    have hρM : ∀ i, ρNames i ∈ M.carrier := fun i => by
      rcases i with _ | _ | _
      · exact check_mem poset.one_mem hW
      · exact check_mem poset.one_mem aleph1In_mem
      · exact hτM
    have hρName : ∀ i, IsName poset.P (ρNames i) := fun i => by
      rcases i with _ | _ | _
      · exact isName_check poset.one_mem_P _
      · exact isName_check poset.one_mem_P _
      · exact hτName
    have hRealM' : Realize M' φSurj (val G ∘ ρNames) := by
      refine (hφSurj M' TransitiveModel.trans (val G ∘ ρNames) fun i => ?_).mpr ?_
      · exact ⟨ρNames i, hρM i, hρName i, rfl⟩
      · simp only [Function.comp_apply, ρNames, val_check hG.one_mem, hτVal]
        exact hfSurj
    obtain ⟨p, hpG, hpF⟩ := (truth_lemma hG φSurj hρM hρName).mp hRealM'
    have hpP : p ∈ poset.P := hG.subset hpG
    let E := ZFSet.sep (fun q => ∃ δ ∈ aleph1In M.carrier,
      ∀ r ∈ poset.P, poset.Le r q → ∀ n ∈ ZFSet.omega.{u}, ∀ α ∈ aleph1In M.carrier,
        ForcesMem poset r (opairName poset.one (check poset.one n) (check poset.one α)) τ →
        α ∈ δ) poset.P
    have hEM : E ∈ M.carrier := by
      have hFPM := definable3_forcesPairMem_public poset hτM
      have hPred : Definable1 M.carrier (fun q => ∃ δ ∈ aleph1In M.carrier,
          ∀ r ∈ poset.P, poset.Le r q → ∀ n ∈ ZFSet.omega.{u}, ∀ α ∈ aleph1In M.carrier,
            ForcesMem poset r (opairName poset.one (check poset.one n) (check poset.one α)) τ →
            α ∈ δ) :=
        (DefinablePred.bex_const hTrans aleph1In_mem
          (DefinablePred.ball_const hTrans poset.P_mem
            ((poset.delta0_le 0 2).toDefinable.imp
              (DefinablePred.ball_const hTrans hW
                (DefinablePred.ball_const hTrans aleph1In_mem
                  ((hFPM.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).imp
                    (Delta0Pred.mem TransitiveModel.nonempty 0 3).toDefinable)))))).of_iff
          fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hPred poset.P_mem
    have hEDense : poset.IsDenseBelow p E :=
      proper_surj_omega_aleph1_dense_bound M poset hProp hφSurj hτM hτName hpP hpF
    obtain ⟨q, hqG, hqE, _⟩ := hG.meets_denseBelow hpG hEM hEDense
    obtain ⟨_, δ, hδ1, hqBd⟩ := ZFSet.mem_sep.mp hqE
    obtain ⟨n, hnW, hnδ⟩ := hfSurj.2 δ hδ1
    have hValδ : val G (opairName poset.one (check poset.one n) (check poset.one δ)) ∈ val G τ := by
      rw [val_opairName hG.one_mem, val_check hG.one_mem, val_check hG.one_mem, hτVal]; exact hnδ
    obtain ⟨r₁, hr₁G, hr₁FM⟩ := (truth_mem hG
      (opairName_mem poset.one_mem (check_mem poset.one_mem (hTrans hW hnW))
        (check_mem poset.one_mem (hTrans aleph1In_mem hδ1))) hτM
      (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P n)
        (isName_check poset.one_mem_P δ)) hτName).mp hValδ
    obtain ⟨r, hrG, hrq, hrr₁⟩ := hG.directed hqG hr₁G
    exact ZFSet.mem_irrefl δ (hqBd r (hG.subset hrG) hrq n hnW δ hδ1 (hr₁FM.mono hrr₁))
  · obtain ⟨f, hfM, hfInj⟩ := isCountableIn_of_mem_aleph1In (M := M.carrier) hα
    exact ⟨f, subset_genericExtension poset hG.one_mem hfM, hfInj⟩

end ProperPreservesAleph1

end TopologyByExample.Forcing
