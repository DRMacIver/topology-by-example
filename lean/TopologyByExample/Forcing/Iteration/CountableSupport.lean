/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Proper.Basic
public import TopologyByExample.Forcing.Layer016

/-!
# Countable-Support Iterated Proper Forcing, Shelah's Preservation Theorem, and Chain Conditions

This file develops the general theory of two-step and countable-support (CS) iterated proper
forcing over any countable transitive model `M : CTM`:

1. **Generic Extensions of `H(θ)^M` and Elementary Submodels `N[G] ≺ H(θ)^{M[G]}`**:
   - `isRegularCardinalIn_of_mem_heredCardLtIn`: if `θ` is regular uncountable in `M` and
     `poset.P ∈ H(θ)^M`, then `θ` remains regular in `M[G]`.
   - `val_mem_heredCardLtIn` and `exists_name_mem_heredCardLtIn`: `H(θ)^{M[G]}` is precisely
     the valuations of `poset`-names in `H(θ)^M`.
   - `ForcesInHTheta`, `truth_lemma_heredCardLtIn`, `exists_formula_forcesInHTheta`: the
     internal forcing relation for `H(θ)^{M[G]}` is definable inside `H(θ)^M`.
   - `genericSubmodel`, `elemSubmodel_generic_extension`, `genericSubmodel_iso`: if `q ∈ G` is
     `(N, poset)`-generic, then `N[G]` is a countable elementary submodel of `H(θ)^{M[G]}`.
2. **Two-Step Proper Forcing Iteration**:
   - `ForcedPosetData`, `mixName_exists`, `twoStepPoset`, `twoStep_fst_embedding`,
     `twoStep_generic_split`, `twoStep_isProper`.
3. **General Countable-Support Iteration `csIterPoset`**:
   - `CSIterSpec`, `csIterPoset`, restriction, complete embedding, concatenation, and limit union.
4. **Shelah's Fundamental Properness Preservation Theorem**:
   - `csIter_shelah_extension` and `csIter_isProper`.
5. **Chain Conditions for CS Iterations**:
   - `HasKappaCC`, `csIter_hasKappaCC_of_inaccessible` (for Model 12 `PFA`), and
     `csIter_hasAleph2CC_of_ch` (via `ℵ₂`-p.i.c. under `CH`, for Model 11 Laver).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-! ## Section 1: Generic Extensions of `H(θ)^M`, `ForcesInHTheta`, and `N[G] ≺ H(θ)^{M[G]}` -/

section GenericHTheta

/-- Helper: if `poset.P ∈ H(θ)^M` (`θ` regular uncountable in `M`), then `|poset.P|^M < θ`. -/
theorem exists_mem_hasInjectionIn_of_mem_heredCardLtIn {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ x : ZFSet.{u}} (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ) (hx : x ∈ heredCardLtIn M θ) :
    ∃ κ ∈ θ, HasInjectionIn M x κ := by
  obtain ⟨hxM, κ, hκθ, htcInj⟩ := (mem_heredCardLtIn hθM hθCard).mp hx
  exact ⟨κ, hκθ, hasInjectionIn_trans hxM (tc_mem hxM) (TransitiveModel.trans hθM hκθ)
    (hasInjectionIn_of_subset hxM (subset_tc x)) htcInj⟩

/-- Helper: if `a ∈ M`, `a ⊆ θ` (`θ` regular cardinal in `M`), and `|a|^M < θ`, then `a` is
strictly bounded below `θ`. -/
theorem exists_bound_lt_of_regular {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ a : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (haM : a ∈ M) (haSub : a ⊆ θ)
    (haLt : ∃ κ ∈ θ, HasInjectionIn M a κ) :
    ∃ β ∈ θ, ∀ x ∈ a, x ∈ β := by
  rcases ZFSet.eq_empty_or_nonempty a with rfl | ⟨x₀, hx₀⟩
  · exact ⟨∅, hθReg.1.1.isTransitive _ hWθ ZFSet.omega_zero,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  · obtain ⟨κ, hκθ, haκ⟩ := haLt
    have hκM := TransitiveModel.trans hθM hκθ
    obtain ⟨f, hfM, hfFunc, hfSurj⟩ := hasSurjectionIn_of_hasInjectionIn haM hκM hx₀ haκ
    have hfTheta : ZFSet.IsFunc κ θ f :=
      ⟨fun pr hpr => by
        obtain ⟨ξ, hξ, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hpr)
        exact ZFSet.pair_mem_prod.mpr ⟨hξ, haSub hx⟩, hfFunc.2⟩
    obtain ⟨β, hβθ, hβBd⟩ := hθReg.2.2 κ hκθ f hfM hfTheta
    refine ⟨β, hβθ, fun x hx => ?_⟩
    obtain ⟨ξ, hξκ, hξx⟩ := hfSurj x hx
    have hxEq : x = apply f ξ := (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hξx).symm
    exact hxEq ▸ hβBd ξ hξκ

/-- **Pointwise approximation by `poset.P`**: for any `f : a → b` in `M[G]` (forced by `p₀`),
the set of possible values `{y ∈ b | ∃ p ≤ p₀, p ⊩ (x̌, y̌) ∈ ḟ}` injects into `poset.P` in `M`. -/
theorem exists_poset_approx_point (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {a b τ p₀ x : ZFSet.{u}} (ha : a ∈ M.carrier) (hb : b ∈ M.carrier)
    (hτM : τ ∈ M.carrier) (hτName : IsName poset.P τ)
    (hp₀P : p₀ ∈ poset.P) (hx : x ∈ a)
    (hp₀F : Forces poset (ZFFormula.isFunc 0 1 2) p₀
      (envCons (check poset.one a) (envCons (check poset.one b) (envCons τ (fun _ => ∅))))) :
    let S := ZFSet.sep (fun y => ∃ q ∈ poset.P, poset.Le q p₀ ∧
      ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) b
    S ∈ M.carrier ∧ HasInjectionIn M.carrier S poset.P := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hxM := hTrans ha hx
  have hp₀M := hTrans poset.P_mem hp₀P
  have hFPM := definable3_forcesPairMem_public poset hτM
  have hFPMx : Definable2 M.carrier (fun q y =>
      ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) :=
    ((hFPM.reindex (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n)).spec hxM).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  let S := ZFSet.sep (fun y => ∃ q ∈ poset.P, poset.Le q p₀ ∧
    ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) b
  have hSM : S ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans poset.P_mem
      (((poset.delta0_le 1 0).spec hp₀M).toDefinable.and hFPMx)).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]) hb
  -- For each `q ∈ P` with `q ≤ p₀`, at most one `y ∈ b` is forced to satisfy `(x̌, y̌) ∈ τ`.
  have hUniqY : ∀ q ∈ poset.P, poset.Le q p₀ → ∀ y₁ ∈ b, ∀ y₂ ∈ b,
      ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y₁)) τ →
      ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y₂)) τ →
      y₁ = y₂ := by
    intro q hqP hqp₀ y₁ hy₁ y₂ hy₂ hF₁ hF₂
    obtain ⟨H, hH, hqH⟩ := exists_generic M poset hqP
    have hp₀H : p₀ ∈ H := hH.upward hqH hp₀P hqp₀
    let ρF := envCons (check poset.one a) (envCons (check poset.one b) (envCons τ (fun _ => ∅)))
    have hρM : ∀ i, ρF i ∈ M.carrier := fun
      | 0 => check_mem poset.one_mem ha | 1 => check_mem poset.one_mem hb
      | 2 => hτM | _ + 3 => TransitiveModel.empty_mem M.carrier
    have hρN : ∀ i, IsName poset.P (ρF i) := fun
      | 0 => isName_check poset.one_mem_P a | 1 => isName_check poset.one_mem_P b
      | 2 => hτName | _ + 3 => isName_empty poset.P
    have hRealH := (truth_lemma hH (ZFFormula.isFunc 0 1 2) hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩
    have hTransH := isTransitiveClass_genericExtension hTrans poset.P H
    rw [ZFFormula.realize_isFunc hTransH ⟨_, hρM 0, hρN 0, rfl⟩ ⟨_, hρM 1, hρN 1, rfl⟩
      ⟨_, hρM 2, hρN 2, rfl⟩] at hRealH
    simp only [Function.comp_apply, ρF, envCons_zero, envCons_succ, val_check hH.one_mem] at hRealH
    have hm₁ : ZFSet.pair x y₁ ∈ val H τ := by
      have hm := (truth_mem hH (opairName_mem poset.one_mem (check_mem poset.one_mem hxM)
        (check_mem poset.one_mem (hTrans hb hy₁))) hτM
        (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P x)
          (isName_check poset.one_mem_P y₁)) hτName).mpr ⟨q, hqH, hF₁⟩
      rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem] at hm
    have hm₂ : ZFSet.pair x y₂ ∈ val H τ := by
      have hm := (truth_mem hH (opairName_mem poset.one_mem (check_mem poset.one_mem hxM)
        (check_mem poset.one_mem (hTrans hb hy₂))) hτM
        (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P x)
          (isName_check poset.one_mem_P y₂)) hτName).mpr ⟨q, hqH, hF₂⟩
      rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem] at hm
    exact (isFunction_of_isFunc hRealH).2 x y₁ y₂ hm₁ hm₂
  -- Pick the `e`-least `q ∈ P` witnessing `y ∈ S`; this injects `S ↪ poset.P`!
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice poset.P_mem
  let MinQ (y q : ZFSet.{u}) : Prop :=
    ∃ ξ ∈ γ, ZFSet.pair ξ q ∈ e ∧ q ∈ poset.P ∧ poset.Le q p₀ ∧
      ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ ∧
      ∀ η ∈ ξ, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e → poset.Le q' p₀ →
        ¬ ForcesMem poset q' (opairName poset.one (check poset.one x) (check poset.one y)) τ
  have hMinQDef : Definable2 M.carrier MinQ :=
    (DefinablePred.bex_const hTrans hγM
      ((Delta0Pred.pair_mem_const hTrans hNe heM 0 2).toDefinable.and
        ((Delta0Pred.mem_const poset.P_mem 2).toDefinable.and
          ((((poset.delta0_le 3 0).spec hp₀M).toDefinable).and
            ((hFPMx.reindex (fun | 0 => 2 | 1 => 1 | n => n)).and
              (DefinablePred.ball hTrans 0
                (DefinablePred.ball_const hTrans poset.P_mem
                  ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).toDefinable.imp
                    ((((poset.delta0_le 1 0).spec hp₀M).toDefinable).imp
                      (hFPMx.reindex (fun | 0 => 0 | 1 => 3 | n => n)).not))))))))).of_iff
      fun _ _ => by simp only [MinQ, Function.comp_apply, envCons_zero, envCons_succ]
  let g := ZFSet.sep (fun pr => ∃ y ∈ S, ∃ q ∈ poset.P, pr = ZFSet.pair y q ∧ MinQ y q)
    (ZFSet.prod S poset.P)
  have hgM : g ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hSM (DefinablePred.bex_const hTrans poset.P_mem
      ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
        (hMinQDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem hSM poset.P_mem)
  refine ⟨hSM, g, hgM, ⟨ZFSet.sep_subset, fun y hyS => ?_⟩, fun y₁ hy₁ y₂ hy₂ q hqP h1 h2 => ?_⟩
  · obtain ⟨_, q₁, hq₁P, hq₁p₀, hq₁F⟩ := ZFSet.mem_sep.mp hyS
    obtain ⟨ξ₁, hξ₁γ, hξ₁q₁⟩ := heSurj q₁ hq₁P
    let T : Set Ordinal.{u} :=
      { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ q ∈ poset.P, ZFSet.pair ξ q ∈ e ∧ poset.Le q p₀ ∧
        ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ }
    obtain ⟨ξ₀, hξ₀γ, hξ₀rk, q₀, hq₀P, hξ₀q₀, hq₀p₀, hq₀F⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) T
        ⟨ξ₁.rank, ξ₁, hξ₁γ, rfl, q₁, hq₁P, hξ₁q₁, hq₁p₀, hq₁F⟩
    have hMin : ∀ η ∈ ξ₀, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e → poset.Le q' p₀ →
        ¬ ForcesMem poset q' (opairName poset.one (check poset.one x) (check poset.one y)) τ :=
      fun η hη q' hq'P hηq' hq'p₀ hq'F =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) T
          ⟨η, hγOrd.isTransitive _ hξ₀γ hη, rfl, q', hq'P, hηq', hq'p₀, hq'F⟩
          (hξ₀rk ▸ ZFSet.rank_lt_of_mem hη)
    have hMin₀ : MinQ y q₀ := ⟨ξ₀, hξ₀γ, hξ₀q₀, hq₀P, hq₀p₀, hq₀F, hMin⟩
    refine ⟨q₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hyS, hq₀P⟩,
      y, hyS, q₀, hq₀P, rfl, hMin₀⟩, fun q' hq' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, ξ', hξ'γ, hξ'q', hq'P, hq'p₀, hq'F, hMin'⟩ := ZFSet.mem_sep.mp hq'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hξEq : ξ' = ξ₀ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξ₀γ) with
        hlt | heq | hgt
      · exact (hMin ξ' hlt q' hq'P hξ'q' hq'p₀ hq'F).elim
      · exact heq
      · exact (hMin' ξ₀ hgt q₀ hq₀P hξ₀q₀ hq₀p₀ hq₀F).elim
    exact (isFunction_of_isFunc heFunc).2 ξ₀ q' q₀ (hξEq ▸ hξ'q') hξ₀q₀
  · obtain ⟨_, _, _, _, _, hp1, _, _, _, _, hqp₀, hF1, _⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, _, _, hp2, _, _, _, _, _, hF2, _⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    exact hUniqY q hqP hqp₀ y₁ (ZFSet.mem_sep.mp hy₁).1 y₂ (ZFSet.mem_sep.mp hy₂).1 hF1 hF2

/-- **Covering Lemma for Small Forcing**: if `poset.P ∈ H(θ)^M` (`θ` regular uncountable in `M`),
`a ∈ M` has size `< θ`, `b ∈ M`, and `f : a → b` in `M[G]`, then `ran f ⊆ T` for some `T ∈ M`
with `T ⊆ b` and `|T|^M < θ`. -/
theorem exists_covering_lt_of_mem_heredCardLtIn (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {θ : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hPH : poset.P ∈ heredCardLtIn M.carrier θ)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {a b f : ZFSet.{u}} (haM : a ∈ M.carrier) (haLt : ∃ κ ∈ θ, HasInjectionIn M.carrier a κ)
    (hbM : b ∈ M.carrier) (hfMG : f ∈ (M.extend poset hG).carrier) (hfFunc : ZFSet.IsFunc a b f) :
    ∃ T ∈ M.carrier, T ⊆ b ∧ (∃ κ ∈ θ, HasInjectionIn M.carrier T κ) ∧
      ∀ x ∈ a, apply f x ∈ T := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  obtain ⟨τ, hτM, hτName, hτVal⟩ := hfMG
  let ρF := envCons (check poset.one a) (envCons (check poset.one b) (envCons τ (fun _ => ∅)))
  have hρM : ∀ i, ρF i ∈ M.carrier := fun
    | 0 => check_mem poset.one_mem haM | 1 => check_mem poset.one_mem hbM
    | 2 => hτM | _ + 3 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρF i) := fun
    | 0 => isName_check poset.one_mem_P a | 1 => isName_check poset.one_mem_P b
    | 2 => hτName | _ + 3 => isName_empty poset.P
  have hReal : Realize (genericExtension M.carrier poset.P G) (ZFFormula.isFunc 0 1 2)
      (val G ∘ ρF) := by
    have hTransG := isTransitiveClass_genericExtension hTrans poset.P G
    rw [ZFFormula.realize_isFunc hTransG ⟨_, hρM 0, hρN 0, rfl⟩ ⟨_, hρM 1, hρN 1, rfl⟩
      ⟨_, hρM 2, hρN 2, rfl⟩]
    simpa only [Function.comp_apply, ρF, envCons_zero, envCons_succ, val_check hG.one_mem,
      hτVal] using hfFunc
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG (ZFFormula.isFunc 0 1 2) hρM hρN).mp hReal
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  have hp₀M : p₀ ∈ M.carrier := hTrans poset.P_mem hp₀P
  have hFPM := definable3_forcesPairMem_public poset hτM
  -- Define `S(x) = { y ∈ b | ∃ q ≤ p₀, q ⊩ (x̌, y̌) ∈ τ }` and collect `ℱ = { S(x) | x ∈ a } ∈ M`!
  let Sx (x : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun y => ∃ q ∈ poset.P, poset.Le q p₀ ∧
      ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) b
  have hSDef : Definable2 M.carrier (fun x s => s = Sx x) := by
    have hPred : DefinablePred M.carrier (fun ρ =>
        ∃ q ∈ poset.P, poset.Le q p₀ ∧
          ForcesMem poset q (opairName poset.one (check poset.one (ρ 1))
            (check poset.one (ρ 0))) τ) :=
      (DefinablePred.bex_const hTrans poset.P_mem
        (((poset.delta0_le 1 0).spec hp₀M).toDefinable.and
          (hFPM.reindex (fun | 0 => 0 | 1 => 2 | _ => 1)))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have h1 := DefinablePred.ball hTrans 1
      ((Delta0Pred.mem_const hbM 0).toDefinable.and
        (hPred.reindex (fun | 0 => 0 | _ => 1)))
    have h2 := DefinablePred.ball_const hTrans hbM
      ((hPred.reindex (fun | 0 => 0 | _ => 1)).imp
        (Delta0Pred.mem TransitiveModel.nonempty 0 2).toDefinable)
    refine (h1.and h2).of_iff fun ρ _ => ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    constructor
    · rintro ⟨ha, hb⟩; ext y; rw [ZFSet.mem_sep]; exact ⟨ha y, fun ⟨h1, h2⟩ => hb y h1 h2⟩
    · intro h; rw [h]; exact ⟨fun y hy => ZFSet.mem_sep.mp hy,
        fun y h1 h2 => ZFSet.mem_sep.mpr ⟨h1, h2⟩⟩
  obtain ⟨ℱ, hℱM, hℱMem⟩ := TransitiveModel.replacement_of_definable hSDef haM fun x hx =>
    ⟨Sx x, ⟨(exists_poset_approx_point M poset haM hbM hτM hτName hp₀P hx hp₀F).1, rfl⟩,
      fun _ ⟨_, h⟩ => h⟩
  let T := ZFSet.sUnion ℱ
  have hTM : T ∈ M.carrier := TransitiveModel.sUnion_mem hℱM
  -- `|ℱ| ≤ |a| < θ`, and every `S(x) ∈ ℱ` has `|S(x)| ≤ |poset.P| < θ`!
  have hℱLt : ∃ κ ∈ θ, HasInjectionIn M.carrier ℱ κ := by
    obtain ⟨κ, hκθ, haκ⟩ := haLt
    rcases ZFSet.eq_empty_or_nonempty a with rfl | ⟨x₀, hx₀⟩
    · have hℱ0 : ℱ = ∅ := by
        ext s; simp only [ZFSet.notMem_empty, iff_false]
        intro hs; obtain ⟨_, x, hx, _⟩ := (hℱMem s).mp hs; exact ZFSet.notMem_empty _ hx
      exact ⟨κ, hκθ, hℱ0 ▸ hasInjectionIn_of_subset (TransitiveModel.empty_mem M.carrier)
        (ZFSet.empty_subset _)⟩
    · let g := ZFSet.sep (fun pr => ∃ x ∈ a, ∃ s ∈ ℱ, s = Sx x ∧ pr = ZFSet.pair x s)
        (ZFSet.prod a ℱ)
      have hgM : g ∈ M.carrier := TransitiveModel.sep_mem_of_definable
        ((DefinablePred.bex_const hTrans haM (DefinablePred.bex_const hTrans hℱM
          ((hSDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
            (Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).toDefinable))).of_iff
          fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ])
        (TransitiveModel.prod_mem haM hℱM)
      have hgSurj : HasSurjectionIn M.carrier a ℱ := by
        refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun s hs => ?_⟩
        · have hSxℱ : Sx x ∈ ℱ := (hℱMem _).mpr
            ⟨(exists_poset_approx_point M poset haM hbM hτM hτName hp₀P hx hp₀F).1, x, hx, rfl⟩
          refine ⟨Sx x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hSxℱ⟩,
            x, hx, Sx x, hSxℱ, rfl, rfl⟩, fun s' hs' => ?_⟩
          obtain ⟨_, _, _, _, _, rfl, hp⟩ := ZFSet.mem_sep.mp hs'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
        · obtain ⟨_, x, hx, rfl⟩ := (hℱMem s).mp hs
          exact ⟨x, hx, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hs⟩,
            x, hx, Sx x, hs, rfl, rfl⟩⟩
      exact ⟨κ, hκθ, hasInjectionIn_trans hℱM haM (hTrans hθM hκθ)
        (hasInjectionIn_of_hasSurjectionIn hℱM haM hgSurj) haκ⟩
  obtain ⟨μP, hμPθ, hPInj⟩ := exists_mem_hasInjectionIn_of_mem_heredCardLtIn hθM hθReg.1 hPH
  have hTLt : ∃ κ ∈ θ, HasInjectionIn M.carrier T κ :=
    hasInjectionIn_sUnion_lt_of_regular hθM hθReg hWθ hℱM hℱLt fun s hs => by
      obtain ⟨_, x, hx, rfl⟩ := (hℱMem s).mp hs
      obtain ⟨hSxM, hSxP⟩ := exists_poset_approx_point M poset haM hbM hτM hτName hp₀P hx hp₀F
      exact ⟨μP, hμPθ, hasInjectionIn_trans hSxM poset.P_mem (hTrans hθM hμPθ) hSxP hPInj⟩
  refine ⟨T, hTM, fun y hy => ?_, hTLt, fun x hx => ?_⟩
  · obtain ⟨s, hsℱ, hys⟩ := ZFSet.mem_sUnion.mp hy
    obtain ⟨_, x, _, rfl⟩ := (hℱMem s).mp hsℱ
    exact (ZFSet.mem_sep.mp hys).1
  · have hxy : ZFSet.pair x (apply f x) ∈ f :=
      pair_apply_mem (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hx)
    have hyb : apply f x ∈ b := apply_mem_codomain hfFunc hx
    have hVal : val G (opairName poset.one (check poset.one x) (check poset.one (apply f x))) ∈
        val G τ := by
      rw [val_opairName hG.one_mem, val_check hG.one_mem, val_check hG.one_mem, hτVal]; exact hxy
    obtain ⟨q₁, hq₁G, hq₁F⟩ := (truth_mem hG
      (opairName_mem poset.one_mem (check_mem poset.one_mem (hTrans haM hx))
        (check_mem poset.one_mem (hTrans hbM hyb))) hτM
      (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P x)
        (isName_check poset.one_mem_P (apply f x))) hτName).mp hVal
    obtain ⟨q, hqG, hqp₀, hqq₁⟩ := hG.directed hp₀G hq₁G
    have hSxℱ : Sx x ∈ ℱ := (hℱMem _).mpr
      ⟨(exists_poset_approx_point M poset haM hbM hτM hτName hp₀P hx hp₀F).1, x, hx, rfl⟩
    exact ZFSet.mem_sUnion.mpr ⟨Sx x, hSxℱ, ZFSet.mem_sep.mpr
      ⟨hyb, q, hG.subset hqG, hqp₀, hq₁F.mono hqq₁⟩⟩

/-- **Regularity Preservation for Small Forcing**: if `θ ∈ M` is a regular uncountable cardinal
and `poset.P ∈ H(θ)^M`, then `θ` remains a regular cardinal in `M[G]`. -/
theorem isRegularCardinalIn_of_mem_heredCardLtIn (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {θ : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hPH : poset.P ∈ heredCardLtIn M.carrier θ)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    IsRegularCardinalIn (M.extend poset hG).carrier θ := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hBound : ∀ α ∈ θ, ∀ f ∈ (M.extend poset hG).carrier, ZFSet.IsFunc α θ f →
      ∃ β ∈ θ, ∀ ξ ∈ α, apply f ξ ∈ β := by
    intro α hαθ f hfMG hfFunc
    have hαM := hTrans hθM hαθ
    obtain ⟨T, hTM, hTSub, hTLt, hTcov⟩ := exists_covering_lt_of_mem_heredCardLtIn M poset
      hθM hθReg hWθ hPH hG hαM ⟨α, hαθ, hasInjectionIn_refl hαM⟩ hθM hfMG hfFunc
    obtain ⟨β, hβθ, hβBd⟩ := exists_bound_lt_of_regular hθM hθReg hWθ hTM hTSub hTLt
    exact ⟨β, hβθ, fun ξ hξ => hβBd _ (hTcov ξ hξ)⟩
  refine ⟨⟨hθReg.1.1, fun α hαθ hinj => ?_⟩, hθReg.2.1, hBound⟩
  have h0θ : (∅ : ZFSet.{u}) ∈ θ := hθReg.1.1.isTransitive _ hWθ ZFSet.omega_zero
  obtain ⟨f, hfMG, hfFunc, hfSurj⟩ :=
    hasSurjectionIn_of_hasInjectionIn (M := (M.extend poset hG).carrier)
      (subset_genericExtension poset hG.one_mem hθM)
      (subset_genericExtension poset hG.one_mem (hTrans hθM hαθ)) h0θ hinj
  obtain ⟨β, hβθ, hβBd⟩ := hBound α hαθ f hfMG hfFunc
  obtain ⟨ξ, hξα, hξβ⟩ := hfSurj β hβθ
  have hβEq : β = apply f ξ := (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hξβ).symm
  exact ZFSet.mem_irrefl β (hβEq ▸ hβBd ξ hξα)

/-- For any set `A ∈ M`, there exists a `poset`-name `E ∈ M` whose valuation in any generic
extension `M[G]` is the graph `{ (σ, val G σ) | σ ∈ A ∧ IsName poset.P σ }`. -/
theorem exists_evalGraph_name {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    {A : ZFSet.{u}} (hAM : A ∈ M) :
    ∃ E ∈ M, IsName poset.P E ∧
      ∀ {G : Set ZFSet.{u}}, poset.one ∈ G →
        ∀ z, z ∈ val G E ↔ ∃ σ ∈ A, IsName poset.P σ ∧ z = ZFSet.pair σ (val G σ) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hCk := definable2_check (M := M) poset.one_mem
  have hOp := definable3_opairName (M := M) poset.one_mem
  have hPairDef : Definable2 M (fun σ pr =>
      pr = ZFSet.pair (opairName poset.one (check poset.one σ) σ) poset.one) := by
    have hEx : DefinablePred M (fun ρ =>
        ∃ c ∈ M, c = check poset.one (ρ 0) ∧
        ∃ op ∈ M, op = opairName poset.one c (ρ 0) ∧
        ρ 1 = ZFSet.pair op poset.one) :=
      DefinablePred.ex ((hCk.reindex (fun | 0 => 1 | _ => 0)).and
        (DefinablePred.ex ((hOp.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).and
          (((Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 4).spec
            poset.one_mem).toDefinable))))
    refine hEx.of_iff fun ρ hρ => ?_
    constructor
    · rintro ⟨c, _, hc, op, _, hop, hp⟩; rw [hp, hop, hc]
    · intro hp
      have hcM := check_mem poset.one_mem (hρ 0)
      exact ⟨check poset.one (ρ 0), hcM, rfl,
        opairName poset.one (check poset.one (ρ 0)) (ρ 0),
        opairName_mem poset.one_mem hcM (hρ 0), rfl, hp⟩
  let A' := ZFSet.sep (fun σ => IsName poset.P σ) A
  have hA'M : A' ∈ M := TransitiveModel.sep_mem_of_definable (definable1_isName poset.P_mem) hAM
  obtain ⟨E, hEM, hEMem⟩ := TransitiveModel.replacement_of_definable hPairDef hA'M fun σ hσ => by
    have hσM := hTrans hA'M hσ
    exact ⟨ZFSet.pair (opairName poset.one (check poset.one σ) σ) poset.one,
      ⟨TransitiveModel.pair_mem (opairName_mem poset.one_mem (check_mem poset.one_mem hσM) hσM)
        poset.one_mem, rfl⟩, fun _ ⟨_, h⟩ => h⟩
  have hEName : IsName poset.P E := isName_iff.mpr fun z hz => by
    obtain ⟨_, σ, hσA', rfl⟩ := (hEMem z).mp hz
    have hσN : IsName poset.P σ := (ZFSet.mem_sep.mp hσA').2
    exact ⟨opairName poset.one (check poset.one σ) σ, poset.one, rfl,
      poset.one_mem_P, isName_opairName poset.one_mem_P (isName_check poset.one_mem_P σ) hσN⟩
  refine ⟨E, hEM, hEName, fun {G} hOneG z => ?_⟩
  rw [mem_val]
  constructor
  · rintro ⟨π, p, hπp, _, rfl⟩
    obtain ⟨_, σ, hσA', hp⟩ := (hEMem _).mp hπp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨hσA, hσN⟩ := ZFSet.mem_sep.mp hσA'
    exact ⟨σ, hσA, hσN, by rw [val_opairName hOneG, val_check hOneG]⟩
  · rintro ⟨σ, hσA, hσN, rfl⟩
    have hσM := hTrans hAM hσA
    refine ⟨opairName poset.one (check poset.one σ) σ, poset.one, (hEMem _).mpr
      ⟨TransitiveModel.pair_mem (opairName_mem poset.one_mem (check_mem poset.one_mem hσM) hσM)
        poset.one_mem, σ, ZFSet.mem_sep.mpr ⟨hσA, hσN⟩, rfl⟩,
      hOneG, by rw [val_opairName hOneG, val_check hOneG]⟩

/-- Helper: every element of `tc (val G σ)` is `val G τ` for some `poset`-name `τ ∈ tc σ`. -/
theorem mem_tc_val_exists_mem_tc {P : ZFSet.{u}} {G : Set ZFSet.{u}} {σ : ZFSet.{u}}
    (hσN : IsName P σ) :
    ∀ y ∈ tc (val G σ), ∃ τ ∈ tc σ, IsName P τ ∧ val G τ = y := by
  have hAux : ∀ rk : Ordinal.{u}, ∀ σ : ZFSet.{u}, σ.rank = rk → IsName P σ →
      ∀ y ∈ tc (val G σ), ∃ τ ∈ tc σ, IsName P τ ∧ val G τ = y := by
    intro rk
    induction rk using WellFounded.induction (wellFounded_lt (α := Ordinal.{u})) with
    | h rk ih =>
      intro σ hσrk hσN y hy
      rcases mem_tc_iff.mp hy with hyv | ⟨z, hzv, hyz⟩
      · obtain ⟨τ, p, hτp, _, rfl⟩ := mem_val.mp hyv
        have hτtc : τ ∈ tc σ :=
          isTransitive_tc σ _ (isTransitive_tc σ _ (subset_tc σ hτp)
            (ZFSet.mem_pair.mpr (Or.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
        exact ⟨τ, hτtc, (hσN.of_pair_mem hτp).1, rfl⟩
      · obtain ⟨τ₀, p, hτ₀p, _, rfl⟩ := mem_val.mp hzv
        have hτ₀tc : τ₀ ∈ tc σ :=
          isTransitive_tc σ _ (isTransitive_tc σ _ (subset_tc σ hτ₀p)
            (ZFSet.mem_pair.mpr (Or.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
        have hτ₀rk : τ₀.rank < rk := hσrk ▸ rank_lt_of_pair_mem_left hτ₀p
        obtain ⟨τ, hττ₀, hτN, hτVal⟩ :=
          ih τ₀.rank hτ₀rk τ₀ rfl (hσN.of_pair_mem hτ₀p).1 y hyz
        exact ⟨τ, tc_subset_of_isTransitive (isTransitive_tc σ τ₀ hτ₀tc)
          (isTransitive_tc σ) hττ₀, hτN, hτVal⟩
  exact hAux σ.rank σ rfl hσN

/-- Every `poset`-name `σ ∈ H(θ)^M` evaluates to an element of `H(θ)^{M[G]}`. -/
theorem val_mem_heredCardLtIn (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {θ : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hPH : poset.P ∈ heredCardLtIn M.carrier θ)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {σ : ZFSet.{u}} (hσH : σ ∈ heredCardLtIn M.carrier θ) (hσName : IsName poset.P σ) :
    val G σ ∈ heredCardLtIn (M.extend poset hG).carrier θ := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hθMG : θ ∈ MG := subset_genericExtension poset hG.one_mem hθM
  have hθRegG := isRegularCardinalIn_of_mem_heredCardLtIn M poset hθM hθReg hWθ hPH hG
  obtain ⟨hσM, κ, hκθ, htcInj⟩ := (mem_heredCardLtIn hθM hθReg.1).mp hσH
  have hValMG : val G σ ∈ MG := ⟨σ, hσM, hσName, rfl⟩
  have htcValMG : tc (val G σ) ∈ MG := tc_mem hValMG
  have htcσMG : tc σ ∈ MG := subset_genericExtension poset hG.one_mem (tc_mem hσM)
  obtain ⟨E, hEM, hEName, hEVal⟩ := exists_evalGraph_name poset (tc_mem hσM)
  have hEgMG : val G E ∈ MG := ⟨E, hEM, hEName, rfl⟩
  -- Build a surjection from `dom(val G E) ∩ {τ | val G τ ∈ tc(val G σ)}` onto `tc(val G σ)`!
  let F := ZFSet.sep (fun pr => ∃ τ ∈ tc σ, ∃ y ∈ tc (val G σ),
      pr = ZFSet.pair τ y ∧ pr ∈ val G E) (ZFSet.prod (tc σ) (tc (val G σ)))
  have hFMG : F ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ τ ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair τ y ∧ ρ 0 ∈ ρ 3) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 2 5)))
    have hD1 := hRaw.toDefinable1 (M := MG) [tc σ, tc (val G σ), val G E] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem htcσMG htcValMG)
  have hDomSub : dom F ⊆ tc σ := fun τ hτ => by
    obtain ⟨y, hτy⟩ := mem_dom.mp hτ
    exact (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hτy).1).1
  have hSurj : HasSurjectionIn MG (dom F) (tc (val G σ)) := by
    refine ⟨F, hFMG, ⟨fun pr hpr => ?_, fun τ hτ => ?_⟩, fun y hy => ?_⟩
    · obtain ⟨_, τ, _, y, hy, rfl, _⟩ := ZFSet.mem_sep.mp hpr
      exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨y, hpr⟩, hy⟩
    · obtain ⟨y, hτy⟩ := mem_dom.mp hτ
      refine ⟨y, hτy, fun y' hτy' => ?_⟩
      obtain ⟨_, _, _, _, _, _, hE1⟩ := ZFSet.mem_sep.mp hτy
      obtain ⟨_, _, _, _, _, _, hE2⟩ := ZFSet.mem_sep.mp hτy'
      obtain ⟨σ₁, _, _, hp1⟩ := (hEVal hG.one_mem _).mp hE1
      obtain ⟨σ₂, _, _, hp2⟩ := (hEVal hG.one_mem _).mp hE2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      rfl
    · obtain ⟨τ, hτtc, hτN, rfl⟩ := mem_tc_val_exists_mem_tc hσName y hy
      have hτyF : ZFSet.pair τ (val G τ) ∈ F := ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hτtc, hy⟩, τ, hτtc, val G τ, hy, rfl,
          (hEVal hG.one_mem _).mpr ⟨τ, hτtc, hτN, rfl⟩⟩
      exact ⟨τ, mem_dom.mpr ⟨val G τ, hτyF⟩, hτyF⟩
  have hInjκ : HasInjectionIn MG (tc (val G σ)) κ :=
    hasInjectionIn_trans htcValMG (dom_mem hFMG)
      (subset_genericExtension poset hG.one_mem (TransitiveModel.trans hθM hκθ))
      (hasInjectionIn_of_hasSurjectionIn htcValMG (dom_mem hFMG) hSurj)
      (hasInjectionIn_trans (dom_mem hFMG) htcσMG
        (subset_genericExtension poset hG.one_mem (TransitiveModel.trans hθM hκθ))
        (hasInjectionIn_of_subset (dom_mem hFMG) hDomSub)
        (let ⟨f, hfM, hfI⟩ := htcInj; ⟨f, subset_genericExtension poset hG.one_mem hfM, hfI⟩))
  exact (mem_heredCardLtIn hθMG hθRegG.1).mpr ⟨hValMG, κ, hκθ, hInjκ⟩

/-- **Small-Forcing Name Reflection (`H(θ)^{M[G]}`)**: every `x ∈ H(θ)^{M[G]}` has a `poset`-name
`σ ∈ H(θ)^M` with `val G σ = x` (whenever `θ` is regular uncountable and `poset.P ∈ H(θ)^M`). -/
theorem exists_name_mem_heredCardLtIn (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {θ : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hPH : poset.P ∈ heredCardLtIn M.carrier θ)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {x : ZFSet.{u}} (hxH : x ∈ heredCardLtIn (M.extend poset hG).carrier θ) :
    ∃ σ ∈ heredCardLtIn M.carrier θ, IsName poset.P σ ∧ val G σ = x := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hθMG : θ ∈ MG := subset_genericExtension poset hG.one_mem hθM
  have hθRegG := isRegularCardinalIn_of_mem_heredCardLtIn M poset hθM hθReg hWθ hPH hG
  have hHM : heredCardLtIn M.carrier θ ∈ M.carrier := heredCardLtIn_mem hθM
  have hHMG : heredCardLtIn M.carrier θ ∈ MG := subset_genericExtension poset hG.one_mem hHM
  -- Fix a well-ordering of `H(θ)^M` inside `M` and the evaluation graph `val G E ∈ M[G]`.
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hHM
  have hγMG : γ ∈ MG := subset_genericExtension poset hG.one_mem hγM
  have heMG : e ∈ MG := subset_genericExtension poset hG.one_mem heM
  obtain ⟨E, hEM, hEName, hEVal⟩ := exists_evalGraph_name poset hHM
  have hEgMG : val G E ∈ MG := ⟨E, hEM, hEName, rfl⟩
  induction x using ZFSet.inductionOn with
  | h x ih =>
    have hxMG : x ∈ MG := ((mem_heredCardLtIn hθMG hθRegG.1).mp hxH).1
    obtain ⟨τ₀, hτ₀M, hτ₀Name, hτ₀Val⟩ := hxMG
    have hxMG' : x ∈ MG := ⟨τ₀, hτ₀M, hτ₀Name, hτ₀Val⟩
    rcases ZFSet.eq_empty_or_nonempty x with rfl | ⟨y₀, hy₀x⟩
    · exact ⟨∅, empty_mem_heredCardLtIn hθM hθReg.1 hWθ, isName_empty poset.P, val_empty G⟩
    · -- Every `y ∈ x` has a `poset`-name in `H(θ)^M` by IH; pick the `e`-least one in `M[G]`!
      have hSubH : ∀ y ∈ x, ∃ σ ∈ heredCardLtIn M.carrier θ, IsName poset.P σ ∧ val G σ = y :=
        fun y hy => ih y hy (heredCardLtIn_isTransitive hθMG hθRegG.1 x hxH hy)
      -- Define `pick : x → H(θ)^M` in `M[G]` sending `y` to its `e`-least name in `H(θ)^M`.
      let pick := ZFSet.sep (fun pr => ∃ y ∈ x, ∃ σ ∈ heredCardLtIn M.carrier θ,
          pr = ZFSet.pair y σ ∧
          ∃ ξ ∈ γ, ZFSet.pair ξ σ ∈ e ∧ ZFSet.pair σ y ∈ val G E ∧
            ∀ η ∈ ξ, ∀ σ' ∈ heredCardLtIn M.carrier θ, ZFSet.pair η σ' ∈ e →
              ZFSet.pair σ' y ∉ val G E)
        (ZFSet.prod x (heredCardLtIn M.carrier θ))
      have hPickMG : pick ∈ MG := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            -- `0=pr, 1=x, 2=H, 3=γ, 4=e, 5=Eg`
            ∃ y ∈ ρ 1, ∃ σ ∈ ρ 2, ρ 0 = ZFSet.pair y σ ∧
              ∃ ξ ∈ ρ 3, ZFSet.pair ξ σ ∈ ρ 4 ∧ ZFSet.pair σ y ∈ ρ 5 ∧
                ∀ η ∈ ξ, ∀ σ' ∈ ρ 2, ZFSet.pair η σ' ∈ ρ 4 → ZFSet.pair σ' y ∉ ρ 5) :=
          -- `y`: 0=y, 1=pr, 2=x, 3=H, 4=γ, 5=e, 6=Eg
          -- `σ`: 0=σ, 1=y, 2=pr, 3=x, 4=H, 5=γ, 6=e, 7=Eg
          -- `ξ`: 0=ξ, 1=σ, 2=y, 3=pr, 4=x, 5=H, 6=γ, 7=e, 8=Eg
          -- `η`: 0=η, 1=ξ, 2=σ, 3=y, 4=pr, 5=x, 6=H, 7=γ, 8=e, 9=Eg
          -- `σ'`: 0=σ', 1=η, 2=ξ, 3=σ, 4=y, 5=pr, 6=x, 7=H, 8=γ, 9=e, 10=Eg
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 1 7).and
              ((PureDelta0.pair_mem 1 2 8).and
                (PureDelta0.ball 0 (PureDelta0.ball 6
                  ((PureDelta0.pair_mem 1 0 9).imp (PureDelta0.pair_mem 0 4 10).not))))))))
        have hD1 := hRaw.toDefinable1 (M := MG) [x, heredCardLtIn M.carrier θ, γ, e, val G E]
          (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) (TransitiveModel.prod_mem hxMG' hHMG)
      have hPickFunc : ZFSet.IsFunc x (heredCardLtIn M.carrier θ) pick := by
        refine ⟨ZFSet.sep_subset, fun y hyx => ?_⟩
        obtain ⟨σ₁, hσ₁H, hσ₁N, hσ₁Val⟩ := hSubH y hyx
        obtain ⟨ξ₁, hξ₁γ, hξ₁σ₁⟩ := heSurj σ₁ hσ₁H
        let S : Set Ordinal.{u} :=
          { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ σ ∈ heredCardLtIn M.carrier θ,
            ZFSet.pair ξ σ ∈ e ∧ ZFSet.pair σ y ∈ val G E }
        obtain ⟨ξ₀, hξ₀γ, hξ₀rk, σ₀, hσ₀H, hξ₀σ₀, hσ₀yE⟩ :=
          WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
            ⟨ξ₁.rank, ξ₁, hξ₁γ, rfl, σ₁, hσ₁H, hξ₁σ₁,
              (hEVal hG.one_mem _).mpr ⟨σ₁, hσ₁H, hσ₁N, hσ₁Val ▸ rfl⟩⟩
        have hMin : ∀ η ∈ ξ₀, ∀ σ' ∈ heredCardLtIn M.carrier θ, ZFSet.pair η σ' ∈ e →
            ZFSet.pair σ' y ∉ val G E := fun η hη σ' hσ'H hησ' hσ'yE =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
            ⟨η, hγOrd.isTransitive _ hξ₀γ hη, rfl, σ', hσ'H, hησ', hσ'yE⟩
            (hξ₀rk ▸ ZFSet.rank_lt_of_mem hη)
        refine ⟨σ₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hyx, hσ₀H⟩,
          y, hyx, σ₀, hσ₀H, rfl, ξ₀, hξ₀γ, hξ₀σ₀, hσ₀yE, hMin⟩, fun σ' hσ' => ?_⟩
        obtain ⟨_, _, _, _, hσ'H, hp, ξ', hξ'γ, hξ'σ', hσ'yE, hMin'⟩ := ZFSet.mem_sep.mp hσ'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        have hξEq : ξ' = ξ₀ := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξ₀γ) with
            hlt | heq | hgt
          · exact (hMin ξ' hlt σ' hσ'H hξ'σ' hσ'yE).elim
          · exact heq
          · exact (hMin' ξ₀ hgt σ₀ hσ₀H hξ₀σ₀ hσ₀yE).elim
        exact (isFunction_of_isFunc heFunc).2 ξ₀ σ' σ₀ (hξEq ▸ hξ'σ') hξ₀σ₀
      -- Since `x ∈ H(θ)^{M[G]}`, `|x|^{M[G]} < θ`, pick a surjection `g : κ ↠ x` in `M[G]`.
      obtain ⟨κ, hκθ, hxInj⟩ := exists_mem_hasInjectionIn_of_mem_heredCardLtIn hθMG hθRegG.1 hxH
      have hκM : κ ∈ M.carrier := hTrans hθM hκθ
      have hκMG : κ ∈ MG := subset_genericExtension poset hG.one_mem hκM
      obtain ⟨g, hgMG, hgFunc, hgSurj⟩ :=
        hasSurjectionIn_of_hasInjectionIn hxMG' hκMG hy₀x hxInj
      -- Compose `f := compFunc κ x H(θ)^M g pick : κ → H(θ)^M` in `M[G]`!
      let f := compFunc κ x (heredCardLtIn M.carrier θ) g pick
      have hfMG : f ∈ MG := compFunc_mem hκMG hxMG' hHMG hgMG hPickMG
      have hfFunc : ZFSet.IsFunc κ (heredCardLtIn M.carrier θ) f := isFunc_compFunc hgFunc hPickFunc
      -- Cover `ran f` by `T ∈ M` with `T ⊆ H(θ)^M` and `|T|^M < θ`!
      obtain ⟨T, hTM, hTSub, hTLt, hTcov⟩ := exists_covering_lt_of_mem_heredCardLtIn M poset
        hθM hθReg hWθ hPH hG hκM ⟨κ, hκθ, hasInjectionIn_refl hκM⟩ hHM hfMG hfFunc
      have hTH : T ∈ heredCardLtIn M.carrier θ :=
        mem_heredCardLtIn_of_subset hθM hθReg hWθ hTM hTSub hTLt
      -- Build `σ_x = { (σ, p) ∈ T × poset.P | IsName P σ ∧ ForcesMem poset p σ τ₀ } ∈ H(θ)^M`!
      let σx := ZFSet.sep (fun pr => ∃ σ ∈ T, ∃ p ∈ poset.P, pr = ZFSet.pair σ p ∧
          IsName poset.P σ ∧ ForcesMem poset p σ τ₀) (ZFSet.prod T poset.P)
      have hσxM : σx ∈ M.carrier := by
        have hFM := definable3_forcesMem poset
        have hFMτ : Definable2 M.carrier (fun p σ => ForcesMem poset p σ τ₀) :=
          ((hFM.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hτ₀M).of_iff fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
        have hP : Definable1 M.carrier (fun pr => ∃ σ ∈ T, ∃ p ∈ poset.P, pr = ZFSet.pair σ p ∧
            IsName poset.P σ ∧ ForcesMem poset p σ τ₀) :=
          (DefinablePred.bex_const hTrans hTM (DefinablePred.bex_const hTrans poset.P_mem
            ((Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).toDefinable.and
              (((definable1_isName poset.P_mem).reindex (fun _ => 1)).and
                (hFMτ.reindex (fun | 0 => 0 | _ => 1)))))).of_iff fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hTM poset.P_mem)
      have hσxH : σx ∈ heredCardLtIn M.carrier θ :=
        subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hσxM
          (prod_mem_heredCardLtIn hθM hθReg hWθ hTH hPH) ZFSet.sep_subset
      have hσxName : IsName poset.P σx := isName_iff.mpr fun z hz => by
        obtain ⟨_, σ, _, p, hpP, rfl, hσN, _⟩ := ZFSet.mem_sep.mp hz
        exact ⟨σ, p, rfl, hpP, hσN⟩
      refine ⟨σx, hσxH, hσxName, ZFSet.ext fun y => ?_⟩
      rw [mem_val]
      constructor
      · rintro ⟨σ, p, hσp, hpG, rfl⟩
        obtain ⟨_, σ', hσ'T, p', _, hpEq, hσN, hFM⟩ := ZFSet.mem_sep.mp hσp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
        rw [← hτ₀Val]
        exact (truth_mem hG (hTrans hTM hσ'T) hτ₀M hσN hτ₀Name).mpr ⟨p, hpG, hFM⟩
      · intro hyx
        obtain ⟨α, hακ, hαy⟩ := hgSurj y hyx
        obtain ⟨σ, hys, _⟩ := hPickFunc.2 y hyx
        have hσH := (ZFSet.pair_mem_prod.mp (hPickFunc.1 hys)).2
        have hασf : ZFSet.pair α σ ∈ f :=
          pair_mem_compFunc.mpr ⟨hακ, hσH, y, hyx, hαy, hys⟩
        have hσT : σ ∈ T := by
          have hEq : σ = apply f α := (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hασf).symm
          exact hEq ▸ hTcov α hακ
        obtain ⟨_, _, _, _, _, hpys, _, _, _, hσyE, _⟩ := ZFSet.mem_sep.mp hys
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpys
        obtain ⟨σ₁, _, hσ₁N, hpE⟩ := (hEVal hG.one_mem _).mp hσyE
        obtain ⟨rfl, hyVal⟩ := ZFSet.pair_inj.mp hpE
        have hValMem : val G σ ∈ val G τ₀ := by rw [← hyVal, hτ₀Val]; exact hyx
        obtain ⟨p, hpG, hFM⟩ := (truth_mem hG (hTrans hTM hσT) hτ₀M hσ₁N hτ₀Name).mp hValMem
        exact ⟨σ, p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hσT, hG.subset hpG⟩,
          σ, hσT, p, hG.subset hpG, rfl, hσ₁N, hFM⟩, hpG, hyVal.symm⟩

/-! ### Bounded Forcing Relation `ForcesInHTheta` and Absoluteness to `H(θ)^M` -/

/-- The forcing relation for formulas evaluated in `H(θ)^{M[G]}`: identical to `Forces`, except
existential quantifiers range over `poset`-names in `H(θ)^M`. -/
def ForcesInHTheta {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    (θ : ZFSet.{u}) : ZFFormula → ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop
  | .mem i j, p, ρ => ForcesMem poset p (ρ i) (ρ j)
  | .eq i j, p, ρ => ForcesEq poset p (ρ i) (ρ j)
  | .not φ, p, ρ => p ∈ poset.P ∧ ∀ q ∈ poset.P, poset.Le q p → ¬ ForcesInHTheta poset θ φ q ρ
  | .and φ ψ, p, ρ => ForcesInHTheta poset θ φ p ρ ∧ ForcesInHTheta poset θ ψ p ρ
  | .ex φ, p, ρ => p ∈ poset.P ∧ ∀ q ∈ poset.P, poset.Le q p →
      ∃ r ∈ poset.P, poset.Le r q ∧
        ∃ σ ∈ heredCardLtIn M θ, IsName poset.P σ ∧ ForcesInHTheta poset θ φ r (envCons σ ρ)

theorem ForcesInHTheta.mem_P {M : Set ZFSet.{u}} [TransitiveModel M] {poset : ForcingPoset M}
    {θ : ZFSet.{u}} {φ : ZFFormula} {p : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}}
    (h : ForcesInHTheta poset θ φ p ρ) : p ∈ poset.P := by
  induction φ generalizing p ρ with
  | mem _ _ => exact ForcesMem.mem_P h
  | eq _ _ => exact ForcesEq.mem_P h
  | not _ _ => exact h.1
  | and _ _ ih₁ _ => exact ih₁ h.1
  | ex _ _ => exact h.1

theorem ForcesInHTheta.mono {M : Set ZFSet.{u}} [TransitiveModel M] {poset : ForcingPoset M}
    {θ : ZFSet.{u}} {φ : ZFFormula} {p q : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}}
    (h : ForcesInHTheta poset θ φ p ρ) (hqp : poset.Le q p) :
    ForcesInHTheta poset θ φ q ρ := by
  induction φ generalizing p q ρ with
  | mem _ _ => exact ForcesMem.mono h hqp
  | eq _ _ => exact ForcesEq.mono h hqp
  | not _ _ => exact ⟨hqp.mem_left, fun r hr hrq => h.2 r hr (hrq.trans hqp)⟩
  | and _ _ ih₁ ih₂ => exact ⟨ih₁ h.1 hqp, ih₂ h.2 hqp⟩
  | ex _ _ => exact ⟨hqp.mem_left, fun r hr hrq => h.2 r hr (hrq.trans hqp)⟩

theorem ForcesInHTheta.of_dense {M : Set ZFSet.{u}} [TransitiveModel M] {poset : ForcingPoset M}
    {θ : ZFSet.{u}} {φ : ZFFormula} {p : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}} (hp : p ∈ poset.P)
    (hdense : ∀ q ∈ poset.P, poset.Le q p →
      ∃ r ∈ poset.P, poset.Le r q ∧ ForcesInHTheta poset θ φ r ρ) :
    ForcesInHTheta poset θ φ p ρ := by
  induction φ generalizing p ρ with
  | mem _ _ => exact ForcesMem.of_dense hp hdense
  | eq _ _ => exact ForcesEq.of_dense hp hdense
  | not φ _ =>
    refine ⟨hp, fun q hq hqp hF => ?_⟩
    obtain ⟨r, hr, hrq, hrNot⟩ := hdense q hq hqp
    exact hrNot.2 r hr (poset.le_refl r hr) (hF.mono hrq)
  | and φ ψ ih₁ ih₂ =>
    exact ⟨ih₁ hp fun q hq hqp => let ⟨r, hr, hrq, h1, _⟩ := hdense q hq hqp; ⟨r, hr, hrq, h1⟩,
      ih₂ hp fun q hq hqp => let ⟨r, hr, hrq, _, h2⟩ := hdense q hq hqp; ⟨r, hr, hrq, h2⟩⟩
  | ex φ _ =>
    refine ⟨hp, fun q hq hqp => ?_⟩
    obtain ⟨u, hu, huq, huEx⟩ := hdense q hq hqp
    obtain ⟨r, hr, hru, rest⟩ := huEx.2 u hu (poset.le_refl u hu)
    exact ⟨r, hr, hru.trans huq, rest⟩

/-- `IsName poset.P σ` is expressed by a `PureFormula` over `H(θ)^M` (indices: `0 = P, 1 = σ`). -/
theorem exists_formula_isName_heredCardLtIn {M : Set ZFSet.{u}} [TransitiveModel M] :
    ∃ φ : ZFFormula, ∀ {θ : ZFSet.{u}}, θ ∈ M → IsRegularCardinalIn M θ →
      ZFSet.omega.{u} ∈ θ → ∀ {P σ : ZFSet.{u}}, P ∈ heredCardLtIn M θ →
      σ ∈ heredCardLtIn M θ → ∀ (ρ : ℕ → ZFSet.{u}), ρ 0 = P → ρ 1 = σ →
      (∀ i, ρ i ∈ heredCardLtIn M θ) →
      (Realize { z | z ∈ heredCardLtIn M θ } φ ρ ↔ IsName P σ) := by
  -- `∃ S ∈ H(θ), σ ∈ S ∧ IsNameSet P S` where `IsNameSet P S` is `PureDelta0`!
  have hNameSet : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=S, 1=P, 2=σ`
      ρ 2 ∈ ρ 0 ∧ ∀ x ∈ ρ 0, ∀ z ∈ x, ∃ τ p, z = ZFSet.pair τ p ∧ τ ∈ ρ 0 ∧ p ∈ ρ 1) :=
    (PureDelta0.mem 2 0).and
      (PureDelta0.ball 0 (PureDelta0.ball 0
        (PureDelta0.bex_pair 0 ((PureDelta0.mem 1 4).and (PureDelta0.mem 0 5)))))
  have hPF : PureFormula (fun T ρ => ∃ S ∈ T, ρ 1 ∈ S ∧
      ∀ x ∈ S, ∀ z ∈ x, ∃ τ p, z = ZFSet.pair τ p ∧ τ ∈ S ∧ p ∈ ρ 0) :=
    hNameSet.toPureFormula.ex
  obtain ⟨φ, hφ⟩ := hPF
  refine ⟨φ, fun {θ} hθM hθReg hWθ {P σ} hPH hσH ρ h0 h1 hρH => ?_⟩
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) ρ hρH]
  simp only [h0, h1, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨S, _, hσS, hNS⟩
    exact IsNameSet.isName (fun x hx z hzx => let ⟨τ, p, heq, hτ, hp⟩ := hNS x hx z hzx;
      ⟨τ, hτ, p, hp, heq⟩) hσS
  · intro hσN
    have hPM := ((mem_heredCardLtIn hθM hθReg.1).mp hPH).1
    have hσM := ((mem_heredCardLtIn hθM hθReg.1).mp hσH).1
    obtain ⟨S₀, hS₀M, hσS₀, hNS₀⟩ := IsName.exists_nameSet_mem hPM hσM hσN
    -- Restrict `S₀` to `S := S₀ ∩ insert σ (tc σ) ∈ H(θ)^M`!
    let D := insert σ (tc σ)
    have hDH : D ∈ heredCardLtIn M θ :=
      insert_mem_heredCardLtIn hθM hθReg hWθ hσH (tc_mem_heredCardLtIn hθM hθReg.1 hσH)
    have hSM : S₀ ∩ D ∈ M :=
      TransitiveModel.inter_mem hS₀M (TransitiveModel.insert_mem hσM (tc_mem hσM))
    have hSH : S₀ ∩ D ∈ heredCardLtIn M θ :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hSM hDH (fun _ h => (ZFSet.mem_inter.mp h).2)
    refine ⟨S₀ ∩ D, hSH, ZFSet.mem_inter.mpr ⟨hσS₀, ZFSet.mem_insert _ _⟩, fun x hx z hzx => ?_⟩
    obtain ⟨hxS₀, hxD⟩ := ZFSet.mem_inter.mp hx
    obtain ⟨τ, hτS₀, p, hpP, rfl⟩ := hNS₀ x hxS₀ z hzx
    have hτtc : τ ∈ tc x :=
      isTransitive_tc x _ (isTransitive_tc x _ (subset_tc x hzx)
        (ZFSet.mem_pair.mpr (Or.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
    have hτD : τ ∈ D := by
      rcases ZFSet.mem_insert_iff.mp hxD with rfl | hxtc
      · exact ZFSet.mem_insert_of_mem _ hτtc
      · exact ZFSet.mem_insert_of_mem _
          (tc_subset_of_isTransitive (isTransitive_tc σ x hxtc) (isTransitive_tc σ) hτtc)
    exact ⟨τ, p, rfl, ZFSet.mem_inter.mpr ⟨hτS₀, hτD⟩, hpP⟩

/-- **Absoluteness of `ForcesInHTheta` to `H(θ)^M`**: for every formula `φ : ZFFormula`,
`ForcesInHTheta poset θ φ p ρ` is expressed by a parameter-free formula over `H(θ)^M`
(with `0 = poset.P, 1 = poset.le, 2 = p, i + 3 = ρ i`). -/
theorem exists_formula_forcesInHTheta {M : Set ZFSet.{u}} [TransitiveModel M] (φ : ZFFormula) :
    ∃ ψ : ZFFormula, ∀ {θ : ZFSet.{u}}, θ ∈ M → IsRegularCardinalIn M θ →
      ZFSet.omega.{u} ∈ θ → ∀ (poset : ForcingPoset M),
      TransitiveModel.powersetIn M poset.P ∈ heredCardLtIn M θ →
      poset.le ∈ heredCardLtIn M θ →
      ∀ {p : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}}, p ∈ heredCardLtIn M θ →
      (∀ i, ρ i ∈ heredCardLtIn M θ) →
      (Realize { z | z ∈ heredCardLtIn M θ } ψ (envCons poset.P (envCons poset.le (envCons p ρ))) ↔
        ForcesInHTheta poset θ φ p ρ) := by
  induction φ with
  | eq i j =>
    obtain ⟨φEq, hφEq⟩ := exists_formula_forcesEq (M := M)
    let sh : ℕ → ℕ := fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => i + 3 | _ => j + 3
    refine ⟨φEq.reindex sh, fun {θ} hθM hθReg hWθ poset hPowH hLeH {p ρ} hpH hρH => ?_⟩
    have hPH : poset.P ∈ heredCardLtIn M θ :=
      heredCardLtIn_isTransitive hθM hθReg.1 _ hPowH
        ((TransitiveModel.mem_powersetIn poset.P_mem).mpr ⟨poset.P_mem, fun _ h => h⟩)
    rw [realize_reindex]
    exact hφEq hθM hθReg hWθ poset hPowH hLeH hpH (hρH i) (hρH j) _ rfl rfl rfl rfl rfl fun k => by
      rcases k with _ | _ | _ | _ | _ <;>
        first | exact hPH | exact hLeH | exact hpH | exact hρH i | exact hρH j
  | mem i j =>
    obtain ⟨φMem, hφMem⟩ := exists_formula_forcesMem (M := M)
    let sh : ℕ → ℕ := fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => i + 3 | _ => j + 3
    refine ⟨φMem.reindex sh, fun {θ} hθM hθReg hWθ poset hPowH hLeH {p ρ} hpH hρH => ?_⟩
    have hPH : poset.P ∈ heredCardLtIn M θ :=
      heredCardLtIn_isTransitive hθM hθReg.1 _ hPowH
        ((TransitiveModel.mem_powersetIn poset.P_mem).mpr ⟨poset.P_mem, fun _ h => h⟩)
    rw [realize_reindex]
    exact hφMem hθM hθReg hWθ poset hPowH hLeH hpH (hρH i) (hρH j) _ rfl rfl rfl rfl rfl fun k => by
      rcases k with _ | _ | _ | _ | _ <;>
        first | exact hPH | exact hLeH | exact hpH | exact hρH i | exact hρH j
  | and φ₁ φ₂ ih₁ ih₂ =>
    obtain ⟨ψ₁, hψ₁⟩ := ih₁
    obtain ⟨ψ₂, hψ₂⟩ := ih₂
    refine ⟨ψ₁.and ψ₂, fun {_} hθM hθReg hWθ poset hPowH hLeH {_ _} hpH hρH => ?_⟩
    rw [realize_and, hψ₁ hθM hθReg hWθ poset hPowH hLeH hpH hρH,
      hψ₂ hθM hθReg hWθ poset hPowH hLeH hpH hρH]
    rfl
  | not φ ih =>
    obtain ⟨ψ, hψ⟩ := ih
    -- `0=P, 1=le, 2=p, i+3=ρ i`; inside `all q`: `0=q, 1=P, 2=le, 3=p, i+4=ρ i`
    obtain ⟨φLe, _, hφLe⟩ := PureDelta0.pair_mem 0 3 2
    let shSub : ℕ → ℕ := fun | 0 => 1 | 1 => 2 | 2 => 0 | n + 3 => n + 4
    let res : ZFFormula := (ZFFormula.mem 2 0).and
      (ZFFormula.all ((ZFFormula.mem 0 1).imp (φLe.imp (ψ.reindex shSub).not)))
    refine ⟨res, fun {θ} hθM hθReg hWθ poset hPowH hLeH {p ρ} hpH hρH => ?_⟩
    have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
    have hPH : poset.P ∈ heredCardLtIn M θ :=
      hHTrans _ hPowH ((TransitiveModel.mem_powersetIn poset.P_mem).mpr ⟨poset.P_mem, fun _ h => h⟩)
    simp only [res, realize_and, realize_mem, realize_all, realize_imp, realize_not,
      realize_reindex, envCons_zero, envCons_succ, ForcesInHTheta, Set.mem_ofPred_eq]
    refine and_congr_right fun _ => ?_
    constructor
    · intro hall q hqP hqp
      have hqH : q ∈ heredCardLtIn M θ := hHTrans _ hPH hqP
      have hNot := hall q hqH hqP
      have hLeR : Realize { z | z ∈ heredCardLtIn M θ } φLe
          (envCons q (envCons poset.P (envCons poset.le (envCons p ρ)))) := by
        rw [hφLe { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) _
          (fun k => by rcases k with _ | _ | _ | _ | k <;>
            first | exact hqH | exact hPH | exact hLeH | exact hpH | exact hρH k)]
        exact hqp
      have hComp : envCons q (envCons poset.P (envCons poset.le (envCons p ρ))) ∘ shSub =
          envCons poset.P (envCons poset.le (envCons q ρ)) := by
        funext k; rcases k with _ | _ | _ | k <;> rfl
      rw [hComp, hψ hθM hθReg hWθ poset hPowH hLeH hqH hρH] at hNot
      exact hNot hLeR
    · intro hall q hqH hqP hLeR
      have hqp : poset.Le q p := by
        rw [hφLe { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) _
          (fun k => by rcases k with _ | _ | _ | _ | k <;>
            first | exact hqH | exact hPH | exact hLeH | exact hpH | exact hρH k)] at hLeR
        exact hLeR
      have hComp : envCons q (envCons poset.P (envCons poset.le (envCons p ρ))) ∘ shSub =
          envCons poset.P (envCons poset.le (envCons q ρ)) := by
        funext k; rcases k with _ | _ | _ | k <;> rfl
      rw [hComp, hψ hθM hθReg hWθ poset hPowH hLeH hqH hρH]
      exact hall q hqP hqp
  | ex φ ih =>
    obtain ⟨ψ, hψ⟩ := ih
    obtain ⟨φName, hφName⟩ := exists_formula_isName_heredCardLtIn (M := M)
    -- `0=P, 1=le, 2=p, i+3=ρ i`
    -- inside `all q` (`0=q, 1=P, 2=le, 3=p, i+4=ρ i`)
    -- inside `ex r` (`0=r, 1=q, 2=P, 3=le, 4=p, i+5=ρ i`)
    -- inside `ex σ` (`0=σ, 1=r, 2=q, 3=P, 4=le, 5=p, i+6=ρ i`)
    obtain ⟨φLeQ, _, hφLeQ⟩ := PureDelta0.pair_mem 0 3 2
    obtain ⟨φLeR, _, hφLeR⟩ := PureDelta0.pair_mem 0 1 3
    let shName : ℕ → ℕ := fun | 0 => 3 | _ => 0
    let shSub : ℕ → ℕ := fun | 0 => 3 | 1 => 4 | 2 => 1 | 3 => 0 | n + 4 => n + 6
    let res : ZFFormula := (ZFFormula.mem 2 0).and
      (ZFFormula.all ((ZFFormula.mem 0 1).imp (φLeQ.imp
        (ZFFormula.ex ((ZFFormula.mem 0 2).and (φLeR.and
          (ZFFormula.ex ((φName.reindex shName).and (ψ.reindex shSub)))))))))
    refine ⟨res, fun {θ} hθM hθReg hWθ poset hPowH hLeH {p ρ} hpH hρH => ?_⟩
    have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
    have hPH : poset.P ∈ heredCardLtIn M θ :=
      hHTrans _ hPowH ((TransitiveModel.mem_powersetIn poset.P_mem).mpr ⟨poset.P_mem, fun _ h => h⟩)
    simp only [res, realize_and, realize_mem, realize_all, realize_imp, realize_ex,
      realize_reindex, envCons_zero, envCons_succ, ForcesInHTheta, Set.mem_ofPred_eq]
    refine and_congr_right fun _ => ?_
    have hComp : ∀ q r σ,
        envCons σ (envCons r (envCons q
            (envCons poset.P (envCons poset.le (envCons p ρ))))) ∘ shSub =
          envCons poset.P (envCons poset.le (envCons r (envCons σ ρ))) := fun q r σ => by
      funext k; rcases k with _ | _ | _ | _ | k <;> rfl
    constructor
    · intro hall q hqP hqp
      have hqH : q ∈ heredCardLtIn M θ := hHTrans _ hPH hqP
      have hLeQR : Realize { z | z ∈ heredCardLtIn M θ } φLeQ
          (envCons q (envCons poset.P (envCons poset.le (envCons p ρ)))) := by
        rw [hφLeQ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) _
          (fun k => by rcases k with _ | _ | _ | _ | k <;>
            first | exact hqH | exact hPH | exact hLeH | exact hpH | exact hρH k)]
        exact hqp
      obtain ⟨r, hrH, hrP, hLeRR, σ, hσH, hNameR, hψR⟩ := hall q hqH hqP hLeQR
      have hrq : poset.Le r q := by
        rw [hφLeR { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) _
          (fun k => by rcases k with _ | _ | _ | _ | _ | k <;>
            first | exact hrH | exact hqH | exact hPH | exact hLeH |
              exact hpH | exact hρH k)] at hLeRR
        exact hLeRR
      have hσN : IsName poset.P σ :=
        (hφName hθM hθReg hWθ hPH hσH _ rfl rfl fun k => by
          rcases k with _ | _ <;> [exact hPH; exact hσH]).mp hNameR
      rw [hComp q r σ, hψ hθM hθReg hWθ poset hPowH hLeH hrH
        (fun i => by cases i <;> [exact hσH; exact hρH _])] at hψR
      exact ⟨r, hrP, hrq, σ, hσH, hσN, hψR⟩
    · intro hall q hqH hqP hLeQR
      have hqp : poset.Le q p := by
        rw [hφLeQ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) _
          (fun k => by rcases k with _ | _ | _ | _ | k <;>
            first | exact hqH | exact hPH | exact hLeH | exact hpH | exact hρH k)] at hLeQR
        exact hLeQR
      obtain ⟨r, hrP, hrq, σ, hσH, hσN, hF⟩ := hall q hqP hqp
      have hrH : r ∈ heredCardLtIn M θ := hHTrans _ hPH hrP
      refine ⟨r, hrH, hrP, ?_, σ, hσH, ?_, ?_⟩
      · rw [hφLeR { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) _
          (fun k => by rcases k with _ | _ | _ | _ | _ | k <;>
            first | exact hrH | exact hqH | exact hPH | exact hLeH | exact hpH | exact hρH k)]
        exact hrq
      · exact (hφName hθM hθReg hWθ hPH hσH _ rfl rfl fun k => by
          rcases k with _ | _ <;> [exact hPH; exact hσH]).mpr hσN
      · rw [hComp q r σ, hψ hθM hθReg hWθ poset hPowH hLeH hrH
          (fun i => by cases i <;> [exact hσH; exact hρH _])]
        exact hF

/-- Definability of `ForcesInHTheta poset θ φ (ρ 0) (fun i => ρ (i + 1))` inside `M`. -/
theorem definable_forcesInHTheta {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {θ : ZFSet.{u}} (hθM : θ ∈ M) (φ : ZFFormula) :
    DefinablePred M (fun ρ => ForcesInHTheta poset θ φ (ρ 0) (fun i => ρ (i + 1))) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hHM := heredCardLtIn_mem (M := M) hθM
  have hNameDef := definable1_isName poset.P_mem
  induction φ with
  | mem i j =>
    exact (definable3_forcesMem poset).reindex (fun | 0 => 0 | 1 => i + 1 | 2 => j + 1 | n => n)
  | eq i j =>
    exact (definable3_forcesEq poset).reindex (fun | 0 => 0 | 1 => i + 1 | 2 => j + 1 | n => n)
  | not φ ih =>
    have h1 : DefinablePred M (fun ρ =>
        poset.Le (ρ 0) (ρ 1) → ¬ ForcesInHTheta poset θ φ (ρ 0) (fun i => ρ (i + 2))) :=
      (poset.delta0_le 0 1).toDefinable.imp
        (ih.reindex (fun | 0 => 0 | n + 1 => n + 2)).not
    exact (DefinablePred.mem_const poset.P_mem 0).and
      (DefinablePred.ball_const hTrans poset.P_mem h1)
  | and φ ψ ih₁ ih₂ =>
    exact ih₁.and ih₂
  | ex φ ih =>
    have hTau : DefinablePred M (fun ρ =>
        IsName poset.P (ρ 0) ∧
          ForcesInHTheta poset θ φ (ρ 1) (envCons (ρ 0) (fun i => ρ (i + 4)))) := by
      have h2 := ih.reindex (fun | 0 => 1 | 1 => 0 | n + 2 => n + 4)
      refine hNameDef.and (h2.of_iff fun ρ _ => ?_)
      have heq : (fun i => (ρ ∘ fun | 0 => 1 | 1 => 0 | n + 2 => n + 4) (i + 1)) =
          envCons (ρ 0) (fun i => ρ (i + 4)) := by
        funext i; cases i <;> rfl
      change ForcesInHTheta poset θ φ (ρ 1)
          (fun i => (ρ ∘ fun | 0 => 1 | 1 => 0 | n + 2 => n + 4) (i + 1)) ↔
        ForcesInHTheta poset θ φ (ρ 1) (envCons (ρ 0) (fun i => ρ (i + 4)))
      rw [heq]
    have hR : DefinablePred M (fun ρ =>
        poset.Le (ρ 0) (ρ 1) ∧
          ∃ σ ∈ heredCardLtIn M θ, IsName poset.P σ ∧
            ForcesInHTheta poset θ φ (ρ 0) (envCons σ (fun i => ρ (i + 3)))) :=
      (poset.delta0_le 0 1).toDefinable.and (DefinablePred.bex_const hTrans hHM hTau)
    have hQ : DefinablePred M (fun ρ =>
        poset.Le (ρ 0) (ρ 1) →
          ∃ r ∈ poset.P, poset.Le r (ρ 0) ∧
            ∃ σ ∈ heredCardLtIn M θ, IsName poset.P σ ∧
              ForcesInHTheta poset θ φ r (envCons σ (fun i => ρ (i + 2)))) :=
      (poset.delta0_le 0 1).toDefinable.imp (DefinablePred.bex_const hTrans poset.P_mem hR)
    exact (DefinablePred.mem_const poset.P_mem 0).and
      (DefinablePred.ball_const hTrans poset.P_mem hQ)

/-- Unary definability of `fun p => ForcesInHTheta poset θ φ p ρ` for fixed `ρ` in `M`. -/
theorem definable1_forcesInHTheta {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {θ : ZFSet.{u}} (hθM : θ ∈ M) (φ : ZFFormula)
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ M) :
    Definable1 M (fun p => ForcesInHTheta poset θ φ p ρ) := by
  obtain ⟨ψ, σ, hσ, hψ⟩ := definable_forcesInHTheta poset hθM φ
  refine ⟨ψ.reindex (fun n => if n = 0 then 0 else if n % 2 = 0 then 2 * (2 * (n / 2 - 1)) + 1
    else 2 * (2 * (n / 2) + 1) + 1), interleave ρ σ, interleave_mem hρ hσ, fun η hη => ?_⟩
  rw [realize_reindex]
  have hcomp : interleave η (interleave ρ σ) ∘
      (fun n => if n = 0 then 0 else if n % 2 = 0 then 2 * (2 * (n / 2 - 1)) + 1
        else 2 * (2 * (n / 2) + 1) + 1) =
      interleave (envCons (η 0) ρ) σ := by
    funext n
    rcases Nat.even_or_odd' n with ⟨k, rfl | rfl⟩
    · cases k with
      | zero => simp only [mul_zero, Function.comp_apply, interleave, ↓reduceIte, Nat.zero_mod,
          Nat.zero_div, envCons_zero]
      | succ m =>
        have h1 : 2 * (m + 1) ≠ 0 := by omega
        have h2 : (2 * (m + 1)) % 2 = 0 := by omega
        simp only [Function.comp_apply, h1, ↓reduceIte, h2, ne_eq, OfNat.ofNat_ne_zero,
            not_false_eq_true, mul_div_cancel_left₀, add_tsub_cancel_right, interleave_odd,
            interleave_even, envCons_succ]
    · have h3 : (2 * k + 1) / 2 = k := by omega
      simp only [Function.comp_apply, Nat.add_eq_zero_iff, mul_eq_zero, OfNat.ofNat_ne_zero,
          false_or, one_ne_zero, and_false, ↓reduceIte, Nat.mul_add_mod_self_left, Nat.mod_succ,
          h3, interleave_odd]
  rw [hcomp]
  exact hψ (envCons (η 0) ρ) (fun i => by cases i <;> [exact hη 0; exact hρ _])

/-- **Truth Lemma for `H(θ)^{M[G]}`**: `H(θ)^{M[G]} ⊨ φ(val G ∘ ρ)` iff some `p ∈ G` forces
`ForcesInHTheta poset θ φ p ρ`. -/
theorem truth_lemma_heredCardLtIn (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {θ : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ)
    (hPowH : TransitiveModel.powersetIn M.carrier poset.P ∈ heredCardLtIn M.carrier θ)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    (φ : ZFFormula) {ρ : ℕ → ZFSet.{u}}
    (hρH : ∀ i, ρ i ∈ heredCardLtIn M.carrier θ) (hρN : ∀ i, IsName poset.P (ρ i)) :
    Realize { z | z ∈ heredCardLtIn (M.extend poset hG).carrier θ } φ (val G ∘ ρ) ↔
      ∃ p ∈ G, ForcesInHTheta poset θ φ p ρ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hPH : poset.P ∈ heredCardLtIn M.carrier θ :=
    hHTrans _ hPowH ((TransitiveModel.mem_powersetIn poset.P_mem).mpr ⟨poset.P_mem, fun _ h => h⟩)
  induction φ generalizing ρ with
  | eq i j =>
    exact truth_eq hG ((mem_heredCardLtIn hθM hθReg.1).mp (hρH i)).1
      ((mem_heredCardLtIn hθM hθReg.1).mp (hρH j)).1 (hρN i) (hρN j)
  | mem i j =>
    exact truth_mem hG ((mem_heredCardLtIn hθM hθReg.1).mp (hρH i)).1
      ((mem_heredCardLtIn hθM hθReg.1).mp (hρH j)).1 (hρN i) (hρN j)
  | and φ₁ φ₂ ih₁ ih₂ =>
    rw [realize_and]
    constructor
    · rintro ⟨h1, h2⟩
      obtain ⟨p₁, hp₁, hF1⟩ := (ih₁ hρH hρN).mp h1
      obtain ⟨p₂, hp₂, hF2⟩ := (ih₂ hρH hρN).mp h2
      obtain ⟨r, hrG, hr1, hr2⟩ := hG.directed hp₁ hp₂
      exact ⟨r, hrG, hF1.mono hr1, hF2.mono hr2⟩
    · rintro ⟨p, hpG, h1, h2⟩
      exact ⟨(ih₁ hρH hρN).mpr ⟨p, hpG, h1⟩, (ih₂ hρH hρN).mpr ⟨p, hpG, h2⟩⟩
  | not φ ih =>
    rw [realize_not]
    have hρM : ∀ i, ρ i ∈ M.carrier := fun i => ((mem_heredCardLtIn hθM hθReg.1).mp (hρH i)).1
    constructor
    · intro hNot
      let D := ZFSet.sep (fun r => ForcesInHTheta poset θ φ r ρ ∨
          ForcesInHTheta poset θ (.not φ) r ρ) poset.P
      have hDM : D ∈ M.carrier := TransitiveModel.sep_mem_of_definable
        (((definable1_forcesInHTheta poset hθM φ hρM).or
          (definable1_forcesInHTheta poset hθM (.not φ) hρM)).of_iff fun _ _ => Iff.rfl) poset.P_mem
      have hDense : poset.IsDense D := fun u huP => by
        by_cases h : ∃ q ∈ poset.P, poset.Le q u ∧ ForcesInHTheta poset θ φ q ρ
        · obtain ⟨q, hqP, hqu, hqF⟩ := h
          exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inl hqF⟩, hqu⟩
        · push Not at h
          exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inr ⟨huP, h⟩⟩, poset.le_refl u huP⟩
      obtain ⟨r, hrG, hrD⟩ := hG.meets_dense D hDM hDense
      rcases (ZFSet.mem_sep.mp hrD).2 with hF | hNotF
      · exact (hNot ((ih hρH hρN).mpr ⟨r, hrG, hF⟩)).elim
      · exact ⟨r, hrG, hNotF⟩
    · rintro ⟨p, hpG, _, hNotF⟩ hReal
      obtain ⟨q, hqG, hqF⟩ := (ih hρH hρN).mp hReal
      obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpG hqG
      exact hNotF r (hG.subset hrG) hrp (hqF.mono hrq)
  | ex φ ih =>
    rw [realize_ex]
    have hρM : ∀ i, ρ i ∈ M.carrier := fun i => ((mem_heredCardLtIn hθM hθReg.1).mp (hρH i)).1
    constructor
    · rintro ⟨x, hxH, hxReal⟩
      obtain ⟨σ, hσH, hσN, rfl⟩ :=
        exists_name_mem_heredCardLtIn M poset hθM hθReg hWθ hPH hG hxH
      have hComp : envCons (val G σ) (val G ∘ ρ) = val G ∘ envCons σ ρ := by
        funext i; cases i <;> rfl
      rw [hComp] at hxReal
      obtain ⟨p, hpG, hpF⟩ := (ih (ρ := envCons σ ρ)
        (fun i => by cases i <;> [exact hσH; exact hρH _])
        (fun i => by cases i <;> [exact hσN; exact hρN _])).mp hxReal
      exact ⟨p, hpG, hG.subset hpG, fun q hqP hqp => ⟨q, hqP, poset.le_refl q hqP,
        σ, hσH, hσN, hpF.mono hqp⟩⟩
    · rintro ⟨p, hpG, _, hExF⟩
      let D := ZFSet.sep (fun r => ∃ σ ∈ heredCardLtIn M.carrier θ, IsName poset.P σ ∧
          ForcesInHTheta poset θ φ r (envCons σ ρ)) poset.P
      have hDM : D ∈ M.carrier := by
        have hF2 : Definable2 M.carrier (fun r σ =>
            ForcesInHTheta poset θ φ r (envCons σ ρ)) := by
          obtain ⟨ψ, τs, hτs, hψ⟩ := definable_forcesInHTheta poset hθM φ
          refine ⟨ψ.reindex (fun n =>
            if n = 0 then 0 else if n = 2 then 2
            else if n % 2 = 0 then 2 * (2 * (n / 2 - 2)) + 1
            else 2 * (2 * (n / 2) + 1) + 1),
            interleave ρ τs, interleave_mem hρM hτs, fun η hη => ?_⟩
          rw [realize_reindex]
          have hcomp : interleave η (interleave ρ τs) ∘
              (fun n => if n = 0 then 0 else if n = 2 then 2
                else if n % 2 = 0 then 2 * (2 * (n / 2 - 2)) + 1
                else 2 * (2 * (n / 2) + 1) + 1) =
              interleave (envCons (η 0) (envCons (η 1) ρ)) τs := by
            funext n
            rcases Nat.even_or_odd' n with ⟨k, rfl | rfl⟩
            · rcases k with _ | _ | m
              · simp only [mul_zero, Function.comp_apply, interleave, ↓reduceIte, Nat.zero_mod,
                  Nat.zero_div, envCons_zero]
              · simp only [zero_add, mul_one, Function.comp_apply, interleave, OfNat.ofNat_ne_zero,
                  ↓reduceIte, Nat.mod_self, Order.lt_two_iff, zero_le, Nat.div_self, envCons_succ,
                  envCons_zero]
              · have h1 : 2 * (m + 2) ≠ 0 := by omega
                have h2 : 2 * (m + 2) ≠ 2 := by omega
                have h3 : (2 * (m + 2)) % 2 = 0 := by omega
                simp only [Function.comp_apply, h1, ↓reduceIte, h2, h3, ne_eq, OfNat.ofNat_ne_zero,
                    not_false_eq_true, mul_div_cancel_left₀, Nat.reduceSubDiff, interleave_odd,
                    interleave_even, envCons_succ]
            · have h2 : 2 * k + 1 ≠ 2 := by omega
              have h4 : (2 * k + 1) / 2 = k := by omega
              simp only [Function.comp_apply, Nat.add_eq_zero_iff, mul_eq_zero,
                  OfNat.ofNat_ne_zero, false_or, one_ne_zero, and_false, ↓reduceIte, h2,
                  Nat.mul_add_mod_self_left, Nat.mod_succ, h4, interleave_odd]
          rw [hcomp]
          exact hψ (envCons (η 0) (envCons (η 1) ρ))
            (fun i => by rcases i with _ | _ | i <;> [exact hη 0; exact hη 1; exact hρM i])
        have hP : Definable1 M.carrier (fun r => ∃ σ ∈ heredCardLtIn M.carrier θ, IsName poset.P σ ∧
            ForcesInHTheta poset θ φ r (envCons σ ρ)) :=
          (DefinablePred.bex_const hTrans (heredCardLtIn_mem hθM)
            ((definable1_isName poset.P_mem).and
              (hF2.reindex (fun | 0 => 1 | _ => 0)))).of_iff fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact TransitiveModel.sep_mem_of_definable hP poset.P_mem
      have hDenseBelow : poset.IsDenseBelow p D := fun q hqP hqp => by
        obtain ⟨r, hrP, hrq, σ, hσH, hσN, hF⟩ := hExF q hqP hqp
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, σ, hσH, hσN, hF⟩, hrq⟩
      obtain ⟨r, hrG, hrD, _⟩ := hG.meets_denseBelow hpG hDM hDenseBelow
      obtain ⟨_, σ, hσH, hσN, hF⟩ := ZFSet.mem_sep.mp hrD
      refine ⟨val G σ, val_mem_heredCardLtIn M poset hθM hθReg hWθ hPH hG hσH hσN, ?_⟩
      have hComp : envCons (val G σ) (val G ∘ ρ) = val G ∘ envCons σ ρ := by
        funext i; cases i <;> rfl
      rw [hComp]
      exact (ih (ρ := envCons σ ρ) (fun i => by cases i <;> [exact hσH; exact hρH _])
        (fun i => by cases i <;> [exact hσN; exact hρN _])).mpr ⟨r, hrG, hF⟩

/-! ### Generic Extension of a Countable Elementary Submodel: `N[G] ≺ H(θ)^{M[G]}` -/

/-- Canonical `poset`-name for `N[G]`: `{ (τ, poset.one) | τ ∈ N ∧ IsName poset.P τ }`. -/
def genericSubmodelName {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    (N : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ τ ∈ N, IsName poset.P τ ∧ pr = ZFSet.pair τ poset.one)
    (ZFSet.prod N {poset.one})

theorem genericSubmodelName_mem {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    {N : ZFSet.{u}} (hNM : N ∈ M) : genericSubmodelName poset N ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hP : Definable1 M (fun pr => ∃ τ ∈ N, IsName poset.P τ ∧ pr = ZFSet.pair τ poset.one) :=
    (DefinablePred.bex_const hTrans hNM
      ((definable1_isName poset.P_mem).and
        (((Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).spec
            poset.one_mem).toDefinable))).of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]
  exact TransitiveModel.sep_mem_of_definable hP
    (TransitiveModel.prod_mem hNM (TransitiveModel.singleton_mem poset.one_mem))

theorem isName_genericSubmodelName {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    (N : ZFSet.{u}) : IsName poset.P (genericSubmodelName poset N) :=
  isName_iff.mpr fun z hz => by
    obtain ⟨_, τ, _, hτN, rfl⟩ := ZFSet.mem_sep.mp hz
    exact ⟨τ, poset.one, rfl, poset.one_mem_P, hτN⟩

/-- The generic extension `N[G]` of an elementary submodel `N ∈ M` along a generic `G`. -/
def genericSubmodel {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    (N : ZFSet.{u}) (G : Set ZFSet.{u}) : ZFSet.{u} :=
  val G (genericSubmodelName poset N)

theorem mem_genericSubmodel_iff {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    {N : ZFSet.{u}} {G : Set ZFSet.{u}} (hOneG : poset.one ∈ G) {x : ZFSet.{u}} :
    x ∈ genericSubmodel poset N G ↔ ∃ τ ∈ N, IsName poset.P τ ∧ val G τ = x := by
  unfold genericSubmodel genericSubmodelName
  rw [mem_val]
  constructor
  · rintro ⟨τ, p, hτp, _, rfl⟩
    obtain ⟨_, τ', hτ'N, hτ'Name, hp⟩ := ZFSet.mem_sep.mp hτp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact ⟨τ, hτ'N, hτ'Name, rfl⟩
  · rintro ⟨τ, hτN, hτName, rfl⟩
    exact ⟨τ, poset.one, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hτN, ZFSet.mem_singleton.mpr rfl⟩, τ, hτN, hτName, rfl⟩,
      hOneG, rfl⟩

theorem genericSubmodel_mem {M : CTM.{u}} (poset : ForcingPoset M.carrier)
    {N : ZFSet.{u}} (hNM : N ∈ M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    genericSubmodel poset N G ∈ (M.extend poset hG).carrier :=
  have : TransitiveModel M.carrier := M.model
  ⟨genericSubmodelName poset N, genericSubmodelName_mem poset hNM,
    isName_genericSubmodelName poset N, rfl⟩

theorem genericSubmodel_isCountableIn {M : CTM.{u}} (poset : ForcingPoset M.carrier)
    {N : ZFSet.{u}} (hNM : N ∈ M.carrier) (hNCnt : IsCountableIn M.carrier N)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    IsCountableIn (M.extend poset hG).carrier (genericSubmodel poset N G) := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hNMG : N ∈ MG := subset_genericExtension poset hG.one_mem hNM
  have hNGMG : genericSubmodel poset N G ∈ MG := genericSubmodel_mem poset hNM hG
  obtain ⟨E, hEM, hEName, hEVal⟩ := exists_evalGraph_name poset hNM
  have hEgMG : val G E ∈ MG := ⟨E, hEM, hEName, rfl⟩
  have hDomSub : dom (val G E) ⊆ N := fun τ hτ => by
    obtain ⟨y, hτy⟩ := mem_dom.mp hτ
    obtain ⟨σ, hσN, _, hp⟩ := (hEVal hG.one_mem _).mp hτy
    exact (ZFSet.pair_inj.mp hp).1 ▸ hσN
  have hSurj : HasSurjectionIn MG (dom (val G E)) (genericSubmodel poset N G) := by
    refine ⟨val G E, hEgMG, ⟨fun pr hpr => ?_, fun τ hτ => ?_⟩, fun y hy => ?_⟩
    · obtain ⟨σ, hσN, hσName, rfl⟩ := (hEVal hG.one_mem pr).mp hpr
      exact ZFSet.pair_mem_prod.mpr
        ⟨mem_dom.mpr ⟨val G σ, hpr⟩, (mem_genericSubmodel_iff poset hG.one_mem).mpr
          ⟨σ, hσN, hσName, rfl⟩⟩
    · obtain ⟨y, hτy⟩ := mem_dom.mp hτ
      refine ⟨y, hτy, fun y' hτy' => ?_⟩
      obtain ⟨σ₁, _, _, hp1⟩ := (hEVal hG.one_mem _).mp hτy
      obtain ⟨σ₂, _, _, hp2⟩ := (hEVal hG.one_mem _).mp hτy'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      rfl
    · obtain ⟨τ, hτN, hτName, rfl⟩ := (mem_genericSubmodel_iff poset hG.one_mem).mp hy
      have hτy : ZFSet.pair τ (val G τ) ∈ val G E :=
        (hEVal hG.one_mem _).mpr ⟨τ, hτN, hτName, rfl⟩
      exact ⟨τ, mem_dom.mpr ⟨val G τ, hτy⟩, hτy⟩
  exact isCountableIn_of_hasSurjectionIn hNGMG (dom_mem hEgMG) hSurj
    (isCountableIn_of_subset (dom_mem hEgMG) hNMG hDomSub
      (let ⟨f, hfM, hfI⟩ := hNCnt; ⟨f, subset_genericExtension poset hG.one_mem hfM, hfI⟩))

/-- Helper: binary definability of `fun r σ => ForcesInHTheta poset θ φ r (envCons σ τs)`. -/
private theorem definable2_forcesInHTheta_cons {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {θ : ZFSet.{u}} (hθM : θ ∈ M) (φ : ZFFormula)
    {τs : ℕ → ZFSet.{u}} (hτsM : ∀ i, τs i ∈ M) :
    Definable2 M (fun r σ => ForcesInHTheta poset θ φ r (envCons σ τs)) := by
  obtain ⟨ψ, ηs, hηs, hψ⟩ := definable_forcesInHTheta poset hθM φ
  refine ⟨ψ.reindex (fun n =>
    if n = 0 then 0 else if n = 2 then 2
    else if n % 2 = 0 then 2 * (2 * (n / 2 - 2)) + 1
    else 2 * (2 * (n / 2) + 1) + 1),
    interleave τs ηs, interleave_mem hτsM hηs, fun η hη => ?_⟩
  rw [realize_reindex]
  have hcomp : interleave η (interleave τs ηs) ∘
      (fun n => if n = 0 then 0 else if n = 2 then 2
        else if n % 2 = 0 then 2 * (2 * (n / 2 - 2)) + 1
        else 2 * (2 * (n / 2) + 1) + 1) =
      interleave (envCons (η 0) (envCons (η 1) τs)) ηs := by
    funext n
    rcases Nat.even_or_odd' n with ⟨k, rfl | rfl⟩
    · rcases k with _ | _ | m
      · simp only [mul_zero, Function.comp_apply, interleave, ↓reduceIte, Nat.zero_mod,
          Nat.zero_div, envCons_zero]
      · simp only [zero_add, mul_one, Function.comp_apply, interleave, OfNat.ofNat_ne_zero,
          ↓reduceIte, Nat.mod_self, Order.lt_two_iff, zero_le, Nat.div_self, envCons_succ,
          envCons_zero]
      · have h1 : 2 * (m + 2) ≠ 0 := by omega
        have h2 : 2 * (m + 2) ≠ 2 := by omega
        have h3 : (2 * (m + 2)) % 2 = 0 := by omega
        simp only [Function.comp_apply, h1, ↓reduceIte, h2, h3, ne_eq, OfNat.ofNat_ne_zero,
            not_false_eq_true, mul_div_cancel_left₀, Nat.reduceSubDiff, interleave_odd,
            interleave_even, envCons_succ]
    · have h2 : 2 * k + 1 ≠ 2 := by omega
      have h4 : (2 * k + 1) / 2 = k := by omega
      simp only [Function.comp_apply, Nat.add_eq_zero_iff, mul_eq_zero, OfNat.ofNat_ne_zero,
          false_or, one_ne_zero, and_false, ↓reduceIte, h2, Nat.mul_add_mod_self_left,
          Nat.mod_succ, h4, interleave_odd]
  rw [hcomp]
  exact hψ (envCons (η 0) (envCons (η 1) τs))
    (fun i => by rcases i with _ | _ | i <;> [exact hη 0; exact hη 1; exact hτsM i])

/-- Helper: if `q ∈ G` is `(N, poset)`-generic and `D ∈ N` (`D ⊆ poset.P`) is dense, then `G`
meets `D ∩ N`. -/
theorem generic_meets_dense_inter_submodel {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {N q D : ZFSet.{u}} (hNM : N ∈ M) (hDM : D ∈ M)
    (hDN : D ∈ N) (hDSub : D ⊆ poset.P) (hDDense : poset.IsDense D)
    (hqGen : IsNGenericIn M poset N q) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    (hqG : q ∈ G) :
    ∃ r ∈ G, r ∈ D ∩ N := by
  let DcapN := D ∩ N
  have hDcapNM : DcapN ∈ M := TransitiveModel.inter_mem hDM hNM
  let E := ZFSet.sep (fun w => ∃ a ∈ DcapN, poset.Le w a) poset.P
  have hEM : E ∈ M := TransitiveModel.sep_mem_of_definable
    ((Delta0Pred.bex_const TransitiveModel.trans hDcapNM (poset.delta0_le 1 0)).toDefinable.of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]) poset.P_mem
  have hEDense : poset.IsDenseBelow q E := fun u _ huq => by
    obtain ⟨a, haDN, w, hwP, hwu, hwa⟩ := hqGen.2 D hDN hDSub hDDense u huq
    exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, a, haDN, hwa⟩, hwu⟩
  obtain ⟨w, hwG, hwE, _⟩ := hG.meets_denseBelow hqG hEM hEDense
  obtain ⟨_, a, haDN, hwa⟩ := ZFSet.mem_sep.mp hwE
  exact ⟨a, hG.upward hwG (hDSub (ZFSet.mem_inter.mp haDN).1) hwa, haDN⟩

/-- **Fundamental Theorem of `N[G]`**: if `N ≺ H(θ)^M` is a countable elementary submodel with
`poset.P, poset.le ∈ N`, `𝒫^M(poset.P) ∈ H(θ)^M`, and `q ∈ G` is `(N, poset)`-generic, then
`N[G]` is a countable elementary submodel of `H(θ)^{M[G]}`! -/
theorem elemSubmodel_generic_extension (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {θ N q : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ)
    (hPowH : TransitiveModel.powersetIn M.carrier poset.P ∈ heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPN : poset.P ∈ N) (hLeN : poset.le ∈ N)
    (hqGen : IsNGenericIn M.carrier poset N q)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) (hqG : q ∈ G) :
    IsCountableElemSubmodel (M.extend poset hG).carrier
      (genericSubmodel poset N G) (heredCardLtIn (M.extend poset hG).carrier θ) := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hPH : poset.P ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hPN
  have hLeH : poset.le ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hLeN
  have hSub : genericSubmodel poset N G ⊆ heredCardLtIn MG θ := fun x hx => by
    obtain ⟨τ, hτN, hτName, rfl⟩ := (mem_genericSubmodel_iff poset hG.one_mem).mp hx
    exact val_mem_heredCardLtIn M poset hθM hθReg hWθ hPH hG (hEl.2.2.1 hτN) hτName
  have hTV : ∀ (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ genericSubmodel poset N G) →
      (Realize { z | z ∈ genericSubmodel poset N G } φ ρ ↔
        Realize { z | z ∈ heredCardLtIn MG θ } φ ρ) := by
    intro φ
    induction φ with
    | eq _ _ => intro _ _; exact Iff.rfl
    | mem _ _ => intro _ _; exact Iff.rfl
    | not φ ih => intro ρ hρ; simp only [realize_not, ih ρ hρ]
    | and φ₁ φ₂ ih₁ ih₂ => intro ρ hρ; simp only [realize_and, ih₁ ρ hρ, ih₂ ρ hρ]
    | ex φ ih =>
      intro ρ hρ
      simp only [realize_ex, Set.mem_ofPred_eq]
      constructor
      · rintro ⟨x, hxNG, hxReal⟩
        refine ⟨x, hSub hxNG, (ih (envCons x ρ) fun i => by
          cases i <;> [exact hxNG; exact hρ _]).mp hxReal⟩
      · rintro ⟨x, hxH, hxReal⟩
        have hPick : ∀ i, ∃ τ ∈ N, IsName poset.P τ ∧ val G τ = ρ i := fun i =>
          (mem_genericSubmodel_iff poset hG.one_mem).mp (hρ i)
        let τs : ℕ → ZFSet.{u} := fun i => (hPick i).choose
        have hτsN : ∀ i, τs i ∈ N := fun i => (hPick i).choose_spec.1
        have hτsName : ∀ i, IsName poset.P (τs i) := fun i => (hPick i).choose_spec.2.1
        have hτsVal : val G ∘ τs = ρ := funext fun i => (hPick i).choose_spec.2.2
        have hτsH : ∀ i, τs i ∈ heredCardLtIn M.carrier θ := fun i => hEl.2.2.1 (hτsN i)
        have hτsM : ∀ i, τs i ∈ M.carrier := fun i =>
          ((mem_heredCardLtIn hθM hθReg.1).mp (hτsH i)).1
        have hExReal : Realize { z | z ∈ heredCardLtIn MG θ } (.ex φ) (val G ∘ τs) :=
          ⟨x, hxH, hτsVal.symm ▸ hxReal⟩
        obtain ⟨p₀, hp₀G, hp₀F⟩ :=
          (truth_lemma_heredCardLtIn M poset hθM hθReg hWθ hPowH hG (.ex φ) hτsH hτsName).mp hExReal
        let D := ZFSet.sep (fun r => ForcesInHTheta poset θ (.not (.ex φ)) r τs ∨
            ∃ σ ∈ heredCardLtIn M.carrier θ, IsName poset.P σ ∧
              ForcesInHTheta poset θ φ r (envCons σ τs)) poset.P
        have hDM : D ∈ M.carrier := by
          have hF2 := definable2_forcesInHTheta_cons poset hθM φ hτsM
          have hP : Definable1 M.carrier (fun r =>
              ForcesInHTheta poset θ (.not (.ex φ)) r τs ∨
              ∃ σ ∈ heredCardLtIn M.carrier θ, IsName poset.P σ ∧
                ForcesInHTheta poset θ φ r (envCons σ τs)) :=
            ((definable1_forcesInHTheta poset hθM (.not (.ex φ)) hτsM).or
              ((DefinablePred.bex_const TransitiveModel.trans (heredCardLtIn_mem hθM)
                ((definable1_isName poset.P_mem).and
                  (hF2.reindex (fun | 0 => 1 | _ => 0)))).of_iff fun _ _ => by
                simp only [Function.comp_apply, envCons_zero, envCons_succ])).of_iff
              fun _ _ => Iff.rfl
          exact TransitiveModel.sep_mem_of_definable hP poset.P_mem
        have hDH : D ∈ heredCardLtIn M.carrier θ :=
          subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hDM hPH ZFSet.sep_subset
        obtain ⟨ψNot, hψNot⟩ := exists_formula_forcesInHTheta (M := M.carrier) (.not (.ex φ))
        obtain ⟨ψPhi, hψPhi⟩ := exists_formula_forcesInHTheta (M := M.carrier) φ
        obtain ⟨φName, hφName⟩ := exists_formula_isName_heredCardLtIn (M := M.carrier)
        let shNot : ℕ → ℕ := fun | 0 => 1 | 1 => 2 | 2 => 0 | n + 3 => n + 3
        let shNm : ℕ → ℕ := fun | 0 => 2 | _ => 0
        let shPhi : ℕ → ℕ := fun | 0 => 2 | 1 => 3 | 2 => 1 | 3 => 0 | n + 4 => n + 4
        let χ : ZFFormula := (ψNot.reindex shNot).or
          (ZFFormula.ex ((φName.reindex shNm).and (ψPhi.reindex shPhi)))
        let params : ℕ → ZFSet.{u} := envCons poset.P (envCons poset.le τs)
        have hParamsN : ∀ i, params i ∈ N := fun i => by
          rcases i with _ | _ | i <;> [exact hPN; exact hLeN; exact hτsN i]
        have hDN : D ∈ N := by
          refine elemSubmodel_sep_mem hEl.2.2 hHTrans (φ := χ) hParamsN hPN hDH ZFSet.sep_subset
            fun r hrP => ?_
          have hrH : r ∈ heredCardLtIn M.carrier θ := hHTrans _ hPH hrP
          rw [ZFSet.mem_sep, and_iff_right hrP]
          simp only [χ, realize_or, realize_ex, realize_and, realize_reindex, Set.mem_ofPred_eq]
          have hCompNot : envCons r params ∘ shNot =
              envCons poset.P (envCons poset.le (envCons r τs)) := by
            funext k; rcases k with _ | _ | _ | k <;> rfl
          rw [hCompNot, hψNot hθM hθReg hWθ poset hPowH hLeH hrH hτsH]
          refine or_congr_right (exists_congr fun σ => and_congr_right fun hσH => ?_)
          have hCompPhi : envCons σ (envCons r params) ∘ shPhi =
              envCons poset.P (envCons poset.le (envCons r (envCons σ τs))) := by
            funext k; rcases k with _ | _ | _ | _ | k <;> rfl
          rw [hCompPhi, hψPhi hθM hθReg hWθ poset hPowH hLeH hrH
            (fun i => by cases i <;> [exact hσH; exact hτsH _])]
          exact and_congr_left fun _ => (hφName hθM hθReg hWθ hPH hσH _ rfl rfl fun k => by
            rcases k with _ | _ <;> [exact hPH; exact hσH]).symm
        have hDDense : poset.IsDense D := fun u huP => by
          by_cases h : ∃ v ∈ poset.P, poset.Le v u ∧ ForcesInHTheta poset θ (.ex φ) v τs
          · obtain ⟨v, hvP, hvu, hvF⟩ := h
            obtain ⟨r, hrP, hrv, σ, hσH, hσN, hrF⟩ := hvF.2 v hvP (poset.le_refl v hvP)
            exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inr ⟨σ, hσH, hσN, hrF⟩⟩, hrv.trans hvu⟩
          · push Not at h
            exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inl ⟨huP, h⟩⟩, poset.le_refl u huP⟩
        obtain ⟨r, hrG, hrDN⟩ := generic_meets_dense_inter_submodel poset hEl.1 hDM hDN
          ZFSet.sep_subset hDDense hqGen hG hqG
        obtain ⟨hrD, hrN⟩ := ZFSet.mem_inter.mp hrDN
        have hrH : r ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hrN
        rcases (ZFSet.mem_sep.mp hrD).2 with hrNot | ⟨σ₀, hσ₀H, hσ₀N, hrF₀⟩
        · exfalso
          obtain ⟨w, hwG, hwr, hwp₀⟩ := hG.directed hrG hp₀G
          exact hrNot.2 w (hG.subset hwG) hwr (hp₀F.mono hwp₀)
        · let χW : ZFFormula := (φName.reindex shNm).and (ψPhi.reindex shPhi)
          have hExH : ∃ σ ∈ heredCardLtIn M.carrier θ,
              Realize { z | z ∈ heredCardLtIn M.carrier θ } χW (envCons σ (envCons r params)) := by
            refine ⟨σ₀, hσ₀H, ?_, ?_⟩
            · rw [realize_reindex]
              exact (hφName hθM hθReg hWθ hPH hσ₀H _ rfl rfl fun k => by
                rcases k with _ | _ <;> [exact hPH; exact hσ₀H]).mpr hσ₀N
            · rw [realize_reindex]
              have hCompPhi : envCons σ₀ (envCons r params) ∘ shPhi =
                  envCons poset.P (envCons poset.le (envCons r (envCons σ₀ τs))) := by
                funext k; rcases k with _ | _ | _ | _ | k <;> rfl
              rw [hCompPhi]
              exact (hψPhi hθM hθReg hWθ poset hPowH hLeH hrH
                (fun i => by cases i <;> [exact hσ₀H; exact hτsH _])).mpr hrF₀
          obtain ⟨σ, hσN, hσReal⟩ := elemSubmodel_witness hEl.2.2
            (fun i => by cases i <;> [exact hrN; exact hParamsN _]) hExH
          have hσH : σ ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hσN
          have hσName : IsName poset.P σ := by
            have h1 := hσReal.1; rw [realize_reindex] at h1
            exact (hφName hθM hθReg hWθ hPH hσH _ rfl rfl fun k => by
              rcases k with _ | _ <;> [exact hPH; exact hσH]).mp h1
          have hrF : ForcesInHTheta poset θ φ r (envCons σ τs) := by
            have h2 := hσReal.2; rw [realize_reindex] at h2
            have hCompPhi : envCons σ (envCons r params) ∘ shPhi =
                envCons poset.P (envCons poset.le (envCons r (envCons σ τs))) := by
              funext k; rcases k with _ | _ | _ | _ | k <;> rfl
            rw [hCompPhi] at h2
            exact (hψPhi hθM hθReg hWθ poset hPowH hLeH hrH
              (fun i => by cases i <;> [exact hσH; exact hτsH _])).mp h2
          have hValNG : val G σ ∈ genericSubmodel poset N G :=
            (mem_genericSubmodel_iff poset hG.one_mem).mpr ⟨σ, hσN, hσName, rfl⟩
          have hValReal : Realize { z | z ∈ heredCardLtIn MG θ } φ
              (envCons (val G σ) ρ) := by
            have hComp : envCons (val G σ) ρ = val G ∘ envCons σ τs := by
              funext i; cases i <;> [rfl; exact (congrFun hτsVal _).symm]
            rw [hComp, truth_lemma_heredCardLtIn M poset hθM hθReg hWθ hPowH hG φ
              (fun i => by cases i <;> [exact hσH; exact hτsH _])
              (fun i => by cases i <;> [exact hσName; exact hτsName _])]
            exact ⟨r, hrG, hrF⟩
          exact ⟨val G σ, hValNG,
            (ih (envCons (val G σ) ρ) fun i => by cases i <;> [exact hValNG; exact hρ _]).mpr
              hValReal⟩
  exact ⟨genericSubmodel_mem poset hEl.1 hG,
    genericSubmodel_isCountableIn poset hEl.1 hEl.2.1 hG, hSub, hTV⟩

/-- Helper: if `q ∈ G` is `(N, poset)`-generic, `τ ∈ N` is a `poset`-name, and `A ∈ N` is a
ground-model set with `val G τ ∈ A`, then `val G τ ∈ N`! -/
theorem genericSubmodel_val_mem_ground (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {θ N q A τ : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ)
    (hPowH : TransitiveModel.powersetIn M.carrier poset.P ∈ heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPN : poset.P ∈ N) (hLeN : poset.le ∈ N) (hOneN : poset.one ∈ N)
    (hAN : A ∈ N) (hτN : τ ∈ N) (hτName : IsName poset.P τ)
    (hqGen : IsNGenericIn M.carrier poset N q)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) (hqG : q ∈ G)
    (hValA : val G τ ∈ A) :
    val G τ ∈ N := by
  have : TransitiveModel M.carrier := M.model
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hPH : poset.P ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hPN
  have hLeH : poset.le ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hLeN
  have hOneH : poset.one ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hOneN
  have hAH : A ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hAN
  have hτH : τ ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hτN
  have hAM : A ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hAH).1
  have hτM : τ ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hτH).1
  -- Dense set `D = { r ∈ P | (∃ a ∈ A, r ⊩ τ = ǎ) ∨ (∀ w ≤ r, ∀ a ∈ A, ¬ w ⊩ τ = ǎ) }`!
  let D := ZFSet.sep (fun r =>
    (∃ a ∈ A, ForcesEq poset r τ (check poset.one a)) ∨
    ∀ w ∈ poset.P, poset.Le w r → ∀ a ∈ A, ¬ ForcesEq poset w τ (check poset.one a)) poset.P
  have hDM : D ∈ M.carrier := by
    have hCk := definable2_check (M := M.carrier) poset.one_mem
    have hFEq := definable3_forcesEq poset
    have hFEqτ : Definable2 M.carrier (fun r c => ForcesEq poset r τ c) :=
      ((hFEq.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hτM).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hEqA : Definable2 M.carrier (fun r a => ForcesEq poset r τ (check poset.one a)) := by
      have hEx : DefinablePred M.carrier (fun ρ =>
          ∃ c ∈ M.carrier, c = check poset.one (ρ 1) ∧ ForcesEq poset (ρ 0) τ c) :=
        DefinablePred.ex ((hCk.reindex (fun | 0 => 2 | _ => 0)).and
          (hFEqτ.reindex (fun | 0 => 1 | _ => 0)))
      exact hEx.of_iff fun ρ hρ =>
        ⟨fun ⟨c, _, hc, hF⟩ => by dsimp only; rw [← hc]; exact hF,
         fun hF => ⟨check poset.one (ρ 1), check_mem poset.one_mem (hρ 1), rfl, hF⟩⟩
    have hP1 : Definable1 M.carrier (fun r => ∃ a ∈ A, ForcesEq poset r τ (check poset.one a)) :=
      (DefinablePred.bex_const TransitiveModel.trans hAM
        (hEqA.reindex (fun | 0 => 1 | _ => 0))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hP2 : Definable1 M.carrier (fun r =>
        ∀ w ∈ poset.P, poset.Le w r → ∀ a ∈ A, ¬ ForcesEq poset w τ (check poset.one a)) :=
      (DefinablePred.ball_const TransitiveModel.trans poset.P_mem
        ((poset.delta0_le 0 1).toDefinable.imp
          (DefinablePred.ball_const TransitiveModel.trans hAM
            (hEqA.reindex (fun | 0 => 1 | _ => 0)).not))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable ((hP1.or hP2).of_iff fun _ _ => Iff.rfl) poset.P_mem
  have hDH : D ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hDM hPH ZFSet.sep_subset
  obtain ⟨φEq, hφEq⟩ := exists_formula_forcesEq (M := M.carrier)
  have hPF_eq : PureFormula (fun T ρ => Realize T φEq ρ) := ⟨φEq, fun _ _ _ _ => Iff.rfl⟩
  -- `bex 5 (a)` (+1), `ex (c)` (+2): `0=c, 1=a, 2=r, 3=P, 4=le, 5=one, 6=τ, 7=A`
  let shCk1 : ℕ → ℕ := fun | 0 => 5 | 1 => 1 | _ => 0
  let shEq1 : ℕ → ℕ := fun | 0 => 3 | 1 => 4 | 2 => 2 | 3 => 6 | _ => 0
  have hPF1 : PureFormula (fun T ρ =>
      ∃ a ∈ ρ 5, ∃ c ∈ T, (∃ f ∈ T, IsCheckApprox (ρ 3) f ∧ a ∈ dom f ∧ ZFSet.pair a c ∈ f) ∧
        Realize T φEq (envCons c (envCons a ρ) ∘ shEq1)) :=
    PureFormula.bex 5 (PureFormula.ex
      ((pureFormula_isCheck.reindex shCk1).and (hPF_eq.reindex shEq1)))
  -- `ball 1 (w)` (+1), `ball 6 (a)` (+2), `ex (c)` (+3):
  -- `0=c, 1=a, 2=w, 3=r, 4=P, 5=le, 6=one, 7=τ, 8=A`
  let shCk2 : ℕ → ℕ := fun | 0 => 6 | 1 => 1 | _ => 0
  let shEq2 : ℕ → ℕ := fun | 0 => 4 | 1 => 5 | 2 => 2 | 3 => 7 | _ => 0
  have hPF2 : PureFormula (fun T ρ =>
      ∀ w ∈ ρ 1, ZFSet.pair w (ρ 0) ∈ ρ 2 →
        ∀ a ∈ ρ 5, ¬ ∃ c ∈ T, (∃ f ∈ T, IsCheckApprox (ρ 3) f ∧ a ∈ dom f ∧ ZFSet.pair a c ∈ f) ∧
          Realize T φEq (envCons c (envCons a (envCons w ρ)) ∘ shEq2)) :=
    PureFormula.ball 1 ((PureDelta0.pair_mem 0 1 3).toPureFormula.imp
      (PureFormula.ball 6 (PureFormula.ex
        ((pureFormula_isCheck.reindex shCk2).and (hPF_eq.reindex shEq2))).not))
  obtain ⟨ψ, hψ⟩ := hPF1.or hPF2
  let params : ℕ → ZFSet.{u} := fun
    | 0 => poset.P | 1 => poset.le | 2 => poset.one | 3 => τ | _ => A
  have hParamsN : ∀ i, params i ∈ N := fun i => by rcases i with _ | _ | _ | _ | _ <;> assumption
  have hEqIff : ∀ {u a : ZFSet.{u}}, u ∈ heredCardLtIn M.carrier θ → a ∈ A →
      ((∃ c ∈ heredCardLtIn M.carrier θ,
        (∃ f ∈ heredCardLtIn M.carrier θ, IsCheckApprox poset.one f ∧ a ∈ dom f ∧
          ZFSet.pair a c ∈ f) ∧
        Realize { z | z ∈ heredCardLtIn M.carrier θ } φEq
          (fun | 0 => poset.P | 1 => poset.le | 2 => u | 3 => τ | _ => c)) ↔
      ForcesEq poset u τ (check poset.one a)) := by
    intro u a huH haA
    have haH : a ∈ heredCardLtIn M.carrier θ := hHTrans _ hAH haA
    constructor
    · rintro ⟨c, hcH, ⟨f, _, hfA, had, hac⟩, hR⟩
      have hcEq : c = check poset.one a :=
        (apply_eq_of_mem hfA.1 hac).symm.trans (hfA.apply_eq had)
      rw [← hcEq]
      exact (hφEq hθM hθReg hWθ poset hPowH hLeH huH hτH hcH _ rfl rfl rfl rfl rfl fun k => by
        rcases k with _ | _ | _ | _ | _ <;>
          first | exact hPH | exact hLeH | exact huH | exact hτH | exact hcH).mp hR
    · intro hF
      have hcH := check_mem_heredCardLtIn hθM hθReg hWθ hOneH haH
      obtain ⟨f, hfH, hfA, had, hac⟩ :=
        exists_checkApprox_mem_heredCardLtIn hθM hθReg hWθ hOneH haH
      refine ⟨check poset.one a, hcH, ⟨f, hfH, hfA, had, hac⟩, ?_⟩
      exact (hφEq hθM hθReg hWθ poset hPowH hLeH huH hτH hcH _ rfl rfl rfl rfl rfl fun k => by
        rcases k with _ | _ | _ | _ | _ <;>
          first | exact hPH | exact hLeH | exact huH | exact hτH | exact hcH).mpr hF
  have hDN : D ∈ N := by
    refine elemSubmodel_sep_mem hEl.2.2 hHTrans (φ := ψ) hParamsN hPN hDH ZFSet.sep_subset
      fun r hrP => ?_
    have hrH : r ∈ heredCardLtIn M.carrier θ := hHTrans _ hPH hrP
    rw [ZFSet.mem_sep, and_iff_right hrP,
      hψ { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ hu hv => hHTrans _ hu hv)
        (envCons r params) (fun i => by cases i <;> [exact hrH; exact hEl.2.2.1 (hParamsN _)])]
    simp only [envCons_zero, envCons_succ, params, Set.mem_ofPred_eq]
    refine or_congr (exists_congr fun a => and_congr_right fun haA => ?_)
      (forall_congr' fun w => imp_congr_right fun hwP => imp_congr_right fun _ =>
        forall_congr' fun a => imp_congr_right fun haA => not_congr ?_)
    · have hC : ∀ c, envCons c (envCons a (envCons r params)) ∘ shEq1 =
          (fun | 0 => poset.P | 1 => poset.le | 2 => r | 3 => τ | _ => c) := fun c => by
        funext k; rcases k with _ | _ | _ | _ | _ <;> rfl
      refine (hEqIff hrH haA).symm.trans (exists_congr fun c => and_congr_right fun _ =>
        and_congr_right fun _ => ?_)
      rw [hC c]
    · have hC : ∀ c, envCons c (envCons a (envCons w (envCons r params))) ∘ shEq2 =
          (fun | 0 => poset.P | 1 => poset.le | 2 => w | 3 => τ | _ => c) := fun c => by
        funext k; rcases k with _ | _ | _ | _ | _ <;> rfl
      refine (hEqIff (hHTrans _ hPH hwP) haA).symm.trans (exists_congr fun c =>
        and_congr_right fun _ => and_congr_right fun _ => ?_)
      rw [hC c]
  have hDDense : poset.IsDense D := fun u huP => by
    by_cases h : ∃ w ∈ poset.P, poset.Le w u ∧ ∃ a ∈ A, ForcesEq poset w τ (check poset.one a)
    · obtain ⟨w, hwP, hwu, a, haA, hF⟩ := h
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, Or.inl ⟨a, haA, hF⟩⟩, hwu⟩
    · push Not at h
      exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inr h⟩, poset.le_refl u huP⟩
  -- `G` meets `D ∩ N`!
  let DcapN := D ∩ N
  have hDcapNM : DcapN ∈ M.carrier := TransitiveModel.inter_mem hDM hEl.1
  let E := ZFSet.sep (fun w => ∃ a ∈ DcapN, poset.Le w a) poset.P
  have hEM : E ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((Delta0Pred.bex_const TransitiveModel.trans hDcapNM (poset.delta0_le 1 0)).toDefinable.of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]) poset.P_mem
  have hEDense : poset.IsDenseBelow q E := fun u _ huq => by
    obtain ⟨a, haDN, w, hwP, hwu, hwa⟩ := hqGen.2 D hDN ZFSet.sep_subset hDDense u huq
    exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, a, haDN, hwa⟩, hwu⟩
  obtain ⟨w₀, hw₀G, hw₀E, _⟩ := hG.meets_denseBelow hqG hEM hEDense
  obtain ⟨_, r, hrDN, hw₀r⟩ := ZFSet.mem_sep.mp hw₀E
  obtain ⟨hrD, hrN⟩ := ZFSet.mem_inter.mp hrDN
  have hrG : r ∈ G := hG.upward hw₀G (ZFSet.sep_subset hrD) hw₀r
  have hValEq : val G τ = val G (check poset.one (val G τ)) := (val_check hG.one_mem _).symm
  obtain ⟨u₀, hu₀G, hu₀F⟩ := (truth_eq hG hτM
    (check_mem poset.one_mem (TransitiveModel.trans hAM hValA))
    hτName (isName_check poset.one_mem_P _)).mp hValEq
  rcases (ZFSet.mem_sep.mp hrD).2 with ⟨a₀, ha₀A, hrFa₀⟩ | hrNo
  · -- Reflect `a ∈ A ∩ N` with `ForcesEq poset r τ (check poset.one a)`!
    obtain ⟨ψW, hψW⟩ := PureFormula.ex
      ((pureFormula_isCheck.reindex shCk1).and (hPF_eq.reindex shEq1))
    -- Actually bind `a` as variable `0`: `0=a, 1=r, 2=P, 3=le, 4=one, 5=τ, 6=A`
    let χA : ZFFormula := (ZFFormula.mem 0 6).and ψW
    have hExH : ∃ a ∈ heredCardLtIn M.carrier θ,
        Realize { z | z ∈ heredCardLtIn M.carrier θ } χA (envCons a (envCons r params)) := by
      have ha₀H := hHTrans _ hAH ha₀A
      refine ⟨a₀, ha₀H, ha₀A, ?_⟩
      rw [hψW { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ hu hv => hHTrans _ hu hv)
        (envCons a₀ (envCons r params))
        (fun i => by rcases i with _ | _ | i <;>
          [exact ha₀H; exact hEl.2.2.1 hrN; exact hEl.2.2.1 (hParamsN i)])]
      have hC : ∀ c, envCons c (envCons a₀ (envCons r params)) ∘ shEq1 =
          (fun | 0 => poset.P | 1 => poset.le | 2 => r | 3 => τ | _ => c) := fun c => by
        funext k; rcases k with _ | _ | _ | _ | _ <;> rfl
      simp only [Function.comp_apply, envCons_zero, envCons_succ, shCk1, params, Set.mem_ofPred_eq,
        hC]
      exact (hEqIff (hEl.2.2.1 hrN) ha₀A).mpr hrFa₀
    obtain ⟨a, haN, haReal⟩ := elemSubmodel_witness hEl.2.2
      (fun i => by cases i <;> [exact hrN; exact hParamsN _]) hExH
    have haA : a ∈ A := haReal.1
    have hrFa : ForcesEq poset r τ (check poset.one a) := by
      have h2 := haReal.2
      rw [hψW { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ hu hv => hHTrans _ hu hv)
        (envCons a (envCons r params))
        (fun i => by rcases i with _ | _ | i <;>
          [exact hEl.2.2.1 haN; exact hEl.2.2.1 hrN; exact hEl.2.2.1 (hParamsN i)])] at h2
      have hC : ∀ c, envCons c (envCons a (envCons r params)) ∘ shEq1 =
          (fun | 0 => poset.P | 1 => poset.le | 2 => r | 3 => τ | _ => c) := fun c => by
        funext k; rcases k with _ | _ | _ | _ | _ <;> rfl
      simp only [Function.comp_apply, envCons_zero, envCons_succ, shCk1, params, Set.mem_ofPred_eq,
        hC] at h2
      exact (hEqIff (hEl.2.2.1 hrN) haA).mp h2
    have hEq : val G τ = a := by
      have h1 := (truth_eq hG hτM (check_mem poset.one_mem (TransitiveModel.trans hAM haA))
        hτName (isName_check poset.one_mem_P a)).mpr ⟨r, hrG, hrFa⟩
      rwa [val_check hG.one_mem] at h1
    exact hEq.symm ▸ haN
  · exfalso
    obtain ⟨w, hwG, hwr, hwu₀⟩ := hG.directed hrG hu₀G
    exact hrNo w (hG.subset hwG) hwr (val G τ) hValA (ForcesEq.mono hu₀F hwu₀)

/-- An `∈`-isomorphism between two sets `N₁, N₂`. -/
def IsMemIso (N₁ N₂ h : ZFSet.{u}) : Prop :=
  IsBijection N₁ N₂ h ∧
  ∀ x ∈ N₁, ∀ y ∈ N₁, x ∈ y ↔ apply h x ∈ apply h y

/-- Helper: an `∈`-isomorphism preserves `Realize` of any `ZFFormula`. -/
theorem IsMemIso.realize_iff {N₁ N₂ h : ZFSet.{u}} (hIso : IsMemIso N₁ N₂ h)
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) (hρ : ∀ i, ρ i ∈ N₁) :
    Realize { z | z ∈ N₁ } φ ρ ↔ Realize { z | z ∈ N₂ } φ (fun i => apply h (ρ i)) := by
  have hFn := isFunction_of_isFunc hIso.1.1.1
  have hDom := dom_eq_of_isFunc hIso.1.1.1
  have hAppMem : ∀ x ∈ N₁, apply h x ∈ N₂ := fun x hx => apply_mem_codomain hIso.1.1.1 hx
  have hInj : ∀ x ∈ N₁, ∀ y ∈ N₁, apply h x = apply h y → x = y := fun x hx y hy heq =>
    hIso.1.1.2 x hx y hy (apply h y) (hAppMem y hy)
      (heq ▸ pair_apply_mem hFn (hDom.symm ▸ hx)) (pair_apply_mem hFn (hDom.symm ▸ hy))
  induction φ generalizing ρ with
  | eq i j =>
    simp only [realize_eq]
    exact ⟨fun heq => by rw [heq], fun heq => hInj _ (hρ i) _ (hρ j) heq⟩
  | mem i j =>
    simp only [realize_mem]
    exact hIso.2 _ (hρ i) _ (hρ j)
  | not φ ih =>
    simp only [realize_not, ih ρ hρ]
  | and φ₁ φ₂ ih₁ ih₂ =>
    simp only [realize_and, ih₁ ρ hρ, ih₂ ρ hρ]
  | ex φ ih =>
    simp only [realize_ex, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨x, hxN₁, hxReal⟩
      refine ⟨apply h x, hAppMem x hxN₁, ?_⟩
      have hComp : envCons (apply h x) (fun i => apply h (ρ i)) =
          fun i => apply h (envCons x ρ i) := by funext i; cases i <;> rfl
      rw [hComp]
      exact (ih (envCons x ρ) fun i => by cases i <;> [exact hxN₁; exact hρ _]).mp hxReal
    · rintro ⟨y, hyN₂, hyReal⟩
      obtain ⟨x, hxN₁, hxy⟩ := hIso.1.2.2 y hyN₂
      have hyEq : y = apply h x := (apply_eq_of_mem hFn hxy).symm
      subst hyEq
      refine ⟨x, hxN₁, (ih (envCons x ρ) fun i => by cases i <;> [exact hxN₁; exact hρ _]).mpr ?_⟩
      have hComp : (fun i => apply h (envCons x ρ i)) =
          envCons (apply h x) (fun i => apply h (ρ i)) := by funext i; cases i <;> rfl
      rwa [hComp]

/-- **Generic Lifting of Model Isomorphisms (`N₁[G] ≅ N₂[G]`)**: if `h : N₁ ≅ N₂` fixes
`poset.P, poset.le`, and `q ∈ G` is both `(N₁, poset)`- and `(N₂, poset)`-generic and forces
`u ∈ G ↔ h(u) ∈ G` for all `u ∈ poset.P ∩ N₁`, then `val G τ ↦ val G (h τ)` preserves `=` and `∈`
on all `poset`-names in `N₁`! -/
theorem genericSubmodel_iso_eq_and_mem (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {θ N₁ N₂ h q : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ)
    (hPowH : TransitiveModel.powersetIn M.carrier poset.P ∈ heredCardLtIn M.carrier θ)
    (hEl₁ : IsCountableElemSubmodel M.carrier N₁ (heredCardLtIn M.carrier θ))
    (hEl₂ : IsCountableElemSubmodel M.carrier N₂ (heredCardLtIn M.carrier θ))
    (hIso : IsMemIso N₁ N₂ h)
    (hPN₁ : poset.P ∈ N₁) (hLeN₁ : poset.le ∈ N₁)
    (hhP : apply h poset.P = poset.P) (hhLe : apply h poset.le = poset.le)
    (hqGen₁ : IsNGenericIn M.carrier poset N₁ q) (hqGen₂ : IsNGenericIn M.carrier poset N₂ q)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) (hqG : q ∈ G)
    (hAgree : ∀ u ∈ poset.P, u ∈ N₁ → (u ∈ G ↔ apply h u ∈ G)) :
    (∀ τ ∈ N₁, IsName poset.P τ → IsName poset.P (apply h τ)) ∧
    (∀ τ₁ ∈ N₁, ∀ τ₂ ∈ N₁, IsName poset.P τ₁ → IsName poset.P τ₂ →
      (val G τ₁ = val G τ₂ ↔ val G (apply h τ₁) = val G (apply h τ₂)) ∧
      (val G τ₁ ∈ val G τ₂ ↔ val G (apply h τ₁) ∈ val G (apply h τ₂))) := by
  have : TransitiveModel M.carrier := M.model
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hPH : poset.P ∈ heredCardLtIn M.carrier θ := hEl₁.2.2.1 hPN₁
  have hLeH : poset.le ∈ heredCardLtIn M.carrier θ := hEl₁.2.2.1 hLeN₁
  have hAppMem : ∀ x ∈ N₁, apply h x ∈ N₂ := fun x hx => apply_mem_codomain hIso.1.1.1 hx
  have hPN₂ : poset.P ∈ N₂ := hhP ▸ hAppMem poset.P hPN₁
  have hLeN₂ : poset.le ∈ N₂ := hhLe ▸ hAppMem poset.le hLeN₁
  -- Step 1: `h` preserves `IsName poset.P`!
  obtain ⟨φName, hφName⟩ := exists_formula_isName_heredCardLtIn (M := M.carrier)
  have hPresName : ∀ τ ∈ N₁, IsName poset.P τ → IsName poset.P (apply h τ) := by
    intro τ hτN₁ hτN
    let ρ : ℕ → ZFSet.{u} := fun | 0 => poset.P | _ => τ
    have hρN₁ : ∀ i, ρ i ∈ N₁ := fun i => by cases i <;> [exact hPN₁; exact hτN₁]
    have hR1 : Realize { z | z ∈ heredCardLtIn M.carrier θ } φName ρ :=
      (hφName hθM hθReg hWθ hPH (hEl₁.2.2.1 hτN₁) ρ rfl rfl fun i => hEl₁.2.2.1 (hρN₁ i)).mpr hτN
    have hR2 : Realize { z | z ∈ N₂ } φName (fun i => apply h (ρ i)) :=
      (hIso.realize_iff φName ρ hρN₁).mp ((hEl₁.2.2.2 φName ρ hρN₁).mpr hR1)
    have hR2H : Realize { z | z ∈ heredCardLtIn M.carrier θ } φName (fun i => apply h (ρ i)) :=
      (hEl₂.2.2.2 φName (fun i => apply h (ρ i)) fun i => hAppMem _ (hρN₁ i)).mp hR2
    exact (hφName hθM hθReg hWθ hPH (hEl₂.2.2.1 (hAppMem τ hτN₁)) _ hhP rfl
      fun i => hEl₂.2.2.1 (hAppMem _ (hρN₁ i))).mp hR2H
  -- Helper: `val G τ₁ = val G τ₂ ↔ ∃ u ∈ G ∩ N, ForcesEq poset u τ₁ τ₂` for `(N, poset)`-generic!
  have hTruthInN : ∀ (N : ZFSet.{u}),
      IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ) →
      poset.P ∈ N → poset.le ∈ N → IsNGenericIn M.carrier poset N q →
      ∀ (φ : ZFFormula), (φ = .eq 0 1 ∨ φ = .mem 0 1) →
      ∀ τ₁ ∈ N, ∀ τ₂ ∈ N, IsName poset.P τ₁ → IsName poset.P τ₂ →
      (Realize { z | z ∈ heredCardLtIn (M.extend poset hG).carrier θ } φ
          (fun | 0 => val G τ₁ | _ => val G τ₂) ↔
        ∃ u ∈ poset.P, u ∈ G ∧ u ∈ N ∧
          ForcesInHTheta poset θ φ u (fun | 0 => τ₁ | _ => τ₂)) := by
    intro N hEl hPN hLeN hqGen φ _ τ₁ hτ₁N τ₂ hτ₂N hτ₁Name hτ₂Name
    let ρ : ℕ → ZFSet.{u} := fun | 0 => τ₁ | _ => τ₂
    have hρN : ∀ i, ρ i ∈ N := fun i => by cases i <;> [exact hτ₁N; exact hτ₂N]
    have hρH : ∀ i, ρ i ∈ heredCardLtIn M.carrier θ := fun i => hEl.2.2.1 (hρN i)
    have hρName : ∀ i, IsName poset.P (ρ i) := fun i => by
      cases i <;> [exact hτ₁Name; exact hτ₂Name]
    have hρM : ∀ i, ρ i ∈ M.carrier := fun i => ((mem_heredCardLtIn hθM hθReg.1).mp (hρH i)).1
    have hComp : (fun | 0 => val G τ₁ | _ => val G τ₂) = val G ∘ ρ := by
      funext i; cases i <;> rfl
    rw [hComp, truth_lemma_heredCardLtIn M poset hθM hθReg hWθ hPowH hG φ hρH hρName]
    constructor
    · rintro ⟨p₀, hp₀G, hp₀F⟩
      let D := ZFSet.sep (fun r => ForcesInHTheta poset θ φ r ρ ∨
          ForcesInHTheta poset θ (.not φ) r ρ) poset.P
      have hDM : D ∈ M.carrier := TransitiveModel.sep_mem_of_definable
        (((definable1_forcesInHTheta poset hθM φ hρM).or
          (definable1_forcesInHTheta poset hθM (.not φ) hρM)).of_iff fun _ _ => Iff.rfl) poset.P_mem
      have hDH : D ∈ heredCardLtIn M.carrier θ :=
        subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hDM hPH ZFSet.sep_subset
      obtain ⟨ψ1, hψ1⟩ := exists_formula_forcesInHTheta (M := M.carrier) φ
      obtain ⟨ψ2, hψ2⟩ := exists_formula_forcesInHTheta (M := M.carrier) (.not φ)
      let sh : ℕ → ℕ := fun | 0 => 1 | 1 => 2 | 2 => 0 | n + 3 => n + 3
      let params : ℕ → ZFSet.{u} := envCons poset.P (envCons poset.le ρ)
      have hParamsN : ∀ i, params i ∈ N := fun i => by
        rcases i with _ | _ | i <;> [exact hPN; exact hLeN; exact hρN i]
      have hDN : D ∈ N := by
        refine elemSubmodel_sep_mem hEl.2.2 hHTrans (φ := (ψ1.reindex sh).or (ψ2.reindex sh))
          hParamsN hPN hDH ZFSet.sep_subset fun r hrP => ?_
        have hrH := hHTrans _ hPH hrP
        have hC : envCons r params ∘ sh = envCons poset.P (envCons poset.le (envCons r ρ)) := by
          funext k; rcases k with _ | _ | _ | k <;> rfl
        rw [ZFSet.mem_sep, and_iff_right hrP, realize_or, realize_reindex, realize_reindex, hC,
          hψ1 hθM hθReg hWθ poset hPowH hLeH hrH hρH,
          hψ2 hθM hθReg hWθ poset hPowH hLeH hrH hρH]
      have hDDense : poset.IsDense D := fun u huP => by
        by_cases h : ∃ v ∈ poset.P, poset.Le v u ∧ ForcesInHTheta poset θ φ v ρ
        · obtain ⟨v, hvP, hvu, hvF⟩ := h
          exact ⟨v, ZFSet.mem_sep.mpr ⟨hvP, Or.inl hvF⟩, hvu⟩
        · push Not at h
          exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inr ⟨huP, h⟩⟩, poset.le_refl u huP⟩
      obtain ⟨r, hrG, hrDN⟩ := generic_meets_dense_inter_submodel poset hEl.1 hDM hDN
        ZFSet.sep_subset hDDense hqGen hG hqG
      obtain ⟨hrD, hrN⟩ := ZFSet.mem_inter.mp hrDN
      have hrP : r ∈ poset.P := ZFSet.sep_subset hrD
      rcases (ZFSet.mem_sep.mp hrD).2 with hrF | hrNot
      · exact ⟨r, hrP, hrG, hrN, hrF⟩
      · exfalso
        obtain ⟨w, hwG, hwr, hwp₀⟩ := hG.directed hrG hp₀G
        exact hrNot.2 w (hG.subset hwG) hwr (hp₀F.mono hwp₀)
    · rintro ⟨u, _, huG, _, huF⟩; exact ⟨u, huG, huF⟩
  refine ⟨hPresName, fun τ₁ hτ₁N₁ τ₂ hτ₂N₁ hτ₁Name hτ₂Name => ?_⟩
  have hOne : ∀ φ : ZFFormula, (φ = .eq 0 1 ∨ φ = .mem 0 1) →
      (Realize { z | z ∈ heredCardLtIn (M.extend poset hG).carrier θ } φ
          (fun | 0 => val G τ₁ | _ => val G τ₂) ↔
       Realize { z | z ∈ heredCardLtIn (M.extend poset hG).carrier θ } φ
          (fun | 0 => val G (apply h τ₁) | _ => val G (apply h τ₂))) := by
    intro φ hφForm
    rw [hTruthInN N₁ hEl₁ hPN₁ hLeN₁ hqGen₁ φ hφForm τ₁ hτ₁N₁ τ₂ hτ₂N₁ hτ₁Name hτ₂Name,
      hTruthInN N₂ hEl₂ hPN₂ hLeN₂ hqGen₂ φ hφForm (apply h τ₁) (hAppMem τ₁ hτ₁N₁)
        (apply h τ₂) (hAppMem τ₂ hτ₂N₁) (hPresName τ₁ hτ₁N₁ hτ₁Name)
        (hPresName τ₂ hτ₂N₁ hτ₂Name)]
    obtain ⟨ψ, hψ⟩ := exists_formula_forcesInHTheta (M := M.carrier) φ
    have hPresF : ∀ u ∈ N₁, u ∈ poset.P →
        (ForcesInHTheta poset θ φ u (fun | 0 => τ₁ | _ => τ₂) ↔
         ForcesInHTheta poset θ φ (apply h u)
           (fun | 0 => apply h τ₁ | _ => apply h τ₂)) := by
      intro u huN₁ _
      let ρ₁ : ℕ → ZFSet.{u} :=
        envCons poset.P (envCons poset.le (envCons u (fun | 0 => τ₁ | _ => τ₂)))
      have hρ₁N : ∀ i, ρ₁ i ∈ N₁ := fun i => by
        rcases i with _ | _ | _ | _ | _ <;> assumption
      have hComp : (fun i => apply h (ρ₁ i)) =
          envCons poset.P (envCons poset.le (envCons (apply h u)
            (fun | 0 => apply h τ₁ | _ => apply h τ₂))) := by
        funext i; rcases i with _ | _ | _ | _ | _ <;> simp [ρ₁, hhP, hhLe]
      rw [← hψ hθM hθReg hWθ poset hPowH hLeH (hEl₁.2.2.1 huN₁)
            (fun i => by cases i <;> [exact hEl₁.2.2.1 hτ₁N₁; exact hEl₁.2.2.1 hτ₂N₁]),
        ← hEl₁.2.2.2 ψ ρ₁ hρ₁N, hIso.realize_iff ψ ρ₁ hρ₁N, hComp,
        hEl₂.2.2.2 ψ _ (fun i => by rcases i with _ | _ | _ | _ | _ <;>
          first | exact hPN₂ | exact hLeN₂ | exact hAppMem _ huN₁ |
            exact hAppMem _ hτ₁N₁ | exact hAppMem _ hτ₂N₁),
        hψ hθM hθReg hWθ poset hPowH hLeH (hEl₂.2.2.1 (hAppMem u huN₁))
            (fun i => by cases i <;> [exact hEl₂.2.2.1 (hAppMem _ hτ₁N₁);
              exact hEl₂.2.2.1 (hAppMem _ hτ₂N₁)])]
    constructor
    · rintro ⟨u, huP, huG, huN₁, huF⟩
      have hhuP : apply h u ∈ poset.P := hhP ▸ (hIso.2 u huN₁ poset.P hPN₁).mp huP
      exact ⟨apply h u, hhuP, (hAgree u huP huN₁).mp huG, hAppMem u huN₁,
        (hPresF u huN₁ huP).mp huF⟩
    · rintro ⟨v, hvP, hvG, hvN₂, hvF⟩
      obtain ⟨u, huN₁, huv⟩ := hIso.1.2.2 v hvN₂
      have hvEq : v = apply h u := (apply_eq_of_mem (isFunction_of_isFunc hIso.1.1.1) huv).symm
      subst hvEq
      have huP : u ∈ poset.P := (hIso.2 u huN₁ poset.P hPN₁).mpr (hhP.symm ▸ hvP)
      exact ⟨u, huP, (hAgree u huP huN₁).mpr hvG, huN₁, (hPresF u huN₁ huP).mpr hvF⟩
  exact ⟨by simpa only [realize_eq] using hOne (.eq 0 1) (Or.inl rfl),
    by simpa only [realize_mem] using hOne (.mem 0 1) (Or.inr rfl)⟩

end GenericHTheta

/-! ## Section 2: Mixing Names and Two-Step Proper Forcing Iteration (`twoStepPoset`) -/

section TwoStepProper

/-- **Mixing Lemma (Maximum Principle on a Bounded Set `B`)**: given a forcing poset `P`, a
condition `q ∈ P.P`, a set `B ∈ M` of `P`-names, and a definable predicate `Φ(r, σ)` (`Definable2`)
that is downward closed in `r` and dense below `q` (every `r ≤ q` has `r' ≤ r` and `σ ∈ B` with
`Φ r' σ`), there exists a single `P`-name `τ_mix ∈ M` and an antichain `A ⊆ P.P` predense below `q`
such that for every `a ∈ A`, there is `σ_a ∈ B` with `Φ a σ_a` and `ForcesEq P a τ_mix σ_a`! -/
theorem mixName_exists (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {q B : ZFSet.{u}} (hqP : q ∈ poset.P) (hBM : B ∈ M.carrier)
    (hBNames : ∀ σ ∈ B, IsName poset.P σ)
    {Φ : ZFSet.{u} → ZFSet.{u} → Prop} (hΦDef : Definable2 M.carrier Φ)
    (hΦDense : ∀ r ∈ poset.P, poset.Le r q →
      ∃ r' ∈ poset.P, poset.Le r' r ∧ ∃ σ ∈ B, Φ r' σ) :
    ∃ (A : ZFSet.{u}) (τ_mix : ZFSet.{u}),
      A ∈ M.carrier ∧ poset.IsAntichain A ∧
      (∀ a ∈ A, poset.Le a q ∧ ∃ σ ∈ B, Φ a σ ∧ ForcesEq poset a τ_mix σ) ∧
      IsPredenseBelow poset A q ∧
      τ_mix ∈ M.carrier ∧ IsName poset.P τ_mix := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hqM : q ∈ M.carrier := hTrans poset.P_mem hqP
  -- `W = { r ∈ P | r ≤ q ∧ ∃ σ ∈ B, Φ r σ } ∈ M`.
  let W := ZFSet.sep (fun r => poset.Le r q ∧ ∃ σ ∈ B, Φ r σ) poset.P
  have hWM : W ∈ M.carrier := by
    have hP : Definable1 M.carrier (fun r => poset.Le r q ∧ ∃ σ ∈ B, Φ r σ) :=
      ((((poset.delta0_le 1 0).spec hqM).toDefinable.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ]).and
        ((DefinablePred.bex_const hTrans hBM
          (hΦDef.reindex (fun | 0 => 1 | _ => 0))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ])).of_iff fun _ _ => Iff.rfl
    exact TransitiveModel.sep_mem_of_definable hP poset.P_mem
  obtain ⟨A, hAIn, hASubW, hAMaxW⟩ := exists_max_antichain_in_subset poset hWM ZFSet.sep_subset
  obtain ⟨hAM, hAAnti⟩ := (mem_antichainsIn poset).mp hAIn
  have hAPred : IsPredenseBelow poset A q := fun r hrq => by
    obtain ⟨r', hr'P, hr'r, σ, hσB, hΦr'⟩ := hΦDense r hrq.mem_left hrq
    have hr'W : r' ∈ W := ZFSet.mem_sep.mpr ⟨hr'P, hr'r.trans hrq, σ, hσB, hΦr'⟩
    obtain ⟨a, haA, w, hwP, hwr', hwa⟩ := hAMaxW r' hr'W
    exact ⟨a, haA, w, hwP, hwr'.trans hr'r, hwa⟩
  -- For each `a ∈ A`, pick the `e`-least `σ_a ∈ B` with `Φ a σ_a`!
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hBM
  let Pick (a σ : ZFSet.{u}) : Prop :=
    ∃ ξ ∈ γ, ZFSet.pair ξ σ ∈ e ∧ σ ∈ B ∧ Φ a σ ∧
      ∀ η ∈ ξ, ∀ σ' ∈ B, ZFSet.pair η σ' ∈ e → ¬ Φ a σ'
  have hPickDef : Definable2 M.carrier Pick :=
    (DefinablePred.bex_const hTrans hγM
      ((Delta0Pred.pair_mem_const hTrans hNe heM 0 2).toDefinable.and
        ((Delta0Pred.mem_const hBM 2).toDefinable.and
          ((hΦDef.reindex (fun | 0 => 1 | _ => 2)).and
            (DefinablePred.ball hTrans 0
              (DefinablePred.ball_const hTrans hBM
                ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).toDefinable.imp
                  (hΦDef.reindex (fun | 0 => 3 | _ => 0)).not))))))).of_iff fun _ _ => by
      simp only [Pick, Function.comp_apply, envCons_zero, envCons_succ]
  -- Ambient domain of names: `U = ⋃_{σ ∈ B} dom σ ∈ M`.
  let U := ZFSet.sep (fun π => ∃ σ ∈ B, π ∈ dom σ)
    (ZFSet.sUnion (ZFSet.sUnion (ZFSet.sUnion B)))
  have hUM : U ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ σ ∈ ρ 1, ρ 0 ∈ dom σ) :=
      PureDelta0.bex 1 (PureDelta0.mem_dom 1 0)
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [B] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hBM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.sUnion_mem (TransitiveModel.sUnion_mem (TransitiveModel.sUnion_mem hBM)))
  have hDomSubU : ∀ σ ∈ B, dom σ ⊆ U := fun σ hσB π hπ => by
    obtain ⟨s, hπs⟩ := mem_dom.mp hπ
    refine ZFSet.mem_sep.mpr ⟨ZFSet.mem_sUnion.mpr ⟨{π}, ZFSet.mem_sUnion.mpr
      ⟨ZFSet.pair π s, ZFSet.mem_sUnion.mpr ⟨σ, hσB, hπs⟩,
        ZFSet.mem_pair.mpr (Or.inl rfl)⟩, ZFSet.mem_singleton.mpr rfl⟩, σ, hσB, hπ⟩
  -- Mix name: `τ_mix = { (π, w) ∈ U × P | ∃ a ∈ A, ∃ σ ∈ B, Pick a σ ∧ ∃ s, (π, s) ∈ σ, w ≤ a,s }`.
  let τ_mix := ZFSet.sep (fun pr => ∃ π ∈ U, ∃ w ∈ poset.P, pr = ZFSet.pair π w ∧
      ∃ a ∈ A, ∃ σ ∈ B, Pick a σ ∧ ∃ s ∈ poset.P, ZFSet.pair π s ∈ σ ∧
        poset.Le w a ∧ poset.Le w s) (ZFSet.prod U poset.P)
  have hτM : τ_mix ∈ M.carrier := by
    -- `0=pr` -> `bex U (π)` -> `bex P (w)` -> `bex A (a)` -> `bex B (σ)` -> `bex P (s)`:
    -- at `s`: `0=s, 1=σ, 2=a, 3=w, 4=π, 5=pr`
    have hP : Definable1 M.carrier (fun pr => ∃ π ∈ U, ∃ w ∈ poset.P, pr = ZFSet.pair π w ∧
        ∃ a ∈ A, ∃ σ ∈ B, Pick a σ ∧ ∃ s ∈ poset.P, ZFSet.pair π s ∈ σ ∧
          poset.Le w a ∧ poset.Le w s) :=
      (DefinablePred.bex_const hTrans hUM (DefinablePred.bex_const hTrans poset.P_mem
        ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
          (DefinablePred.bex_const hTrans hAM (DefinablePred.bex_const hTrans hBM
            ((hPickDef.reindex (fun | 0 => 1 | _ => 0)).and
              (DefinablePred.bex_const hTrans poset.P_mem
                ((Delta0Pred.pair_mem hTrans hNe 4 0 1).toDefinable.and
                  ((poset.delta0_le 3 2).toDefinable.and
                    (poset.delta0_le 3 0).toDefinable))))))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hUM poset.P_mem)
  have hτName : IsName poset.P τ_mix := isName_iff.mpr fun z hz => by
    obtain ⟨_, π, _, w, hwP, rfl, _, _, σ, hσB, _, s, _, hπs, _, _⟩ := ZFSet.mem_sep.mp hz
    exact ⟨π, w, rfl, hwP, ((hBNames σ hσB).of_pair_mem hπs).1⟩
  refine ⟨A, τ_mix, hAM, hAAnti, fun a haA => ?_, hAPred, hτM, hτName⟩
  have haW : a ∈ W := hASubW haA
  obtain ⟨haP, haq, σ₁, hσ₁B, hΦa⟩ := ZFSet.mem_sep.mp haW
  obtain ⟨ξ₁, hξ₁γ, hξ₁σ₁⟩ := heSurj σ₁ hσ₁B
  let S : Set Ordinal.{u} :=
    { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ σ ∈ B, ZFSet.pair ξ σ ∈ e ∧ Φ a σ }
  obtain ⟨ξ₀, hξ₀γ, hξ₀rk, σ₀, hσ₀B, hξ₀σ₀, hΦ₀⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
      ⟨ξ₁.rank, ξ₁, hξ₁γ, rfl, σ₁, hσ₁B, hξ₁σ₁, hΦa⟩
  have hMin : ∀ η ∈ ξ₀, ∀ σ' ∈ B, ZFSet.pair η σ' ∈ e → ¬ Φ a σ' := fun η hη σ' hσ'B hησ' hΦ' =>
    WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
      ⟨η, hγOrd.isTransitive _ hξ₀γ hη, rfl, σ', hσ'B, hησ', hΦ'⟩
      (hξ₀rk ▸ ZFSet.rank_lt_of_mem hη)
  have hPick₀ : Pick a σ₀ := ⟨ξ₀, hξ₀γ, hξ₀σ₀, hσ₀B, hΦ₀, hMin⟩
  have hPickUniq : ∀ σ, Pick a σ → σ = σ₀ := by
    rintro σ ⟨ξ', hξ'γ, hξ'σ, hσB, hΦσ, hMin'⟩
    have hξEq : ξ' = ξ₀ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξ₀γ) with
        hlt | heq | hgt
      · exact (hMin ξ' hlt σ hσB hξ'σ hΦσ).elim
      · exact heq
      · exact (hMin' ξ₀ hgt σ₀ hσ₀B hξ₀σ₀ hΦ₀).elim
    exact (isFunction_of_isFunc heFunc).2 ξ₀ σ σ₀ (hξEq ▸ hξ'σ) hξ₀σ₀
  refine ⟨haq, σ₀, hσ₀B, hΦ₀, ?_⟩
  rw [forcesEq_iff_forall_generic M poset haP hτM (hTrans hBM hσ₀B) hτName (hBNames σ₀ hσ₀B)]
  intro G hG haG
  ext y
  rw [mem_val, mem_val]
  constructor
  · rintro ⟨π, w, hπw, hwG, rfl⟩
    obtain ⟨_, _, _, _, _, hp, a', ha'A, σ', _, hPick', s, _, hπs, hwa', hws⟩ :=
      ZFSet.mem_sep.mp hπw
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have ha'G : a' ∈ G := hG.upward hwG (hAAnti.1 ha'A) hwa'
    have haEq : a' = a := by
      by_contra hne
      obtain ⟨v, hvG, hva', hva⟩ := hG.directed ha'G haG
      exact hAAnti.2 a' ha'A a haA hne ⟨v, hG.subset hvG, hva', hva⟩
    subst haEq
    have hσEq : σ' = σ₀ := hPickUniq σ' hPick'
    subst hσEq
    exact ⟨π, s, hπs, hG.upward hwG hws.mem_right hws, rfl⟩
  · rintro ⟨π, s, hπs, hsG, rfl⟩
    obtain ⟨w, hwG, hwa, hws⟩ := hG.directed haG hsG
    have hπU : π ∈ U := hDomSubU σ₀ hσ₀B (mem_dom.mpr ⟨s, hπs⟩)
    exact ⟨π, w, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hπU, hG.subset hwG⟩,
      π, hπU, w, hG.subset hwG, rfl, a, haA, σ₀, hσ₀B, hPick₀, s, hG.subset hsG, hπs,
      hwa, hws⟩, hwG, rfl⟩

/-- Data for a `P`-name of a forcing poset `(qP, qLe, qOne)` together with a full ambient set
`B ∈ M` of `P`-names. -/
structure ForcedPosetData (M : CTM.{u}) (P : ForcingPoset M.carrier) where
  /-- Ambient set in `M` of `P`-names covering all forced elements of `qP`. -/
  B : ZFSet.{u}
  /-- `P`-name for the carrier set of the second-stage forcing poset. -/
  qP : ZFSet.{u}
  /-- `P`-name for the preorder relation of the second-stage forcing poset. -/
  qLe : ZFSet.{u}
  /-- `P`-name for the top element of the second-stage forcing poset. -/
  qOne : ZFSet.{u}
  B_mem : B ∈ M.carrier
  Q_P_mem : qP ∈ M.carrier
  Q_le_mem : qLe ∈ M.carrier
  Q_one_mem : qOne ∈ M.carrier
  B_names : ∀ τ ∈ B, IsName P.P τ
  Q_P_name : IsName P.P qP
  Q_le_name : IsName P.P qLe
  Q_one_name : IsName P.P qOne
  Q_one_mem_B : qOne ∈ B
  evalPoset : ∀ {G : Set ZFSet.{u}} (hG : IsGeneric P G),
    ∃ Q : ForcingPoset (M.extend P hG).carrier,
      Q.P = val G qP ∧ Q.le = val G qLe ∧ Q.one = val G qOne
  B_full : ∀ r ∈ P.P, ∀ σ ∈ M.carrier, IsName P.P σ →
    ForcesMem P r σ qP → ∃ τ ∈ B, ForcesEq P r τ σ

/-- Evaluate the forced poset `Q` in `M[G]`. -/
def ForcedPosetData.eval {M : CTM.{u}} {P : ForcingPoset M.carrier} (Q : ForcedPosetData M P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) : ForcingPoset (M.extend P hG).carrier :=
  (Q.evalPoset hG).choose

theorem ForcedPosetData.eval_P {M : CTM.{u}} {P : ForcingPoset M.carrier} (Q : ForcedPosetData M P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) : (Q.eval hG).P = val G Q.qP :=
  (Q.evalPoset hG).choose_spec.1

theorem ForcedPosetData.eval_le {M : CTM.{u}} {P : ForcingPoset M.carrier} (Q : ForcedPosetData M P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) : (Q.eval hG).le = val G Q.qLe :=
  (Q.evalPoset hG).choose_spec.2.1

theorem ForcedPosetData.eval_one {M : CTM.{u}} {P : ForcingPoset M.carrier}
    (Q : ForcedPosetData M P) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    (Q.eval hG).one = val G Q.qOne :=
  (Q.evalPoset hG).choose_spec.2.2

/-- Underlying set of conditions of the two-step iteration `P * Q`. -/
def twoStepP (M : CTM.{u}) (P : ForcingPoset M.carrier) (Q : ForcedPosetData M P) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ p ∈ P.P, ∃ τ ∈ Q.B, pr = ZFSet.pair p τ ∧ ForcesMem P p τ Q.qP)
    (ZFSet.prod P.P Q.B)

theorem twoStepP_mem (M : CTM.{u}) (P : ForcingPoset M.carrier) (Q : ForcedPosetData M P) :
    twoStepP M P Q ∈ M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hFM := definable3_forcesMem P
  have hFMQ : Definable2 M.carrier (fun p τ => ForcesMem P p τ Q.qP) :=
    ((hFM.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec Q.Q_P_mem).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hP : Definable1 M.carrier (fun pr =>
      ∃ p ∈ P.P, ∃ τ ∈ Q.B, pr = ZFSet.pair p τ ∧ ForcesMem P p τ Q.qP) :=
    (DefinablePred.bex_const hTrans P.P_mem (DefinablePred.bex_const hTrans Q.B_mem
      ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
        (hFMQ.reindex (fun | 0 => 1 | _ => 0))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem P.P_mem Q.B_mem)

theorem mem_twoStepP {M : CTM.{u}} {P : ForcingPoset M.carrier} {Q : ForcedPosetData M P}
    {p τ : ZFSet.{u}} :
    ZFSet.pair p τ ∈ twoStepP M P Q ↔ p ∈ P.P ∧ τ ∈ Q.B ∧ ForcesMem P p τ Q.qP := by
  unfold twoStepP
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hp, hτ⟩, p', _, τ', _, hpEq, hF⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq; exact ⟨hp, hτ, hF⟩
  · rintro ⟨hp, hτ, hF⟩
    exact ⟨⟨hp, hτ⟩, p, hp, τ, hτ, rfl, hF⟩

/-- Ordering on the two-step iteration `P * Q`. -/
def twoStepLe (M : CTM.{u}) (P : ForcingPoset M.carrier) (Q : ForcedPosetData M P) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ p' ∈ P.P, ∃ τ' ∈ Q.B, ∃ p ∈ P.P, ∃ τ ∈ Q.B,
      pr = ZFSet.pair (ZFSet.pair p' τ') (ZFSet.pair p τ) ∧
      ZFSet.pair p' τ' ∈ twoStepP M P Q ∧ ZFSet.pair p τ ∈ twoStepP M P Q ∧
      P.Le p' p ∧ ForcesMem P p' (opairName P.one τ' τ) Q.qLe)
    (ZFSet.prod (twoStepP M P Q) (twoStepP M P Q))

theorem twoStepLe_mem (M : CTM.{u}) (P : ForcingPoset M.carrier) (Q : ForcedPosetData M P) :
    twoStepLe M P Q ∈ M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have h2PM := twoStepP_mem M P Q
  have hOp := definable3_opairName (M := M.carrier) P.one_mem
  have hFM := definable3_forcesMem P
  have hFMle : Definable2 M.carrier (fun p op => ForcesMem P p op Q.qLe) :=
    ((hFM.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec Q.Q_le_mem).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hLeQ : Definable3 M.carrier (fun p' τ' τ =>
      ForcesMem P p' (opairName P.one τ' τ) Q.qLe) := by
    have hEx : DefinablePred M.carrier (fun ρ =>
        ∃ op ∈ M.carrier, op = opairName P.one (ρ 1) (ρ 2) ∧ ForcesMem P (ρ 0) op Q.qLe) :=
      DefinablePred.ex ((hOp.reindex (fun | 0 => 2 | 1 => 3 | _ => 0)).and
        (hFMle.reindex (fun | 0 => 1 | _ => 0)))
    exact hEx.of_iff fun ρ hρ =>
      ⟨fun ⟨op, _, hop, hF⟩ => by dsimp only; rw [← hop]; exact hF,
       fun hF => ⟨opairName P.one (ρ 1) (ρ 2), opairName_mem P.one_mem (hρ 1) (hρ 2), rfl, hF⟩⟩
  -- `0=pr`, `bex P (p')` (+1), `bex B (τ')` (+2), `bex P (p)` (+3), `bex B (τ)` (+4):
  -- at `τ`: `0=τ, 1=p, 2=τ', 3=p', 4=pr`
  have hPair2 : DefinablePred M.carrier (fun ρ =>
      ρ 4 = ZFSet.pair (ZFSet.pair (ρ 3) (ρ 2)) (ZFSet.pair (ρ 1) (ρ 0)) ∧
      ZFSet.pair (ρ 3) (ρ 2) ∈ twoStepP M P Q ∧ ZFSet.pair (ρ 1) (ρ 0) ∈ twoStepP M P Q) :=
    (DefinablePred.ex ((Delta0Pred.isPair hTrans hNe 4 3 0).toDefinable.and
      (DefinablePred.ex ((Delta0Pred.isPair hTrans hNe 3 2 0).toDefinable.and
        ((Delta0Pred.isPair hTrans hNe 1 0 6).toDefinable.and
          ((Delta0Pred.mem_const h2PM 1).toDefinable.and
            (Delta0Pred.mem_const h2PM 0).toDefinable)))))).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      constructor
      · rintro ⟨u, _, rfl, v, _, rfl, hp, hu, hv⟩; exact ⟨hp, hu, hv⟩
      · rintro ⟨hp, hu, hv⟩
        exact ⟨ZFSet.pair (ρ 3) (ρ 2), TransitiveModel.pair_mem (hρ 3) (hρ 2), rfl,
          ZFSet.pair (ρ 1) (ρ 0), TransitiveModel.pair_mem (hρ 1) (hρ 0), rfl, hp, hu, hv⟩
  have hP : Definable1 M.carrier (fun pr => ∃ p' ∈ P.P, ∃ τ' ∈ Q.B, ∃ p ∈ P.P, ∃ τ ∈ Q.B,
      pr = ZFSet.pair (ZFSet.pair p' τ') (ZFSet.pair p τ) ∧
      ZFSet.pair p' τ' ∈ twoStepP M P Q ∧ ZFSet.pair p τ ∈ twoStepP M P Q ∧
      P.Le p' p ∧ ForcesMem P p' (opairName P.one τ' τ) Q.qLe) :=
    (DefinablePred.bex_const hTrans P.P_mem (DefinablePred.bex_const hTrans Q.B_mem
      (DefinablePred.bex_const hTrans P.P_mem (DefinablePred.bex_const hTrans Q.B_mem
        (hPair2.and ((P.delta0_le 3 1).toDefinable.and
          (hLeQ.reindex (fun | 0 => 3 | 1 => 2 | _ => 0)))))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, and_assoc]
  exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem h2PM h2PM)

/-- **Two-Step Forcing Iteration `twoStepPoset M P Q` (`P * Q̇`)** as a `ForcingPoset M.carrier`. -/
def twoStepPoset (M : CTM.{u}) (P : ForcingPoset M.carrier) (Q : ForcedPosetData M P) :
    ForcingPoset M.carrier where
  P := twoStepP M P Q
  le := twoStepLe M P Q
  one := ZFSet.pair P.one Q.qOne
  P_mem := twoStepP_mem M P Q
  le_mem := twoStepLe_mem M P Q
  one_mem := have : TransitiveModel M.carrier := M.model
    TransitiveModel.pair_mem P.one_mem Q.Q_one_mem
  one_mem_P := by
    have : TransitiveModel M.carrier := M.model
    refine mem_twoStepP.mpr ⟨P.one_mem_P, Q.Q_one_mem_B, ?_⟩
    rw [forcesMem_iff_forall_generic M P P.one_mem_P Q.Q_one_mem Q.Q_P_mem Q.Q_one_name Q.Q_P_name]
    intro G hG _
    rw [← Q.eval_one hG, ← Q.eval_P hG]
    exact (Q.eval hG).one_mem_P
  le_subset := ZFSet.sep_subset
  le_refl := fun x hx => by
    have : TransitiveModel M.carrier := M.model
    obtain ⟨p, hpP, τ, hτB, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hx)
    have hτM := TransitiveModel.trans Q.B_mem hτB
    have hMem := (mem_twoStepP.mp hx).2.2
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hx⟩,
      p, hpP, τ, hτB, p, hpP, τ, hτB, rfl, hx, hx, P.le_refl p hpP, ?_⟩
    rw [forcesMem_iff_forall_generic M P hpP
      (opairName_mem P.one_mem hτM hτM) Q.Q_le_mem
      (isName_opairName P.one_mem_P (Q.B_names τ hτB) (Q.B_names τ hτB)) Q.Q_le_name]
    intro G hG hpG
    rw [val_opairName hG.one_mem, ← Q.eval_le hG]
    have hτValP : val G τ ∈ (Q.eval hG).P := by
      rw [Q.eval_P hG]
      exact (truth_mem hG hτM Q.Q_P_mem (Q.B_names τ hτB) Q.Q_P_name).mpr ⟨p, hpG, hMem⟩
    exact (Q.eval hG).le_refl _ hτValP
  le_trans := fun x y z hxy hyz => by
    have : TransitiveModel M.carrier := M.model
    obtain ⟨_, p₁, hp₁P, τ₁, hτ₁B, p₂, hp₂P, τ₂, hτ₂B, hp12, hxP, hyP, h12, hQ12⟩ :=
      ZFSet.mem_sep.mp hxy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp12
    obtain ⟨_, p₂', _, τ₂', _, p₃, hp₃P, τ₃, hτ₃B, hp23, _, hzP, h23, hQ23⟩ :=
      ZFSet.mem_sep.mp hyz
    obtain ⟨hEq2, rfl⟩ := ZFSet.pair_inj.mp hp23
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxP, hzP⟩,
      p₁, hp₁P, τ₁, hτ₁B, p₃, hp₃P, τ₃, hτ₃B, rfl, hxP, hzP, h12.trans h23, ?_⟩
    have hτ₁M := TransitiveModel.trans Q.B_mem hτ₁B
    have hτ₂M := TransitiveModel.trans Q.B_mem hτ₂B
    have hτ₃M := TransitiveModel.trans Q.B_mem hτ₃B
    rw [forcesMem_iff_forall_generic M P hp₁P
      (opairName_mem P.one_mem hτ₁M hτ₃M) Q.Q_le_mem
      (isName_opairName P.one_mem_P (Q.B_names τ₁ hτ₁B) (Q.B_names τ₃ hτ₃B)) Q.Q_le_name]
    intro G hG hp₁G
    have hp₂G : p₂ ∈ G := hG.upward hp₁G hp₂P h12
    have h12G : (Q.eval hG).Le (val G τ₁) (val G τ₂) := by
      change ZFSet.pair (val G τ₁) (val G τ₂) ∈ (Q.eval hG).le
      rw [Q.eval_le hG, ← val_opairName hG.one_mem]
      exact (truth_mem hG (opairName_mem P.one_mem hτ₁M hτ₂M) Q.Q_le_mem
        (isName_opairName P.one_mem_P (Q.B_names τ₁ hτ₁B) (Q.B_names τ₂ hτ₂B)) Q.Q_le_name).mpr
        ⟨p₁, hp₁G, hQ12⟩
    have h23G : (Q.eval hG).Le (val G τ₂) (val G τ₃) := by
      change ZFSet.pair (val G τ₂) (val G τ₃) ∈ (Q.eval hG).le
      rw [Q.eval_le hG, ← val_opairName hG.one_mem]
      exact (truth_mem hG (opairName_mem P.one_mem hτ₂M hτ₃M) Q.Q_le_mem
        (isName_opairName P.one_mem_P (Q.B_names τ₂ hτ₂B) (Q.B_names τ₃ hτ₃B)) Q.Q_le_name).mpr
        ⟨p₂, hp₂G, hQ23⟩
    rw [val_opairName hG.one_mem, ← Q.eval_le hG]
    exact h12G.trans h23G
  le_one := fun x hx => by
    have : TransitiveModel M.carrier := M.model
    obtain ⟨p, hpP, τ, hτB, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hx)
    have hτM := TransitiveModel.trans Q.B_mem hτB
    have hMem := (mem_twoStepP.mp hx).2.2
    have h1P : ZFSet.pair P.one Q.qOne ∈ twoStepP M P Q := by
      refine mem_twoStepP.mpr ⟨P.one_mem_P, Q.Q_one_mem_B, ?_⟩
      rw [forcesMem_iff_forall_generic M P P.one_mem_P Q.Q_one_mem Q.Q_P_mem
        Q.Q_one_name Q.Q_P_name]
      intro G hG _; rw [← Q.eval_one hG, ← Q.eval_P hG]; exact (Q.eval hG).one_mem_P
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, h1P⟩,
      p, hpP, τ, hτB, P.one, P.one_mem_P, Q.qOne, Q.Q_one_mem_B, rfl, hx, h1P,
      P.le_one p hpP, ?_⟩
    rw [forcesMem_iff_forall_generic M P hpP
      (opairName_mem P.one_mem hτM Q.Q_one_mem) Q.Q_le_mem
      (isName_opairName P.one_mem_P (Q.B_names τ hτB) Q.Q_one_name) Q.Q_le_name]
    intro G hG hpG
    rw [val_opairName hG.one_mem, ← Q.eval_le hG, ← Q.eval_one hG]
    have hτValP : val G τ ∈ (Q.eval hG).P := by
      rw [Q.eval_P hG]
      exact (truth_mem hG hτM Q.Q_P_mem (Q.B_names τ hτB) Q.Q_P_name).mpr ⟨p, hpG, hMem⟩
    exact (Q.eval hG).le_one _ hτValP

theorem twoStepPoset_le_iff {M : CTM.{u}} {P : ForcingPoset M.carrier} {Q : ForcedPosetData M P}
    {p' τ' p τ : ZFSet.{u}} :
    (twoStepPoset M P Q).Le (ZFSet.pair p' τ') (ZFSet.pair p τ) ↔
      ZFSet.pair p' τ' ∈ twoStepP M P Q ∧ ZFSet.pair p τ ∈ twoStepP M P Q ∧
      P.Le p' p ∧ ForcesMem P p' (opairName P.one τ' τ) Q.qLe := by
  change ZFSet.pair (ZFSet.pair p' τ') (ZFSet.pair p τ) ∈ twoStepLe M P Q ↔ _
  unfold twoStepLe
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨h1, h2⟩, _, _, _, _, _, _, _, _, hpEq, _, _, hle, hQ⟩
    obtain ⟨hp1, hp2⟩ := ZFSet.pair_inj.mp hpEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    exact ⟨h1, h2, hle, hQ⟩
  · rintro ⟨h1, h2, hle, hQ⟩
    obtain ⟨hp'P, hτ'B, _⟩ := mem_twoStepP.mp h1
    obtain ⟨hpP, hτB, _⟩ := mem_twoStepP.mp h2
    exact ⟨⟨h1, h2⟩, p', hp'P, τ', hτ'B, p, hpP, τ, hτB, rfl, h1, h2, hle, hQ⟩

/-- Helper: `(p, Q.qOne) ∈ twoStepP M P Q` for every `p ∈ P.P`. -/
theorem pair_one_mem_twoStepP {M : CTM.{u}} {P : ForcingPoset M.carrier} {Q : ForcedPosetData M P}
    {p : ZFSet.{u}} (hp : p ∈ P.P) : ZFSet.pair p Q.qOne ∈ twoStepP M P Q := by
  have : TransitiveModel M.carrier := M.model
  refine mem_twoStepP.mpr ⟨hp, Q.Q_one_mem_B, ?_⟩
  rw [forcesMem_iff_forall_generic M P hp Q.Q_one_mem Q.Q_P_mem Q.Q_one_name Q.Q_P_name]
  intro G hG _; rw [← Q.eval_one hG, ← Q.eval_P hG]; exact (Q.eval hG).one_mem_P

/-- Complete embedding `p ↦ (p, Q_one)` of `P` into `twoStepPoset M P Q`. -/
def twoStepFstEmbedding (M : CTM.{u}) (P : ForcingPoset M.carrier) (Q : ForcedPosetData M P) :
    CompleteEmbedding P (twoStepPoset M P Q) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  let fn := ZFSet.sep (fun pr => ∃ p ∈ P.P, pr = ZFSet.pair p (ZFSet.pair p Q.qOne))
    (ZFSet.prod P.P (twoStepP M P Q))
  have hFnM : fn ∈ M.carrier := by
    have hP : Definable1 M.carrier (fun pr =>
        ∃ p ∈ P.P, ∃ u ∈ M.carrier, u = ZFSet.pair p Q.qOne ∧ pr = ZFSet.pair p u) :=
      (DefinablePred.bex_const hTrans P.P_mem (DefinablePred.ex
        (((Delta0Pred.isPair hTrans hNe 2 0 1).spec Q.Q_one_mem).toDefinable.and
          (Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hP' : Definable1 M.carrier (fun pr =>
        ∃ p ∈ P.P, pr = ZFSet.pair p (ZFSet.pair p Q.qOne)) :=
      hP.of_iff fun ρ _ => exists_congr fun p => and_congr_right fun hp =>
        ⟨fun ⟨u, _, hu, hpEq⟩ => hu ▸ hpEq,
         fun hpEq => ⟨ZFSet.pair p Q.qOne,
           TransitiveModel.pair_mem (hTrans P.P_mem hp) Q.Q_one_mem, rfl, hpEq⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP'
      (TransitiveModel.prod_mem P.P_mem (twoStepP_mem M P Q))
  have hIsFunc : ZFSet.IsFunc P.P (twoStepP M P Q) fn := by
    refine ⟨ZFSet.sep_subset, fun p hp => ?_⟩
    refine ⟨ZFSet.pair p Q.qOne, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hp, pair_one_mem_twoStepP hp⟩, p, hp, rfl⟩, fun y hy => ?_⟩
    obtain ⟨_, _, _, hpEq⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq; rfl
  have hApp : ∀ p ∈ P.P, apply fn p = ZFSet.pair p Q.qOne := fun p hp =>
    apply_eq_of_mem (isFunction_of_isFunc hIsFunc) (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hp, pair_one_mem_twoStepP hp⟩, p, hp, rfl⟩)
  exact
    { fn := fn
      fn_mem := hFnM
      isFunc := hIsFunc
      map_one := hApp P.one P.one_mem_P
      mono := fun p₁ hp₁ p₂ hp₂ h12 => by
        rw [hApp p₁ hp₁, hApp p₂ hp₂, twoStepPoset_le_iff]
        refine ⟨pair_one_mem_twoStepP hp₁, pair_one_mem_twoStepP hp₂, h12, ?_⟩
        rw [forcesMem_iff_forall_generic M P hp₁
          (opairName_mem P.one_mem Q.Q_one_mem Q.Q_one_mem) Q.Q_le_mem
          (isName_opairName P.one_mem_P Q.Q_one_name Q.Q_one_name) Q.Q_le_name]
        intro G hG _
        rw [val_opairName hG.one_mem, ← Q.eval_le hG, ← Q.eval_one hG]
        exact (Q.eval hG).le_refl _ (Q.eval hG).one_mem_P
      incompat := fun p₁ hp₁ p₂ hp₂ hInc ⟨w, hwP, hw1, hw2⟩ => by
        rw [hApp p₁ hp₁] at hw1; rw [hApp p₂ hp₂] at hw2
        obtain ⟨r, hrP, τ, hτB, rfl⟩ :=
          ZFSet.mem_prod.mp (ZFSet.sep_subset (show w ∈ twoStepP M P Q from hwP))
        exact hInc ⟨r, hrP, (twoStepPoset_le_iff.mp hw1).2.2.1, (twoStepPoset_le_iff.mp hw2).2.2.1⟩
      reduction := fun x hx => by
        obtain ⟨p, hpP, τ, hτB, rfl⟩ :=
          ZFSet.mem_prod.mp (ZFSet.sep_subset (show x ∈ twoStepP M P Q from hx))
        refine ⟨p, hpP, fun q hqP hqp => ?_⟩
        rw [hApp q hqP]
        have hqτ : ZFSet.pair q τ ∈ twoStepP M P Q :=
          mem_twoStepP.mpr ⟨hqP, hτB, (mem_twoStepP.mp hx).2.2.mono hqp⟩
        have hτM := hTrans Q.B_mem hτB
        refine ⟨ZFSet.pair q τ, hqτ, twoStepPoset_le_iff.mpr
          ⟨hqτ, pair_one_mem_twoStepP hqP, P.le_refl q hqP, ?_⟩,
          twoStepPoset_le_iff.mpr ⟨hqτ, hx, hqp, ?_⟩⟩
        · rw [forcesMem_iff_forall_generic M P hqP
            (opairName_mem P.one_mem hτM Q.Q_one_mem) Q.Q_le_mem
            (isName_opairName P.one_mem_P (Q.B_names τ hτB) Q.Q_one_name) Q.Q_le_name]
          intro G hG hqG
          rw [val_opairName hG.one_mem, ← Q.eval_le hG, ← Q.eval_one hG]
          have hτP : val G τ ∈ (Q.eval hG).P := by
            rw [Q.eval_P hG]
            exact (truth_mem hG hτM Q.Q_P_mem (Q.B_names τ hτB) Q.Q_P_name).mpr
              ⟨q, hqG, (mem_twoStepP.mp hqτ).2.2⟩
          exact (Q.eval hG).le_one _ hτP
        · rw [forcesMem_iff_forall_generic M P hqP
            (opairName_mem P.one_mem hτM hτM) Q.Q_le_mem
            (isName_opairName P.one_mem_P (Q.B_names τ hτB) (Q.B_names τ hτB)) Q.Q_le_name]
          intro G hG hqG
          rw [val_opairName hG.one_mem, ← Q.eval_le hG]
          have hτP : val G τ ∈ (Q.eval hG).P := by
            rw [Q.eval_P hG]
            exact (truth_mem hG hτM Q.Q_P_mem (Q.B_names τ hτB) Q.Q_P_name).mpr
              ⟨q, hqG, (mem_twoStepP.mp hqτ).2.2⟩
          exact (Q.eval hG).le_refl _ hτP }

/-- Helper: `apply (twoStepFstEmbedding M P Q).fn p = ZFSet.pair p Q.qOne` for `p ∈ P.P`. -/
theorem twoStepFstEmbedding_apply {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {Q : ForcedPosetData M P} {p : ZFSet.{u}} (hp : p ∈ P.P) :
    apply (twoStepFstEmbedding M P Q).fn p = ZFSet.pair p Q.qOne := by
  have hmem : ZFSet.pair p (ZFSet.pair p Q.qOne) ∈ (twoStepFstEmbedding M P Q).fn := by
    change ZFSet.pair p (ZFSet.pair p Q.qOne) ∈
      ZFSet.sep (fun pr => ∃ p ∈ P.P, pr = ZFSet.pair p (ZFSet.pair p Q.qOne))
        (ZFSet.prod P.P (twoStepP M P Q))
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, pair_one_mem_twoStepP hp⟩, p, hp, rfl⟩
  exact apply_eq_of_mem (isFunction_of_isFunc (twoStepFstEmbedding M P Q).isFunc) hmem

/-- **Two-Step Generic Splitting**: if `H` is generic for `twoStepPoset M P Q` over `M`, then
`G₁ = preimage (twoStepFstEmbedding M P Q) H` is `P`-generic over `M`, and
`G₂ = { val G₁ τ | ∃ p ∈ G₁, (p, τ) ∈ H }` is `(Q.eval hG₁)`-generic over `M[G₁]`. -/
theorem twoStep_generic_split (M : CTM.{u}) (P : ForcingPoset M.carrier) (Q : ForcedPosetData M P)
    {H : Set ZFSet.{u}} (hH : IsGeneric (twoStepPoset M P Q) H) :
    let G₁ := (twoStepFstEmbedding M P Q).preimage H
    ∃ (hG₁ : IsGeneric P G₁),
      IsGeneric (Q.eval hG₁) { y | ∃ p ∈ G₁, ∃ τ, ZFSet.pair p τ ∈ H ∧ val G₁ τ = y } := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  let G₁ := (twoStepFstEmbedding M P Q).preimage H
  have hG₁ : IsGeneric P G₁ := (twoStepFstEmbedding M P Q).preimage_isGeneric hH
  have hFstMem : ∀ {p τ : ZFSet.{u}}, ZFSet.pair p τ ∈ H → p ∈ G₁ := fun {p τ} hpτH => by
    have hpτP : ZFSet.pair p τ ∈ twoStepP M P Q := hH.subset hpτH
    obtain ⟨hpP, hτB, hMem⟩ := mem_twoStepP.mp hpτP
    have hτM := hTrans Q.B_mem hτB
    have hLe : (twoStepPoset M P Q).Le (ZFSet.pair p τ) (ZFSet.pair p Q.qOne) := by
      refine twoStepPoset_le_iff.mpr ⟨hpτP, pair_one_mem_twoStepP hpP, P.le_refl p hpP, ?_⟩
      rw [forcesMem_iff_forall_generic M P hpP
        (opairName_mem P.one_mem hτM Q.Q_one_mem) Q.Q_le_mem
        (isName_opairName P.one_mem_P (Q.B_names τ hτB) Q.Q_one_name) Q.Q_le_name]
      intro G hG hpG
      rw [val_opairName hG.one_mem, ← Q.eval_le hG, ← Q.eval_one hG]
      have hτP : val G τ ∈ (Q.eval hG).P := by
        rw [Q.eval_P hG]
        exact (truth_mem hG hτM Q.Q_P_mem (Q.B_names τ hτB) Q.Q_P_name).mpr ⟨p, hpG, hMem⟩
      exact (Q.eval hG).le_one _ hτP
    exact ⟨hpP, (twoStepFstEmbedding_apply hpP).symm ▸
      hH.upward hpτH (pair_one_mem_twoStepP hpP) hLe⟩
  refine ⟨hG₁, ?_⟩
  let G₂ : Set ZFSet.{u} := { y | ∃ p ∈ G₁, ∃ τ, ZFSet.pair p τ ∈ H ∧ val G₁ τ = y }
  have hSub : G₂ ⊆ (Q.eval hG₁).P := by
    rintro y ⟨p, hpG₁, τ, hpτH, rfl⟩
    obtain ⟨_, hτB, hMem⟩ := mem_twoStepP.mp (hH.subset hpτH)
    rw [Q.eval_P hG₁]
    exact (truth_mem hG₁ (hTrans Q.B_mem hτB) Q.Q_P_mem (Q.B_names τ hτB) Q.Q_P_name).mpr
      ⟨p, hpG₁, hMem⟩
  have hOne : (Q.eval hG₁).one ∈ G₂ :=
    ⟨P.one, hG₁.one_mem, Q.qOne, hH.one_mem, (Q.eval_one hG₁).symm⟩
  have hUp : ∀ x y, x ∈ G₂ → y ∈ (Q.eval hG₁).P → (Q.eval hG₁).Le x y → y ∈ G₂ := by
    rintro x y ⟨p₁, hp₁G₁, τ₁, hp₁τ₁H, rfl⟩ hyP hxy
    have hτ₁B := (mem_twoStepP.mp (hH.subset hp₁τ₁H)).2.1
    have hτ₁M := hTrans Q.B_mem hτ₁B
    have hyMG : y ∈ (M.extend P hG₁).carrier :=
      (M.extend P hG₁).model.trans (Q.eval hG₁).P_mem hyP
    obtain ⟨σ, hσM, hσName, hσVal⟩ := hyMG
    have hValMem : val G₁ σ ∈ val G₁ Q.qP := by rw [← Q.eval_P hG₁, hσVal]; exact hyP
    obtain ⟨p₂, hp₂G₁, hp₂Mem⟩ := (truth_mem hG₁ hσM Q.Q_P_mem hσName Q.Q_P_name).mp hValMem
    obtain ⟨τ₂, hτ₂B, hp₂Eq⟩ := Q.B_full p₂ (hG₁.subset hp₂G₁) σ hσM hσName hp₂Mem
    have hτ₂M := hTrans Q.B_mem hτ₂B
    have hτ₂Val : val G₁ τ₂ = y :=
      ((truth_eq hG₁ hτ₂M hσM (Q.B_names τ₂ hτ₂B) hσName).mpr ⟨p₂, hp₂G₁, hp₂Eq⟩).trans hσVal
    have hValLe : val G₁ (opairName P.one τ₁ τ₂) ∈ val G₁ Q.qLe := by
      rw [val_opairName hG₁.one_mem, hτ₂Val, ← Q.eval_le hG₁]; exact hxy
    obtain ⟨p₃, hp₃G₁, hp₃Le⟩ := (truth_mem hG₁ (opairName_mem P.one_mem hτ₁M hτ₂M) Q.Q_le_mem
      (isName_opairName P.one_mem_P (Q.B_names τ₁ hτ₁B) (Q.B_names τ₂ hτ₂B)) Q.Q_le_name).mp hValLe
    obtain ⟨p₄, hp₄G₁, _, hp₄2⟩ := hG₁.directed hp₁G₁ hp₂G₁
    obtain ⟨p, hpG₁, hp4, hp3⟩ := hG₁.directed hp₄G₁ hp₃G₁
    obtain ⟨w, hwH, hwA, hwB⟩ := hH.directed hp₁τ₁H
      (twoStepFstEmbedding_apply (hG₁.subset hpG₁) ▸ hpG₁.2)
    obtain ⟨r, hrP, σw, hσwB, rfl⟩ :=
      ZFSet.mem_prod.mp (ZFSet.sep_subset (show w ∈ twoStepP M P Q from hH.subset hwH))
    have hrp : P.Le r p := (twoStepPoset_le_iff.mp hwB).2.2.1
    have hrτ₂ : ZFSet.pair r τ₂ ∈ twoStepP M P Q := by
      refine mem_twoStepP.mpr ⟨hrP, hτ₂B, ?_⟩
      rw [forcesMem_iff_forall_generic M P hrP hτ₂M Q.Q_P_mem (Q.B_names τ₂ hτ₂B) Q.Q_P_name]
      intro G hG hrG
      have hp₂G : p₂ ∈ G := hG.upward hrG (hG₁.subset hp₂G₁) ((hrp.trans hp4).trans hp₄2)
      rw [(truth_eq hG hτ₂M hσM (Q.B_names τ₂ hτ₂B) hσName).mpr ⟨p₂, hp₂G, hp₂Eq⟩]
      exact (truth_mem hG hσM Q.Q_P_mem hσName Q.Q_P_name).mpr ⟨p₂, hp₂G, hp₂Mem⟩
    have hwLe : (twoStepPoset M P Q).Le (ZFSet.pair r σw) (ZFSet.pair r τ₂) := by
      refine twoStepPoset_le_iff.mpr ⟨hH.subset hwH, hrτ₂, P.le_refl r hrP, ?_⟩
      have hσwM := hTrans Q.B_mem hσwB
      rw [forcesMem_iff_forall_generic M P hrP (opairName_mem P.one_mem hσwM hτ₂M) Q.Q_le_mem
        (isName_opairName P.one_mem_P (Q.B_names σw hσwB) (Q.B_names τ₂ hτ₂B)) Q.Q_le_name]
      intro G hG hrG
      have h1G : (Q.eval hG).Le (val G σw) (val G τ₁) := by
        change ZFSet.pair (val G σw) (val G τ₁) ∈ (Q.eval hG).le
        rw [Q.eval_le hG, ← val_opairName hG.one_mem]
        exact (truth_mem hG (opairName_mem P.one_mem hσwM hτ₁M) Q.Q_le_mem
          (isName_opairName P.one_mem_P (Q.B_names σw hσwB) (Q.B_names τ₁ hτ₁B)) Q.Q_le_name).mpr
          ⟨r, hrG, (twoStepPoset_le_iff.mp hwA).2.2.2⟩
      have h2G : (Q.eval hG).Le (val G τ₁) (val G τ₂) := by
        change ZFSet.pair (val G τ₁) (val G τ₂) ∈ (Q.eval hG).le
        rw [Q.eval_le hG, ← val_opairName hG.one_mem]
        exact (truth_mem hG (opairName_mem P.one_mem hτ₁M hτ₂M) Q.Q_le_mem
          (isName_opairName P.one_mem_P (Q.B_names τ₁ hτ₁B) (Q.B_names τ₂ hτ₂B)) Q.Q_le_name).mpr
          ⟨p₃, hG.upward hrG (hG₁.subset hp₃G₁) (hrp.trans hp3), hp₃Le⟩
      rw [val_opairName hG.one_mem, ← Q.eval_le hG]; exact h1G.trans h2G
    exact ⟨r, hFstMem (hH.upward hwH hrτ₂ hwLe), τ₂, hH.upward hwH hrτ₂ hwLe, hτ₂Val⟩
  have hDir : ∀ x y, x ∈ G₂ → y ∈ G₂ →
      ∃ z ∈ G₂, (Q.eval hG₁).Le z x ∧ (Q.eval hG₁).Le z y := by
    rintro x y ⟨p₁, _, τ₁, h1H, rfl⟩ ⟨p₂, _, τ₂, h2H, rfl⟩
    obtain ⟨w, hwH, hw1, hw2⟩ := hH.directed h1H h2H
    obtain ⟨r, hrP, σ, hσB, rfl⟩ :=
      ZFSet.mem_prod.mp (ZFSet.sep_subset (show w ∈ twoStepP M P Q from hH.subset hwH))
    have hrG₁ := hFstMem hwH
    have hτ₁B := (mem_twoStepP.mp (hH.subset h1H)).2.1
    have hτ₂B := (mem_twoStepP.mp (hH.subset h2H)).2.1
    refine ⟨val G₁ σ, ⟨r, hrG₁, σ, hwH, rfl⟩, ?_, ?_⟩
    · change ZFSet.pair (val G₁ σ) (val G₁ τ₁) ∈ (Q.eval hG₁).le
      rw [Q.eval_le hG₁, ← val_opairName hG₁.one_mem]
      exact (truth_mem hG₁ (opairName_mem P.one_mem (hTrans Q.B_mem hσB) (hTrans Q.B_mem hτ₁B))
        Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names σ hσB) (Q.B_names τ₁ hτ₁B))
        Q.Q_le_name).mpr ⟨r, hrG₁, (twoStepPoset_le_iff.mp hw1).2.2.2⟩
    · change ZFSet.pair (val G₁ σ) (val G₁ τ₂) ∈ (Q.eval hG₁).le
      rw [Q.eval_le hG₁, ← val_opairName hG₁.one_mem]
      exact (truth_mem hG₁ (opairName_mem P.one_mem (hTrans Q.B_mem hσB) (hTrans Q.B_mem hτ₂B))
        Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names σ hσB) (Q.B_names τ₂ hτ₂B))
        Q.Q_le_name).mpr ⟨r, hrG₁, (twoStepPoset_le_iff.mp hw2).2.2.2⟩
  refine ⟨⟨hSub, hOne, @hUp, @hDir⟩, fun D hDMG hDDense => ?_⟩
  obtain ⟨Ddot, hDdotM, hDdotName, hDdotVal⟩ := hDMG
  have hDenseP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ u ∈ ρ 0, ∃ d ∈ ρ 2, ZFSet.pair d u ∈ ρ 1) :=
    PureDelta0.ball 0 (PureDelta0.bex 3 (PureDelta0.pair_mem 0 1 3))
  obtain ⟨φDense, _, hφDense⟩ := hDenseP
  let ρD : ℕ → ZFSet.{u} := fun | 0 => Q.qP | 1 => Q.qLe | _ => Ddot
  have hρDM : ∀ i, ρD i ∈ M.carrier := fun i => by
    rcases i with _ | _ | _ <;> [exact Q.Q_P_mem; exact Q.Q_le_mem; exact hDdotM]
  have hρDN : ∀ i, IsName P.P (ρD i) := fun i => by
    rcases i with _ | _ | _ <;> [exact Q.Q_P_name; exact Q.Q_le_name; exact hDdotName]
  have hRealD : Realize (M.extend P hG₁).carrier φDense (val G₁ ∘ ρD) := by
    rw [hφDense (M.extend P hG₁).carrier (M.extend P hG₁).model.trans (val G₁ ∘ ρD)
      (fun i => ⟨ρD i, hρDM i, hρDN i, rfl⟩)]
    simp only [Function.comp_apply, ρD]
    intro u hu
    rw [← Q.eval_P hG₁] at hu
    obtain ⟨d, hdD, hdu⟩ := hDDense u hu
    exact ⟨d, hDdotVal.symm ▸ hdD, (Q.eval_le hG₁).symm ▸ hdu⟩
  obtain ⟨p₀, hp₀G₁, hp₀F⟩ := (truth_lemma hG₁ φDense hρDM hρDN).mp hRealD
  let E := ZFSet.sep (fun pr => ∃ p ∈ P.P, ∃ τ ∈ Q.B, pr = ZFSet.pair p τ ∧
      ForcesMem P p τ Ddot) (twoStepP M P Q)
  have hEM : E ∈ M.carrier := by
    have hFM := definable3_forcesMem P
    have hFMD : Definable2 M.carrier (fun p τ => ForcesMem P p τ Ddot) :=
      ((hFM.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hDdotM).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hP : Definable1 M.carrier (fun pr => ∃ p ∈ P.P, ∃ τ ∈ Q.B, pr = ZFSet.pair p τ ∧
        ForcesMem P p τ Ddot) :=
      (DefinablePred.bex_const hTrans P.P_mem (DefinablePred.bex_const hTrans Q.B_mem
        ((Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).toDefinable.and
          (hFMD.reindex (fun | 0 => 1 | _ => 0))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP (twoStepP_mem M P Q)
  have hEDense : (twoStepPoset M P Q).IsDenseBelow (ZFSet.pair p₀ Q.qOne) E := by
    intro x hxP hxLe
    obtain ⟨p, hpP, τ, hτB, rfl⟩ :=
      ZFSet.mem_prod.mp (ZFSet.sep_subset (show x ∈ twoStepP M P Q from hxP))
    have hpp₀ : P.Le p p₀ := (twoStepPoset_le_iff.mp hxLe).2.2.1
    obtain ⟨K, hK, hpK⟩ := exists_generic M P hpP
    have hp₀K : p₀ ∈ K := hK.upward hpK (hG₁.subset hp₀G₁) hpp₀
    have hDenseK : (Q.eval hK).IsDense (val K Ddot) := by
      have hRK := (truth_lemma hK φDense hρDM hρDN).mpr ⟨p₀, hp₀K, hp₀F⟩
      rw [hφDense (genericExtension M.carrier P.P K) (M.extend P hK).model.trans (val K ∘ ρD)
        (fun i => ⟨ρD i, hρDM i, hρDN i, rfl⟩)] at hRK
      simp only [Function.comp_apply, ρD] at hRK
      intro u hu
      obtain ⟨d, hdD, hdu⟩ := hRK u (Q.eval_P hK ▸ hu)
      exact ⟨d, hdD, by change ZFSet.pair d u ∈ (Q.eval hK).le; rw [Q.eval_le hK]; exact hdu⟩
    have hτK : val K τ ∈ (Q.eval hK).P := by
      rw [Q.eval_P hK]
      exact (truth_mem hK (hTrans Q.B_mem hτB) Q.Q_P_mem (Q.B_names τ hτB) Q.Q_P_name).mpr
        ⟨p, hpK, (mem_twoStepP.mp hxP).2.2⟩
    obtain ⟨d, hdD, hdLe⟩ := hDenseK (val K τ) hτK
    have hdMK : d ∈ (M.extend P hK).carrier :=
      (M.extend P hK).model.trans ⟨Ddot, hDdotM, hDdotName, rfl⟩ hdD
    obtain ⟨σ, hσM, hσName, hσVal⟩ := hdMK
    have hσMem : val K σ ∈ val K Q.qP := by
      rw [← Q.eval_P hK, hσVal]; exact hdLe.mem_left
    obtain ⟨r₁, hr₁K, hr₁Mem⟩ := (truth_mem hK hσM Q.Q_P_mem hσName Q.Q_P_name).mp hσMem
    obtain ⟨τ', hτ'B, hr₁Eq⟩ := Q.B_full r₁ (hK.subset hr₁K) σ hσM hσName hr₁Mem
    have hτ'M := hTrans Q.B_mem hτ'B
    have hτ'Val : val K τ' = d :=
      ((truth_eq hK hτ'M hσM (Q.B_names τ' hτ'B) hσName).mpr ⟨r₁, hr₁K, hr₁Eq⟩).trans hσVal
    obtain ⟨r₂, hr₂K, hr₂D⟩ :=
      (truth_mem hK hτ'M hDdotM (Q.B_names τ' hτ'B) hDdotName).mp (hτ'Val ▸ hdD)
    have hLeVal : val K (opairName P.one τ' τ) ∈ val K Q.qLe := by
      rw [val_opairName hK.one_mem, hτ'Val, ← Q.eval_le hK]; exact hdLe
    obtain ⟨r₃, hr₃K, hr₃Le⟩ := (truth_mem hK (opairName_mem P.one_mem hτ'M (hTrans Q.B_mem hτB))
      Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names τ' hτ'B) (Q.B_names τ hτB))
      Q.Q_le_name).mp hLeVal
    obtain ⟨r₄, hr₄K, hr₄p, hr₄1⟩ := hK.directed hpK hr₁K
    obtain ⟨r₅, hr₅K, hr₅4, hr₅2⟩ := hK.directed hr₄K hr₂K
    obtain ⟨r, hrK, hr5, hr3⟩ := hK.directed hr₅K hr₃K
    have hrP := hK.subset hrK
    have hrτ'P : ZFSet.pair r τ' ∈ twoStepP M P Q := by
      refine mem_twoStepP.mpr ⟨hrP, hτ'B, ?_⟩
      rw [forcesMem_iff_forall_generic M P hrP hτ'M Q.Q_P_mem (Q.B_names τ' hτ'B) Q.Q_P_name]
      intro G hG hrG
      have hr₁G : r₁ ∈ G := hG.upward hrG (hK.subset hr₁K) ((hr5.trans hr₅4).trans hr₄1)
      rw [(truth_eq hG hτ'M hσM (Q.B_names τ' hτ'B) hσName).mpr ⟨r₁, hr₁G, hr₁Eq⟩]
      exact (truth_mem hG hσM Q.Q_P_mem hσName Q.Q_P_name).mpr ⟨r₁, hr₁G, hr₁Mem⟩
    exact ⟨ZFSet.pair r τ', ZFSet.mem_sep.mpr ⟨hrτ'P, r, hrP, τ', hτ'B, rfl,
        hr₂D.mono (hr5.trans hr₅2)⟩,
      twoStepPoset_le_iff.mpr ⟨hrτ'P, hxP, (hr5.trans hr₅4).trans hr₄p, hr₃Le.mono hr3⟩⟩
  have hp₀1H : ZFSet.pair p₀ Q.qOne ∈ H := twoStepFstEmbedding_apply (hG₁.subset hp₀G₁) ▸ hp₀G₁.2
  obtain ⟨w, hwH, hwE, _⟩ := hH.meets_denseBelow hp₀1H hEM hEDense
  obtain ⟨_, p, hpP, τ, hτB, rfl, hpD⟩ := ZFSet.mem_sep.mp hwE
  have hpG₁ := hFstMem hwH
  refine ⟨val G₁ τ, ⟨p, hpG₁, τ, hwH, rfl⟩, ?_⟩
  rw [← hDdotVal]
  exact (truth_mem hG₁ (hTrans Q.B_mem hτB) hDdotM (Q.B_names τ hτB) hDdotName).mpr ⟨p, hpG₁, hpD⟩

/-- `PureDelta0` formula for `IsNGenericIn` (4 free vars: `0=Q_P, 1=Q_le, 2=N_G, 3=x`). -/
theorem pureDelta0_isNGeneric :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 3 ∈ ρ 0 ∧
      ∀ D ∈ ρ 2, (D ⊆ ρ 0 ∧ ∀ u ∈ ρ 0, ∃ d ∈ D, ZFSet.pair d u ∈ ρ 1) →
        ∀ v ∈ ρ 0, ZFSet.pair v (ρ 3) ∈ ρ 1 →
          ∃ a ∈ D, a ∈ ρ 2 ∧ ∃ w ∈ ρ 0, ZFSet.pair w v ∈ ρ 1 ∧ ZFSet.pair w a ∈ ρ 1) := by
  -- `0=Q_P, 1=Q_le, 2=N_G, 3=x`
  -- `ball 2 (D)`: `0=D, 1=Q_P, 2=Q_le, 3=N_G, 4=x`
  --   `ball 1 (u)`: `0=u, 1=D, 2=Q_P, 3=Q_le, 4=N_G, 5=x`
  --     `bex 1 (d)`: `0=d, 1=u, 2=D, 3=Q_P, 4=Q_le, 5=N_G, 6=x`
  --   `ball 1 (v)`: `0=v, 1=D, 2=Q_P, 3=Q_le, 4=N_G, 5=x`
  --     `bex 1 (a)`: `0=a, 1=v, 2=D, 3=Q_P, 4=Q_le, 5=N_G, 6=x`
  --       `bex 3 (w)`: `0=w, 1=a, 2=v, 3=D, 4=Q_P, 5=Q_le, 6=N_G, 7=x`
  exact (PureDelta0.mem 3 0).and
    (PureDelta0.ball 2
      (((PureDelta0.subset 0 1).and
        (PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 4)))).imp
      (PureDelta0.ball 1 ((PureDelta0.pair_mem 0 5 3).imp
        (PureDelta0.bex 1 ((PureDelta0.mem 0 5).and
          (PureDelta0.bex 3 ((PureDelta0.pair_mem 0 2 5).and
            (PureDelta0.pair_mem 0 1 5)))))))))

/-- Helper: `𝒫^M(P.P) ∈ H(θ)^M` whenever `𝒫^M(twoStepP M P Q) ∈ H(θ)^M` and `P.P ∈ H(θ)^M`. -/
theorem twoStep_powerset_P_mem_heredCardLtIn (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (Q : ForcedPosetData M P) {θ : ZFSet.{u}} (hθM : θ ∈ M.carrier)
    (hθReg : IsRegularCardinalIn M.carrier θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hPH : P.P ∈ heredCardLtIn M.carrier θ)
    (hPowH : TransitiveModel.powersetIn M.carrier (twoStepP M P Q) ∈ heredCardLtIn M.carrier θ) :
    TransitiveModel.powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hPInj2 : HasInjectionIn M.carrier P.P (twoStepP M P Q) :=
    ⟨(twoStepFstEmbedding M P Q).fn, (twoStepFstEmbedding M P Q).fn_mem,
      (twoStepFstEmbedding M P Q).isFunc, fun p₁ hp₁ p₂ hp₂ y _ h1 h2 => by
        have hfn := isFunction_of_isFunc (twoStepFstEmbedding M P Q).isFunc
        have h1' : y = ZFSet.pair p₁ Q.qOne :=
          (apply_eq_of_mem hfn h1).symm.trans (twoStepFstEmbedding_apply hp₁)
        have h2' : y = ZFSet.pair p₂ Q.qOne :=
          (apply_eq_of_mem hfn h2).symm.trans (twoStepFstEmbedding_apply hp₂)
        exact (ZFSet.pair_inj.mp (h1'.symm.trans h2')).1⟩
  obtain ⟨κ, hκθ, hPow2Inj⟩ := exists_mem_hasInjectionIn_of_mem_heredCardLtIn hθM hθReg.1 hPowH
  exact mem_heredCardLtIn_of_subset hθM hθReg hWθ (TransitiveModel.powersetIn_mem P.P_mem)
    (fun A hA => let ⟨hAM, hASub⟩ := (TransitiveModel.mem_powersetIn P.P_mem).mp hA
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hAM hPH hASub)
    ⟨κ, hκθ, hasInjectionIn_trans (TransitiveModel.powersetIn_mem P.P_mem)
      (TransitiveModel.powersetIn_mem (twoStepP_mem M P Q)) (hTrans hθM hκθ)
      (hasInjectionIn_powersetIn_of_hasInjectionIn P.P_mem (twoStepP_mem M P Q) hPInj2)
      hPow2Inj⟩

/-- Helper: given a dense subset `D ∈ N` of `twoStepPoset M P Q`, the swapped `P`-name
`D_dot = { (b, a) | (a, b) ∈ D }` lies in `N` and evaluates in every `M[G]` to a dense subset of
`Q.eval hG`. -/
private theorem twoStep_swapDense_name (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (Q : ForcedPosetData M P) {θ N D : ZFSet.{u}} (hθM : θ ∈ M.carrier)
    (hθReg : IsRegularCardinalIn M.carrier θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hDN : D ∈ N) (hDSub : D ⊆ twoStepP M P Q) (hDDense : (twoStepPoset M P Q).IsDense D) :
    ∃ D_dot ∈ M.carrier, IsName P.P D_dot ∧ D_dot ∈ heredCardLtIn M.carrier θ ∧ D_dot ∈ N ∧
      (∀ z, z ∈ D_dot ↔ ∃ a b, ZFSet.pair a b ∈ D ∧ z = ZFSet.pair b a) ∧
      (∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G),
        val G D_dot ⊆ (Q.eval hG).P ∧ (Q.eval hG).IsDense (val G D_dot)) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hDH : D ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hDN
  have hDM : D ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hDH).1
  let D_dot := ZFSet.sep (fun pr => ∃ a b, ZFSet.pair a b ∈ D ∧ pr = ZFSet.pair b a)
    (ZFSet.prod Q.B P.P)
  have hD_dotM : D_dot ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a b, ZFSet.pair a b ∈ ρ 1 ∧ ρ 0 = ZFSet.pair b a) :=
      PureDelta0.bex_pair_mem 1 (PureDelta0.isPair 0 1 2)
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [D] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hDM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.prod_mem Q.B_mem P.P_mem)
  have hD_dotMem : ∀ z, z ∈ D_dot ↔ ∃ a b, ZFSet.pair a b ∈ D ∧ z = ZFSet.pair b a := fun z => by
    unfold D_dot; rw [ZFSet.mem_sep]
    constructor
    · exact fun h => h.2
    · rintro ⟨a, b, habD, rfl⟩
      obtain ⟨haP, hbB, _⟩ := mem_twoStepP.mp (hDSub habD)
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hbB, haP⟩, a, b, habD, rfl⟩
  have hD_dotName : IsName P.P D_dot := isName_iff.mpr fun z hz => by
    obtain ⟨a, b, habD, rfl⟩ := (hD_dotMem z).mp hz
    obtain ⟨haP, hbB, _⟩ := mem_twoStepP.mp (hDSub habD)
    exact ⟨b, a, rfl, haP, Q.B_names b hbB⟩
  have hD_dotH : D_dot ∈ heredCardLtIn M.carrier θ := by
    have hSubH : D_dot ⊆ heredCardLtIn M.carrier θ := fun z hz => by
      obtain ⟨a, b, habD, rfl⟩ := (hD_dotMem z).mp hz
      have habH := hHTrans _ hDH habD
      have haH := hHTrans _ (hHTrans _ habH (ZFSet.mem_pair.mpr (Or.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl)
      have hbH := hHTrans _ (hHTrans _ habH (ZFSet.mem_pair.mpr (Or.inr rfl)))
        (ZFSet.mem_pair.mpr (Or.inr rfl))
      exact pair_mem_heredCardLtIn hθM hθReg hWθ hbH haH
    obtain ⟨κ, hκθ, hDInj⟩ := exists_mem_hasInjectionIn_of_mem_heredCardLtIn hθM hθReg.1 hDH
    let sw := ZFSet.sep (fun pr => ∃ a b, ZFSet.pair a b ∈ D ∧
        pr = ZFSet.pair (ZFSet.pair a b) (ZFSet.pair b a)) (ZFSet.prod D D_dot)
    have hswM : sw ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ a b, ZFSet.pair a b ∈ ρ 1 ∧
            ∃ u v, ρ 0 = ZFSet.pair u v ∧ u = ZFSet.pair a b ∧ v = ZFSet.pair b a) :=
        PureDelta0.bex_pair_mem 1 (PureDelta0.bex_pair 2
          ((PureDelta0.isPair 3 2 1).and (PureDelta0.isPair 2 3 0)))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [D] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hDM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
        exact exists_congr fun a => exists_congr fun b => and_congr_right fun _ =>
          ⟨fun ⟨u, v, hp, hu, hv⟩ => by rw [hp, hu, hv],
           fun hp => ⟨ZFSet.pair a b, ZFSet.pair b a, hp, rfl, rfl⟩⟩)
        (TransitiveModel.prod_mem hDM hD_dotM)
    have hSurj : HasSurjectionIn M.carrier D D_dot := by
      refine ⟨sw, hswM, ⟨ZFSet.sep_subset, fun u hu => ?_⟩, fun v hv => ?_⟩
      · obtain ⟨a, _, b, _, rfl⟩ :=
          ZFSet.mem_prod.mp (ZFSet.sep_subset (show u ∈ twoStepP M P Q from hDSub hu))
        have hba : ZFSet.pair b a ∈ D_dot := (hD_dotMem _).mpr ⟨a, b, hu, rfl⟩
        refine ⟨ZFSet.pair b a, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hba⟩,
          a, b, hu, rfl⟩, fun v hv => ?_⟩
        obtain ⟨_, a', b', _, hp⟩ := ZFSet.mem_sep.mp hv
        obtain ⟨hp1, rfl⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1; rfl
      · obtain ⟨a, b, habD, rfl⟩ := (hD_dotMem v).mp hv
        exact ⟨ZFSet.pair a b, habD, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨habD, hv⟩,
          a, b, habD, rfl⟩⟩
    exact mem_heredCardLtIn_of_subset hθM hθReg hWθ hD_dotM hSubH
      ⟨κ, hκθ, hasInjectionIn_trans hD_dotM hDM (hTrans hθM hκθ)
        (hasInjectionIn_of_hasSurjectionIn hD_dotM hDM hSurj) hDInj⟩
  have hD_dotN : D_dot ∈ N := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ z ∈ ρ 0, ∃ a b, ZFSet.pair a b ∈ ρ 1 ∧ z = ZFSet.pair b a) ∧
        (∀ u ∈ ρ 1, ∀ a b, u = ZFSet.pair a b → ZFSet.pair b a ∈ ρ 0)) :=
      (PureDelta0.ball 0 (PureDelta0.bex_pair_mem 2 (PureDelta0.isPair 0 1 2))).and
        (PureDelta0.ball 1 (PureDelta0.ball_pair 0 (PureDelta0.pair_mem 0 1 3)))
    obtain ⟨φSw, _, hφSw⟩ := hRaw
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φSw) (ρ := fun _ => D)
      (fun _ => hDN) hD_dotH fun x hxH => ?_
    rw [hφSw { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by cases i <;> [exact hxH; exact hDH])]
    simp only [envCons_zero, envCons_succ]
    constructor
    · rintro ⟨h1, h2⟩; ext z; rw [hD_dotMem]
      exact ⟨h1 z, fun ⟨a, b, habD, hz⟩ => hz ▸ h2 _ habD a b rfl⟩
    · rintro rfl
      exact ⟨fun z hz => (hD_dotMem z).mp hz,
        fun u hu a b hab => (hD_dotMem _).mpr ⟨a, b, hab ▸ hu, rfl⟩⟩
  refine ⟨D_dot, hD_dotM, hD_dotName, hD_dotH, hD_dotN, hD_dotMem, fun G hG => ⟨fun y hy => ?_,
      fun u huP => ?_⟩⟩
  · obtain ⟨b, a, hba, haG, rfl⟩ := mem_val.mp hy
    obtain ⟨a', b', habD, hp⟩ := (hD_dotMem _).mp hba
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨_, hbB, hMem⟩ := mem_twoStepP.mp (hDSub habD)
    rw [Q.eval_P hG]
    exact (truth_mem hG (hTrans Q.B_mem hbB) Q.Q_P_mem (Q.B_names b hbB) Q.Q_P_name).mpr
      ⟨a, haG, hMem⟩
  · have huMG : u ∈ (M.extend P hG).carrier := (M.extend P hG).model.trans (Q.eval hG).P_mem huP
    obtain ⟨σ₀, hσ₀M, hσ₀N, hσ₀Val⟩ := huMG
    obtain ⟨p₁, hp₁G, hp₁Mem⟩ := (truth_mem hG hσ₀M Q.Q_P_mem hσ₀N Q.Q_P_name).mp
      (by rw [← Q.eval_P hG, hσ₀Val]; exact huP)
    obtain ⟨τ_u, hτ_uB, hp₁Eq⟩ := Q.B_full p₁ (hG.subset hp₁G) σ₀ hσ₀M hσ₀N hp₁Mem
    have hτ_uM := hTrans Q.B_mem hτ_uB
    have hτ_uVal : val G τ_u = u :=
      ((truth_eq hG hτ_uM hσ₀M (Q.B_names τ_u hτ_uB) hσ₀N).mpr ⟨p₁, hp₁G, hp₁Eq⟩).trans hσ₀Val
    have hp₁τ_u : ZFSet.pair p₁ τ_u ∈ twoStepP M P Q := by
      refine mem_twoStepP.mpr ⟨hG.subset hp₁G, hτ_uB, ?_⟩
      rw [forcesMem_iff_forall_generic M P (hG.subset hp₁G) hτ_uM Q.Q_P_mem
        (Q.B_names τ_u hτ_uB) Q.Q_P_name]
      intro K hK hp₁K
      rw [(truth_eq hK hτ_uM hσ₀M (Q.B_names τ_u hτ_uB) hσ₀N).mpr ⟨p₁, hp₁K, hp₁Eq⟩]
      exact (truth_mem hK hσ₀M Q.Q_P_mem hσ₀N Q.Q_P_name).mpr ⟨p₁, hp₁K, hp₁Mem⟩
    let Eu := ZFSet.sep (fun p' => ∃ τ' ∈ Q.B, ZFSet.pair p' τ' ∈ D ∧
        (twoStepPoset M P Q).Le (ZFSet.pair p' τ') (ZFSet.pair p₁ τ_u)) P.P
    have hEuM : Eu ∈ M.carrier := by
      have hp₁τM : ZFSet.pair p₁ τ_u ∈ M.carrier := hTrans (twoStepP_mem M P Q) hp₁τ_u
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ τ' ∈ ρ 1, ZFSet.pair (ρ 0) τ' ∈ ρ 2 ∧
            ∃ u ∈ ρ 2, u = ZFSet.pair (ρ 0) τ' ∧ ZFSet.pair u (ρ 3) ∈ ρ 4) :=
        PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and
          (PureDelta0.bex 3 ((PureDelta0.isPair 2 1 0).and (PureDelta0.pair_mem 0 5 6))))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [Q.B, D, ZFSet.pair p₁ τ_u, twoStepLe M P Q]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl
          · exact Q.B_mem
          · exact hDM
          · exact hp₁τM
          · exact twoStepLe_mem M P Q)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun τ' => and_congr_right fun _ => and_congr_right fun hIn => ?_
        exact ⟨fun ⟨u, _, hu, hle⟩ => hu ▸ hle,
          fun hle => ⟨ZFSet.pair (ρ 0) τ', hIn, rfl, hle⟩⟩) P.P_mem
    have hEuDense : P.IsDenseBelow p₁ Eu := fun p' hp'P hp'1 => by
      have hp'τ : ZFSet.pair p' τ_u ∈ twoStepP M P Q :=
        mem_twoStepP.mpr ⟨hp'P, hτ_uB, (mem_twoStepP.mp hp₁τ_u).2.2.mono hp'1⟩
      have hLe1 : (twoStepPoset M P Q).Le (ZFSet.pair p' τ_u) (ZFSet.pair p₁ τ_u) := by
        refine twoStepPoset_le_iff.mpr ⟨hp'τ, hp₁τ_u, hp'1, ?_⟩
        rw [forcesMem_iff_forall_generic M P hp'P (opairName_mem P.one_mem hτ_uM hτ_uM) Q.Q_le_mem
          (isName_opairName P.one_mem_P (Q.B_names τ_u hτ_uB) (Q.B_names τ_u hτ_uB)) Q.Q_le_name]
        intro K hK hp'K
        rw [val_opairName hK.one_mem, ← Q.eval_le hK]
        exact (Q.eval hK).le_refl _ (by
          rw [Q.eval_P hK]
          exact (truth_mem hK hτ_uM Q.Q_P_mem (Q.B_names τ_u hτ_uB) Q.Q_P_name).mpr
            ⟨p', hp'K, (mem_twoStepP.mp hp'τ).2.2⟩)
      obtain ⟨d, hdD, hdLe⟩ := hDDense _ hp'τ
      obtain ⟨p'', hp''P, τ', hτ'B, rfl⟩ :=
        ZFSet.mem_prod.mp (ZFSet.sep_subset (show d ∈ twoStepP M P Q from hDSub hdD))
      exact ⟨p'', ZFSet.mem_sep.mpr ⟨hp''P, τ', hτ'B, hdD, hdLe.trans hLe1⟩,
        (twoStepPoset_le_iff.mp hdLe).2.2.1⟩
    obtain ⟨p'', hp''G, hp''E, _⟩ := hG.meets_denseBelow hp₁G hEuM hEuDense
    obtain ⟨_, τ', hτ'B, hp''τ'D, hLe1⟩ := ZFSet.mem_sep.mp hp''E
    refine ⟨val G τ', mem_val.mpr ⟨τ', p'', (hD_dotMem _).mpr ⟨p'', τ', hp''τ'D, rfl⟩, hp''G, rfl⟩,
      ?_⟩
    change ZFSet.pair (val G τ') u ∈ (Q.eval hG).le
    rw [← hτ_uVal, Q.eval_le hG, ← val_opairName hG.one_mem]
    exact (truth_mem hG (opairName_mem P.one_mem (hTrans Q.B_mem hτ'B) hτ_uM) Q.Q_le_mem
      (isName_opairName P.one_mem_P (Q.B_names τ' hτ'B) (Q.B_names τ_u hτ_uB)) Q.Q_le_name).mpr
      ⟨p'', hp''G, (twoStepPoset_le_iff.mp hLe1).2.2.2⟩

/-- Helper: given `η ∈ N` (a `P`-name) with `val G η ∈ val G D_dot` and `(N, P)`-generic `q ∈ G`,
find `u ∈ G ∩ N` and `(a, b) ∈ D ∩ N` with `u ≤ a` and `val G b = val G η`. -/
private theorem twoStep_witness_pair_in_submodel (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (Q : ForcedPosetData M P) {θ N D D_dot q η : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hPowPH : TransitiveModel.powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPN : P.P ∈ N) (hLeN : P.le ∈ N) (hDN : D ∈ N) (hDSub : D ⊆ twoStepP M P Q)
    (hD_dotM : D_dot ∈ M.carrier) (hD_dotName : IsName P.P D_dot)
    (hD_dotN : D_dot ∈ N)
    (hD_dotMem : ∀ z, z ∈ D_dot ↔ ∃ a b, ZFSet.pair a b ∈ D ∧ z = ZFSet.pair b a)
    (hqGen : IsNGenericIn M.carrier P N q)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) (hqG : q ∈ G)
    (hηN : η ∈ N) (hηName : IsName P.P η) (hηIn : val G η ∈ val G D_dot) :
    ∃ u ∈ G, ∃ a b, ZFSet.pair a b ∈ D ∧ ZFSet.pair a b ∈ N ∧
      P.Le u a ∧ b ∈ Q.B ∧ val G b = val G η := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hPH : P.P ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hPN
  have hLeH : P.le ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hLeN
  have hDH : D ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hDN
  have hDM : D ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hDH).1
  have hD_dotH : D_dot ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hD_dotN
  have hηH : η ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hηN
  have hηM : η ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hηH).1
  let Eη := ZFSet.sep (fun u =>
    (∀ w ∈ P.P, P.Le w u → ¬ ForcesMem P w η D_dot) ∨
    ∃ a ∈ P.P, ∃ b ∈ Q.B, ZFSet.pair a b ∈ D ∧ P.Le u a ∧ ForcesEq P u b η) P.P
  have hEηM : Eη ∈ M.carrier := by
    have hFM := definable3_forcesMem P
    have hFMη : Definable1 M.carrier (fun w => ForcesMem P w η D_dot) :=
      (((hFM.reindex (fun | 0 => 2 | 1 => 0 | _ => 1)).spec hηM).spec hD_dotM).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hP1 : Definable1 M.carrier (fun u => ∀ w ∈ P.P, P.Le w u → ¬ ForcesMem P w η D_dot) :=
      (DefinablePred.ball_const hTrans P.P_mem
        ((P.delta0_le 0 1).toDefinable.imp hFMη.not)).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hFEq := definable3_forcesEq P
    have hFEqη : Definable2 M.carrier (fun u b => ForcesEq P u b η) :=
      ((hFEq.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hηM).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hP2 : Definable1 M.carrier (fun u =>
        ∃ a ∈ P.P, ∃ b ∈ Q.B, ZFSet.pair a b ∈ D ∧ P.Le u a ∧ ForcesEq P u b η) :=
      (DefinablePred.bex_const hTrans P.P_mem (DefinablePred.bex_const hTrans Q.B_mem
        ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hDM 1 0).toDefinable.and
          ((P.delta0_le 2 1).toDefinable.and
            (hFEqη.reindex (fun | 0 => 2 | _ => 0)))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable ((hP1.or hP2).of_iff fun _ _ => Iff.rfl) P.P_mem
  have hEηH : Eη ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hEηM hPH ZFSet.sep_subset
  obtain ⟨φMem, hφMem⟩ := exists_formula_forcesMem (M := M.carrier)
  obtain ⟨φEq, hφEq⟩ := exists_formula_forcesEq (M := M.carrier)
  have hPF_mem : PureFormula (fun T ρ => Realize T φMem ρ) := ⟨φMem, fun _ _ _ _ => Iff.rfl⟩
  have hPF_eq : PureFormula (fun T ρ => Realize T φEq ρ) := ⟨φEq, fun _ _ _ _ => Iff.rfl⟩
  let shMem : ℕ → ℕ := fun | 0 => 2 | 1 => 3 | 2 => 0 | 3 => 6 | _ => 5
  have hPF1 : PureFormula (fun T ρ =>
      ∀ w ∈ ρ 1, ZFSet.pair w (ρ 0) ∈ ρ 2 → ¬ Realize T φMem (envCons w ρ ∘ shMem)) :=
    PureFormula.ball 1 ((PureDelta0.pair_mem 0 1 3).toPureFormula.imp (hPF_mem.reindex shMem).not)
  let shEq : ℕ → ℕ := fun | 0 => 4 | 1 => 5 | 2 => 3 | 3 => 0 | _ => 8
  have hPF2 : PureFormula (fun T ρ =>
      ∃ pr ∈ ρ 3, ∃ a b, pr = ZFSet.pair a b ∧ ZFSet.pair (ρ 0) a ∈ ρ 2 ∧
        Realize T φEq (envCons b (envCons a (envCons pr ρ)) ∘ shEq)) :=
    PureFormula.bex 3 (PureFormula.bex_pair 0
      ((PureDelta0.pair_mem 3 1 5).toPureFormula.and (hPF_eq.reindex shEq)))
  obtain ⟨ψE, hψE⟩ := hPF1.or hPF2
  let paramsE : ℕ → ZFSet.{u} := fun
    | 0 => P.P | 1 => P.le | 2 => D | 3 => D_dot | _ => η
  have hParamsEN : ∀ i, paramsE i ∈ N := fun i => by
    rcases i with _ | _ | _ | _ | _ <;> assumption
  have hEηN : Eη ∈ N := by
    refine elemSubmodel_sep_mem hEl.2.2 hHTrans (φ := ψE) hParamsEN hPN hEηH ZFSet.sep_subset
      fun u huP => ?_
    have huH : u ∈ heredCardLtIn M.carrier θ := hHTrans _ hPH huP
    rw [ZFSet.mem_sep, and_iff_right huP,
      hψE { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ hu hv => hHTrans _ hu hv)
        (envCons u paramsE) (fun i => by cases i <;> [exact huH; exact hEl.2.2.1 (hParamsEN _)])]
    simp only [envCons_zero, envCons_succ, paramsE]
    refine or_congr (forall_congr' fun w => imp_congr_right fun hwP => imp_congr_right fun _ =>
        not_congr ?_) ?_
    · exact (hφMem hθM hθReg hWθ P hPowPH hLeH (hHTrans _ hPH hwP) hηH hD_dotH _
        rfl rfl rfl rfl rfl fun k => by rcases k with _ | _ | _ | _ | _ <;>
          first | exact hPH | exact hLeH | exact hHTrans _ hPH hwP | exact hηH | exact hD_dotH).symm
    · constructor
      · rintro ⟨a, _, b, _, habD, hua, huEq⟩
        have hbH := hHTrans _ (hHTrans _ (hHTrans _ hDH habD) (ZFSet.mem_pair.mpr (Or.inr rfl)))
          (ZFSet.mem_pair.mpr (Or.inr rfl))
        refine ⟨ZFSet.pair a b, habD, a, b, rfl, hua, ?_⟩
        exact (hφEq hθM hθReg hWθ P hPowPH hLeH huH hbH hηH _ rfl rfl rfl rfl rfl fun k => by
          rcases k with _ | _ | _ | _ | _ <;>
            first | exact hPH | exact hLeH | exact huH | exact hbH | exact hηH).mpr huEq
      · rintro ⟨pr, hprD, a, b, rfl, hua, hR⟩
        obtain ⟨haP, hbB, _⟩ := mem_twoStepP.mp (hDSub hprD)
        have hbH := hHTrans _ (hHTrans _ (hHTrans _ hDH hprD) (ZFSet.mem_pair.mpr (Or.inr rfl)))
          (ZFSet.mem_pair.mpr (Or.inr rfl))
        exact ⟨a, haP, b, hbB, hprD, hua,
          (hφEq hθM hθReg hWθ P hPowPH hLeH huH hbH hηH _ rfl rfl rfl rfl rfl fun k => by
            rcases k with _ | _ | _ | _ | _ <;>
              first | exact hPH | exact hLeH | exact huH | exact hbH | exact hηH).mp hR⟩
  have hEηDense : P.IsDense Eη := fun u huP => by
    by_cases h : ∃ w ∈ P.P, P.Le w u ∧ ForcesMem P w η D_dot
    · obtain ⟨w, hwP, hwu, hwFM⟩ := h
      obtain ⟨K, hK, hwK⟩ := exists_generic M P hwP
      have hηK : val K η ∈ val K D_dot :=
        (truth_mem hK hηM hD_dotM hηName hD_dotName).mpr ⟨w, hwK, hwFM⟩
      obtain ⟨b, a, hba, haK, hEqK⟩ := mem_val.mp hηK
      obtain ⟨a', b', habD, hp⟩ := (hD_dotMem _).mp hba
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨haP, hbB, _⟩ := mem_twoStepP.mp (hDSub habD)
      obtain ⟨v₁, hv₁K, hv₁Eq⟩ :=
        (truth_eq hK (hTrans Q.B_mem hbB) hηM (Q.B_names b hbB) hηName).mp hEqK
      obtain ⟨v₂, hv₂K, hv₂w, hv₂a⟩ := hK.directed hwK haK
      obtain ⟨v, hvK, hv2, hv1⟩ := hK.directed hv₂K hv₁K
      exact ⟨v, ZFSet.mem_sep.mpr ⟨hK.subset hvK, Or.inr ⟨a, haP, b, hbB, habD,
        hv2.trans hv₂a, ForcesEq.mono hv₁Eq hv1⟩⟩, (hv2.trans hv₂w).trans hwu⟩
    · push Not at h
      exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inl h⟩, P.le_refl u huP⟩
  obtain ⟨u, huG, huEN⟩ := generic_meets_dense_inter_submodel P hEl.1 hEηM hEηN
    ZFSet.sep_subset hEηDense hqGen hG hqG
  obtain ⟨huE, huN⟩ := ZFSet.mem_inter.mp huEN
  have huH : u ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 huN
  rcases (ZFSet.mem_sep.mp huE).2 with huNo | ⟨a₀, _, b₀, _, hab₀D, hua₀, huEq₀⟩
  · exfalso
    obtain ⟨w₁, hw₁G, hw₁FM⟩ := (truth_mem hG hηM hD_dotM hηName hD_dotName).mp hηIn
    obtain ⟨w, hwG, hwu, hww₁⟩ := hG.directed huG hw₁G
    exact huNo w (hG.subset hwG) hwu (hw₁FM.mono hww₁)
  · obtain ⟨ψW, hψW⟩ := PureFormula.bex_pair 0
      ((PureDelta0.pair_mem 3 1 5).toPureFormula.and (hPF_eq.reindex shEq))
    let χPr : ZFFormula := (ZFFormula.mem 0 4).and ψW
    have hExH : ∃ pr ∈ heredCardLtIn M.carrier θ,
        Realize { z | z ∈ heredCardLtIn M.carrier θ } χPr (envCons pr (envCons u paramsE)) := by
      have hab₀H := hHTrans _ hDH hab₀D
      have hb₀H := hHTrans _ (hHTrans _ hab₀H (ZFSet.mem_pair.mpr (Or.inr rfl)))
        (ZFSet.mem_pair.mpr (Or.inr rfl))
      refine ⟨ZFSet.pair a₀ b₀, hab₀H, hab₀D, ?_⟩
      rw [hψW { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ hu hv => hHTrans _ hu hv) _
        (fun i => by rcases i with _ | _ | i <;>
          [exact hab₀H; exact huH; exact hEl.2.2.1 (hParamsEN i)])]
      refine ⟨a₀, b₀, rfl, hua₀, ?_⟩
      exact (hφEq hθM hθReg hWθ P hPowPH hLeH huH hb₀H hηH _ rfl rfl rfl rfl rfl fun k => by
        rcases k with _ | _ | _ | _ | _ <;>
          first | exact hPH | exact hLeH | exact huH | exact hb₀H | exact hηH).mpr huEq₀
    obtain ⟨pr, hprN, hprReal⟩ := elemSubmodel_witness hEl.2.2
      (fun i => by cases i <;> [exact huN; exact hParamsEN _]) hExH
    have hprH : pr ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hprN
    have h2 := hprReal.2
    rw [hψW { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by rcases i with _ | _ | i <;>
        [exact hprH; exact huH; exact hEl.2.2.1 (hParamsEN i)])] at h2
    obtain ⟨a, b, rfl, hua, hEqR⟩ := h2
    obtain ⟨_, hbB, _⟩ := mem_twoStepP.mp (hDSub hprReal.1)
    have hbH := hHTrans _ (hHTrans _ hprH (ZFSet.mem_pair.mpr (Or.inr rfl)))
      (ZFSet.mem_pair.mpr (Or.inr rfl))
    have huEq : ForcesEq P u b η :=
      (hφEq hθM hθReg hWθ P hPowPH hLeH huH hbH hηH _ rfl rfl rfl rfl rfl fun k => by
        rcases k with _ | _ | _ | _ | _ <;>
          first | exact hPH | exact hLeH | exact huH | exact hbH | exact hηH).mp hEqR
    exact ⟨u, huG, a, b, hprReal.1, hprN, hua, hbB,
      (truth_eq hG (hTrans Q.B_mem hbB) hηM (Q.B_names b hbB) hηName).mpr ⟨u, huG, huEq⟩⟩

/-- Helper: given `(q, τ) ∈ twoStepP` where `q` is `(N, P)`-generic and `q` forces `τ` to be
`(N[G], Q_G)`-generic, `(q, τ)` is `(N, twoStepPoset M P Q)`-generic! -/
theorem twoStep_isNGeneric_of_forced (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (Q : ForcedPosetData M P)
    {θ N q τ : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ)
    (hPowH : TransitiveModel.powersetIn M.carrier (twoStepP M P Q) ∈ heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPN : P.P ∈ N) (hLeN : P.le ∈ N)
    (hqτP : ZFSet.pair q τ ∈ twoStepP M P Q)
    (hqGen : IsNGenericIn M.carrier P N q)
    (hτGen : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G), q ∈ G →
      IsNGenericIn (M.extend P hG).carrier (Q.eval hG) (genericSubmodel P N G) (val G τ)) :
    IsNGenericIn M.carrier (twoStepPoset M P Q) N (ZFSet.pair q τ) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hPH : P.P ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hPN
  have hPowPH := twoStep_powerset_P_mem_heredCardLtIn M P Q hθM hθReg hWθ hPH hPowH
  refine ⟨hqτP, fun D hDN hDSub hDDense x hxLe => ?_⟩
  obtain ⟨r, hrP, σ, hσB, rfl⟩ :=
    ZFSet.mem_prod.mp (ZFSet.sep_subset (show x ∈ twoStepP M P Q from hxLe.mem_left))
  have hrq : P.Le r q := (twoStepPoset_le_iff.mp hxLe).2.2.1
  obtain ⟨D_dot, hD_dotM, hD_dotName, _, hD_dotN, hD_dotMem, hD_dotVal⟩ :=
    twoStep_swapDense_name M P Q hθM hθReg hWθ hEl hDN hDSub hDDense
  obtain ⟨G, hG, hrG⟩ := exists_generic M P hrP
  have hqG : q ∈ G := hG.upward hrG hqGen.1 hrq
  have hDG_in_NG : val G D_dot ∈ genericSubmodel P N G :=
    (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨D_dot, hD_dotN, hD_dotName, rfl⟩
  have ⟨hDG_sub, hDG_dense⟩ := hD_dotVal G hG
  have hσLeτ : (Q.eval hG).Le (val G σ) (val G τ) := by
    have hτB := (mem_twoStepP.mp hqτP).2.1
    change ZFSet.pair (val G σ) (val G τ) ∈ (Q.eval hG).le
    rw [Q.eval_le hG, ← val_opairName hG.one_mem]
    exact (truth_mem hG (opairName_mem P.one_mem (hTrans Q.B_mem hσB) (hTrans Q.B_mem hτB))
      Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names σ hσB) (Q.B_names τ hτB))
      Q.Q_le_name).mpr ⟨r, hrG, (twoStepPoset_le_iff.mp hxLe).2.2.2⟩
  obtain ⟨y, hyInt, z, hzP, hzσ, hzy⟩ :=
    (hτGen G hG hqG).2 (val G D_dot) hDG_in_NG hDG_sub hDG_dense (val G σ) hσLeτ
  obtain ⟨hyDG, hyNG⟩ := ZFSet.mem_inter.mp hyInt
  obtain ⟨η, hηN, hηName, hηVal⟩ := (mem_genericSubmodel_iff P hG.one_mem).mp hyNG
  obtain ⟨u, huG, a, b, hprD, hprN, hua, hbB, hbValEq⟩ :=
    twoStep_witness_pair_in_submodel M P Q hθM hθReg hWθ hPowPH hEl hPN hLeN hDN hDSub
      hD_dotM hD_dotName hD_dotN hD_dotMem hqGen hG hqG hηN hηName (hηVal.symm ▸ hyDG)
  have hbVal : val G b = y := hbValEq.trans hηVal
  obtain ⟨ζ₀, hζ₀M, hζ₀Name, hζ₀Val⟩ := (M.extend P hG).model.trans (Q.eval hG).P_mem hzP
  obtain ⟨w₁, hw₁G, hw₁Mem⟩ := (truth_mem hG hζ₀M Q.Q_P_mem hζ₀Name Q.Q_P_name).mp
    (by rw [← Q.eval_P hG, hζ₀Val]; exact hzP)
  obtain ⟨ζ, hζB, hw₁Eq⟩ := Q.B_full w₁ (hG.subset hw₁G) ζ₀ hζ₀M hζ₀Name hw₁Mem
  have hζM := hTrans Q.B_mem hζB
  have hζVal : val G ζ = z :=
    ((truth_eq hG hζM hζ₀M (Q.B_names ζ hζB) hζ₀Name).mpr ⟨w₁, hw₁G, hw₁Eq⟩).trans hζ₀Val
  obtain ⟨w₂, hw₂G, hw₂σ⟩ := (truth_mem hG (opairName_mem P.one_mem hζM (hTrans Q.B_mem hσB))
    Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names ζ hζB) (Q.B_names σ hσB))
    Q.Q_le_name).mp (by rw [val_opairName hG.one_mem, hζVal, ← Q.eval_le hG]; exact hzσ)
  obtain ⟨w₃, hw₃G, hw₃b⟩ := (truth_mem hG (opairName_mem P.one_mem hζM (hTrans Q.B_mem hbB))
    Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names ζ hζB) (Q.B_names b hbB))
    Q.Q_le_name).mp (by rw [val_opairName hG.one_mem, hζVal, hbVal, ← Q.eval_le hG]; exact hzy)
  obtain ⟨w₄, hw₄G, hw₄r, hw₄u⟩ := hG.directed hrG huG
  obtain ⟨w₅, hw₅G, hw₅4, hw₅1⟩ := hG.directed hw₄G hw₁G
  obtain ⟨w₆, hw₆G, hw₆5, hw₆2⟩ := hG.directed hw₅G hw₂G
  obtain ⟨w, hwG, hw6, hw3⟩ := hG.directed hw₆G hw₃G
  have hwζP : ZFSet.pair w ζ ∈ twoStepP M P Q := by
    refine mem_twoStepP.mpr ⟨hG.subset hwG, hζB, ?_⟩
    rw [forcesMem_iff_forall_generic M P (hG.subset hwG) hζM Q.Q_P_mem
      (Q.B_names ζ hζB) Q.Q_P_name]
    intro K hK hwK
    have hw₁K := hK.upward hwK (hG.subset hw₁G) ((hw6.trans hw₆5).trans hw₅1)
    rw [(truth_eq hK hζM hζ₀M (Q.B_names ζ hζB) hζ₀Name).mpr ⟨w₁, hw₁K, hw₁Eq⟩]
    exact (truth_mem hK hζ₀M Q.Q_P_mem hζ₀Name Q.Q_P_name).mpr ⟨w₁, hw₁K, hw₁Mem⟩
  exact ⟨ZFSet.pair a b, ZFSet.mem_inter.mpr ⟨hprD, hprN⟩, ZFSet.pair w ζ, hwζP,
    twoStepPoset_le_iff.mpr ⟨hwζP, hxLe.mem_left,
      ((hw6.trans hw₆5).trans hw₅4).trans hw₄r, hw₂σ.mono (hw6.trans hw₆2)⟩,
    twoStepPoset_le_iff.mpr ⟨hwζP, hDSub hprD,
      (((hw6.trans hw₆5).trans hw₅4).trans hw₄u).trans hua, hw₃b.mono hw3⟩⟩

/-- Helper: canonical `P`-name `QP_N ∈ N` evaluating to `(Q.eval hG).P` in every `M[G]`. -/
private theorem twoStep_canonical_QP_name (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (Q : ForcedPosetData M P) {θ N : ZFSet.{u}} (hθM : θ ∈ M.carrier)
    (hθReg : IsRegularCardinalIn M.carrier θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (h2PN : twoStepP M P Q ∈ N) :
    ∃ QP_N ∈ M.carrier, IsName P.P QP_N ∧ HasInjectionIn M.carrier QP_N (twoStepP M P Q) ∧
      QP_N ∈ heredCardLtIn M.carrier θ ∧ QP_N ∈ N ∧
      (∀ z, z ∈ QP_N ↔ ∃ a b, ZFSet.pair a b ∈ twoStepP M P Q ∧ z = ZFSet.pair b a) ∧
      (∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G), val G QP_N = (Q.eval hG).P) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have h2PH : twoStepP M P Q ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 h2PN
  let QP_N := ZFSet.sep (fun pr => ∃ a b, ZFSet.pair a b ∈ twoStepP M P Q ∧ pr = ZFSet.pair b a)
    (ZFSet.prod Q.B P.P)
  have hQP_NM : QP_N ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a b, ZFSet.pair a b ∈ ρ 1 ∧ ρ 0 = ZFSet.pair b a) :=
      PureDelta0.bex_pair_mem 1 (PureDelta0.isPair 0 1 2)
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [twoStepP M P Q] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ twoStepP_mem M P Q)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.prod_mem Q.B_mem P.P_mem)
  have hQP_NMem : ∀ z, z ∈ QP_N ↔ ∃ a b, ZFSet.pair a b ∈ twoStepP M P Q ∧ z = ZFSet.pair b a :=
    fun z => by
      unfold QP_N; rw [ZFSet.mem_sep]
      constructor
      · exact fun h => h.2
      · rintro ⟨a, b, hab, rfl⟩
        obtain ⟨haP, hbB, _⟩ := mem_twoStepP.mp hab
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨hbB, haP⟩, a, b, hab, rfl⟩
  have hQP_NName : IsName P.P QP_N := isName_iff.mpr fun z hz => by
    obtain ⟨a, b, hab, rfl⟩ := (hQP_NMem z).mp hz
    obtain ⟨haP, hbB, _⟩ := mem_twoStepP.mp hab
    exact ⟨b, a, rfl, haP, Q.B_names b hbB⟩
  have hQP_NInj2 : HasInjectionIn M.carrier QP_N (twoStepP M P Q) := by
    let sw := ZFSet.sep (fun pr => ∃ a b, ZFSet.pair a b ∈ twoStepP M P Q ∧
        pr = ZFSet.pair (ZFSet.pair b a) (ZFSet.pair a b)) (ZFSet.prod QP_N (twoStepP M P Q))
    have hswM : sw ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ a b, ZFSet.pair a b ∈ ρ 1 ∧
            ∃ u v, ρ 0 = ZFSet.pair u v ∧ u = ZFSet.pair b a ∧ v = ZFSet.pair a b) :=
        PureDelta0.bex_pair_mem 1 (PureDelta0.bex_pair 2
          ((PureDelta0.isPair 2 3 1).and (PureDelta0.isPair 3 2 0)))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [twoStepP M P Q] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ twoStepP_mem M P Q)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
        exact exists_congr fun a => exists_congr fun b => and_congr_right fun _ =>
          ⟨fun ⟨u, v, hp, hu, hv⟩ => by rw [hp, hu, hv],
           fun hp => ⟨ZFSet.pair b a, ZFSet.pair a b, hp, rfl, rfl⟩⟩)
        (TransitiveModel.prod_mem hQP_NM (twoStepP_mem M P Q))
    refine ⟨sw, hswM, ⟨ZFSet.sep_subset, fun z hz => ?_⟩, fun z₁ _ z₂ _ y _ h1 h2 => ?_⟩
    · obtain ⟨a, b, hab, rfl⟩ := (hQP_NMem z).mp hz
      refine ⟨ZFSet.pair a b, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hab⟩,
        a, b, hab, rfl⟩, fun y hy => ?_⟩
      obtain ⟨_, a', b', _, hp⟩ := ZFSet.mem_sep.mp hy
      obtain ⟨hp1, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1; rfl
    · obtain ⟨_, a₁, b₁, _, hp1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, a₂, b₂, _, hp2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, hp1'⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, hp2'⟩ := ZFSet.pair_inj.mp hp2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hp1'.symm.trans hp2'); rfl
  have hQP_NH : QP_N ∈ heredCardLtIn M.carrier θ := by
    obtain ⟨κ, hκθ, h2Inj⟩ := exists_mem_hasInjectionIn_of_mem_heredCardLtIn hθM hθReg.1 h2PH
    refine mem_heredCardLtIn_of_subset hθM hθReg hWθ hQP_NM (fun z hz => ?_)
      ⟨κ, hκθ, hasInjectionIn_trans hQP_NM (twoStepP_mem M P Q) (hTrans hθM hκθ) hQP_NInj2 h2Inj⟩
    obtain ⟨a, b, hab, rfl⟩ := (hQP_NMem z).mp hz
    have habH := hHTrans _ h2PH hab
    exact pair_mem_heredCardLtIn hθM hθReg hWθ
      (hHTrans _ (hHTrans _ habH (ZFSet.mem_pair.mpr (Or.inr rfl)))
        (ZFSet.mem_pair.mpr (Or.inr rfl)))
      (hHTrans _ (hHTrans _ habH (ZFSet.mem_pair.mpr (Or.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl))
  have hQP_NN : QP_N ∈ N := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ z ∈ ρ 0, ∃ a b, ZFSet.pair a b ∈ ρ 1 ∧ z = ZFSet.pair b a) ∧
        (∀ u ∈ ρ 1, ∀ a b, u = ZFSet.pair a b → ZFSet.pair b a ∈ ρ 0)) :=
      (PureDelta0.ball 0 (PureDelta0.bex_pair_mem 2 (PureDelta0.isPair 0 1 2))).and
        (PureDelta0.ball 1 (PureDelta0.ball_pair 0 (PureDelta0.pair_mem 0 1 3)))
    obtain ⟨φSw, _, hφSw⟩ := hRaw
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φSw) (ρ := fun _ => twoStepP M P Q)
      (fun _ => h2PN) hQP_NH fun x hxH => ?_
    rw [hφSw { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by cases i <;> [exact hxH; exact h2PH])]
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z => by
        rw [hQP_NMem]; exact ⟨h1 z, fun ⟨a, b, hab, hz⟩ => hz ▸ h2 _ hab a b rfl⟩,
      fun h => h ▸ ⟨fun z hz => (hQP_NMem z).mp hz,
        fun u hu a b hab => (hQP_NMem _).mpr ⟨a, b, hab ▸ hu, rfl⟩⟩⟩
  refine ⟨QP_N, hQP_NM, hQP_NName, hQP_NInj2, hQP_NH, hQP_NN, hQP_NMem, fun G hG => ?_⟩
  ext y; rw [mem_val, Q.eval_P hG]
  constructor
  · rintro ⟨b, a, hba, haG, rfl⟩
    obtain ⟨a', b', hab, hp⟩ := (hQP_NMem _).mp hba
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨_, hbB, hMem⟩ := mem_twoStepP.mp hab
    exact (truth_mem hG (hTrans Q.B_mem hbB) Q.Q_P_mem (Q.B_names b hbB) Q.Q_P_name).mpr
      ⟨a, haG, hMem⟩
  · intro hyP
    have hyMG : y ∈ (M.extend P hG).carrier :=
      (M.extend P hG).model.trans ⟨Q.qP, Q.Q_P_mem, Q.Q_P_name, rfl⟩ hyP
    obtain ⟨σ, hσM, hσN, hσVal⟩ := hyMG
    obtain ⟨a, haG, haMem⟩ := (truth_mem hG hσM Q.Q_P_mem hσN Q.Q_P_name).mp (hσVal.symm ▸ hyP)
    obtain ⟨b, hbB, haEq⟩ := Q.B_full a (hG.subset haG) σ hσM hσN haMem
    have hbM := hTrans Q.B_mem hbB
    have hab2 : ZFSet.pair a b ∈ twoStepP M P Q := by
      refine mem_twoStepP.mpr ⟨hG.subset haG, hbB, ?_⟩
      rw [forcesMem_iff_forall_generic M P (hG.subset haG) hbM Q.Q_P_mem
        (Q.B_names b hbB) Q.Q_P_name]
      intro K hK haK
      rw [(truth_eq hK hbM hσM (Q.B_names b hbB) hσN).mpr ⟨a, haK, haEq⟩]
      exact (truth_mem hK hσM Q.Q_P_mem hσN Q.Q_P_name).mpr ⟨a, haK, haMem⟩
    exact ⟨b, a, (hQP_NMem _).mpr ⟨a, b, hab2, rfl⟩, haG,
      ((truth_eq hG hbM hσM (Q.B_names b hbB) hσN).mpr ⟨a, haG, haEq⟩).trans hσVal⟩

/-- Helper: definability of the map `((a₁, b₁), (a₂, b₂)) ↦ (opairName uTop b₁ b₂, a₁)`. -/
private theorem definable2_twoStep_qleMap {M : Set ZFSet.{u}} [TransitiveModel M]
    {uTop : ZFSet.{u}} (huTopM : uTop ∈ M) :
    Definable2 M (fun u z =>
      ∃ a₁ b₁ a₂ b₂, u = ZFSet.pair (ZFSet.pair a₁ b₁) (ZFSet.pair a₂ b₂) ∧
        z = ZFSet.pair (opairName uTop b₁ b₂) a₁) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hOpU := definable3_opairName (M := M) huTopM
  have hEx : DefinablePred M (fun ρ =>
      ∃ x₁ ∈ M, ∃ x₂ ∈ M, ρ 0 = ZFSet.pair x₁ x₂ ∧
      ∃ a₁ ∈ M, ∃ b₁ ∈ M, x₁ = ZFSet.pair a₁ b₁ ∧
      ∃ a₂ ∈ M, ∃ b₂ ∈ M, x₂ = ZFSet.pair a₂ b₂ ∧
      ∃ op ∈ M, op = opairName uTop b₁ b₂ ∧ ρ 1 = ZFSet.pair op a₁) :=
    DefinablePred.ex (DefinablePred.ex
      ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
        (DefinablePred.ex (DefinablePred.ex
          ((Delta0Pred.isPair hTrans hNe 1 0 3).toDefinable.and
            (DefinablePred.ex (DefinablePred.ex
              ((Delta0Pred.isPair hTrans hNe 1 0 4).toDefinable.and
                (DefinablePred.ex
                  ((hOpU.reindex (fun | 0 => 3 | 1 => 1 | _ => 0)).and
                    (Delta0Pred.isPair hTrans hNe 0 4 8).toDefinable))))))))))
  refine hEx.of_iff fun ρ hρ => ?_
  constructor
  · rintro ⟨x₁, _, x₂, _, hx0, a₁, _, b₁, _, rfl, a₂, _, b₂, _, rfl, op, _, rfl, hp⟩
    exact ⟨a₁, b₁, a₂, b₂, hx0, hp⟩
  · rintro ⟨a₁, b₁, a₂, b₂, huEq, hzEq⟩
    have h12 : ZFSet.pair a₁ b₁ ∈ M ∧ ZFSet.pair a₂ b₂ ∈ M := by
      have := huEq ▸ hρ 0
      exact ⟨hTrans (hTrans this (ZFSet.mem_pair.mpr (Or.inl rfl))) (ZFSet.mem_singleton.mpr rfl),
        hTrans (hTrans this (ZFSet.mem_pair.mpr (Or.inr rfl))) (ZFSet.mem_pair.mpr (Or.inr rfl))⟩
    have ha₁M := hTrans (hTrans h12.1 (ZFSet.mem_pair.mpr (Or.inl rfl)))
      (ZFSet.mem_singleton.mpr rfl)
    have hb₁M := hTrans (hTrans h12.1 (ZFSet.mem_pair.mpr (Or.inr rfl)))
      (ZFSet.mem_pair.mpr (Or.inr rfl))
    have ha₂M := hTrans (hTrans h12.2 (ZFSet.mem_pair.mpr (Or.inl rfl)))
      (ZFSet.mem_singleton.mpr rfl)
    have hb₂M := hTrans (hTrans h12.2 (ZFSet.mem_pair.mpr (Or.inr rfl)))
      (ZFSet.mem_pair.mpr (Or.inr rfl))
    exact ⟨ZFSet.pair a₁ b₁, h12.1, ZFSet.pair a₂ b₂, h12.2, huEq,
      a₁, ha₁M, b₁, hb₁M, rfl, a₂, ha₂M, b₂, hb₂M, rfl,
      opairName uTop b₁ b₂, opairName_mem huTopM hb₁M hb₂M, rfl, hzEq⟩

/-- Helper: canonical `P`-name `Qle_N ∈ N` evaluating to `(Q.eval hG).le` in every `M[G]`. -/
private theorem twoStep_canonical_Qle_name (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (Q : ForcedPosetData M P) {θ N uTop QP_N : ZFSet.{u}} (hθM : θ ∈ M.carrier)
    (hθReg : IsRegularCardinalIn M.carrier θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (h2LeN : twoStepLe M P Q ∈ N)
    (huTopN : uTop ∈ N) (huTopP : uTop ∈ P.P) (huTopMax : ∀ v ∈ P.P, P.Le v uTop)
    (hQP_NMem : ∀ z, z ∈ QP_N ↔ ∃ a b, ZFSet.pair a b ∈ twoStepP M P Q ∧ z = ZFSet.pair b a)
    (hQP_NVal : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G), val G QP_N = (Q.eval hG).P) :
    ∃ Qle_N ∈ M.carrier, Qle_N ∈ heredCardLtIn M.carrier θ ∧ IsName P.P Qle_N ∧ Qle_N ∈ N ∧
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G), val G Qle_N = (Q.eval hG).le := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have h2LeH : twoStepLe M P Q ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 h2LeN
  have hMapDef := definable2_twoStep_qleMap (M := M.carrier) (hTrans P.P_mem huTopP)
  obtain ⟨Qle_N, hQleM, hQleMem⟩ := TransitiveModel.replacement_of_definable hMapDef
    (twoStepLe_mem M P Q) fun u hu => by
      obtain ⟨_, a₁, ha₁P, b₁, hb₁B, a₂, _, b₂, hb₂B, rfl, _, _, _, _⟩ := ZFSet.mem_sep.mp hu
      refine ⟨ZFSet.pair (opairName uTop b₁ b₂) a₁,
        ⟨TransitiveModel.pair_mem (opairName_mem (hTrans P.P_mem huTopP)
          (hTrans Q.B_mem hb₁B) (hTrans Q.B_mem hb₂B)) (hTrans P.P_mem ha₁P),
          a₁, b₁, a₂, b₂, rfl, rfl⟩, fun z ⟨_, a₁', b₁', a₂', b₂', hEq, hz⟩ => ?_⟩
      obtain ⟨hp1, hp2⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2; exact hz
  have hQleIff : ∀ z, z ∈ Qle_N ↔ ∃ a₁ b₁ a₂ b₂,
      ZFSet.pair (ZFSet.pair a₁ b₁) (ZFSet.pair a₂ b₂) ∈ twoStepLe M P Q ∧
      z = ZFSet.pair (opairName uTop b₁ b₂) a₁ := fun z => by
    rw [hQleMem]
    constructor
    · rintro ⟨_, u, hu, a₁, b₁, a₂, b₂, rfl, hz⟩; exact ⟨a₁, b₁, a₂, b₂, hu, hz⟩
    · rintro ⟨a₁, b₁, a₂, b₂, hu, rfl⟩
      obtain ⟨_, _, ha₁P, _, hb₁B, _, _, _, hb₂B, hEq, _, _, _, _⟩ := ZFSet.mem_sep.mp hu
      obtain ⟨hp1, hp2⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      exact ⟨TransitiveModel.pair_mem (opairName_mem (hTrans P.P_mem huTopP)
        (hTrans Q.B_mem hb₁B) (hTrans Q.B_mem hb₂B)) (hTrans P.P_mem ha₁P),
        _, hu, a₁, b₁, a₂, b₂, rfl, rfl⟩
  have hQleH : Qle_N ∈ heredCardLtIn M.carrier θ := by
    have huTopH := hEl.2.2.1 huTopN
    have hSubH : Qle_N ⊆ heredCardLtIn M.carrier θ := fun z hz => by
      obtain ⟨a₁, b₁, a₂, b₂, hu, rfl⟩ := (hQleIff z).mp hz
      have huH := hHTrans _ h2LeH hu
      have h1H := hHTrans _ (hHTrans _ huH (ZFSet.mem_pair.mpr (Or.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl)
      have h2H := hHTrans _ (hHTrans _ huH (ZFSet.mem_pair.mpr (Or.inr rfl)))
        (ZFSet.mem_pair.mpr (Or.inr rfl))
      have ha₁H := hHTrans _ (hHTrans _ h1H (ZFSet.mem_pair.mpr (Or.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl)
      have hb₁H := hHTrans _ (hHTrans _ h1H (ZFSet.mem_pair.mpr (Or.inr rfl)))
        (ZFSet.mem_pair.mpr (Or.inr rfl))
      have hb₂H := hHTrans _ (hHTrans _ h2H (ZFSet.mem_pair.mpr (Or.inr rfl)))
        (ZFSet.mem_pair.mpr (Or.inr rfl))
      have hopH : opairName uTop b₁ b₂ ∈ heredCardLtIn M.carrier θ :=
        upair_mem_heredCardLtIn hθM hθReg hWθ
          (pair_mem_heredCardLtIn hθM hθReg hWθ
            (upair_mem_heredCardLtIn hθM hθReg hWθ
              (pair_mem_heredCardLtIn hθM hθReg hWθ hb₁H huTopH)
              (pair_mem_heredCardLtIn hθM hθReg hWθ hb₁H huTopH)) huTopH)
          (pair_mem_heredCardLtIn hθM hθReg hWθ
            (upair_mem_heredCardLtIn hθM hθReg hWθ
              (pair_mem_heredCardLtIn hθM hθReg hWθ hb₁H huTopH)
              (pair_mem_heredCardLtIn hθM hθReg hWθ hb₂H huTopH)) huTopH)
      exact pair_mem_heredCardLtIn hθM hθReg hWθ hopH ha₁H
    obtain ⟨κ, hκθ, hLeInj⟩ := exists_mem_hasInjectionIn_of_mem_heredCardLtIn hθM hθReg.1 h2LeH
    let mp := ZFSet.sep (fun pr => ∃ u ∈ twoStepLe M P Q, ∃ z ∈ Qle_N, pr = ZFSet.pair u z ∧
        ∃ a₁ b₁ a₂ b₂, u = ZFSet.pair (ZFSet.pair a₁ b₁) (ZFSet.pair a₂ b₂) ∧
          z = ZFSet.pair (opairName uTop b₁ b₂) a₁) (ZFSet.prod (twoStepLe M P Q) Qle_N)
    have hmpM : mp ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((DefinablePred.bex_const hTrans (twoStepLe_mem M P Q)
        (DefinablePred.bex_const hTrans hQleM
          ((Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).toDefinable.and
            (hMapDef.reindex (fun | 0 => 1 | _ => 0))))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ])
      (TransitiveModel.prod_mem (twoStepLe_mem M P Q) hQleM)
    have hSurj : HasSurjectionIn M.carrier (twoStepLe M P Q) Qle_N := by
      refine ⟨mp, hmpM, ⟨ZFSet.sep_subset, fun u hu => ?_⟩, fun z hz => ?_⟩
      · obtain ⟨_, a₁, _, b₁, _, a₂, _, b₂, _, rfl, _, _, _, _⟩ := ZFSet.mem_sep.mp hu
        have hzIn : ZFSet.pair (opairName uTop b₁ b₂) a₁ ∈ Qle_N :=
          (hQleIff _).mpr ⟨a₁, b₁, a₂, b₂, hu, rfl⟩
        refine ⟨ZFSet.pair (opairName uTop b₁ b₂) a₁, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hzIn⟩, _, hu, _, hzIn, rfl, a₁, b₁, a₂, b₂, rfl, rfl⟩,
          fun z' hz' => ?_⟩
        obtain ⟨_, _, _, _, _, hp, a₁', b₁', a₂', b₂', huEq, hzEq⟩ := ZFSet.mem_sep.mp hz'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨hp1, hp2⟩ := ZFSet.pair_inj.mp huEq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2; exact hzEq
      · obtain ⟨a₁, b₁, a₂, b₂, hu, rfl⟩ := (hQleIff z).mp hz
        exact ⟨_, hu, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hz⟩,
          _, hu, _, hz, rfl, a₁, b₁, a₂, b₂, rfl, rfl⟩⟩
    exact mem_heredCardLtIn_of_subset hθM hθReg hWθ hQleM hSubH
      ⟨κ, hκθ, hasInjectionIn_trans hQleM (twoStepLe_mem M P Q) (hTrans hθM hκθ)
        (hasInjectionIn_of_hasSurjectionIn hQleM (twoStepLe_mem M P Q) hSurj) hLeInj⟩
  have hQleName : IsName P.P Qle_N := isName_iff.mpr fun z hz => by
    obtain ⟨a₁, b₁, a₂, b₂, hu, rfl⟩ := (hQleIff z).mp hz
    obtain ⟨_, _, ha₁P, _, hb₁B, _, _, _, hb₂B, hEq, _, _, _, _⟩ := ZFSet.mem_sep.mp hu
    obtain ⟨hp1, hp2⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    exact ⟨opairName uTop b₁ b₂, a₁, rfl, ha₁P,
      isName_opairName huTopP (Q.B_names b₁ hb₁B) (Q.B_names b₂ hb₂B)⟩
  have hQleN : Qle_N ∈ N := by
    have hRaw1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ z ∈ ρ 0, ∃ u ∈ ρ 1, ∃ x₁ x₂, u = ZFSet.pair x₁ x₂ ∧
          ∃ a₁ b₁, x₁ = ZFSet.pair a₁ b₁ ∧ ∃ a₂ b₂, x₂ = ZFSet.pair a₂ b₂ ∧
          ∃ op a, z = ZFSet.pair op a ∧ a = a₁ ∧ op = opairName (ρ 2) b₁ b₂) :=
      PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.bex_pair 0
        (PureDelta0.bex_pair 1 (PureDelta0.bex_pair 2
          (PureDelta0.bex_pair 7 ((PureDelta0.eq 0 5).and
            (pureDelta0_isOpairName 12 4 2 1)))))))
    have hRaw2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ u ∈ ρ 1, ∀ x₁ x₂, u = ZFSet.pair x₁ x₂ →
          ∀ a₁ b₁, x₁ = ZFSet.pair a₁ b₁ → ∀ a₂ b₂, x₂ = ZFSet.pair a₂ b₂ →
          ∃ z ∈ ρ 0, ∃ op a, z = ZFSet.pair op a ∧ a = a₁ ∧ op = opairName (ρ 2) b₁ b₂) :=
      PureDelta0.ball 1 (PureDelta0.ball_pair 0 (PureDelta0.ball_pair 1 (PureDelta0.ball_pair 2
        (PureDelta0.bex 7 (PureDelta0.bex_pair 0 ((PureDelta0.eq 0 6).and
          (pureDelta0_isOpairName 12 5 3 1)))))))
    obtain ⟨φQ, _, hφQ⟩ := hRaw1.and hRaw2
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φQ)
      (ρ := fun | 0 => twoStepLe M P Q | _ => uTop)
      (fun i => by cases i <;> [exact h2LeN; exact huTopN]) hQleH fun x hxH => ?_
    rw [hφQ { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by rcases i with _ | _ | _ <;> [exact hxH; exact h2LeH; exact hEl.2.2.1 huTopN])]
    simp only [envCons_zero, envCons_succ]
    constructor
    · rintro ⟨h1, h2⟩; ext z; rw [hQleIff]
      constructor
      · intro hz
        obtain ⟨u, hu, x₁, x₂, rfl, a₁, b₁, rfl, a₂, b₂, rfl, op, a, rfl, haEq, rfl⟩ := h1 z hz
        exact ⟨a₁, b₁, a₂, b₂, hu, haEq ▸ rfl⟩
      · rintro ⟨a₁, b₁, a₂, b₂, hu, rfl⟩
        obtain ⟨z', hz', op, a, rfl, rfl, rfl⟩ := h2 _ hu _ _ rfl a₁ b₁ rfl a₂ b₂ rfl
        exact hz'
    · rintro rfl
      refine ⟨fun z hz => ?_, fun u hu x₁ x₂ h1 a₁ b₁ h2 a₂ b₂ h3 => ?_⟩
      · obtain ⟨a₁, b₁, a₂, b₂, hu, rfl⟩ := (hQleIff z).mp hz
        exact ⟨_, hu, _, _, rfl, a₁, b₁, rfl, a₂, b₂, rfl,
          opairName uTop b₁ b₂, a₁, rfl, rfl, rfl⟩
      · subst h1; subst h2; subst h3
        exact ⟨_, (hQleIff _).mpr ⟨a₁, b₁, a₂, b₂, hu, rfl⟩,
          opairName uTop b₁ b₂, a₁, rfl, rfl, rfl⟩
  refine ⟨Qle_N, hQleM, hQleH, hQleName, hQleN, fun G hG => ?_⟩
  have huTopG : uTop ∈ G := hG.upward hG.one_mem huTopP (huTopMax P.one P.one_mem_P)
  ext z; rw [mem_val]
  constructor
  · rintro ⟨op, a₁, hop, ha₁G, rfl⟩
    obtain ⟨a₁', b₁, a₂, b₂, hu, hp⟩ := (hQleIff _).mp hop
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rw [val_opairName huTopG, Q.eval_le hG]
    obtain ⟨_, _, hle, hQleF⟩ := twoStepPoset_le_iff.mp hu
    obtain ⟨_, hb₁B, _⟩ := mem_twoStepP.mp (twoStepPoset_le_iff.mp hu).1
    obtain ⟨_, hb₂B, _⟩ := mem_twoStepP.mp (twoStepPoset_le_iff.mp hu).2.1
    rw [← val_opairName hG.one_mem]
    exact (truth_mem hG (opairName_mem P.one_mem (hTrans Q.B_mem hb₁B) (hTrans Q.B_mem hb₂B))
      Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names b₁ hb₁B) (Q.B_names b₂ hb₂B))
      Q.Q_le_name).mpr ⟨a₁, ha₁G, hQleF⟩
  · intro hz
    obtain ⟨y₁, hy₁P, y₂, hy₂P, rfl⟩ := ZFSet.mem_prod.mp ((Q.eval hG).le_subset hz)
    obtain ⟨b₁, a₁, hba₁, ha₁G, hy₁Eq⟩ := mem_val.mp (hQP_NVal G hG ▸ hy₁P)
    obtain ⟨a₁', b₁', hab₁, hp₁⟩ := (hQP_NMem _).mp hba₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₁
    obtain ⟨b₂, a₂, hba₂, ha₂G, hy₂Eq⟩ := mem_val.mp (hQP_NVal G hG ▸ hy₂P)
    obtain ⟨a₂', b₂', hab₂, hp₂⟩ := (hQP_NMem _).mp hba₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂
    obtain ⟨_, hb₁B, hMem₁⟩ := mem_twoStepP.mp hab₁
    obtain ⟨_, hb₂B, hMem₂⟩ := mem_twoStepP.mp hab₂
    have hValLe : val G (opairName P.one b₁ b₂) ∈ val G Q.qLe := by
      rw [val_opairName hG.one_mem, hy₁Eq, hy₂Eq, ← Q.eval_le hG]; exact hz
    obtain ⟨a₃, ha₃G, ha₃Le⟩ := (truth_mem hG
      (opairName_mem P.one_mem (hTrans Q.B_mem hb₁B) (hTrans Q.B_mem hb₂B)) Q.Q_le_mem
      (isName_opairName P.one_mem_P (Q.B_names b₁ hb₁B) (Q.B_names b₂ hb₂B))
      Q.Q_le_name).mp hValLe
    obtain ⟨a₄, ha₄G, ha₄1, ha₄2⟩ := hG.directed ha₁G ha₂G
    obtain ⟨a, haG, ha4, ha3⟩ := hG.directed ha₄G ha₃G
    have haP := hG.subset haG
    have hab1' : ZFSet.pair a b₁ ∈ twoStepP M P Q :=
      mem_twoStepP.mpr ⟨haP, hb₁B, hMem₁.mono (ha4.trans ha₄1)⟩
    have hab2' : ZFSet.pair a b₂ ∈ twoStepP M P Q :=
      mem_twoStepP.mpr ⟨haP, hb₂B, hMem₂.mono (ha4.trans ha₄2)⟩
    have huLe : ZFSet.pair (ZFSet.pair a b₁) (ZFSet.pair a b₂) ∈ twoStepLe M P Q :=
      twoStepPoset_le_iff.mpr ⟨hab1', hab2', P.le_refl a haP, ha₃Le.mono ha3⟩
    exact ⟨opairName uTop b₁ b₂, a, (hQleIff _).mpr ⟨a, b₁, a, b₂, huLe, rfl⟩, haG,
      by rw [val_opairName huTopG, hy₁Eq, hy₂Eq]⟩

/-- Helper: `𝒫^{M[G]}((Q.eval hG).P) ∈ H(θ)^{M[G]}` whenever `𝒫^M(twoStepP M P Q) ∈ H(θ)^M`. -/
private theorem twoStep_powerset_Q_mem_heredCardLtIn (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (Q : ForcedPosetData M P) {θ QP_N : ZFSet.{u}} (hθM : θ ∈ M.carrier)
    (hθReg : IsRegularCardinalIn M.carrier θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hPowH : TransitiveModel.powersetIn M.carrier (twoStepP M P Q) ∈ heredCardLtIn M.carrier θ)
    (hQP_NM : QP_N ∈ M.carrier) (hQP_NName : IsName P.P QP_N)
    (hQP_NInj2 : HasInjectionIn M.carrier QP_N (twoStepP M P Q))
    (hQP_NMem : ∀ z, z ∈ QP_N ↔ ∃ a b, ZFSet.pair a b ∈ twoStepP M P Q ∧ z = ZFSet.pair b a)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hθRegG : IsRegularCardinalIn (M.extend P hG).carrier θ)
    (hQPHG : (Q.eval hG).P ∈ heredCardLtIn (M.extend P hG).carrier θ)
    (hQP_NVal : val G QP_N = (Q.eval hG).P) :
    TransitiveModel.powersetIn (M.extend P hG).carrier (Q.eval hG).P ∈
      heredCardLtIn (M.extend P hG).carrier θ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  let MG := (M.extend P hG).carrier
  have : TransitiveModel MG := (M.extend P hG).model
  have hθMG : θ ∈ MG := subset_genericExtension P hG.one_mem hθM
  have hPowQPM : TransitiveModel.powersetIn M.carrier QP_N ∈ M.carrier :=
    TransitiveModel.powersetIn_mem hQP_NM
  have hPowQPMG : TransitiveModel.powersetIn M.carrier QP_N ∈ MG :=
    subset_genericExtension P hG.one_mem hPowQPM
  have hPowQMG : TransitiveModel.powersetIn MG (Q.eval hG).P ∈ MG :=
    TransitiveModel.powersetIn_mem (Q.eval hG).P_mem
  obtain ⟨E, hEM, hEName, hEVal⟩ := exists_evalGraph_name P hPowQPM
  have hEgMG : val G E ∈ MG := ⟨E, hEM, hEName, rfl⟩
  have hSubH : TransitiveModel.powersetIn MG (Q.eval hG).P ⊆ heredCardLtIn MG θ := fun X hX =>
    subset_mem_heredCardLtIn_of_mem hθMG hθRegG.1
      ((TransitiveModel.mem_powersetIn (Q.eval hG).P_mem).mp hX).1
      hQPHG ((TransitiveModel.mem_powersetIn (Q.eval hG).P_mem).mp hX).2
  let F := ZFSet.sep (fun pr => ∃ S ∈ TransitiveModel.powersetIn M.carrier QP_N,
      ∃ X ∈ TransitiveModel.powersetIn MG (Q.eval hG).P,
        pr = ZFSet.pair S X ∧ pr ∈ val G E)
    (ZFSet.prod (TransitiveModel.powersetIn M.carrier QP_N)
      (TransitiveModel.powersetIn MG (Q.eval hG).P))
  have hFMG : F ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ S ∈ ρ 1, ∃ X ∈ ρ 2, ρ 0 = ZFSet.pair S X ∧ ρ 0 ∈ ρ 3) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 2 5)))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [TransitiveModel.powersetIn M.carrier QP_N,
       TransitiveModel.powersetIn MG (Q.eval hG).P, val G E] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hPowQPMG hPowQMG)
  have hSurj : HasSurjectionIn MG (dom F) (TransitiveModel.powersetIn MG (Q.eval hG).P) := by
    refine ⟨F, hFMG, ⟨fun pr hpr => ?_, fun S hS => ?_⟩, fun X hX => ?_⟩
    · obtain ⟨_, S, _, X, hX, rfl, _⟩ := ZFSet.mem_sep.mp hpr
      exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨X, hpr⟩, hX⟩
    · obtain ⟨X, hSX⟩ := mem_dom.mp hS
      refine ⟨X, hSX, fun X' hSX' => ?_⟩
      obtain ⟨_, _, _, _, _, _, hE1⟩ := ZFSet.mem_sep.mp hSX
      obtain ⟨_, _, _, _, _, _, hE2⟩ := ZFSet.mem_sep.mp hSX'
      obtain ⟨S₁, _, _, hp1⟩ := (hEVal hG.one_mem _).mp hE1
      obtain ⟨S₂, _, _, hp2⟩ := (hEVal hG.one_mem _).mp hE2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2; rfl
    · obtain ⟨hXMG, hXSub⟩ := (TransitiveModel.mem_powersetIn (Q.eval hG).P_mem).mp hX
      obtain ⟨Xdot, hXdotM, hXdotName, hXdotVal⟩ := hXMG
      let S := ZFSet.sep (fun pr => ∃ b a, pr = ZFSet.pair b a ∧ ForcesMem P a b Xdot) QP_N
      have hSM : S ∈ M.carrier := by
        have hFM := definable3_forcesMem P
        have hFMX : Definable2 M.carrier (fun a b => ForcesMem P a b Xdot) :=
          ((hFM.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hXdotM).of_iff fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
        have hP : Definable1 M.carrier (fun pr => ∃ b ∈ M.carrier, ∃ a ∈ M.carrier,
            pr = ZFSet.pair b a ∧ ForcesMem P a b Xdot) :=
          (DefinablePred.ex (DefinablePred.ex
            ((Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).toDefinable.and
              (hFMX.reindex (fun | 0 => 0 | _ => 1))))).of_iff fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
        have hP' : Definable1 M.carrier (fun pr =>
            ∃ b a, pr = ZFSet.pair b a ∧ ForcesMem P a b Xdot) :=
          hP.of_iff fun ρ hρ =>
            ⟨fun ⟨b, _, a, _, hp, hF⟩ => ⟨b, a, hp, hF⟩,
             fun ⟨b, a, hp, hF⟩ => ⟨b, hTrans (hTrans (hp ▸ hρ 0)
               (ZFSet.mem_pair.mpr (Or.inl rfl))) (ZFSet.mem_singleton.mpr rfl),
               a, hTrans (hTrans (hp ▸ hρ 0) (ZFSet.mem_pair.mpr (Or.inr rfl)))
                 (ZFSet.mem_pair.mpr (Or.inr rfl)), hp, hF⟩⟩
        exact TransitiveModel.sep_mem_of_definable hP' hQP_NM
      have hSInPow : S ∈ TransitiveModel.powersetIn M.carrier QP_N :=
        (TransitiveModel.mem_powersetIn hQP_NM).mpr ⟨hSM, ZFSet.sep_subset⟩
      have hSName : IsName P.P S := isName_iff.mpr fun z hz =>
        isName_iff.mp hQP_NName z (ZFSet.sep_subset hz)
      have hSVal : val G S = X := by
        ext y; rw [mem_val]
        constructor
        · rintro ⟨b, a, hbaS, haG, rfl⟩
          obtain ⟨hbaQ, b', a', hp, hFM⟩ := ZFSet.mem_sep.mp hbaS
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          obtain ⟨_, _, hab2, hp2⟩ := (hQP_NMem _).mp hbaQ
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
          have hbB := (mem_twoStepP.mp hab2).2.1
          rw [← hXdotVal]
          exact (truth_mem hG (hTrans Q.B_mem hbB) hXdotM (Q.B_names b hbB) hXdotName).mpr
            ⟨a, haG, hFM⟩
        · intro hyX
          obtain ⟨b, a₁, hba₁, ha₁G, hyEq⟩ := mem_val.mp (hQP_NVal ▸ hXSub hyX)
          obtain ⟨_, _, hab₁, hp₁⟩ := (hQP_NMem _).mp hba₁
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₁
          have hbB := (mem_twoStepP.mp hab₁).2.1
          obtain ⟨a₂, ha₂G, ha₂FM⟩ := (truth_mem hG (hTrans Q.B_mem hbB) hXdotM
            (Q.B_names b hbB) hXdotName).mp (by rw [hyEq, hXdotVal]; exact hyX)
          obtain ⟨a, haG, ha1, ha2⟩ := hG.directed ha₁G ha₂G
          have hab : ZFSet.pair a b ∈ twoStepP M P Q :=
            mem_twoStepP.mpr ⟨hG.subset haG, hbB, (mem_twoStepP.mp hab₁).2.2.mono ha1⟩
          exact ⟨b, a, ZFSet.mem_sep.mpr ⟨(hQP_NMem _).mpr ⟨a, b, hab, rfl⟩,
            b, a, rfl, ha₂FM.mono ha2⟩, haG, hyEq⟩
      have hSXF : ZFSet.pair S X ∈ F := ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hSInPow, hX⟩, S, hSInPow, X, hX, rfl,
          (hEVal hG.one_mem _).mpr ⟨S, hSInPow, hSName, hSVal ▸ rfl⟩⟩
      exact ⟨S, mem_dom.mpr ⟨X, hSXF⟩, hSXF⟩
  obtain ⟨κ, hκθ, hPow2Inj⟩ := exists_mem_hasInjectionIn_of_mem_heredCardLtIn hθM hθReg.1 hPowH
  have hPowQPInj : HasInjectionIn M.carrier (TransitiveModel.powersetIn M.carrier QP_N) κ :=
    hasInjectionIn_trans hPowQPM (TransitiveModel.powersetIn_mem (twoStepP_mem M P Q))
      (hTrans hθM hκθ) (hasInjectionIn_powersetIn_of_hasInjectionIn hQP_NM (twoStepP_mem M P Q)
        hQP_NInj2) hPow2Inj
  have hDomSub : dom F ⊆ TransitiveModel.powersetIn M.carrier QP_N := fun S hS => by
    obtain ⟨X, hSX⟩ := mem_dom.mp hS
    exact (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hSX).1).1
  exact mem_heredCardLtIn_of_subset hθMG hθRegG hWθ hPowQMG hSubH
    ⟨κ, hκθ, hasInjectionIn_trans hPowQMG (dom_mem hFMG)
      (subset_genericExtension P hG.one_mem (hTrans hθM hκθ))
      (hasInjectionIn_of_hasSurjectionIn hPowQMG (dom_mem hFMG) hSurj)
      (hasInjectionIn_trans (dom_mem hFMG) hPowQPMG
        (subset_genericExtension P hG.one_mem (hTrans hθM hκθ))
        (hasInjectionIn_of_subset (dom_mem hFMG) hDomSub)
        (let ⟨f, hfM, hfI⟩ := hPowQPInj; ⟨f, subset_genericExtension P hG.one_mem hfM, hfI⟩))⟩

/-- Helper: definability of the predicate used for mixing a generic second coordinate. -/
private theorem definable2_twoStep_coordPred (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (Q : ForcedPosetData M P) {φNG : ZFFormula} {N_dot τ₀ : ZFSet.{u}}
    (hN_dotM : N_dot ∈ M.carrier) (hτ₀M : τ₀ ∈ M.carrier) :
    Definable2 M.carrier (fun r σ =>
      ForcesMem P r σ Q.qP ∧
      ForcesMem P r (opairName P.one σ τ₀) Q.qLe ∧
      Forces P φNG r (fun | 0 => Q.qP | 1 => Q.qLe | 2 => N_dot | _ => σ)) := by
  have : TransitiveModel M.carrier := M.model
  have hFM := definable3_forcesMem P
  have hFM1 : Definable2 M.carrier (fun r σ => ForcesMem P r σ Q.qP) :=
    ((hFM.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec Q.Q_P_mem).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hOp := definable3_opairName (M := M.carrier) P.one_mem
  have hFMle : Definable2 M.carrier (fun r op => ForcesMem P r op Q.qLe) :=
    ((hFM.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec Q.Q_le_mem).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hFM2 : Definable2 M.carrier (fun r σ => ForcesMem P r (opairName P.one σ τ₀) Q.qLe) := by
    have hOpT : DefinablePred M.carrier (fun ρ => ρ 0 = opairName P.one (ρ 2) τ₀) :=
      ((hOp.reindex (fun | 0 => 3 | 1 => 0 | _ => 1)).spec hτ₀M).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hEx : DefinablePred M.carrier (fun ρ =>
        ∃ op ∈ M.carrier, op = opairName P.one (ρ 1) τ₀ ∧ ForcesMem P (ρ 0) op Q.qLe) :=
      DefinablePred.ex (hOpT.and (hFMle.reindex (fun | 0 => 1 | _ => 0)))
    exact hEx.of_iff fun ρ hρ =>
      ⟨fun ⟨op, _, hop, hF⟩ => by dsimp only; rw [← hop]; exact hF,
       fun hF => ⟨opairName P.one (ρ 1) τ₀, opairName_mem P.one_mem (hρ 1) hτ₀M, rfl, hF⟩⟩
  have hFNG : Definable2 M.carrier (fun r σ =>
      Forces P φNG r (fun | 0 => Q.qP | 1 => Q.qLe | 2 => N_dot | _ => σ)) := by
    obtain ⟨ψ, ηs, hηs, hψ⟩ := definable_forces P φNG
    let ps : ℕ → ZFSet.{u} := fun | 0 => Q.qP | 1 => Q.qLe | _ => N_dot
    have hpsM : ∀ i, ps i ∈ M.carrier := fun i => by
      rcases i with _ | _ | _ <;> [exact Q.Q_P_mem; exact Q.Q_le_mem; exact hN_dotM]
    refine ⟨ψ.reindex (fun n =>
      if n = 0 then 0
      else if n = 2 then 2 * (2 * 0) + 1
      else if n = 4 then 2 * (2 * 1) + 1
      else if n = 6 then 2 * (2 * 2) + 1
      else if n % 2 = 0 then 2
      else 2 * (2 * (n / 2) + 1) + 1),
      interleave ps ηs, interleave_mem hpsM hηs, fun ζ hζ => ?_⟩
    rw [realize_reindex]
    have hcomp : interleave ζ (interleave ps ηs) ∘ (fun n =>
        if n = 0 then 0
        else if n = 2 then 2 * (2 * 0) + 1
        else if n = 4 then 2 * (2 * 1) + 1
        else if n = 6 then 2 * (2 * 2) + 1
        else if n % 2 = 0 then 2
        else 2 * (2 * (n / 2) + 1) + 1) =
      interleave (envCons (ζ 0) (fun | 0 => Q.qP | 1 => Q.qLe | 2 => N_dot | _ => ζ 1)) ηs := by
      funext n
      rcases Nat.even_or_odd' n with ⟨k, rfl | rfl⟩
      · rcases k with _ | _ | _ | _ | m
        · simp only [mul_zero, zero_add, mul_one, Nat.reduceMul, Nat.reduceAdd,
            Function.comp_apply, interleave, ↓reduceIte, Nat.zero_mod, Nat.zero_div, envCons_zero]
        · simp only [mul_zero, zero_add, mul_one, Nat.reduceMul, Nat.reduceAdd,
            Function.comp_apply, interleave, OfNat.ofNat_ne_zero, ↓reduceIte, Nat.mod_succ,
            one_ne_zero, Nat.reduceDiv, Nat.zero_mod, Nat.zero_div, Nat.mod_self, Order.lt_two_iff,
            zero_le, Nat.div_self, envCons_succ, ps]
        · simp only [mul_zero, zero_add, mul_one, Nat.reduceMul, Nat.reduceAdd,
            Function.comp_apply, interleave, OfNat.ofNat_ne_zero, ↓reduceIte, Nat.reduceEqDiff,
            Nat.reduceMod, one_ne_zero, Nat.reduceDiv, Nat.mod_self, Order.lt_two_iff, zero_le,
            Nat.div_self, envCons_succ, ps]
        · simp only [mul_zero, zero_add, mul_one, Nat.reduceMul, Nat.reduceAdd,
            Function.comp_apply, interleave, OfNat.ofNat_ne_zero, ↓reduceIte, Nat.reduceEqDiff,
            Nat.reduceMod, one_ne_zero, Nat.reduceDiv, envCons_succ, ps]
        · have h1 : 2 * (m + 4) ≠ 0 := by omega
          have h2 : 2 * (m + 4) ≠ 2 := by omega
          have h3 : 2 * (m + 4) ≠ 4 := by omega
          have h4 : 2 * (m + 4) ≠ 6 := by omega
          have h5 : (2 * (m + 4)) % 2 = 0 := by omega
          simp only [mul_zero, zero_add, mul_one, Nat.reduceMul, Nat.reduceAdd,
              Function.comp_apply, interleave, h1, ↓reduceIte, h2, h3, h4, h5, Nat.mod_self,
              Order.lt_two_iff, zero_le, Nat.div_self, ne_eq, OfNat.ofNat_ne_zero,
              not_false_eq_true, mul_div_cancel_left₀, envCons_succ]
      · have h2 : 2 * k + 1 ≠ 2 := by omega
        have h3 : 2 * k + 1 ≠ 4 := by omega
        have h4 : 2 * k + 1 ≠ 6 := by omega
        have h6 : (2 * k + 1) / 2 = k := by omega
        simp only [mul_zero, zero_add, mul_one, Nat.reduceMul, Nat.reduceAdd, Function.comp_apply,
            Nat.add_eq_zero_iff, mul_eq_zero, OfNat.ofNat_ne_zero, false_or, one_ne_zero,
            and_false, ↓reduceIte, h2, h3, h4, Nat.mul_add_mod_self_left, Nat.mod_succ, h6,
            interleave_odd]
    rw [hcomp]
    exact hψ (envCons (ζ 0) (fun | 0 => Q.qP | 1 => Q.qLe | 2 => N_dot | _ => ζ 1))
      (fun i => by
        rcases i with _ | _ | _ | _ | i <;>
          [exact hζ 0; exact Q.Q_P_mem; exact Q.Q_le_mem; exact hN_dotM; exact hζ 1])
  exact (hFM1.and (hFM2.and hFNG)).of_iff fun _ _ => Iff.rfl

/-- **Two-Step Generic Coordinate Existence**: given `(N, P)`-generic `q ∈ P.P` and `τ₀ ∈ Q.B ∩ N`
with `q ⊩ τ₀ ∈ Q_P`, if `Q` is forced to be proper over `P` (below `q`), then there exists
`τ ∈ Q.B` such that `(q, τ) ∈ twoStepP`, `q ⊩ τ ≤ τ₀`, and `q` forces `τ` to be
`(N[G], Q_G)`-generic (and hence `(q, τ)` is `(N, twoStepPoset M P Q)`-generic)! -/
theorem twoStep_exists_generic_coord (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (Q : ForcedPosetData M P)
    {θ N q τ₀ : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (h1θ : aleph1In M.carrier ∈ θ)
    (hPowH : TransitiveModel.powersetIn M.carrier (twoStepP M P Q) ∈ heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (h2PN : twoStepP M P Q ∈ N) (h2LeN : twoStepLe M P Q ∈ N)
    (hPN : P.P ∈ N) (hLeN : P.le ∈ N)
    (hPProp : IsProperIn M.carrier P)
    (hqP : q ∈ P.P) (hqGen : IsNGenericIn M.carrier P N q)
    (hτ₀B : τ₀ ∈ Q.B)
    (hτ₀NG : ∀ (G : Set ZFSet.{u}), IsGeneric P G → q ∈ G →
      val G τ₀ ∈ genericSubmodel P N G)
    (hqτ₀ : ForcesMem P q τ₀ Q.qP)
    (hQProp : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G), q ∈ G →
      IsProperIn (M.extend P hG).carrier (Q.eval hG)) :
    ∃ τ ∈ Q.B, ForcesMem P q τ Q.qP ∧
      ForcesMem P q (opairName P.one τ τ₀) Q.qLe ∧
      (∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G), q ∈ G →
        IsNGenericIn (M.extend P hG).carrier (Q.eval hG) (genericSubmodel P N G) (val G τ)) ∧
      IsNGenericIn M.carrier (twoStepPoset M P Q) N (ZFSet.pair q τ) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  have hPH : P.P ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hPN
  have hLeH : P.le ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hLeN
  have hPowPH := twoStep_powerset_P_mem_heredCardLtIn M P Q hθM hθReg hWθ hPH hPowH
  obtain ⟨uTop, huTopN, huTopP, huTopMax⟩ : ∃ u ∈ N, u ∈ P.P ∧ ∀ v ∈ P.P, P.Le v u := by
    obtain ⟨φTop, _, hφTop⟩ :=
      (PureDelta0.mem 0 1).and (PureDelta0.ball 1 (PureDelta0.pair_mem 0 1 3))
    have hExH : ∃ u ∈ heredCardLtIn M.carrier θ,
        Realize { z | z ∈ heredCardLtIn M.carrier θ } φTop
          (envCons u (fun | 0 => P.P | _ => P.le)) := by
      have hOneH := hHTrans _ hPH P.one_mem_P
      refine ⟨P.one, hOneH, (hφTop _ (fun _ _ hu hv => hHTrans _ hu hv) _
        (fun i => by rcases i with _ | _ | _ <;> [exact hOneH; exact hPH; exact hLeH])).mpr
        ⟨P.one_mem_P, fun v hv => P.le_one v hv⟩⟩
    obtain ⟨u, huN, huR⟩ := elemSubmodel_witness hEl.2.2
      (ρ := fun | 0 => P.P | _ => P.le) (fun i => by cases i <;> [exact hPN; exact hLeN]) hExH
    have huSpec := (hφTop _ (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by rcases i with _ | _ | _ <;>
        [exact hEl.2.2.1 huN; exact hPH; exact hLeH])).mp huR
    exact ⟨u, huN, huSpec.1, huSpec.2⟩
  obtain ⟨QP_N, hQP_NM, hQP_NName, hQP_NInj2, _, hQP_NN, hQP_NMem, hQP_NVal⟩ :=
    twoStep_canonical_QP_name M P Q hθM hθReg hWθ hEl h2PN
  obtain ⟨Qle_N, _, _, hQleName, hQleN, hQleVal⟩ :=
    twoStep_canonical_Qle_name M P Q hθM hθReg hWθ hEl h2LeN huTopN huTopP huTopMax
      hQP_NMem hQP_NVal
  obtain ⟨φNG, _, hφNG⟩ := pureDelta0_isNGeneric
  let N_dot := genericSubmodelName P N
  have hN_dotM : N_dot ∈ M.carrier := genericSubmodelName_mem P hEl.1
  have hN_dotName : IsName P.P N_dot := isName_genericSubmodelName P N
  have hτ₀M : τ₀ ∈ M.carrier := hTrans Q.B_mem hτ₀B
  let Φ (r σ : ZFSet.{u}) : Prop :=
    ForcesMem P r σ Q.qP ∧
    ForcesMem P r (opairName P.one σ τ₀) Q.qLe ∧
    Forces P φNG r (fun | 0 => Q.qP | 1 => Q.qLe | 2 => N_dot | _ => σ)
  have hΦDef : Definable2 M.carrier Φ :=
    definable2_twoStep_coordPred M P Q hN_dotM hτ₀M
  have hΦDense : ∀ r ∈ P.P, P.Le r q → ∃ r' ∈ P.P, P.Le r' r ∧ ∃ σ ∈ Q.B, Φ r' σ := by
    intro r hrP hrq
    obtain ⟨G, hG, hrG⟩ := exists_generic M P hrP
    have hqG : q ∈ G := hG.upward hrG hqP hrq
    let MG := (M.extend P hG).carrier
    have : TransitiveModel MG := (M.extend P hG).model
    have hθMG : θ ∈ MG := subset_genericExtension P hG.one_mem hθM
    have hθRegG := isRegularCardinalIn_of_mem_heredCardLtIn M P hθM hθReg hWθ hPH hG
    have h1θG : aleph1In MG ∈ θ := by
      rw [proper_preserves_aleph1 M P hPProp hG]; exact h1θ
    have hNGEl := elemSubmodel_generic_extension M P hθM hθReg hWθ hPowPH hEl hPN hLeN hqGen hG hqG
    have hQP_in_NG : (Q.eval hG).P ∈ genericSubmodel P N G :=
      (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨QP_N, hQP_NN, hQP_NName, hQP_NVal G hG⟩
    have hQle_in_NG : (Q.eval hG).le ∈ genericSubmodel P N G :=
      (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨Qle_N, hQleN, hQleName, hQleVal G hG⟩
    have hτ₀_in_NG : val G τ₀ ∈ genericSubmodel P N G := hτ₀NG G hG hqG
    have hτ₀_in_QP : val G τ₀ ∈ (Q.eval hG).P := by
      rw [Q.eval_P hG]
      exact (truth_mem hG hτ₀M Q.Q_P_mem (Q.B_names τ₀ hτ₀B) Q.Q_P_name).mpr ⟨q, hqG, hqτ₀⟩
    have hPowQHG := twoStep_powerset_Q_mem_heredCardLtIn M P Q hθM hθReg hWθ hPowH
      hQP_NM hQP_NName hQP_NInj2 hQP_NMem hG hθRegG (hNGEl.2.2.1 hQP_in_NG) (hQP_NVal G hG)
    -- Apply properness of `Q.eval hG` in `MG`!
    obtain ⟨y, hyP, hyLe, hyGen⟩ :=
      hQProp G hG hqG θ hθMG hθRegG h1θG hPowQHG (genericSubmodel P N G) hNGEl
        hQP_in_NG hQle_in_NG (val G τ₀) hτ₀_in_QP hτ₀_in_NG
    have hyMG : y ∈ MG := (M.extend P hG).model.trans (Q.eval hG).P_mem hyP
    obtain ⟨σ₀, hσ₀M, hσ₀Name, hσ₀Val⟩ := hyMG
    obtain ⟨r₁, hr₁G, hr₁Mem⟩ := (truth_mem hG hσ₀M Q.Q_P_mem hσ₀Name Q.Q_P_name).mp
      (by rw [← Q.eval_P hG, hσ₀Val]; exact hyP)
    obtain ⟨σ, hσB, hr₁Eq⟩ := Q.B_full r₁ (hG.subset hr₁G) σ₀ hσ₀M hσ₀Name hr₁Mem
    have hσM := hTrans Q.B_mem hσB
    have hσVal : val G σ = y :=
      ((truth_eq hG hσM hσ₀M (Q.B_names σ hσB) hσ₀Name).mpr ⟨r₁, hr₁G, hr₁Eq⟩).trans hσ₀Val
    obtain ⟨r₂, hr₂G, hr₂Le⟩ := (truth_mem hG (opairName_mem P.one_mem hσM hτ₀M) Q.Q_le_mem
      (isName_opairName P.one_mem_P (Q.B_names σ hσB) (Q.B_names τ₀ hτ₀B)) Q.Q_le_name).mp
      (by rw [val_opairName hG.one_mem, hσVal, ← Q.eval_le hG]; exact hyLe)
    let ρNG : ℕ → ZFSet.{u} := fun | 0 => Q.qP | 1 => Q.qLe | 2 => N_dot | _ => σ
    have hρNGM : ∀ i, ρNG i ∈ M.carrier := fun i => by
      rcases i with _ | _ | _ | _ <;>
        [exact Q.Q_P_mem; exact Q.Q_le_mem; exact hN_dotM; exact hσM]
    have hρNGN : ∀ i, IsName P.P (ρNG i) := fun i => by
      rcases i with _ | _ | _ | _ <;>
        [exact Q.Q_P_name; exact Q.Q_le_name; exact hN_dotName; exact Q.B_names σ hσB]
    have hRealNG : Realize MG φNG (val G ∘ ρNG) := by
      rw [hφNG MG (M.extend P hG).model.trans (val G ∘ ρNG)
        (fun i => ⟨ρNG i, hρNGM i, hρNGN i, rfl⟩)]
      simp only [Function.comp_apply, ρNG, ← Q.eval_P hG, ← Q.eval_le hG, hσVal]
      refine ⟨hyGen.1, fun D hDNG ⟨hDSub, hDDense⟩ v hvP hvLe => ?_⟩
      obtain ⟨a, haInt, w, hwP, hwv, hwa⟩ := hyGen.2 D hDNG hDSub hDDense v hvLe
      obtain ⟨haD, haNG⟩ := ZFSet.mem_inter.mp haInt
      exact ⟨a, haD, haNG, w, hwP, hwv, hwa⟩
    obtain ⟨r₃, hr₃G, hr₃NG⟩ := (truth_lemma hG φNG hρNGM hρNGN).mp hRealNG
    obtain ⟨r₄, hr₄G, hr₄r, hr₄1⟩ := hG.directed hrG hr₁G
    obtain ⟨r₅, hr₅G, hr₅4, hr₅2⟩ := hG.directed hr₄G hr₂G
    obtain ⟨r', hr'G, hr'5, hr'3⟩ := hG.directed hr₅G hr₃G
    have hr'P := hG.subset hr'G
    have hr'Mem : ForcesMem P r' σ Q.qP := by
      rw [forcesMem_iff_forall_generic M P hr'P hσM Q.Q_P_mem (Q.B_names σ hσB) Q.Q_P_name]
      intro K hK hr'K
      have hr₁K : r₁ ∈ K := hK.upward hr'K (hG.subset hr₁G) ((hr'5.trans hr₅4).trans hr₄1)
      rw [(truth_eq hK hσM hσ₀M (Q.B_names σ hσB) hσ₀Name).mpr ⟨r₁, hr₁K, hr₁Eq⟩]
      exact (truth_mem hK hσ₀M Q.Q_P_mem hσ₀Name Q.Q_P_name).mpr ⟨r₁, hr₁K, hr₁Mem⟩
    exact ⟨r', hr'P, (hr'5.trans hr₅4).trans hr₄r, σ, hσB,
      hr'Mem, hr₂Le.mono (hr'5.trans hr₅2), hr₃NG.mono hr'3⟩
  -- Mix!
  obtain ⟨A, τ_mix, hAM, hAAnti, hASpec, hAPred, hτmM, hτmName⟩ :=
    mixName_exists M P hqP Q.B_mem Q.B_names hΦDef hΦDense
  -- Every `G ∋ q` meets `A`!
  have hGMeetsA : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G), q ∈ G → ∃ a ∈ A, a ∈ G := by
    intro G hG hqG
    let E := ZFSet.sep (fun w => ∃ a ∈ A, P.Le w a) P.P
    have hEM : E ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((Delta0Pred.bex_const hTrans hAM (P.delta0_le 1 0)).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) P.P_mem
    have hEDense : P.IsDenseBelow q E := fun u _ huq => by
      obtain ⟨a, haA, w, hwP, hwu, hwa⟩ := hAPred u huq
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, a, haA, hwa⟩, hwu⟩
    obtain ⟨w, hwG, hwE, _⟩ := hG.meets_denseBelow hqG hEM hEDense
    obtain ⟨_, a, haA, hwa⟩ := ZFSet.mem_sep.mp hwE
    exact ⟨a, haA, hG.upward hwG (hAAnti.1 haA) hwa⟩
  have hqMixMem : ForcesMem P q τ_mix Q.qP := by
    rw [forcesMem_iff_forall_generic M P hqP hτmM Q.Q_P_mem hτmName Q.Q_P_name]
    intro G hG hqG
    obtain ⟨a, haA, haG⟩ := hGMeetsA G hG hqG
    obtain ⟨_, σ, hσB, hΦa, haEq⟩ := hASpec a haA
    rw [(truth_eq hG hτmM (hTrans Q.B_mem hσB) hτmName (Q.B_names σ hσB)).mpr ⟨a, haG, haEq⟩]
    exact (truth_mem hG (hTrans Q.B_mem hσB) Q.Q_P_mem (Q.B_names σ hσB) Q.Q_P_name).mpr
      ⟨a, haG, hΦa.1⟩
  obtain ⟨τ, hτB, hqEq⟩ := Q.B_full q hqP τ_mix hτmM hτmName hqMixMem
  have hτM := hTrans Q.B_mem hτB
  have hqτMem : ForcesMem P q τ Q.qP := by
    rw [forcesMem_iff_forall_generic M P hqP hτM Q.Q_P_mem (Q.B_names τ hτB) Q.Q_P_name]
    intro G hG hqG
    rw [(truth_eq hG hτM hτmM (Q.B_names τ hτB) hτmName).mpr ⟨q, hqG, hqEq⟩]
    exact (truth_mem hG hτmM Q.Q_P_mem hτmName Q.Q_P_name).mpr ⟨q, hqG, hqMixMem⟩
  have hqτLe : ForcesMem P q (opairName P.one τ τ₀) Q.qLe := by
    rw [forcesMem_iff_forall_generic M P hqP (opairName_mem P.one_mem hτM hτ₀M) Q.Q_le_mem
      (isName_opairName P.one_mem_P (Q.B_names τ hτB) (Q.B_names τ₀ hτ₀B)) Q.Q_le_name]
    intro G hG hqG
    obtain ⟨a, haA, haG⟩ := hGMeetsA G hG hqG
    obtain ⟨_, σ, hσB, hΦa, haEq⟩ := hASpec a haA
    have hEqVal : val G τ = val G σ :=
      ((truth_eq hG hτM hτmM (Q.B_names τ hτB) hτmName).mpr ⟨q, hqG, hqEq⟩).trans
        ((truth_eq hG hτmM (hTrans Q.B_mem hσB) hτmName (Q.B_names σ hσB)).mpr ⟨a, haG, haEq⟩)
    rw [val_opairName hG.one_mem, hEqVal, ← val_opairName hG.one_mem]
    exact (truth_mem hG (opairName_mem P.one_mem (hTrans Q.B_mem hσB) hτ₀M) Q.Q_le_mem
      (isName_opairName P.one_mem_P (Q.B_names σ hσB) (Q.B_names τ₀ hτ₀B)) Q.Q_le_name).mpr
      ⟨a, haG, hΦa.2.1⟩
  have hτGenG : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G), q ∈ G →
      IsNGenericIn (M.extend P hG).carrier (Q.eval hG) (genericSubmodel P N G) (val G τ) := by
    intro G hG hqG
    obtain ⟨a, haA, haG⟩ := hGMeetsA G hG hqG
    obtain ⟨_, σ, hσB, hΦa, haEq⟩ := hASpec a haA
    have hEqVal : val G τ = val G σ :=
      ((truth_eq hG hτM hτmM (Q.B_names τ hτB) hτmName).mpr ⟨q, hqG, hqEq⟩).trans
        ((truth_eq hG hτmM (hTrans Q.B_mem hσB) hτmName (Q.B_names σ hσB)).mpr ⟨a, haG, haEq⟩)
    rw [hEqVal]
    let ρNG : ℕ → ZFSet.{u} := fun | 0 => Q.qP | 1 => Q.qLe | 2 => N_dot | _ => σ
    have hρNGM : ∀ i, ρNG i ∈ M.carrier := fun i => by
      rcases i with _ | _ | _ | _ <;>
        [exact Q.Q_P_mem; exact Q.Q_le_mem; exact hN_dotM; exact hTrans Q.B_mem hσB]
    have hρNGN : ∀ i, IsName P.P (ρNG i) := fun i => by
      rcases i with _ | _ | _ | _ <;>
        [exact Q.Q_P_name; exact Q.Q_le_name; exact hN_dotName; exact Q.B_names σ hσB]
    have hReal := (truth_lemma hG φNG hρNGM hρNGN).mpr ⟨a, haG, hΦa.2.2⟩
    rw [hφNG (genericExtension M.carrier P.P G) (M.extend P hG).model.trans (val G ∘ ρNG)
      (fun i => ⟨ρNG i, hρNGM i, hρNGN i, rfl⟩)] at hReal
    simp only [Function.comp_apply, ρNG, ← Q.eval_P hG, ← Q.eval_le hG] at hReal
    refine ⟨hReal.1, fun D hDNG hDSub hDDense v hvLe => ?_⟩
    obtain ⟨a', ha'D, ha'NG, w, hwP, hwv, hwa'⟩ :=
      hReal.2 D hDNG ⟨hDSub, hDDense⟩ v hvLe.mem_left hvLe
    exact ⟨a', ZFSet.mem_inter.mpr ⟨ha'D, ha'NG⟩, w, hwP, hwv, hwa'⟩
  exact ⟨τ, hτB, hqτMem, hqτLe, hτGenG,
    twoStep_isNGeneric_of_forced M P Q hθM hθReg hWθ hPowH hEl hPN hLeN
      (mem_twoStepP.mpr ⟨hqP, hτB, hqτMem⟩) hqGen hτGenG⟩

/-- **Two-Step Properness Theorem (`twoStep_isProper`)**: if `P` is proper in `M` and `Q` is
forced to be proper in `M[G]`, then `twoStepPoset M P Q` (`P * Q̇`) is proper in `M`! -/
theorem twoStep_isProper (M : CTM.{u}) (P : ForcingPoset M.carrier) (Q : ForcedPosetData M P)
    (hPProp : IsProperIn M.carrier P)
    (hQProp : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      IsProperIn (M.extend P hG).carrier (Q.eval hG)) :
    IsProperIn M.carrier (twoStepPoset M P Q) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  intro θ hθM hθReg h1θ hPowH N hEl h2PN h2LeN x hxP hxN
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have h2PH : twoStepP M P Q ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 h2PN
  have h2LeH : twoStepLe M P Q ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 h2LeN
  -- Reflect `P.P ∈ N` (as `dom (twoStepP M P Q)`), `P.le ∈ N`, and `𝒫^M(P.P) ∈ H(θ)^M`!
  have hPN : P.P ∈ N := by
    have hDomP : P.P = dom (twoStepP M P Q) := by
      ext p; rw [mem_dom]
      exact ⟨fun hp => ⟨Q.qOne, pair_one_mem_twoStepP hp⟩,
        fun ⟨τ, hpτ⟩ => (mem_twoStepP.mp hpτ).1⟩
    have hPH : P.P ∈ heredCardLtIn M.carrier θ := by
      obtain ⟨κ, hκθ, h2Inj⟩ := exists_mem_hasInjectionIn_of_mem_heredCardLtIn hθM hθReg.1 h2PH
      have hSubH : P.P ⊆ heredCardLtIn M.carrier θ := fun p hp =>
        hHTrans _ (hHTrans _ (hHTrans _ h2PH (pair_one_mem_twoStepP hp))
          (ZFSet.mem_pair.mpr (Or.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
      have hPInj2 : HasInjectionIn M.carrier P.P (twoStepP M P Q) :=
        ⟨(twoStepFstEmbedding M P Q).fn, (twoStepFstEmbedding M P Q).fn_mem,
          (twoStepFstEmbedding M P Q).isFunc, fun p₁ hp₁ p₂ hp₂ y _ h1 h2 => by
            have h1' : y = ZFSet.pair p₁ Q.qOne :=
              (apply_eq_of_mem (isFunction_of_isFunc (twoStepFstEmbedding M P Q).isFunc)
                h1).symm.trans (twoStepFstEmbedding_apply hp₁)
            have h2' : y = ZFSet.pair p₂ Q.qOne :=
              (apply_eq_of_mem (isFunction_of_isFunc (twoStepFstEmbedding M P Q).isFunc)
                h2).symm.trans (twoStepFstEmbedding_apply hp₂)
            exact (ZFSet.pair_inj.mp (h1'.symm.trans h2')).1⟩
      exact mem_heredCardLtIn_of_subset hθM hθReg hWθ P.P_mem hSubH
        ⟨κ, hκθ, hasInjectionIn_trans P.P_mem (twoStepP_mem M P Q) (hTrans hθM hκθ) hPInj2 h2Inj⟩
    obtain ⟨φDom, _, hφDom⟩ := (PureDelta0.ball 0 (PureDelta0.mem_dom 0 2)).and
      (PureDelta0.ball_dom 1 (PureDelta0.mem 0 1))
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φDom) (ρ := fun _ => twoStepP M P Q)
      (fun _ => h2PN) hPH fun A hAH => ?_
    rw [hφDom { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by cases i <;> [exact hAH; exact h2PH])]
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z => by rw [hDomP]; exact ⟨h1 z, h2 z⟩,
      fun h => h ▸ ⟨fun z hz => hDomP ▸ hz, fun z hz => hDomP.symm ▸ hz⟩⟩
  have hPH : P.P ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hPN
  have hLeH : P.le ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 P.le_mem
      (prod_mem_heredCardLtIn hθM hθReg hWθ hPH hPH) P.le_subset
  have hLeN : P.le ∈ N := by
    have hLeChar : ∀ pr, pr ∈ P.le ↔ ∃ p' p, pr = ZFSet.pair p' p ∧
        ∃ u ∈ twoStepLe M P Q, ∃ x₁ x₂, u = ZFSet.pair x₁ x₂ ∧
          ∃ τ', x₁ = ZFSet.pair p' τ' ∧ ∃ τ, x₂ = ZFSet.pair p τ := fun pr => by
      constructor
      · intro hpr
        obtain ⟨p', hp'P, p, hpP, rfl⟩ := ZFSet.mem_prod.mp (P.le_subset hpr)
        refine ⟨p', p, rfl, ZFSet.pair (ZFSet.pair p' Q.qOne) (ZFSet.pair p Q.qOne), ?_,
          ZFSet.pair p' Q.qOne, ZFSet.pair p Q.qOne, rfl, Q.qOne, rfl, Q.qOne, rfl⟩
        have hM := (twoStepFstEmbedding M P Q).mono p' hp'P p hpP hpr
        rwa [twoStepFstEmbedding_apply hp'P, twoStepFstEmbedding_apply hpP] at hM
      · rintro ⟨p', p, rfl, u, hu, _, _, rfl, τ', rfl, τ, rfl⟩
        exact (twoStepPoset_le_iff.mp hu).2.2.1
    have hRaw1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ pr ∈ ρ 0, ∃ u ∈ ρ 1, ∃ x₁ x₂, u = ZFSet.pair x₁ x₂ ∧
          ∃ p' τ', x₁ = ZFSet.pair p' τ' ∧ ∃ p τ, x₂ = ZFSet.pair p τ ∧
            pr = ZFSet.pair p' p) :=
      PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.bex_pair 0
        (PureDelta0.bex_pair 1 (PureDelta0.bex_pair 2 (PureDelta0.isPair 3 1 7)))))
    have hRaw2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ u ∈ ρ 1, ∀ x₁ x₂, u = ZFSet.pair x₁ x₂ →
          ∀ p' τ', x₁ = ZFSet.pair p' τ' → ∀ p τ, x₂ = ZFSet.pair p τ →
            ZFSet.pair p' p ∈ ρ 0) :=
      PureDelta0.ball 1 (PureDelta0.ball_pair 0 (PureDelta0.ball_pair 1 (PureDelta0.ball_pair 2
        (PureDelta0.pair_mem 3 1 7))))
    obtain ⟨φLe, _, hφLe⟩ := hRaw1.and hRaw2
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φLe) (ρ := fun _ => twoStepLe M P Q)
      (fun _ => h2LeN) hLeH fun R hRH => ?_
    rw [hφLe { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by cases i <;> [exact hRH; exact h2LeH])]
    simp only [envCons_zero, envCons_succ]
    constructor
    · rintro ⟨h1, h2⟩; ext pr; rw [hLeChar]
      constructor
      · intro hpr
        obtain ⟨u, hu, x₁, x₂, rfl, p', τ', rfl, p, τ, rfl, rfl⟩ := h1 pr hpr
        exact ⟨p', p, rfl, _, hu, _, _, rfl, τ', rfl, τ, rfl⟩
      · rintro ⟨p', p, rfl, u, hu, x₁, x₂, h1', τ', h2', τ, h3'⟩
        exact h2 u hu x₁ x₂ h1' p' τ' h2' p τ h3'
    · rintro rfl
      refine ⟨fun pr hpr => ?_, fun u hu x₁ x₂ h1 p' τ' h2 p τ h3 => ?_⟩
      · obtain ⟨p', p, rfl, u, hu, x₁, x₂, rfl, τ', rfl, τ, rfl⟩ := (hLeChar pr).mp hpr
        exact ⟨_, hu, _, _, rfl, p', τ', rfl, p, τ, rfl, rfl⟩
      · exact (hLeChar _).mpr ⟨p', p, rfl, u, hu, x₁, x₂, h1, τ', h2, τ, h3⟩
  have hPowPH := twoStep_powerset_P_mem_heredCardLtIn M P Q hθM hθReg hWθ hPH hPowH
  obtain ⟨p, hpP, τ₀, hτ₀B, rfl⟩ :=
    ZFSet.mem_prod.mp (ZFSet.sep_subset (show x ∈ twoStepP M P Q from hxP))
  have ⟨hpN, hτ₀N⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl.2.2 hxN
  obtain ⟨q, hqP, hqp, hqGen⟩ := hPProp θ hθM hθReg h1θ hPowPH N hEl hPN hLeN p hpP hpN
  obtain ⟨τ, hτB, hqτMem, hqτLe, _, hqτGen⟩ := twoStep_exists_generic_coord M P Q
    hθM hθReg h1θ hPowH hEl h2PN h2LeN hPN hLeN hPProp hqP hqGen hτ₀B
    (fun G hG _ => (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨τ₀, hτ₀N, Q.B_names τ₀ hτ₀B, rfl⟩)
    ((mem_twoStepP.mp hxP).2.2.mono hqp) (fun G hG _ => hQProp G hG)
  exact ⟨ZFSet.pair q τ, mem_twoStepP.mpr ⟨hqP, hτB, hqτMem⟩,
    twoStepPoset_le_iff.mpr ⟨mem_twoStepP.mpr ⟨hqP, hτB, hqτMem⟩, hxP, hqp, hqτLe⟩, hqτGen⟩

end TwoStepProper

/-! ## Section 3: General Countable-Support Iteration `csIterPoset` -/

section CSIteration

/-- Every `PureFormula` predicate yields a parameter-free `DefinablePred M`. -/
theorem PureFormula.toDefinablePred {M : Set ZFSet.{u}} [TransitiveModel M]
    {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hP : PureFormula P) :
    DefinablePred M (P M) := by
  obtain ⟨φ, hφ⟩ := hP
  refine ⟨φ.reindex (fun n => 2 * n), fun _ => ∅, fun _ => TransitiveModel.empty_mem M,
    fun ρ hρ => ?_⟩
  rw [realize_reindex]
  have hcomp : interleave ρ (fun _ => ∅) ∘ (fun n => 2 * n) = ρ :=
    funext fun n => interleave_even ρ (fun _ => ∅) n
  rw [hcomp]
  exact (hφ M (TransitiveModel.trans (M := M)) ρ hρ).symm

/-- `DefinablePred` combinator: bounded existential over `ran (ρ k)`. -/
private theorem DefinablePred.bex_ran_ {M : Set ZFSet.{u}} [TransitiveModel M] (k : ℕ)
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) :
    DefinablePred M (fun ρ => ∃ x ∈ ran (ρ k), P (envCons x ρ)) :=
  have hTrans := TransitiveModel.trans (M := M)
  (DefinablePred.ex ((PureDelta0.mem_ran 0 (k + 1)).toPureFormula.toDefinablePred.and hP)).of_iff
    fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨x, _, hx, hPx⟩ => ⟨x, hx, hPx⟩,
        fun ⟨x, hx, hPx⟩ => ⟨x, hTrans (ran_mem (hρ k)) hx, hx, hPx⟩⟩

/-- `DefinablePred` combinator: bounded universal over `ran (ρ k)`. -/
private theorem DefinablePred.ball_ran_ {M : Set ZFSet.{u}} [TransitiveModel M] (k : ℕ)
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) :
    DefinablePred M (fun ρ => ∀ x ∈ ran (ρ k), P (envCons x ρ)) :=
  (DefinablePred.bex_ran_ k hP.not).not.of_iff fun _ _ => by simp only [mem_ran, not_exists,
      not_and, not_not, forall_exists_index]

/-- `DefinablePred` combinator: bounded universal over `dom (ρ k)`. -/
private theorem DefinablePred.ball_dom_ {M : Set ZFSet.{u}} [TransitiveModel M] (k : ℕ)
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) :
    DefinablePred M (fun ρ => ∀ x ∈ dom (ρ k), P (envCons x ρ)) :=
  have hTrans := TransitiveModel.trans (M := M)
  (DefinablePred.all ((PureDelta0.mem_dom 0 (k + 1)).toPureFormula.toDefinablePred.imp hP)).of_iff
    fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun h x hx => h x (hTrans (dom_mem (hρ k)) hx) hx, fun h x _ hx => h x hx⟩

/-- `DefinablePred` combinator: existential pair decomposition of `ρ k`. -/
private theorem DefinablePred.bex_pair_ {M : Set ZFSet.{u}} [TransitiveModel M] (k : ℕ)
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) :
    DefinablePred M (fun ρ => ∃ a b, ρ k = ZFSet.pair a b ∧ P (envCons b (envCons a ρ))) :=
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  (DefinablePred.ex (DefinablePred.ex
    ((Delta0Pred.isPair hTrans hNe 1 0 (k + 2)).toDefinable.and hP))).of_iff fun ρ hρ => by
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun ⟨a, _, b, _, hEq, h⟩ => ⟨a, b, hEq, h⟩,
     fun ⟨a, b, hEq, h⟩ => ⟨a, hTrans (hTrans (hEq ▸ hρ k) (ZFSet.mem_pair.mpr (Or.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl),
       b, hTrans (hTrans (hEq ▸ hρ k) (ZFSet.mem_pair.mpr (Or.inr rfl)))
        (ZFSet.mem_pair.mpr (Or.inr rfl)), hEq, h⟩⟩

/-- `DefinablePred` combinator: universal pair decomposition of `ρ k`. -/
private theorem DefinablePred.ball_pair_ {M : Set ZFSet.{u}} [TransitiveModel M] (k : ℕ)
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) :
    DefinablePred M (fun ρ => ∀ a b, ρ k = ZFSet.pair a b → P (envCons b (envCons a ρ))) :=
  (DefinablePred.bex_pair_ k hP.not).not.of_iff fun _ _ => by simp only [not_exists, not_and,
      not_not]

/-- Parameter-free `ZFFormula` expressing `ForcesEq poset p a b` over any `[TransitiveModel M]`
uniformly in `poset.P, poset.le` (indices: `0=P, 1=le, 2=p, 3=a, 4=b`). -/
theorem exists_formula_forcesEq_model :
    ∃ φ : ZFFormula, ∀ {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
      {p a b : ZFSet.{u}}, p ∈ M → a ∈ M → b ∈ M → ∀ (ρ : ℕ → ZFSet.{u}),
      ρ 0 = poset.P → ρ 1 = poset.le → ρ 2 = p → ρ 3 = a → ρ 4 = b → (∀ i, ρ i ∈ M) →
      (Realize M φ ρ ↔ ForcesEq poset p a b) := by
  have hPairInF : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ w ∈ ran (ρ 0), ZFSet.pair (ZFSet.pair (ρ 4) (ρ 5)) w ∈ ρ 0 ∧ ρ 3 ∈ w) :=
    PureDelta0.bex_ran 0
      (((PureDelta0.bex_pair_mem 1
          ((PureDelta0.isPair 7 8 1).and (PureDelta0.eq 0 2))).of_iff fun ρ =>
          ⟨fun ⟨u, v, huv, hu, hv⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hv; rw [hu, hv] at huv; exact huv,
           fun h => ⟨ZFSet.pair (ρ 5) (ρ 6), ρ 0, h, rfl, rfl⟩⟩).and
        (PureDelta0.mem 4 0))
  obtain ⟨φ, hφ⟩ := ((pureDelta0_isForcesEqApprox.reindex
    (fun | 0 => 0 | 1 => 1 | _ => 2)).and hPairInF).toPureFormula.ex
  refine ⟨φ, fun {M} _ poset {p a b} _ ha hb ρ h0 h1 h2 h3 h4 hρM => ?_⟩
  rw [hφ M (TransitiveModel.trans (M := M)) ρ hρM]
  simp only [Function.comp_apply, envCons_zero, envCons_succ, h0, h1, h2, h3, h4]
  constructor
  · rintro ⟨F, _, hApproxRaw, w, _, habw, hpw⟩
    have hApprox : IsForcesEqApprox poset F :=
      (isForcesEqApprox_iff_pureDelta0 poset F).mpr hApproxRaw
    have hdom : ZFSet.pair a b ∈ dom F := mem_dom.mpr ⟨w, habw⟩
    exact (hApprox.mem_apply_iff hdom).mp ((apply_eq_of_mem hApprox.1 habw).symm ▸ hpw)
  · intro hFEq
    obtain ⟨F, hFM, hApprox, habF⟩ := exists_forcesEqApprox_mem poset ha hb
    refine ⟨F, hFM, (isForcesEqApprox_iff_pureDelta0 poset F).mp hApprox,
      apply F (ZFSet.pair a b), mem_ran.mpr ⟨_, pair_apply_mem hApprox.1 habF⟩,
      pair_apply_mem hApprox.1 habF, (hApprox.mem_apply_iff habF).mpr hFEq⟩

/-- Parameter-free `ZFFormula` expressing `ForcesMem poset p σ τ` over any `[TransitiveModel M]`
uniformly in `poset.P, poset.le` (indices: `0=P, 1=le, 2=p, 3=σ, 4=τ`). -/
theorem exists_formula_forcesMem_model :
    ∃ φ : ZFFormula, ∀ {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
      {p σ τ : ZFSet.{u}}, p ∈ M → σ ∈ M → τ ∈ M → ∀ (ρ : ℕ → ZFSet.{u}),
      ρ 0 = poset.P → ρ 1 = poset.le → ρ 2 = p → ρ 3 = σ → ρ 4 = τ → (∀ i, ρ i ∈ M) →
      (Realize M φ ρ ↔ ForcesMem poset p σ τ) := by
  obtain ⟨φEq, hφEq⟩ := exists_formula_forcesEq_model.{u}
  have hPF_eq : PureFormula (fun T ρ => Realize T φEq ρ) := ⟨φEq, fun _ _ _ _ => Iff.rfl⟩
  let sh : ℕ → ℕ := fun | 0 => 4 | 1 => 5 | 2 => 2 | 3 => 7 | _ => 1
  obtain ⟨φM, hφM⟩ := (PureDelta0.mem 2 0).toPureFormula.and
    (PureFormula.ball 0 ((PureDelta0.pair_mem 0 3 2).toPureFormula.imp
      (PureFormula.bex 1 ((PureDelta0.pair_mem 0 1 3).toPureFormula.and
        (PureFormula.bex_pair_mem 6 ((PureDelta0.mem 0 4).toPureFormula.and
          ((PureDelta0.pair_mem 2 0 5).toPureFormula.and (hPF_eq.reindex sh))))))))
  refine ⟨φM, fun {M} _ poset {p σ τ} _ hσ hτ ρ h0 h1 h2 h3 h4 hρM => ?_⟩
  have hTrans := TransitiveModel.trans (M := M)
  rw [hφM M hTrans ρ hρM]
  simp only [envCons_zero, envCons_succ, h0, h1, h2, h4]
  unfold ForcesMem
  refine and_congr_right fun _ => forall_congr' fun q => imp_congr_right fun _ =>
    imp_congr_right fun _ => exists_congr fun r => and_congr_right fun hr =>
    and_congr_right fun _ => exists_congr fun η => exists_congr fun t =>
    and_congr_right fun hηt => and_congr_right fun _ => and_congr_right fun _ => ?_
  have hrM : r ∈ M := hTrans poset.P_mem hr
  have hηM : η ∈ M :=
    hTrans (hTrans (hTrans hτ hηt) (ZFSet.mem_pair.mpr (Or.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
  exact hφEq poset hrM hσ hηM _ (by simp [sh, h0]) (by simp [sh, h1]) rfl (by simp [sh, h3]) rfl
    fun k => by
      rcases k with _ | _ | _ | _ | _ <;>
        simp [sh, h0, h1, h3, poset.P_mem, poset.le_mem, hrM, hσ, hηM]

/-- Uniform forcing of equality inside `M`, valid for all sets `P, le, p, a, b`. -/
def UniformForcesEq (M : Set ZFSet.{u}) (P le p a b : ZFSet.{u}) : Prop :=
  Realize M (Classical.choose exists_formula_forcesEq_model.{u})
    (fun | 0 => P | 1 => le | 2 => p | 3 => a | _ => b)

/-- Uniform forcing of membership inside `M`, valid for all sets `P, le, p, σ, τ`. -/
def UniformForcesMem (M : Set ZFSet.{u}) (P le p σ τ : ZFSet.{u}) : Prop :=
  Realize M (Classical.choose exists_formula_forcesMem_model.{u})
    (fun | 0 => P | 1 => le | 2 => p | 3 => σ | _ => τ)

theorem uniformForcesEq_iff_forcesEq {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {p a b : ZFSet.{u}} (hp : p ∈ M) (ha : a ∈ M) (hb : b ∈ M) :
    UniformForcesEq M poset.P poset.le p a b ↔ ForcesEq poset p a b :=
  Classical.choose_spec exists_formula_forcesEq_model.{u} poset hp ha hb _
    rfl rfl rfl rfl rfl fun i => by
      rcases i with _ | _ | _ | _ | _ <;>
        first | exact poset.P_mem | exact poset.le_mem | exact hp | exact ha | exact hb

theorem uniformForcesMem_iff_forcesMem {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {p σ τ : ZFSet.{u}} (hp : p ∈ M) (hσ : σ ∈ M) (hτ : τ ∈ M) :
    UniformForcesMem M poset.P poset.le p σ τ ↔ ForcesMem poset p σ τ :=
  Classical.choose_spec exists_formula_forcesMem_model.{u} poset hp hσ hτ _
    rfl rfl rfl rfl rfl fun i => by
      rcases i with _ | _ | _ | _ | _ <;>
        first | exact poset.P_mem | exact poset.le_mem | exact hp | exact hσ | exact hτ

theorem definable5_uniformForcesEq {M : Set ZFSet.{u}} [TransitiveModel M] :
    DefinablePred M (fun ρ => UniformForcesEq M (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  let φ := Classical.choose exists_formula_forcesEq_model.{u}
  have hPF : PureFormula (fun T ρ => Realize T φ ρ) := ⟨φ, fun _ _ _ _ => Iff.rfl⟩
  exact (hPF.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | _ => 4)).toDefinablePred.of_iff
    fun ρ _ => by
      have hEq : ρ ∘ (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | _ => 4) =
          (fun | 0 => ρ 0 | 1 => ρ 1 | 2 => ρ 2 | 3 => ρ 3 | _ => ρ 4) := by
        funext i; rcases i with _ | _ | _ | _ | _ <;> rfl
      change Realize M φ _ ↔ Realize M φ _
      exact Iff.of_eq (congrArg (Realize M φ) hEq)

theorem definable5_uniformForcesMem {M : Set ZFSet.{u}} [TransitiveModel M] :
    DefinablePred M (fun ρ => UniformForcesMem M (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  let φ := Classical.choose exists_formula_forcesMem_model.{u}
  have hPF : PureFormula (fun T ρ => Realize T φ ρ) := ⟨φ, fun _ _ _ _ => Iff.rfl⟩
  exact (hPF.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | _ => 4)).toDefinablePred.of_iff
    fun ρ _ => by
      have hEq : ρ ∘ (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | _ => 4) =
          (fun | 0 => ρ 0 | 1 => ρ 1 | 2 => ρ 2 | 3 => ρ 3 | _ => ρ 4) := by
        funext i; rcases i with _ | _ | _ | _ | _ <;> rfl
      change Realize M φ _ ↔ Realize M φ _
      exact Iff.of_eq (congrArg (Realize M φ) hEq)

/-- Specification for a countable-support (CS) forcing iteration of length `κ` over `M : CTM`.
At each stage `β ∈ κ`, given the preceding forcing poset `(P_β, le_β)` (with top element `∅`),
`spec` supplies definable operations `(stageB, stageQP, stageQle, stageQone)` forming a
`ForcedPosetData M P_β`. -/
structure CSIterSpec (M : CTM.{u}) (κ : ZFSet.{u}) where
  κ_mem : κ ∈ M.carrier
  κ_ord : ZFSet.IsOrdinal κ
  /-- Stage ambient name-pool operation `β, P_β, le_β ↦ B_β`. -/
  stageB : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}
  /-- Stage forced poset carrier-name operation `β, P_β, le_β ↦ Q_P`. -/
  stageQP : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}
  /-- Stage forced poset order-name operation `β, P_β, le_β ↦ Q_le`. -/
  stageQle : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}
  /-- Stage forced poset top-element-name operation `β, P_β, le_β ↦ Q_one`. -/
  stageQone : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}
  stageB_mem : ∀ β P le, β ∈ M.carrier → P ∈ M.carrier → le ∈ M.carrier →
    stageB β P le ∈ M.carrier
  stageQP_mem : ∀ β P le, β ∈ M.carrier → P ∈ M.carrier → le ∈ M.carrier →
    stageQP β P le ∈ M.carrier
  stageQle_mem : ∀ β P le, β ∈ M.carrier → P ∈ M.carrier → le ∈ M.carrier →
    stageQle β P le ∈ M.carrier
  stageQone_mem : ∀ β P le, β ∈ M.carrier → P ∈ M.carrier → le ∈ M.carrier →
    stageQone β P le ∈ M.carrier
  stageB_def : DefinablePred M.carrier (fun ρ => ρ 3 = stageB (ρ 0) (ρ 1) (ρ 2))
  stageQP_def : DefinablePred M.carrier (fun ρ => ρ 3 = stageQP (ρ 0) (ρ 1) (ρ 2))
  stageQle_def : DefinablePred M.carrier (fun ρ => ρ 3 = stageQle (ρ 0) (ρ 1) (ρ 2))
  stage_forced : ∀ (β : ZFSet.{u}), β ∈ κ → ∀ (P : ForcingPoset M.carrier), P.one = ∅ →
    ∃ Q : ForcedPosetData M P,
      Q.B = stageB β P.P P.le ∧ Q.qP = stageQP β P.P P.le ∧
      Q.qLe = stageQle β P.P P.le ∧ Q.qOne = stageQone β P.P P.le

/-- Existence of the ambient coordinate universe
`⋃ { spec.stageB β Pβ leβ | β ∈ α, (β, (Pβ, leβ)) ∈ r }` inside `M.carrier`. -/
theorem exists_csIterStepU {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α r : ZFSet.{u}} (hαM : α ∈ M.carrier) (hrM : r ∈ M.carrier) :
    ∃ U ∈ M.carrier, ∀ x, x ∈ U ↔
      IsFunction r ∧ ∃ β ∈ α, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ r ∧
        x ∈ spec.stageB β Pβ leβ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  let Φ (β B : ZFSet.{u}) : Prop :=
    (IsFunction r ∧ ∃ Pβ ∈ M.carrier, ∃ leβ ∈ M.carrier,
      ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ r ∧ B = spec.stageB β Pβ leβ) ∨
    (¬ (IsFunction r ∧ ∃ pr ∈ ran r, ZFSet.pair β pr ∈ r ∧ ∃ Pβ leβ, pr = ZFSet.pair Pβ leβ) ∧
      B = ∅)
  have hΦDef : Definable2 M.carrier Φ := by
    have hFnR : DefinablePred M.carrier (fun _ : ℕ → ZFSet.{u} => IsFunction r) :=
      ((Delta0Pred.isFunction hTrans hNe 0).spec hrM).toDefinable
    have hP1 : DefinablePred M.carrier (fun ρ =>
        ∃ Pβ ∈ M.carrier, ∃ leβ ∈ M.carrier,
          ∃ pr ∈ M.carrier, pr = ZFSet.pair Pβ leβ ∧ ZFSet.pair (ρ 0) pr ∈ r ∧
          ρ 1 = spec.stageB (ρ 0) Pβ leβ) :=
      DefinablePred.ex (DefinablePred.ex (DefinablePred.ex
        ((Delta0Pred.isPair hTrans hNe 2 1 0).toDefinable.and
          ((Delta0Pred.pair_mem_const hTrans hNe hrM 3 0).toDefinable.and
            (spec.stageB_def.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | _ => 4))))))
    have hP1' : Definable2 M.carrier (fun β B =>
        IsFunction r ∧ ∃ Pβ ∈ M.carrier, ∃ leβ ∈ M.carrier,
          ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ r ∧ B = spec.stageB β Pβ leβ) :=
      (hFnR.and hP1).of_iff fun ρ _ => and_congr_right fun _ =>
        exists_congr fun Pβ => and_congr_right fun hP => exists_congr fun leβ =>
          and_congr_right fun hLe =>
          ⟨fun ⟨pr, _, hpEq, h1, h2⟩ => ⟨hpEq ▸ h1, h2⟩,
           fun ⟨h1, h2⟩ => ⟨ZFSet.pair Pβ leβ, TransitiveModel.pair_mem hP hLe, rfl, h1, h2⟩⟩
    have hHasPair : DefinablePred M.carrier (fun ρ =>
        ∃ pr ∈ ran r, ZFSet.pair (ρ 0) pr ∈ r ∧ ∃ Pβ leβ, pr = ZFSet.pair Pβ leβ) :=
      (DefinablePred.bex_const hTrans (ran_mem hrM)
        ((Delta0Pred.pair_mem_const hTrans hNe hrM 1 0).toDefinable.and
          (DefinablePred.bex_pair_ 0 (Delta0Pred.eq hNe 0 0).toDefinable))).of_iff fun _ _ =>
        exists_congr fun _ => and_congr_right fun _ => and_congr_right fun _ =>
          ⟨fun ⟨a, b, h, _⟩ => ⟨a, b, h⟩, fun ⟨a, b, h⟩ => ⟨a, b, h, rfl⟩⟩
    have hP2 : Definable2 M.carrier (fun β B =>
        ¬ (IsFunction r ∧ ∃ pr ∈ ran r, ZFSet.pair β pr ∈ r ∧
          ∃ Pβ leβ, pr = ZFSet.pair Pβ leβ) ∧ B = ∅) :=
      (((hFnR.and hHasPair).not).and
        (PureDelta0.isEmpty 1).toPureFormula.toDefinablePred).of_iff fun _ _ => Iff.rfl
    exact (hP1'.or hP2).of_iff fun _ _ => Iff.rfl
  obtain ⟨S, hSM, hSMem⟩ := TransitiveModel.replacement_of_definable hΦDef hαM fun β hβ => by
    have hβM := hTrans hαM hβ
    by_cases h : IsFunction r ∧ ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ r
    · obtain ⟨hrFn, Pβ, leβ, hMem⟩ := h
      have hprM : ZFSet.pair Pβ leβ ∈ M.carrier := hTrans (ran_mem hrM) (mem_ran.mpr ⟨β, hMem⟩)
      have hPM : Pβ ∈ M.carrier :=
        hTrans (hTrans hprM (ZFSet.mem_pair.mpr (Or.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
      have hLeM : leβ ∈ M.carrier :=
        hTrans (hTrans hprM (ZFSet.mem_pair.mpr (Or.inr rfl))) (ZFSet.mem_pair.mpr (Or.inr rfl))
      refine ⟨spec.stageB β Pβ leβ, ⟨spec.stageB_mem β Pβ leβ hβM hPM hLeM,
        Or.inl ⟨hrFn, Pβ, hPM, leβ, hLeM, hMem, rfl⟩⟩, fun B ⟨_, hB⟩ => ?_⟩
      rcases hB with ⟨_, P', _, le', _, hMem', rfl⟩ | ⟨hNo, _⟩
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hrFn.2 β _ _ hMem' hMem); rfl
      · exact (hNo ⟨hrFn, _, mem_ran.mpr ⟨β, hMem⟩, hMem, Pβ, leβ, rfl⟩).elim
    · refine ⟨∅, ⟨TransitiveModel.empty_mem M.carrier, Or.inr ⟨fun hYes => h ?_, rfl⟩⟩,
        fun B ⟨_, hB⟩ => ?_⟩
      · obtain ⟨hrFn, pr, _, hMem, Pβ, leβ, rfl⟩ := hYes; exact ⟨hrFn, Pβ, leβ, hMem⟩
      · rcases hB with ⟨hrFn, Pβ, _, leβ, _, hMem, _⟩ | ⟨_, rfl⟩
        · exact (h ⟨hrFn, Pβ, leβ, hMem⟩).elim
        · rfl
  refine ⟨ZFSet.sUnion S, TransitiveModel.sUnion_mem hSM, fun x => ?_⟩
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨B, hBS, hxB⟩
    obtain ⟨_, β, hβα, ⟨hrFn, Pβ, _, leβ, _, hMem, rfl⟩ | ⟨_, rfl⟩⟩ := (hSMem B).mp hBS
    · exact ⟨hrFn, β, hβα, Pβ, leβ, hMem, hxB⟩
    · exact (ZFSet.notMem_empty x hxB).elim
  · rintro ⟨hrFn, β, hβα, Pβ, leβ, hMem, hxB⟩
    have hβM := hTrans hαM hβα
    have hprM : ZFSet.pair Pβ leβ ∈ M.carrier := hTrans (ran_mem hrM) (mem_ran.mpr ⟨β, hMem⟩)
    have hPM := hTrans (hTrans hprM (ZFSet.mem_pair.mpr (Or.inl rfl)))
      (ZFSet.mem_singleton.mpr rfl)
    have hLeM := hTrans (hTrans hprM (ZFSet.mem_pair.mpr (Or.inr rfl)))
      (ZFSet.mem_pair.mpr (Or.inr rfl))
    exact ⟨spec.stageB β Pβ leβ, (hSMem _).mpr ⟨spec.stageB_mem β Pβ leβ hβM hPM hLeM,
      β, hβα, Or.inl ⟨hrFn, Pβ, hPM, leβ, hLeM, hMem, rfl⟩⟩, hxB⟩

/-- Ambient coordinate universe at stage `α` given recursion table `r`:
`⋃ { spec.stageB β Pβ leβ | β ∈ α, (β, (Pβ, leβ)) ∈ r }` (when `α, r ∈ M.carrier`). -/
def csIterStepU (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ) (α r : ZFSet.{u}) :
    ZFSet.{u} :=
  open Classical in
  if h : α ∈ M.carrier ∧ r ∈ M.carrier then
    Classical.choose (exists_csIterStepU spec h.1 h.2)
  else ∅

theorem csIterStepU_mem {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α r : ZFSet.{u}} (hαM : α ∈ M.carrier) (hrM : r ∈ M.carrier) :
    csIterStepU M spec α r ∈ M.carrier := by
  classical
  unfold csIterStepU
  simp only [hαM, hrM, and_self, ↓reduceDIte]
  exact (Classical.choose_spec (exists_csIterStepU spec hαM hrM)).1

theorem mem_csIterStepU {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α r x : ZFSet.{u}} (hαM : α ∈ M.carrier) (hrM : r ∈ M.carrier) :
    x ∈ csIterStepU M spec α r ↔
      IsFunction r ∧ ∃ β ∈ α, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ r ∧
        x ∈ spec.stageB β Pβ leβ := by
  classical
  unfold csIterStepU
  simp only [hαM, hrM, and_self, ↓reduceDIte]
  exact (Classical.choose_spec (exists_csIterStepU spec hαM hrM)).2 x

theorem definable3_csIterStepU {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ) :
    Definable3 M.carrier (fun α r u => u = csIterStepU M spec α r) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hFwd : DefinablePred M.carrier (fun ρ =>
      ∀ x ∈ ρ 2, IsFunction (ρ 1) ∧ ∃ β ∈ ρ 0, ∃ pr ∈ ran (ρ 1), ZFSet.pair β pr ∈ ρ 1 ∧
        ∃ Pβ leβ, pr = ZFSet.pair Pβ leβ ∧ ∃ B ∈ M.carrier, B = spec.stageB β Pβ leβ ∧ x ∈ B) :=
    (DefinablePred.ball hTrans 2 ((Delta0Pred.isFunction hTrans hNe 2).toDefinable.and
      (DefinablePred.bex hTrans 1 (DefinablePred.bex_ran_ 3
        ((Delta0Pred.pair_mem hTrans hNe 1 0 4).toDefinable.and
          (DefinablePred.bex_pair_ 0 (DefinablePred.ex
            ((spec.stageB_def.reindex (fun | 0 => 4 | 1 => 2 | 2 => 1 | _ => 0)).and
              (Delta0Pred.mem hNe 5 0).toDefinable)))))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hBwd : DefinablePred M.carrier (fun ρ =>
      IsFunction (ρ 1) → ∀ β ∈ ρ 0, ∀ pr ∈ ran (ρ 1), ZFSet.pair β pr ∈ ρ 1 →
        ∀ Pβ leβ, pr = ZFSet.pair Pβ leβ → ∀ B ∈ M.carrier, B = spec.stageB β Pβ leβ →
          ∀ x ∈ B, x ∈ ρ 2) :=
    ((Delta0Pred.isFunction hTrans hNe 1).toDefinable.imp
      (DefinablePred.ball hTrans 0 (DefinablePred.ball_ran_ 2
        ((Delta0Pred.pair_mem hTrans hNe 1 0 3).toDefinable.imp
          (DefinablePred.ball_pair_ 0 (DefinablePred.all
            ((spec.stageB_def.reindex (fun | 0 => 4 | 1 => 2 | 2 => 1 | _ => 0)).imp
              (DefinablePred.ball hTrans 0 (Delta0Pred.mem hNe 0 8).toDefinable)))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine (hFwd.and hBwd).of_iff fun ρ hρ => ?_
  constructor
  · rintro ⟨h1, h2⟩
    ext x; rw [mem_csIterStepU spec (hρ 0) (hρ 1)]
    constructor
    · intro hx
      obtain ⟨hrFn, β, hβα, pr, _, hMem, Pβ, leβ, rfl, B, _, rfl, hxB⟩ := h1 x hx
      exact ⟨hrFn, β, hβα, Pβ, leβ, hMem, hxB⟩
    · rintro ⟨hrFn, β, hβα, Pβ, leβ, hMem, hxB⟩
      have hβM := hTrans (hρ 0) hβα
      have hprM := hTrans (ran_mem (hρ 1)) (mem_ran.mpr ⟨β, hMem⟩)
      have hPM := hTrans (hTrans hprM (ZFSet.mem_pair.mpr (Or.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl)
      have hLeM := hTrans (hTrans hprM (ZFSet.mem_pair.mpr (Or.inr rfl)))
        (ZFSet.mem_pair.mpr (Or.inr rfl))
      exact h2 hrFn β hβα _ (mem_ran.mpr ⟨β, hMem⟩) hMem Pβ leβ rfl
        (spec.stageB β Pβ leβ) (spec.stageB_mem β Pβ leβ hβM hPM hLeM) rfl x hxB
  · intro heq; rw [heq]
    refine ⟨fun x hx => ?_, fun hrFn β hβα pr _ hMem Pβ leβ hpr B _ hB x hx => ?_⟩
    · obtain ⟨hrFn, β, hβα, Pβ, leβ, hMem, hxB⟩ := (mem_csIterStepU spec (hρ 0) (hρ 1)).mp hx
      have hβM := hTrans (hρ 0) hβα
      have hprM := hTrans (ran_mem (hρ 1)) (mem_ran.mpr ⟨β, hMem⟩)
      have hPM := hTrans (hTrans hprM (ZFSet.mem_pair.mpr (Or.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl)
      have hLeM := hTrans (hTrans hprM (ZFSet.mem_pair.mpr (Or.inr rfl)))
        (ZFSet.mem_pair.mpr (Or.inr rfl))
      exact ⟨hrFn, β, hβα, _, mem_ran.mpr ⟨β, hMem⟩, hMem, Pβ, leβ, rfl,
        spec.stageB β Pβ leβ, spec.stageB_mem β Pβ leβ hβM hPM hLeM, rfl, hxB⟩
    · subst hpr; subst hB
      exact (mem_csIterStepU spec (hρ 0) (hρ 1)).mpr ⟨hrFn, β, hβα, Pβ, leβ, hMem, hx⟩

/-- One step of the CS iteration construction (condition set `P_α`). -/
def csIterStepP (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ) (α r : ZFSet.{u}) :
    ZFSet.{u} :=
  letI : TransitiveModel M.carrier := M.model
  ZFSet.sep (fun p =>
    ∀ β ∈ dom p, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ r ∧
      apply p β ∈ spec.stageB β Pβ leβ ∧
      UniformForcesMem M.carrier Pβ leβ (restrict p β) (apply p β) (spec.stageQP β Pβ leβ))
    (cntPartialFunsIn M.carrier α (csIterStepU M spec α r))

/-- One step of the CS iteration construction (ordering `le_α`). -/
def csIterStepLe (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ) (α r : ZFSet.{u}) :
    ZFSet.{u} :=
  let Pα := csIterStepP M spec α r
  ZFSet.sep (fun pr => ∃ p' p, pr = ZFSet.pair p' p ∧ dom p ⊆ dom p' ∧
    ∀ β ∈ dom p, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ r ∧
      UniformForcesMem M.carrier Pβ leβ (restrict p' β)
        (opairName ∅ (apply p' β) (apply p β)) (spec.stageQle β Pβ leβ))
    (ZFSet.prod Pα Pα)

/-- Combined recursion step returning `pair P_α le_α`. -/
def csIterStep (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ) (α r : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.pair (csIterStepP M spec α r) (csIterStepLe M spec α r)

/-- Helper: `PureDelta0` characterization of `q = restrict p β` (`0=q, 1=p, 2=β`). -/
theorem pureDelta0_isRestrict (qIdx pIdx βIdx : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ qIdx = restrict (ρ pIdx) (ρ βIdx)) := by
  have h1 : PureDelta0 (fun ρ =>
      ∀ z ∈ ρ qIdx, z ∈ ρ pIdx ∧ ∃ γ v, z = ZFSet.pair γ v ∧ γ ∈ ρ βIdx) :=
    PureDelta0.ball qIdx ((PureDelta0.mem 0 (pIdx + 1)).and
      (PureDelta0.bex_pair 0 (PureDelta0.mem 1 (βIdx + 3))))
  have h2 : PureDelta0 (fun ρ =>
      ∀ z ∈ ρ pIdx, ∀ γ v, z = ZFSet.pair γ v → γ ∈ ρ βIdx → z ∈ ρ qIdx) :=
    PureDelta0.ball pIdx (PureDelta0.ball_pair 0
      ((PureDelta0.mem 1 (βIdx + 3)).imp (PureDelta0.mem 2 (qIdx + 3))))
  refine (h1.and h2).of_iff fun ρ => ?_
  constructor
  · rintro ⟨hf, hb⟩; ext z; rw [mem_restrict]
    exact ⟨fun hz => let ⟨hp, γ, v, heq, hγ⟩ := hf z hz; ⟨hp, γ, hγ, v, heq⟩,
      fun ⟨hp, γ, hγ, v, heq⟩ => hb z hp γ v heq hγ⟩
  · intro heq; rw [heq]
    exact ⟨fun z hz => let ⟨hp, γ, hγ, v, heq'⟩ := mem_restrict.mp hz; ⟨hp, γ, v, heq', hγ⟩,
      fun z hp γ v heq' hγ => mem_restrict.mpr ⟨hp, γ, hγ, v, heq'⟩⟩

/-- Definability of `p ∈ csIterStepP M spec α r` (vars: `0=p, 1=α, 2=r`). -/
private theorem definable_csIterStepP_cond {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ) :
    DefinablePred M.carrier (fun ρ =>
      IsFunction (ρ 0) ∧
      ∀ β ∈ dom (ρ 0), ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ ρ 2 ∧
        apply (ρ 0) β ∈ spec.stageB β Pβ leβ ∧
        UniformForcesMem M.carrier Pβ leβ (restrict (ρ 0) β) (apply (ρ 0) β)
          (spec.stageQP β Pβ leβ)) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hRestr : DefinablePred M.carrier (fun ρ => ρ 0 = restrict (ρ 8) (ρ 7)) :=
    (pureDelta0_isRestrict 0 8 7).toPureFormula.toDefinablePred
  have hBody : DefinablePred M.carrier (fun ρ =>
      ∀ β ∈ dom (ρ 0), ∃ pr ∈ ran (ρ 2), ZFSet.pair β pr ∈ ρ 2 ∧
        ∃ Pβ leβ, pr = ZFSet.pair Pβ leβ ∧
        ∃ v ∈ ran (ρ 0), ZFSet.pair β v ∈ ρ 0 ∧
        ∃ B ∈ M.carrier, B = spec.stageB β Pβ leβ ∧ v ∈ B ∧
        ∃ QP ∈ M.carrier, QP = spec.stageQP β Pβ leβ ∧
        ∃ p' ∈ M.carrier, p' = restrict (ρ 0) β ∧
          UniformForcesMem M.carrier Pβ leβ p' v QP) :=
    (DefinablePred.ball_dom_ 0 (DefinablePred.bex_ran_ 3
      ((Delta0Pred.pair_mem hTrans hNe 1 0 4).toDefinable.and
        (DefinablePred.bex_pair_ 0 (DefinablePred.bex_ran_ 4
          ((Delta0Pred.pair_mem hTrans hNe 4 0 5).toDefinable.and
            (DefinablePred.ex
              ((spec.stageB_def.reindex (fun | 0 => 5 | 1 => 3 | 2 => 2 | _ => 0)).and
                ((Delta0Pred.mem hNe 1 0).toDefinable.and
                  (DefinablePred.ex
                    ((spec.stageQP_def.reindex (fun | 0 => 6 | 1 => 4 | 2 => 3 | _ => 0)).and
                      (DefinablePred.ex
                        (hRestr.and (definable5_uniformForcesMem.reindex
                          (fun | 0 => 5 | 1 => 4 | 2 => 0 | 3 => 3 | _ => 1))))))))))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine ((Delta0Pred.isFunction hTrans hNe 0).toDefinable.and hBody).of_iff fun ρ hρ =>
    and_congr_right fun hFn => forall_congr' fun β => imp_congr_right fun hβ => ?_
  have hβM : β ∈ M.carrier := hTrans (dom_mem (hρ 0)) hβ
  constructor
  · rintro ⟨pr, _, hMem, Pβ, leβ, rfl, v, _, hβv, B, _, rfl, hvB, QP, _, rfl, p', _, rfl, hUFM⟩
    have hvEq : apply (ρ 0) β = v := apply_eq_of_mem hFn hβv
    exact ⟨Pβ, leβ, hMem, hvEq.symm ▸ hvB, hvEq.symm ▸ hUFM⟩
  · rintro ⟨Pβ, leβ, hMem, hvB, hUFM⟩
    have hprM : ZFSet.pair Pβ leβ ∈ M.carrier := hTrans (ran_mem (hρ 2)) (mem_ran.mpr ⟨β, hMem⟩)
    have hPM := hTrans (hTrans hprM (ZFSet.mem_pair.mpr (Or.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
    have hLeM := hTrans (hTrans hprM (ZFSet.mem_pair.mpr (Or.inr rfl)))
      (ZFSet.mem_pair.mpr (Or.inr rfl))
    have hβv : ZFSet.pair β (apply (ρ 0) β) ∈ ρ 0 := pair_apply_mem hFn hβ
    exact ⟨_, mem_ran.mpr ⟨β, hMem⟩, hMem, Pβ, leβ, rfl, apply (ρ 0) β, mem_ran.mpr ⟨β, hβv⟩, hβv,
      spec.stageB β Pβ leβ, spec.stageB_mem β Pβ leβ hβM hPM hLeM, rfl, hvB,
      spec.stageQP β Pβ leβ, spec.stageQP_mem β Pβ leβ hβM hPM hLeM, rfl,
      restrict (ρ 0) β, restrict_mem (hρ 0) hβM, rfl, hUFM⟩

/-- Definability of the ordering condition `(p', p) ∈ csIterStepLe M spec α r`
(vars: `0=pr, 1=α, 2=r`). -/
private theorem definable_csIterStepLe_cond {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ) :
    DefinablePred M.carrier (fun ρ =>
      ∃ p' p, ρ 0 = ZFSet.pair p' p ∧ IsFunction p' ∧ IsFunction p ∧ dom p ⊆ dom p' ∧
        ∀ β ∈ dom p, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ ρ 2 ∧
          UniformForcesMem M.carrier Pβ leβ (restrict p' β)
            (opairName ∅ (apply p' β) (apply p β)) (spec.stageQle β Pβ leβ)) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hOp0 := definable3_opairName (M := M.carrier) (TransitiveModel.empty_mem M.carrier)
  have hRestr : DefinablePred M.carrier (fun ρ => ρ 0 = restrict (ρ 10) (ρ 8)) :=
    (pureDelta0_isRestrict 0 10 8).toPureFormula.toDefinablePred
  have hDomSub : DefinablePred M.carrier (fun ρ => dom (ρ 0) ⊆ dom (ρ 1)) :=
    (PureDelta0.ball_dom 0 (PureDelta0.mem_dom 0 2)).toPureFormula.toDefinablePred
  have hInner : DefinablePred M.carrier (fun ρ =>
      ∀ β ∈ dom (ρ 0), ∃ qpr ∈ ran (ρ 4), ZFSet.pair β qpr ∈ ρ 4 ∧
        ∃ Pβ leβ, qpr = ZFSet.pair Pβ leβ ∧
        ∃ v' ∈ ran (ρ 1), ZFSet.pair β v' ∈ ρ 1 ∧
        ∃ v ∈ ran (ρ 0), ZFSet.pair β v ∈ ρ 0 ∧
        ∃ Qle ∈ M.carrier, Qle = spec.stageQle β Pβ leβ ∧
        ∃ op ∈ M.carrier, op = opairName ∅ v' v ∧
        ∃ p0 ∈ M.carrier, p0 = restrict (ρ 1) β ∧
          UniformForcesMem M.carrier Pβ leβ p0 op Qle) :=
    (DefinablePred.ball_dom_ 0 (DefinablePred.bex_ran_ 5
      ((Delta0Pred.pair_mem hTrans hNe 1 0 6).toDefinable.and
        (DefinablePred.bex_pair_ 0 (DefinablePred.bex_ran_ 5
          ((Delta0Pred.pair_mem hTrans hNe 4 0 6).toDefinable.and
            (DefinablePred.bex_ran_ 5
              ((Delta0Pred.pair_mem hTrans hNe 5 0 6).toDefinable.and
                (DefinablePred.ex
                  ((spec.stageQle_def.reindex (fun | 0 => 6 | 1 => 4 | 2 => 3 | _ => 0)).and
                    (DefinablePred.ex
                      ((hOp0.reindex (fun | 0 => 3 | 1 => 2 | _ => 0)).and
                        (DefinablePred.ex
                          (hRestr.and (definable5_uniformForcesMem.reindex
                            (fun | 0 => 6 | 1 => 5 | 2 => 0 | 3 => 1 | _ => 2)))))))))))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine (DefinablePred.bex_pair_ 0
    ((Delta0Pred.isFunction hTrans hNe 1).toDefinable.and
      ((Delta0Pred.isFunction hTrans hNe 0).toDefinable.and
        (hDomSub.and hInner)))).of_iff fun ρ hρ => ?_
  refine exists_congr fun p' => exists_congr fun p => and_congr_right fun hpr =>
    and_congr_right fun hp'Fn => and_congr_right fun hpFn => and_congr_right fun hSub =>
    forall_congr' fun β => imp_congr_right fun hβ => ?_
  have hp'M : p' ∈ M.carrier :=
    hTrans (hTrans (hpr ▸ hρ 0) (ZFSet.mem_pair.mpr (Or.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
  have hpM : p ∈ M.carrier :=
    hTrans (hTrans (hpr ▸ hρ 0) (ZFSet.mem_pair.mpr (Or.inr rfl))) (ZFSet.mem_pair.mpr (Or.inr rfl))
  have hβM : β ∈ M.carrier := hTrans (dom_mem hpM) hβ
  constructor
  · rintro ⟨_, _, hMem, Pβ, leβ, rfl, v', _, hβv', v, _, hβv, Qle, _, rfl, op, _, rfl,
      p0, _, rfl, hUFM⟩
    rw [← apply_eq_of_mem hp'Fn hβv', ← apply_eq_of_mem hpFn hβv] at hUFM
    exact ⟨Pβ, leβ, hMem, hUFM⟩
  · rintro ⟨Pβ, leβ, hMem, hUFM⟩
    have hqprM : ZFSet.pair Pβ leβ ∈ M.carrier := hTrans (ran_mem (hρ 2)) (mem_ran.mpr ⟨β, hMem⟩)
    have hPM := hTrans (hTrans hqprM (ZFSet.mem_pair.mpr (Or.inl rfl)))
      (ZFSet.mem_singleton.mpr rfl)
    have hLeM := hTrans (hTrans hqprM (ZFSet.mem_pair.mpr (Or.inr rfl)))
      (ZFSet.mem_pair.mpr (Or.inr rfl))
    have hβv' : ZFSet.pair β (apply p' β) ∈ p' := pair_apply_mem hp'Fn (hSub hβ)
    have hβv : ZFSet.pair β (apply p β) ∈ p := pair_apply_mem hpFn hβ
    have hv'M := hTrans (ran_mem hp'M) (mem_ran.mpr ⟨β, hβv'⟩)
    have hvM := hTrans (ran_mem hpM) (mem_ran.mpr ⟨β, hβv⟩)
    exact ⟨_, mem_ran.mpr ⟨β, hMem⟩, hMem, Pβ, leβ, rfl, apply p' β, mem_ran.mpr ⟨β, hβv'⟩, hβv',
      apply p β, mem_ran.mpr ⟨β, hβv⟩, hβv,
      spec.stageQle β Pβ leβ, spec.stageQle_mem β Pβ leβ hβM hPM hLeM, rfl,
      opairName ∅ (apply p' β) (apply p β),
      opairName_mem (TransitiveModel.empty_mem M.carrier) hv'M hvM, rfl,
      restrict p' β, restrict_mem hp'M hβM, rfl, hUFM⟩

theorem csIterStepP_mem {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α r : ZFSet.{u}} (hαM : α ∈ M.carrier) (hrM : r ∈ M.carrier) :
    csIterStepP M spec α r ∈ M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have hUM := csIterStepU_mem spec hαM hrM
  have hCond : Definable1 M.carrier (fun p => IsFunction p ∧
      ∀ β ∈ dom p, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ r ∧
        apply p β ∈ spec.stageB β Pβ leβ ∧
        UniformForcesMem M.carrier Pβ leβ (restrict p β) (apply p β) (spec.stageQP β Pβ leβ)) :=
    (((definable_csIterStepP_cond spec).reindex
      (fun | 0 => 2 | 1 => 0 | _ => 1)).spec hαM |>.spec hrM).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hEq : csIterStepP M spec α r = ZFSet.sep (fun p => IsFunction p ∧
      ∀ β ∈ dom p, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ r ∧
        apply p β ∈ spec.stageB β Pβ leβ ∧
        UniformForcesMem M.carrier Pβ leβ (restrict p β) (apply p β) (spec.stageQP β Pβ leβ))
      (cntPartialFunsIn M.carrier α (csIterStepU M spec α r)) := by
    ext p; simp only [csIterStepP, ZFSet.mem_sep]
    exact and_congr_right fun hp =>
      ⟨fun h => ⟨((mem_cntPartialFunsIn hαM hUM).mp hp).2.2.1, h⟩, fun h => h.2⟩
  rw [hEq]
  exact TransitiveModel.sep_mem_of_definable hCond (cntPartialFunsIn_mem hαM hUM)

theorem csIterStepLe_mem {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α r : ZFSet.{u}} (hαM : α ∈ M.carrier) (hrM : r ∈ M.carrier) :
    csIterStepLe M spec α r ∈ M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have hPM := csIterStepP_mem spec hαM hrM
  have hUM := csIterStepU_mem spec hαM hrM
  have hCond : Definable1 M.carrier (fun pr =>
      ∃ p' p, pr = ZFSet.pair p' p ∧ IsFunction p' ∧ IsFunction p ∧ dom p ⊆ dom p' ∧
        ∀ β ∈ dom p, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ r ∧
          UniformForcesMem M.carrier Pβ leβ (restrict p' β)
            (opairName ∅ (apply p' β) (apply p β)) (spec.stageQle β Pβ leβ)) :=
    (((definable_csIterStepLe_cond spec).reindex
      (fun | 0 => 2 | 1 => 0 | _ => 1)).spec hαM |>.spec hrM).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hEq : csIterStepLe M spec α r = ZFSet.sep (fun pr =>
      ∃ p' p, pr = ZFSet.pair p' p ∧ IsFunction p' ∧ IsFunction p ∧ dom p ⊆ dom p' ∧
        ∀ β ∈ dom p, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ r ∧
          UniformForcesMem M.carrier Pβ leβ (restrict p' β)
            (opairName ∅ (apply p' β) (apply p β)) (spec.stageQle β Pβ leβ))
      (ZFSet.prod (csIterStepP M spec α r) (csIterStepP M spec α r)) := by
    ext pr; simp only [csIterStepLe, ZFSet.mem_sep]
    refine and_congr_right fun hpr => ?_
    obtain ⟨p', hp', p, hp, rfl⟩ := ZFSet.mem_prod.mp hpr
    have hp'Fn := ((mem_cntPartialFunsIn hαM hUM).mp (ZFSet.sep_subset hp')).2.2.1
    have hpFn := ((mem_cntPartialFunsIn hαM hUM).mp (ZFSet.sep_subset hp)).2.2.1
    constructor
    · rintro ⟨_, _, hEq', hSub, hAll⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq'
      exact ⟨p', p, rfl, hp'Fn, hpFn, hSub, hAll⟩
    · rintro ⟨_, _, hEq', _, _, hSub, hAll⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq'
      exact ⟨p', p, rfl, hSub, hAll⟩
  rw [hEq]
  exact TransitiveModel.sep_mem_of_definable hCond (TransitiveModel.prod_mem hPM hPM)

theorem csIterStep_mem {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α r : ZFSet.{u}} (hαM : α ∈ M.carrier) (hrM : r ∈ M.carrier) :
    csIterStep M spec α r ∈ M.carrier :=
  have : TransitiveModel M.carrier := M.model
  TransitiveModel.pair_mem (csIterStepP_mem spec hαM hrM) (csIterStepLe_mem spec hαM hrM)

private theorem definable3_csIterStepP {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ) :
    Definable3 M.carrier (fun α r P => P = csIterStepP M spec α r) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  -- Helper: `p ⊆ a × U ∧ IsCountableIn M (dom p)` (`0=p, 1=U, 2=α, 3=r, 4=P`)
  have hSubProd : DefinablePred M.carrier (fun ρ => ρ 0 ⊆ ZFSet.prod (ρ 2) (ρ 1)) :=
    (PureDelta0.ball 0 (PureDelta0.bex_pair 0
      ((PureDelta0.mem 1 5).and (PureDelta0.mem 0 4)))).toPureFormula.toDefinablePred.of_iff
      fun ρ _ => by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun h z hz => let ⟨a, b, hab, ha, hb⟩ := h z hz
            hab ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩,
          fun h z hz => let ⟨a, ha, b, hb, hab⟩ := ZFSet.mem_prod.mp (h hz); ⟨a, b, hab, ha, hb⟩⟩
  have hDomCnt : DefinablePred M.carrier (fun ρ => IsCountableIn M.carrier (dom (ρ 0))) :=
    (DefinablePred.ex ((Delta0Pred.isDom hTrans hNe 1 0).toDefinable.and
      (definable1_isCountableIn (M := M.carrier)))).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨_, _, hd, h⟩ => hd ▸ h, fun h => ⟨dom (ρ 0), dom_mem (hρ 0), rfl, h⟩⟩
  have hCondP := (definable_csIterStepP_cond spec).reindex (fun | 0 => 0 | 1 => 2 | _ => 3)
  have hMemPred : DefinablePred M.carrier (fun ρ =>
      ρ 0 ⊆ ZFSet.prod (ρ 2) (ρ 1) ∧ IsCountableIn M.carrier (dom (ρ 0)) ∧
      IsFunction (ρ 0) ∧ ∀ β ∈ dom (ρ 0), ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ ρ 3 ∧
        apply (ρ 0) β ∈ spec.stageB β Pβ leβ ∧
        UniformForcesMem M.carrier Pβ leβ (restrict (ρ 0) β) (apply (ρ 0) β)
          (spec.stageQP β Pβ leβ)) :=
    (hSubProd.and (hDomCnt.and hCondP)).of_iff fun _ _ => Iff.rfl
  -- `0=U, 1=α, 2=r, 3=P`
  have hEx : DefinablePred M.carrier (fun ρ =>
      ∃ U ∈ M.carrier, U = csIterStepU M spec (ρ 0) (ρ 1) ∧
        (∀ p ∈ ρ 2, p ⊆ ZFSet.prod (ρ 0) U ∧ IsCountableIn M.carrier (dom p) ∧
          IsFunction p ∧ ∀ β ∈ dom p, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ ρ 1 ∧
            apply p β ∈ spec.stageB β Pβ leβ ∧
            UniformForcesMem M.carrier Pβ leβ (restrict p β) (apply p β)
              (spec.stageQP β Pβ leβ)) ∧
        (∀ p ∈ M.carrier, (p ⊆ ZFSet.prod (ρ 0) U ∧ IsCountableIn M.carrier (dom p) ∧
          IsFunction p ∧ ∀ β ∈ dom p, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ ρ 1 ∧
            apply p β ∈ spec.stageB β Pβ leβ ∧
            UniformForcesMem M.carrier Pβ leβ (restrict p β) (apply p β)
              (spec.stageQP β Pβ leβ)) → p ∈ ρ 2)) :=
    (DefinablePred.ex (((definable3_csIterStepU spec).reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).and
      ((DefinablePred.ball hTrans 3 hMemPred).and
        (DefinablePred.all (hMemPred.imp (Delta0Pred.mem hNe 0 4).toDefinable))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hEx.of_iff fun ρ hρ => ?_
  have hUM := csIterStepU_mem spec (hρ 0) (hρ 1)
  constructor
  · rintro ⟨U, _, rfl, h1, h2⟩
    ext p; simp only [csIterStepP, ZFSet.mem_sep, mem_cntPartialFunsIn (hρ 0) hUM]
    constructor
    · intro hp
      obtain ⟨hSub, hCnt, hFn, hAll⟩ := h1 p hp
      exact ⟨⟨hTrans (hρ 2) hp, hSub, hFn, hCnt⟩, hAll⟩
    · rintro ⟨⟨hpM, hSub, hFn, hCnt⟩, hAll⟩
      exact h2 p hpM ⟨hSub, hCnt, hFn, hAll⟩
  · intro heq; rw [heq]
    refine ⟨csIterStepU M spec (ρ 0) (ρ 1), hUM, rfl, fun p hp => ?_, fun p hpM hpC => ?_⟩
    · obtain ⟨hpCnt, hAll⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨_, hSub, hFn, hCnt⟩ := (mem_cntPartialFunsIn (hρ 0) hUM).mp hpCnt
      exact ⟨hSub, hCnt, hFn, hAll⟩
    · obtain ⟨hSub, hCnt, hFn, hAll⟩ := hpC
      exact ZFSet.mem_sep.mpr ⟨(mem_cntPartialFunsIn (hρ 0) hUM).mpr ⟨hpM, hSub, hFn, hCnt⟩, hAll⟩

theorem definable3_csIterStep {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ) :
    Definable3 M.carrier (fun α r y => y = csIterStep M spec α r) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  -- `0=L, 1=P, 2=α, 3=r, 4=y`
  have hCondLe := (definable_csIterStepLe_cond spec).reindex (fun | 0 => 0 | 1 => 3 | _ => 4)
  have hL1 : DefinablePred M.carrier (fun ρ =>
      ∀ pr ∈ ρ 0, (∃ p' ∈ ρ 1, ∃ p ∈ ρ 1, pr = ZFSet.pair p' p) ∧
        ∃ p' p, pr = ZFSet.pair p' p ∧ IsFunction p' ∧ IsFunction p ∧ dom p ⊆ dom p' ∧
          ∀ β ∈ dom p, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ ρ 3 ∧
            UniformForcesMem M.carrier Pβ leβ (restrict p' β)
              (opairName ∅ (apply p' β) (apply p β)) (spec.stageQle β Pβ leβ)) :=
    (DefinablePred.ball hTrans 0
      ((DefinablePred.bex hTrans 2 (DefinablePred.bex hTrans 3
        (Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable)).and hCondLe)).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  -- `0=pr, 1=p, 2=p', 3=L, 4=P, 5=α, 6=r, 7=y`
  have hCondLe2 := (definable_csIterStepLe_cond spec).reindex (fun | 0 => 0 | 1 => 5 | _ => 6)
  have hL2 : DefinablePred M.carrier (fun ρ =>
      ∀ p' ∈ ρ 1, ∀ p ∈ ρ 1, ∀ pr ∈ M.carrier, pr = ZFSet.pair p' p →
        (∃ p'₁ p₁, pr = ZFSet.pair p'₁ p₁ ∧ IsFunction p'₁ ∧ IsFunction p₁ ∧ dom p₁ ⊆ dom p'₁ ∧
          ∀ β ∈ dom p₁, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ ρ 3 ∧
            UniformForcesMem M.carrier Pβ leβ (restrict p'₁ β)
              (opairName ∅ (apply p'₁ β) (apply p₁ β)) (spec.stageQle β Pβ leβ)) →
        pr ∈ ρ 0) :=
    (DefinablePred.ball hTrans 1 (DefinablePred.ball hTrans 2 (DefinablePred.all
      ((Delta0Pred.isPair hTrans hNe 2 1 0).toDefinable.imp
        (hCondLe2.imp (Delta0Pred.mem hNe 0 3).toDefinable))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hEx : DefinablePred M.carrier (fun ρ =>
      ∃ P ∈ M.carrier, ∃ L ∈ M.carrier, ρ 2 = ZFSet.pair P L ∧
        P = csIterStepP M spec (ρ 0) (ρ 1) ∧
        (∀ pr ∈ L, (∃ p' ∈ P, ∃ p ∈ P, pr = ZFSet.pair p' p) ∧
          ∃ p' p, pr = ZFSet.pair p' p ∧ IsFunction p' ∧ IsFunction p ∧ dom p ⊆ dom p' ∧
            ∀ β ∈ dom p, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ ρ 1 ∧
              UniformForcesMem M.carrier Pβ leβ (restrict p' β)
                (opairName ∅ (apply p' β) (apply p β)) (spec.stageQle β Pβ leβ)) ∧
        (∀ p' ∈ P, ∀ p ∈ P, ∀ pr ∈ M.carrier, pr = ZFSet.pair p' p →
          (∃ p'₁ p₁, pr = ZFSet.pair p'₁ p₁ ∧ IsFunction p'₁ ∧ IsFunction p₁ ∧ dom p₁ ⊆ dom p'₁ ∧
            ∀ β ∈ dom p₁, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ ρ 1 ∧
              UniformForcesMem M.carrier Pβ leβ (restrict p'₁ β)
                (opairName ∅ (apply p'₁ β) (apply p₁ β)) (spec.stageQle β Pβ leβ)) →
          pr ∈ L)) :=
    (DefinablePred.ex (DefinablePred.ex
      ((Delta0Pred.isPair hTrans hNe 1 0 4).toDefinable.and
        (((definable3_csIterStepP spec).reindex (fun | 0 => 2 | 1 => 3 | _ => 1)).and
          (hL1.and hL2))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hEx.of_iff fun ρ hρ => ?_
  have hPM := csIterStepP_mem spec (hρ 0) (hρ 1)
  have hLM := csIterStepLe_mem spec (hρ 0) (hρ 1)
  have hUM := csIterStepU_mem spec (hρ 0) (hρ 1)
  constructor
  · rintro ⟨P, _, L, _, hy, rfl, h1, h2⟩
    have hLEq : L = csIterStepLe M spec (ρ 0) (ρ 1) := by
      ext pr; simp only [csIterStepLe, ZFSet.mem_sep]
      constructor
      · intro hpr
        obtain ⟨⟨p', hp', p, hp, rfl⟩, _, _, hEq, _, _, hSub, hAll⟩ := h1 pr hpr
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨hp', hp⟩, p', p, rfl, hSub, hAll⟩
      · rintro ⟨hProd, p', p, rfl, hSub, hAll⟩
        obtain ⟨hp', hp⟩ := ZFSet.pair_mem_prod.mp hProd
        have hp'Fn := ((mem_cntPartialFunsIn (hρ 0) hUM).mp
          (ZFSet.sep_subset (show p' ∈ csIterStepP M spec (ρ 0) (ρ 1) from hp'))).2.2.1
        have hpFn := ((mem_cntPartialFunsIn (hρ 0) hUM).mp
          (ZFSet.sep_subset (show p ∈ csIterStepP M spec (ρ 0) (ρ 1) from hp))).2.2.1
        exact h2 p' hp' p hp _ (TransitiveModel.pair_mem (hTrans hPM hp') (hTrans hPM hp)) rfl
          ⟨p', p, rfl, hp'Fn, hpFn, hSub, hAll⟩
    rw [hy, hLEq]; rfl
  · intro hy
    refine ⟨csIterStepP M spec (ρ 0) (ρ 1), hPM, csIterStepLe M spec (ρ 0) (ρ 1), hLM, hy, rfl,
      fun pr hpr => ?_, fun p' hp' p hp pr _ hEqP hC => ?_⟩
    · unfold csIterStepLe at hpr
      obtain ⟨hProd, p', p, rfl, hSub, hAll⟩ := ZFSet.mem_sep.mp hpr
      obtain ⟨hp', hp⟩ := ZFSet.pair_mem_prod.mp hProd
      have hp'Fn := ((mem_cntPartialFunsIn (hρ 0) hUM).mp
        (ZFSet.sep_subset (show p' ∈ csIterStepP M spec (ρ 0) (ρ 1) from hp'))).2.2.1
      have hpFn := ((mem_cntPartialFunsIn (hρ 0) hUM).mp
        (ZFSet.sep_subset (show p ∈ csIterStepP M spec (ρ 0) (ρ 1) from hp))).2.2.1
      exact ⟨⟨p', hp', p, hp, rfl⟩, p', p, rfl, hp'Fn, hpFn, hSub, hAll⟩
    · subst hEqP
      obtain ⟨_, _, hEq, _, _, hSub, hAll⟩ := hC
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      unfold csIterStepLe
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp', hp⟩, p', p, rfl, hSub, hAll⟩

/-- The full recursion graph `α ↦ (P_α, le_α)` for `α ∈ insert κ κ` (i.e. `α ≤ κ`). -/
def csIterGraph (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ) : ZFSet.{u} :=
  wfRecGraph (csIterStep M spec) (insert κ κ)

theorem csIterGraph_mem {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ) :
    csIterGraph M spec ∈ M.carrier :=
  have : TransitiveModel M.carrier := M.model
  wfRecGraph_mem (fun _ hα _ hr => csIterStep_mem spec hα hr) (definable3_csIterStep spec)
    (TransitiveModel.insert_mem spec.κ_mem spec.κ_mem)

/-- The condition set `P_α` at stage `α` of the CS iteration. -/
def csIterP (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ) (α : ZFSet.{u}) : ZFSet.{u} :=
  csIterStepP M spec α (wfRecGraph (csIterStep M spec) α)

/-- The ordering `le_α` at stage `α` of the CS iteration. -/
def csIterLe (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ) (α : ZFSet.{u}) : ZFSet.{u} :=
  csIterStepLe M spec α (wfRecGraph (csIterStep M spec) α)

theorem wfRec_csIterStep (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ) (α : ZFSet.{u}) :
    wfRec (csIterStep M spec) α = ZFSet.pair (csIterP M spec α) (csIterLe M spec α) := by
  rw [wfRec_eq]; rfl

theorem pair_mem_wfRecGraph_csIter {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α β Pβ leβ : ZFSet.{u}} :
    ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ wfRecGraph (csIterStep M spec) α ↔
      β ∈ α ∧ Pβ = csIterP M spec β ∧ leβ = csIterLe M spec β := by
  rw [mem_wfRecGraph]
  constructor
  · rintro ⟨β', hβ', hp⟩
    obtain ⟨rfl, h2⟩ := ZFSet.pair_inj.mp hp
    rw [wfRec_csIterStep] at h2
    obtain ⟨hP, hLe⟩ := ZFSet.pair_inj.mp h2
    exact ⟨hβ', hP, hLe⟩
  · rintro ⟨hβ, rfl, rfl⟩
    exact ⟨β, hβ, by rw [wfRec_csIterStep]⟩

theorem csIterP_mem {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α : ZFSet.{u}} (hαM : α ∈ M.carrier) : csIterP M spec α ∈ M.carrier :=
  have : TransitiveModel M.carrier := M.model
  csIterStepP_mem spec hαM
    (wfRecGraph_mem (fun _ hx _ hr => csIterStep_mem spec hx hr) (definable3_csIterStep spec) hαM)

theorem csIterLe_mem {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α : ZFSet.{u}} (hαM : α ∈ M.carrier) : csIterLe M spec α ∈ M.carrier :=
  have : TransitiveModel M.carrier := M.model
  csIterStepLe_mem spec hαM
    (wfRecGraph_mem (fun _ hx _ hr => csIterStep_mem spec hx hr) (definable3_csIterStep spec) hαM)

/-- Characterization of `p ∈ csIterP M spec α` using `UniformForcesMem`. -/
theorem mem_csIterP_raw {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α p : ZFSet.{u}} (hαM : α ∈ M.carrier) :
    p ∈ csIterP M spec α ↔
      p ∈ M.carrier ∧ IsFunction p ∧ dom p ⊆ α ∧ IsCountableIn M.carrier (dom p) ∧
      ∀ β ∈ dom p,
        apply p β ∈ spec.stageB β (csIterP M spec β) (csIterLe M spec β) ∧
        UniformForcesMem M.carrier (csIterP M spec β) (csIterLe M spec β)
          (restrict p β) (apply p β) (spec.stageQP β (csIterP M spec β) (csIterLe M spec β)) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hrM : wfRecGraph (csIterStep M spec) α ∈ M.carrier :=
    wfRecGraph_mem (fun _ hx _ hr => csIterStep_mem spec hx hr) (definable3_csIterStep spec) hαM
  have hUM := csIterStepU_mem spec hαM hrM
  have hrFn : IsFunction (wfRecGraph (csIterStep M spec) α) :=
    ⟨fun _ hp => let ⟨y, _, hy⟩ := mem_wfRecGraph.mp hp; ⟨y, wfRec (csIterStep M spec) y, hy⟩,
     fun _ _ _ h1 h2 => by
       obtain ⟨_, _, hp1⟩ := mem_wfRecGraph.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
       obtain ⟨_, _, hp2⟩ := mem_wfRecGraph.mp h2; obtain ⟨hEq, rfl⟩ := ZFSet.pair_inj.mp hp2
       exact congrArg (wfRec (csIterStep M spec)) hEq⟩
  unfold csIterP csIterStepP
  rw [ZFSet.mem_sep, mem_cntPartialFunsIn hαM hUM]
  constructor
  · rintro ⟨⟨hpM, hpSub, hpFn, hpCnt⟩, hAll⟩
    have hDomSub : dom p ⊆ α := fun β hβ => by
      obtain ⟨v, hβv⟩ := mem_dom.mp hβ; exact (ZFSet.pair_mem_prod.mp (hpSub hβv)).1
    refine ⟨hpM, hpFn, hDomSub, hpCnt, fun β hβ => ?_⟩
    obtain ⟨Pβ, leβ, hMem, hB, hUFM⟩ := hAll β hβ
    obtain ⟨_, rfl, rfl⟩ := (pair_mem_wfRecGraph_csIter spec).mp hMem
    exact ⟨hB, hUFM⟩
  · rintro ⟨hpM, hpFn, hDomSub, hpCnt, hAll⟩
    have hpSub : p ⊆ ZFSet.prod α (csIterStepU M spec α (wfRecGraph (csIterStep M spec) α)) := by
      intro z hz
      obtain ⟨β, v, rfl⟩ := hpFn.1 z hz
      have hβd : β ∈ dom p := mem_dom.mpr ⟨v, hz⟩
      have hveq : apply p β = v := apply_eq_of_mem hpFn hz
      refine ZFSet.pair_mem_prod.mpr ⟨hDomSub hβd, (mem_csIterStepU spec hαM hrM).mpr
        ⟨hrFn, β, hDomSub hβd, csIterP M spec β, csIterLe M spec β,
          (pair_mem_wfRecGraph_csIter spec).mpr ⟨hDomSub hβd, rfl, rfl⟩,
          hveq ▸ (hAll β hβd).1⟩⟩
    exact ⟨⟨hpM, hpSub, hpFn, hpCnt⟩, fun β hβ =>
      ⟨csIterP M spec β, csIterLe M spec β,
        (pair_mem_wfRecGraph_csIter spec).mpr ⟨hDomSub hβ, rfl, rfl⟩, hAll β hβ⟩⟩

/-- Characterization of `(p', p) ∈ csIterLe M spec α` using `UniformForcesMem`. -/
theorem mem_csIterLe_raw {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α p' p : ZFSet.{u}} (hαM : α ∈ M.carrier) :
    ZFSet.pair p' p ∈ csIterLe M spec α ↔
      p' ∈ csIterP M spec α ∧ p ∈ csIterP M spec α ∧ dom p ⊆ dom p' ∧
      ∀ β ∈ dom p,
        UniformForcesMem M.carrier (csIterP M spec β) (csIterLe M spec β) (restrict p' β)
          (opairName ∅ (apply p' β) (apply p β))
          (spec.stageQle β (csIterP M spec β) (csIterLe M spec β)) := by
  unfold csIterLe csIterStepLe
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hp', hp⟩, _, _, hEq, hSub, hAll⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    refine ⟨hp', hp, hSub, fun β hβ => ?_⟩
    obtain ⟨Pβ, leβ, hMem, hUFM⟩ := hAll β hβ
    obtain ⟨_, rfl, rfl⟩ := (pair_mem_wfRecGraph_csIter spec).mp hMem
    exact hUFM
  · rintro ⟨hp', hp, hSub, hAll⟩
    have hDomSub := ((mem_csIterP_raw spec hαM).mp hp).2.2.1
    exact ⟨⟨hp', hp⟩, p', p, rfl, hSub, fun β hβ =>
      ⟨csIterP M spec β, csIterLe M spec β,
        (pair_mem_wfRecGraph_csIter spec).mpr ⟨hDomSub hβ, rfl, rfl⟩, hAll β hβ⟩⟩

theorem empty_mem_csIterP {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α : ZFSet.{u}} (hαM : α ∈ M.carrier) : (∅ : ZFSet.{u}) ∈ csIterP M spec α := by
  have : TransitiveModel M.carrier := M.model
  rw [mem_csIterP_raw spec hαM]
  have hDom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp only [mem_dom, ZFSet.notMem_empty,
      exists_const]
  refine ⟨TransitiveModel.empty_mem M.carrier,
    ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩,
    by rw [hDom0]; exact fun _ h => (ZFSet.notMem_empty _ h).elim,
    by rw [hDom0]; exact isCountableIn_empty,
    fun _ h => (ZFSet.notMem_empty _ (hDom0 ▸ h)).elim⟩

theorem csIterP_mono {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β α : ZFSet.{u}} (hβM : β ∈ M.carrier) (hαM : α ∈ M.carrier) (hβα : β ⊆ α) :
    csIterP M spec β ⊆ csIterP M spec α := fun p hp => by
  obtain ⟨hpM, hpFn, hDom, hCnt, hAll⟩ := (mem_csIterP_raw spec hβM).mp hp
  exact (mem_csIterP_raw spec hαM).mpr ⟨hpM, hpFn, fun γ hγ => hβα (hDom hγ), hCnt, hAll⟩

theorem csIterP_restrict_mem {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β α p : ZFSet.{u}} (hβOrd : ZFSet.IsOrdinal β) (hβM : β ∈ M.carrier) (hαM : α ∈ M.carrier)
    (hp : p ∈ csIterP M spec α) : restrict p β ∈ csIterP M spec β := by
  have : TransitiveModel M.carrier := M.model
  obtain ⟨hpM, hpFn, _, hCnt, hAll⟩ := (mem_csIterP_raw spec hαM).mp hp
  have hRM := restrict_mem hpM hβM
  have hRFn : IsFunction (restrict p β) :=
    ⟨fun z hz => hpFn.1 z (mem_restrict.mp hz).1,
     fun x y₁ y₂ h1 h2 => hpFn.2 x y₁ y₂ (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩
  have hDomSub : dom (restrict p β) ⊆ β := fun γ hγ => by
    obtain ⟨v, hγv⟩ := mem_dom.mp hγ
    obtain ⟨_, γ', hγ'β, v', hEq⟩ := mem_restrict.mp hγv
    exact (ZFSet.pair_inj.mp hEq).1 ▸ hγ'β
  have hDomSubP : dom (restrict p β) ⊆ dom p := fun γ hγ => by
    obtain ⟨v, hγv⟩ := mem_dom.mp hγ; exact mem_dom.mpr ⟨v, (mem_restrict.mp hγv).1⟩
  refine (mem_csIterP_raw spec hβM).mpr ⟨hRM, hRFn, hDomSub,
    isCountableIn_of_subset (dom_mem hRM) (dom_mem hpM) hDomSubP hCnt, fun γ hγ => ?_⟩
  have hγβ : γ ∈ β := hDomSub hγ
  have hγSub : γ ⊆ β := hβOrd.isTransitive γ hγβ
  have hAppEq : apply (restrict p β) γ = apply p γ :=
    apply_eq_of_mem hpFn (mem_restrict.mp (pair_apply_mem hRFn hγ)).1 |>.symm
  rw [restrict_restrict_of_subset hγSub, hAppEq]
  exact hAll γ (hDomSubP hγ)

/-- Simultaneous inductive proof that `(csIterP M spec α, csIterLe M spec α, ∅)` is a
`ForcingPoset M.carrier` for every `α ∈ insert κ κ` (i.e. `α ≤ κ`). -/
theorem csIter_isPreorder_all {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ) :
    ∀ α ∈ insert κ κ,
      (∀ p ∈ csIterP M spec α, ZFSet.pair p p ∈ csIterLe M spec α) ∧
      (∀ p₁ p₂ p₃, ZFSet.pair p₁ p₂ ∈ csIterLe M spec α →
        ZFSet.pair p₂ p₃ ∈ csIterLe M spec α → ZFSet.pair p₁ p₃ ∈ csIterLe M spec α) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  intro α hα
  refine ZFSet.mem_wf.induction
    (C := fun γ => γ ∈ insert κ κ →
      (∀ p ∈ csIterP M spec γ, ZFSet.pair p p ∈ csIterLe M spec γ) ∧
      (∀ p₁ p₂ p₃, ZFSet.pair p₁ p₂ ∈ csIterLe M spec γ →
        ZFSet.pair p₂ p₃ ∈ csIterLe M spec γ → ZFSet.pair p₁ p₃ ∈ csIterLe M spec γ))
    α (fun α ih hα => ?_) hα
  have hαM : α ∈ M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | hακ
    · exact spec.κ_mem
    · exact hTrans spec.κ_mem hακ
  have hαSub : α ⊆ κ := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | hακ
    · exact fun _ h => h
    · exact spec.κ_ord.isTransitive α hακ
  -- For any `β ∈ α`, we have `P_β : ForcingPoset M.carrier` by IH!
  let mkPoset : ∀ {β}, β ∈ α → ForcingPoset M.carrier := fun {β} hβα =>
    let hβκ : β ∈ κ := hαSub hβα
    let hβM : β ∈ M.carrier := hTrans spec.κ_mem hβκ
    let ⟨hReflβ, hTransβ⟩ := ih β hβα (ZFSet.mem_insert_of_mem _ hβκ)
    { P := csIterP M spec β
      le := csIterLe M spec β
      one := ∅
      P_mem := csIterP_mem spec hβM
      le_mem := csIterLe_mem spec hβM
      one_mem := TransitiveModel.empty_mem M.carrier
      one_mem_P := empty_mem_csIterP spec hβM
      le_subset := by unfold csIterLe csIterStepLe; exact ZFSet.sep_subset
      le_refl := hReflβ
      le_trans := fun _ _ _ => hTransβ _ _ _
      le_one := fun p hp => (mem_csIterLe_raw spec hβM).mpr
        ⟨hp, empty_mem_csIterP spec hβM, fun z hz => by
          obtain ⟨v, hzv⟩ := mem_dom.mp hz; exact (ZFSet.notMem_empty _ hzv).elim,
         fun z hz => by obtain ⟨v, hzv⟩ := mem_dom.mp hz; exact (ZFSet.notMem_empty _ hzv).elim⟩ }
  constructor
  · intro p hp
    obtain ⟨hpM, hpFn, hDomSub, _, hAll⟩ := (mem_csIterP_raw spec hαM).mp hp
    refine (mem_csIterLe_raw spec hαM).mpr ⟨hp, hp, fun _ h => h, fun β hβ => ?_⟩
    have hβα : β ∈ α := hDomSub hβ
    have hβκ : β ∈ κ := hαSub hβα
    have hβOrd : ZFSet.IsOrdinal β := spec.κ_ord.mem hβκ
    have hβM : β ∈ M.carrier := hTrans spec.κ_mem hβκ
    let Pβ := mkPoset hβα
    obtain ⟨Qβ, hQB, hQQP, hQQle, _⟩ := spec.stage_forced β hβκ Pβ rfl
    have hrPβ : restrict p β ∈ Pβ.P := csIterP_restrict_mem spec hβOrd hβM hαM hp
    have hrM : restrict p β ∈ M.carrier := hTrans Pβ.P_mem hrPβ
    have hvB : apply p β ∈ Qβ.B := hQB ▸ (hAll β hβ).1
    have hvM : apply p β ∈ M.carrier := hTrans Qβ.B_mem hvB
    have hMemF : ForcesMem Pβ (restrict p β) (apply p β) Qβ.qP := by
      rw [hQQP]
      exact (uniformForcesMem_iff_forcesMem Pβ hrM hvM
        (spec.stageQP_mem β Pβ.P Pβ.le hβM Pβ.P_mem Pβ.le_mem)).mp (hAll β hβ).2
    rw [← hQQle]
    refine (uniformForcesMem_iff_forcesMem Pβ hrM
      (opairName_mem (TransitiveModel.empty_mem M.carrier) hvM hvM) Qβ.Q_le_mem).mpr ?_
    rw [forcesMem_iff_forall_generic M Pβ hrPβ
      (opairName_mem Pβ.one_mem hvM hvM) Qβ.Q_le_mem
      (isName_opairName Pβ.one_mem_P (Qβ.B_names _ hvB) (Qβ.B_names _ hvB)) Qβ.Q_le_name]
    intro G hG hrG
    rw [val_opairName hG.one_mem, ← Qβ.eval_le hG]
    exact (Qβ.eval hG).le_refl _ (by
      rw [Qβ.eval_P hG]
      exact (truth_mem hG hvM Qβ.Q_P_mem (Qβ.B_names _ hvB) Qβ.Q_P_name).mpr ⟨_, hrG, hMemF⟩)
  · intro p₁ p₂ p₃ h12 h23
    obtain ⟨hp₁, hp₂, hSub12, hAll12⟩ := (mem_csIterLe_raw spec hαM).mp h12
    obtain ⟨_, hp₃, hSub23, hAll23⟩ := (mem_csIterLe_raw spec hαM).mp h23
    have hp₁Spec := (mem_csIterP_raw spec hαM).mp hp₁
    have hp₂Spec := (mem_csIterP_raw spec hαM).mp hp₂
    have hp₃Spec := (mem_csIterP_raw spec hαM).mp hp₃
    refine (mem_csIterLe_raw spec hαM).mpr
      ⟨hp₁, hp₃, fun β hβ => hSub12 (hSub23 hβ), fun β hβ => ?_⟩
    have hβα : β ∈ α := hp₃Spec.2.2.1 hβ
    have hβκ : β ∈ κ := hαSub hβα
    have hβOrd : ZFSet.IsOrdinal β := spec.κ_ord.mem hβκ
    have hβM : β ∈ M.carrier := hTrans spec.κ_mem hβκ
    let Pβ := mkPoset hβα
    obtain ⟨Qβ, hQB, _, hQQle, _⟩ := spec.stage_forced β hβκ Pβ rfl
    have hr₁ : restrict p₁ β ∈ Pβ.P := csIterP_restrict_mem spec hβOrd hβM hαM hp₁
    have hr₂ : restrict p₂ β ∈ Pβ.P := csIterP_restrict_mem spec hβOrd hβM hαM hp₂
    -- `restrict p₁ β ≤_β restrict p₂ β`:
    have hr12 : Pβ.Le (restrict p₁ β) (restrict p₂ β) := by
      refine (mem_csIterLe_raw spec hβM).mpr ⟨hr₁, hr₂, fun γ hγ => ?_, fun γ hγ => ?_⟩
      · obtain ⟨v, hγv⟩ := mem_dom.mp hγ
        obtain ⟨hγv2, γ', hγ'β, v', hEq⟩ := mem_restrict.mp hγv
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        have hγ1 : γ ∈ dom p₁ := hSub12 (mem_dom.mpr ⟨v, hγv2⟩)
        exact mem_dom.mpr ⟨apply p₁ γ, mem_restrict.mpr
          ⟨pair_apply_mem hp₁Spec.2.1 hγ1, γ, hγ'β, apply p₁ γ, rfl⟩⟩
      · obtain ⟨v, hγv⟩ := mem_dom.mp hγ
        obtain ⟨hγv2, γ', hγ'β, v', hEq⟩ := mem_restrict.mp hγv
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        have hγd2 : γ ∈ dom p₂ := mem_dom.mpr ⟨v, hγv2⟩
        have hγd1 : γ ∈ dom p₁ := hSub12 hγd2
        have hγSub : γ ⊆ β := hβOrd.isTransitive γ hγ'β
        have ha1 : apply (restrict p₁ β) γ = apply p₁ γ :=
          apply_eq_of_mem ((mem_csIterP_raw spec hβM).mp hr₁).2.1
            (mem_restrict.mpr ⟨pair_apply_mem hp₁Spec.2.1 hγd1, γ, hγ'β, apply p₁ γ, rfl⟩)
        have ha2 : apply (restrict p₂ β) γ = apply p₂ γ :=
          apply_eq_of_mem ((mem_csIterP_raw spec hβM).mp hr₂).2.1
            (mem_restrict.mpr ⟨pair_apply_mem hp₂Spec.2.1 hγd2, γ, hγ'β, apply p₂ γ, rfl⟩)
        rw [restrict_restrict_of_subset hγSub, ha1, ha2]
        exact hAll12 γ hγd2
    have hv₁B : apply p₁ β ∈ Qβ.B := hQB ▸ (hp₁Spec.2.2.2.2 β (hSub12 (hSub23 hβ))).1
    have hv₂B : apply p₂ β ∈ Qβ.B := hQB ▸ (hp₂Spec.2.2.2.2 β (hSub23 hβ)).1
    have hv₃B : apply p₃ β ∈ Qβ.B := hQB ▸ (hp₃Spec.2.2.2.2 β hβ).1
    have hv₁M := hTrans Qβ.B_mem hv₁B
    have hv₂M := hTrans Qβ.B_mem hv₂B
    have hv₃M := hTrans Qβ.B_mem hv₃B
    have hr₁M := hTrans Pβ.P_mem hr₁
    have hr₂M := hTrans Pβ.P_mem hr₂
    have hF12 : ForcesMem Pβ (restrict p₁ β) (opairName ∅ (apply p₁ β) (apply p₂ β)) Qβ.qLe := by
      rw [hQQle]
      exact (uniformForcesMem_iff_forcesMem Pβ hr₁M
        (opairName_mem (TransitiveModel.empty_mem M.carrier) hv₁M hv₂M)
        (spec.stageQle_mem β Pβ.P Pβ.le hβM Pβ.P_mem Pβ.le_mem)).mp (hAll12 β (hSub23 hβ))
    have hF23 : ForcesMem Pβ (restrict p₂ β) (opairName ∅ (apply p₂ β) (apply p₃ β)) Qβ.qLe := by
      rw [hQQle]
      exact (uniformForcesMem_iff_forcesMem Pβ hr₂M
        (opairName_mem (TransitiveModel.empty_mem M.carrier) hv₂M hv₃M)
        (spec.stageQle_mem β Pβ.P Pβ.le hβM Pβ.P_mem Pβ.le_mem)).mp (hAll23 β hβ)
    rw [← hQQle]
    refine (uniformForcesMem_iff_forcesMem Pβ hr₁M
      (opairName_mem (TransitiveModel.empty_mem M.carrier) hv₁M hv₃M) Qβ.Q_le_mem).mpr ?_
    rw [forcesMem_iff_forall_generic M Pβ hr₁
      (opairName_mem Pβ.one_mem hv₁M hv₃M) Qβ.Q_le_mem
      (isName_opairName Pβ.one_mem_P (Qβ.B_names _ hv₁B) (Qβ.B_names _ hv₃B)) Qβ.Q_le_name]
    intro G hG hr₁G
    have hr₂G : restrict p₂ β ∈ G := hG.upward hr₁G hr₂ hr12
    have hG12 : (Qβ.eval hG).Le (val G (apply p₁ β)) (val G (apply p₂ β)) := by
      change ZFSet.pair (val G (apply p₁ β)) (val G (apply p₂ β)) ∈ (Qβ.eval hG).le
      rw [Qβ.eval_le hG, ← val_opairName hG.one_mem]
      exact (truth_mem hG (opairName_mem Pβ.one_mem hv₁M hv₂M) Qβ.Q_le_mem
        (isName_opairName Pβ.one_mem_P (Qβ.B_names _ hv₁B) (Qβ.B_names _ hv₂B)) Qβ.Q_le_name).mpr
        ⟨_, hr₁G, hF12⟩
    have hG23 : (Qβ.eval hG).Le (val G (apply p₂ β)) (val G (apply p₃ β)) := by
      change ZFSet.pair (val G (apply p₂ β)) (val G (apply p₃ β)) ∈ (Qβ.eval hG).le
      rw [Qβ.eval_le hG, ← val_opairName hG.one_mem]
      exact (truth_mem hG (opairName_mem Pβ.one_mem hv₂M hv₃M) Qβ.Q_le_mem
        (isName_opairName Pβ.one_mem_P (Qβ.B_names _ hv₂B) (Qβ.B_names _ hv₃B)) Qβ.Q_le_name).mpr
        ⟨_, hr₂G, hF23⟩
    rw [val_opairName hG.one_mem, ← Qβ.eval_le hG]
    exact hG12.trans hG23

/-- The forcing poset `P_α` at stage `α ≤ κ` (`α ∈ insert κ κ`) of the CS iteration. -/
def csIterPoset (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α : ZFSet.{u}} (hα : α ∈ insert κ κ) : ForcingPoset M.carrier :=
  { P := csIterP M spec α
    le := csIterLe M spec α
    one := ∅
    P_mem := by
      have : TransitiveModel M.carrier := M.model
      exact csIterP_mem spec (by
        rcases ZFSet.mem_insert_iff.mp hα with rfl | hακ
        · exact spec.κ_mem
        · exact TransitiveModel.trans spec.κ_mem hακ)
    le_mem := by
      have : TransitiveModel M.carrier := M.model
      exact csIterLe_mem spec (by
        rcases ZFSet.mem_insert_iff.mp hα with rfl | hακ
        · exact spec.κ_mem
        · exact TransitiveModel.trans spec.κ_mem hακ)
    one_mem := TransitiveModel.empty_mem M.carrier
    one_mem_P := by
      have : TransitiveModel M.carrier := M.model
      exact empty_mem_csIterP spec (by
        rcases ZFSet.mem_insert_iff.mp hα with rfl | hακ
        · exact spec.κ_mem
        · exact TransitiveModel.trans spec.κ_mem hακ)
    le_subset := by unfold csIterLe csIterStepLe; exact ZFSet.sep_subset
    le_refl := (csIter_isPreorder_all spec α hα).1
    le_trans := fun _ _ _ => (csIter_isPreorder_all spec α hα).2 _ _ _
    le_one := fun p hp => by
      have : TransitiveModel M.carrier := M.model
      have hαM : α ∈ M.carrier := by
        rcases ZFSet.mem_insert_iff.mp hα with rfl | hακ
        · exact spec.κ_mem
        · exact TransitiveModel.trans spec.κ_mem hακ
      exact (mem_csIterLe_raw spec hαM).mpr
        ⟨hp, empty_mem_csIterP spec hαM, fun z hz => by
          obtain ⟨v, hzv⟩ := mem_dom.mp hz; exact (ZFSet.notMem_empty _ hzv).elim,
         fun z hz => by obtain ⟨v, hzv⟩ := mem_dom.mp hz; exact (ZFSet.notMem_empty _ hzv).elim⟩ }

/-- Stage-`β` forced poset data `Q_β` over `P_β = csIterPoset M spec β` for `β ∈ κ`. -/
def csIterStageQ (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β : ZFSet.{u}} (hβ : β ∈ κ) :
    ForcedPosetData M (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hβ)) :=
  Classical.choose (spec.stage_forced β hβ (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hβ)) rfl)

theorem csIterStageQ_B {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β : ZFSet.{u}} (hβ : β ∈ κ) :
    (csIterStageQ M spec hβ).B = spec.stageB β (csIterP M spec β) (csIterLe M spec β) :=
  (Classical.choose_spec (spec.stage_forced β hβ _ rfl)).1

theorem csIterStageQ_QP {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β : ZFSet.{u}} (hβ : β ∈ κ) :
    (csIterStageQ M spec hβ).qP = spec.stageQP β (csIterP M spec β) (csIterLe M spec β) :=
  (Classical.choose_spec (spec.stage_forced β hβ _ rfl)).2.1

theorem csIterStageQ_Qle {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β : ZFSet.{u}} (hβ : β ∈ κ) :
    (csIterStageQ M spec hβ).qLe = spec.stageQle β (csIterP M spec β) (csIterLe M spec β) :=
  (Classical.choose_spec (spec.stage_forced β hβ _ rfl)).2.2.1

theorem csIterStageQ_Qone {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β : ZFSet.{u}} (hβ : β ∈ κ) :
    (csIterStageQ M spec hβ).qOne = spec.stageQone β (csIterP M spec β) (csIterLe M spec β) :=
  (Classical.choose_spec (spec.stage_forced β hβ _ rfl)).2.2.2

theorem csIter_mem_M {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α : ZFSet.{u}} (hα : α ∈ insert κ κ) : α ∈ M.carrier := by
  have : TransitiveModel M.carrier := M.model
  rcases ZFSet.mem_insert_iff.mp hα with rfl | hακ
  · exact spec.κ_mem
  · exact TransitiveModel.trans spec.κ_mem hακ

theorem csIter_isOrdinal {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α : ZFSet.{u}} (hα : α ∈ insert κ κ) : ZFSet.IsOrdinal α := by
  rcases ZFSet.mem_insert_iff.mp hα with rfl | hακ
  · exact spec.κ_ord
  · exact spec.κ_ord.mem hακ

theorem csIter_subset_kappa {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α : ZFSet.{u}} (hα : α ∈ insert κ κ) : α ⊆ κ := by
  rcases ZFSet.mem_insert_iff.mp hα with rfl | hακ
  · exact fun _ h => h
  · exact spec.κ_ord.isTransitive α hακ

/-- Clean characterization of `p ∈ (csIterPoset M spec hα).P` using `ForcesMem`. -/
theorem mem_csIterP {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α p : ZFSet.{u}} (hα : α ∈ insert κ κ) :
    p ∈ (csIterPoset M spec hα).P ↔
      p ∈ M.carrier ∧ IsFunction p ∧ dom p ⊆ α ∧ IsCountableIn M.carrier (dom p) ∧
      ∀ β (hβα : β ∈ α), β ∈ dom p →
        let hβκ : β ∈ κ := csIter_subset_kappa spec hα hβα
        apply p β ∈ (csIterStageQ M spec hβκ).B ∧
        ForcesMem (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hβκ))
          (restrict p β) (apply p β) (csIterStageQ M spec hβκ).qP := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hαM := csIter_mem_M spec hα
  change p ∈ csIterP M spec α ↔ _
  rw [mem_csIterP_raw spec hαM]
  refine and_congr_right fun hpM => and_congr_right fun hpFn =>
    and_congr_right fun hDomSub => and_congr_right fun _ => ?_
  constructor
  · intro hAll β hβα hβd
    have hβκ : β ∈ κ := csIter_subset_kappa spec hα hβα
    have hβM : β ∈ M.carrier := hTrans spec.κ_mem hβκ
    let Pβ := csIterPoset M spec (ZFSet.mem_insert_of_mem _ hβκ)
    let Qβ := csIterStageQ M spec hβκ
    obtain ⟨hB, hUFM⟩ := hAll β hβd
    have hvB : apply p β ∈ Qβ.B := (csIterStageQ_B spec hβκ).symm ▸ hB
    have hvM : apply p β ∈ M.carrier := hTrans Qβ.B_mem hvB
    have hQPeq : Qβ.qP = spec.stageQP β Pβ.P Pβ.le := csIterStageQ_QP spec hβκ
    refine ⟨hvB, (uniformForcesMem_iff_forcesMem Pβ (restrict_mem hpM hβM) hvM Qβ.Q_P_mem).mp ?_⟩
    rw [hQPeq]; exact hUFM
  · intro hAll β hβd
    have hβα : β ∈ α := hDomSub hβd
    have hβκ : β ∈ κ := csIter_subset_kappa spec hα hβα
    have hβM : β ∈ M.carrier := hTrans spec.κ_mem hβκ
    let Pβ := csIterPoset M spec (ZFSet.mem_insert_of_mem _ hβκ)
    let Qβ := csIterStageQ M spec hβκ
    obtain ⟨hvB, hFM⟩ := hAll β hβα hβd
    have hvM : apply p β ∈ M.carrier := hTrans Qβ.B_mem hvB
    refine ⟨csIterStageQ_B spec hβκ ▸ hvB, ?_⟩
    rw [← csIterStageQ_QP spec hβκ]
    exact (uniformForcesMem_iff_forcesMem Pβ (restrict_mem hpM hβM) hvM Qβ.Q_P_mem).mpr hFM

/-- Clean characterization of `(csIterPoset M spec hα).Le p' p` using `ForcesMem`. -/
theorem csIterPoset_le_iff {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α p' p : ZFSet.{u}} (hα : α ∈ insert κ κ) :
    (csIterPoset M spec hα).Le p' p ↔
      p' ∈ (csIterPoset M spec hα).P ∧ p ∈ (csIterPoset M spec hα).P ∧ dom p ⊆ dom p' ∧
      ∀ β (hβα : β ∈ α), β ∈ dom p →
        let hβκ : β ∈ κ := csIter_subset_kappa spec hα hβα
        ForcesMem (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hβκ))
          (restrict p' β) (opairName ∅ (apply p' β) (apply p β))
          (csIterStageQ M spec hβκ).qLe := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hαM := csIter_mem_M spec hα
  change ZFSet.pair p' p ∈ csIterLe M spec α ↔ _
  rw [mem_csIterLe_raw spec hαM]
  refine and_congr_right fun hp' => and_congr_right fun hp =>
    and_congr_right fun hSub => ?_
  have hp'Spec := (mem_csIterP spec hα).mp hp'
  have hpSpec := (mem_csIterP spec hα).mp hp
  constructor
  · intro hAll β hβα hβd
    have hβκ : β ∈ κ := csIter_subset_kappa spec hα hβα
    have hβM : β ∈ M.carrier := hTrans spec.κ_mem hβκ
    let Pβ := csIterPoset M spec (ZFSet.mem_insert_of_mem _ hβκ)
    let Qβ := csIterStageQ M spec hβκ
    have hv'M := hTrans Qβ.B_mem (hp'Spec.2.2.2.2 β hβα (hSub hβd)).1
    have hvM := hTrans Qβ.B_mem (hpSpec.2.2.2.2 β hβα hβd).1
    refine (uniformForcesMem_iff_forcesMem Pβ (restrict_mem hp'Spec.1 hβM)
      (opairName_mem (TransitiveModel.empty_mem M.carrier) hv'M hvM) Qβ.Q_le_mem).mp ?_
    rw [csIterStageQ_Qle spec hβκ]; exact hAll β hβd
  · intro hAll β hβd
    have hβα : β ∈ α := hpSpec.2.2.1 hβd
    have hβκ : β ∈ κ := csIter_subset_kappa spec hα hβα
    have hβM : β ∈ M.carrier := hTrans spec.κ_mem hβκ
    let Pβ := csIterPoset M spec (ZFSet.mem_insert_of_mem _ hβκ)
    let Qβ := csIterStageQ M spec hβκ
    have hv'M := hTrans Qβ.B_mem (hp'Spec.2.2.2.2 β hβα (hSub hβd)).1
    have hvM := hTrans Qβ.B_mem (hpSpec.2.2.2.2 β hβα hβd).1
    rw [← csIterStageQ_Qle spec hβκ]
    exact (uniformForcesMem_iff_forcesMem Pβ (restrict_mem hp'Spec.1 hβM)
      (opairName_mem (TransitiveModel.empty_mem M.carrier) hv'M hvM) Qβ.Q_le_mem).mpr
      (hAll β hβα hβd)

theorem csIter_le_iff_of_mem {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β α p' p : ZFSet.{u}} (hβ : β ∈ insert κ κ) (hα : α ∈ insert κ κ) (hβα : β ⊆ α)
    (hp' : p' ∈ (csIterPoset M spec hβ).P) (hp : p ∈ (csIterPoset M spec hβ).P) :
    (csIterPoset M spec hα).Le p' p ↔ (csIterPoset M spec hβ).Le p' p := by
  have hβM := csIter_mem_M spec hβ
  have hαM := csIter_mem_M spec hα
  change ZFSet.pair p' p ∈ csIterLe M spec α ↔ ZFSet.pair p' p ∈ csIterLe M spec β
  rw [mem_csIterLe_raw spec hαM, mem_csIterLe_raw spec hβM]
  exact ⟨fun ⟨_, _, hSub, hAll⟩ => ⟨hp', hp, hSub, hAll⟩,
    fun ⟨_, _, hSub, hAll⟩ => ⟨csIterP_mono spec hβM hαM hβα hp',
      csIterP_mono spec hβM hαM hβα hp, hSub, hAll⟩⟩

theorem csIter_le_restrict {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β α p' p : ZFSet.{u}} (hβ : β ∈ insert κ κ) (hα : α ∈ insert κ κ)
    (hLe : (csIterPoset M spec hα).Le p' p) :
    (csIterPoset M spec hβ).Le (restrict p' β) (restrict p β) := by
  have hβOrd := csIter_isOrdinal spec hβ
  have hβM := csIter_mem_M spec hβ
  have hαM := csIter_mem_M spec hα
  obtain ⟨hp', hp, hSub, hAll⟩ := (mem_csIterLe_raw spec hαM).mp hLe
  have hp'Fn := ((mem_csIterP_raw spec hαM).mp hp').2.1
  have hpFn := ((mem_csIterP_raw spec hαM).mp hp).2.1
  have hr' : restrict p' β ∈ csIterP M spec β := csIterP_restrict_mem spec hβOrd hβM hαM hp'
  have hr : restrict p β ∈ csIterP M spec β := csIterP_restrict_mem spec hβOrd hβM hαM hp
  refine (mem_csIterLe_raw spec hβM).mpr ⟨hr', hr, fun γ hγ => ?_, fun γ hγ => ?_⟩
  · obtain ⟨v, hγv⟩ := mem_dom.mp hγ
    obtain ⟨hγvP, γ', hγ'β, v', hEq⟩ := mem_restrict.mp hγv
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hγp' : γ ∈ dom p' := hSub (mem_dom.mpr ⟨v, hγvP⟩)
    exact mem_dom.mpr ⟨apply p' γ, mem_restrict.mpr
      ⟨pair_apply_mem hp'Fn hγp', γ, hγ'β, apply p' γ, rfl⟩⟩
  · obtain ⟨v, hγv⟩ := mem_dom.mp hγ
    obtain ⟨hγvP, γ', hγ'β, v', hEq⟩ := mem_restrict.mp hγv
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hγp : γ ∈ dom p := mem_dom.mpr ⟨v, hγvP⟩
    have hγp' : γ ∈ dom p' := hSub hγp
    have ha' : apply (restrict p' β) γ = apply p' γ :=
      apply_eq_of_mem ((mem_csIterP_raw spec hβM).mp hr').2.1
        (mem_restrict.mpr ⟨pair_apply_mem hp'Fn hγp', γ, hγ'β, apply p' γ, rfl⟩)
    have ha : apply (restrict p β) γ = apply p γ :=
      apply_eq_of_mem ((mem_csIterP_raw spec hβM).mp hr).2.1
        (mem_restrict.mpr ⟨pair_apply_mem hpFn hγp, γ, hγ'β, apply p γ, rfl⟩)
    rw [restrict_restrict_of_subset (hβOrd.isTransitive γ hγ'β), ha', ha]
    exact hAll γ hγp

theorem csIter_le_restrict_self {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β α p : ZFSet.{u}} (hβ : β ∈ insert κ κ) (hα : α ∈ insert κ κ) (hβα : β ⊆ α)
    (hp : p ∈ (csIterPoset M spec hα).P) :
    (csIterPoset M spec hα).Le p (restrict p β) := by
  have hβOrd := csIter_isOrdinal spec hβ
  have hβM := csIter_mem_M spec hβ
  have hαM := csIter_mem_M spec hα
  have hr : restrict p β ∈ csIterP M spec β := csIterP_restrict_mem spec hβOrd hβM hαM hp
  have hRefl := (csIterPoset M spec hα).le_refl p hp
  obtain ⟨_, _, _, hAll⟩ := (mem_csIterLe_raw spec hαM).mp hRefl
  have hpFn := ((mem_csIterP_raw spec hαM).mp hp).2.1
  have hrFn := ((mem_csIterP_raw spec hβM).mp hr).2.1
  refine (mem_csIterLe_raw spec hαM).mpr ⟨hp, csIterP_mono spec hβM hαM hβα hr, fun γ hγ => ?_,
    fun γ hγ => ?_⟩
  · obtain ⟨v, hγv⟩ := mem_dom.mp hγ
    exact mem_dom.mpr ⟨v, (mem_restrict.mp hγv).1⟩
  · obtain ⟨v, hγv⟩ := mem_dom.mp hγ
    have hγvP := (mem_restrict.mp hγv).1
    have hγp : γ ∈ dom p := mem_dom.mpr ⟨v, hγvP⟩
    have ha : apply (restrict p β) γ = apply p γ :=
      (apply_eq_of_mem hrFn hγv).trans (apply_eq_of_mem hpFn hγvP).symm
    rw [ha]; exact hAll γ hγp

/-- Concatenation of `q ∈ P_β` with the tail of `r ∈ P_α` on `[β, α)`:
`csIterConcat q β r = q ∪ { (γ, v) ∈ r | γ ∉ β }`. -/
def csIterConcat (q β r : ZFSet.{u}) : ZFSet.{u} :=
  q ∪ ZFSet.sep (fun z => ∃ γ v, z = ZFSet.pair γ v ∧ γ ∉ β) r

theorem csIterConcat_mem_M {M : Set ZFSet.{u}} [TransitiveModel M]
    {q β r : ZFSet.{u}} (hqM : q ∈ M) (hβM : β ∈ M) (hrM : r ∈ M) :
    csIterConcat q β r ∈ M := by
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ γ v, ρ 0 = ZFSet.pair γ v ∧ γ ∉ ρ 1) :=
    PureDelta0.bex_pair 0 (PureDelta0.mem 1 3).not
  have hD1 := hRaw.toDefinable1 (M := M) [β] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hβM)
  exact TransitiveModel.union_mem hqM (TransitiveModel.sep_mem_of_definable
    (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hrM)

theorem csIterConcat_props {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β α q r : ZFSet.{u}} (hβ : β ∈ insert κ κ) (hα : α ∈ insert κ κ) (hβα : β ⊆ α)
    (hq : q ∈ (csIterPoset M spec hβ).P) (hr : r ∈ (csIterPoset M spec hα).P)
    (hqr : (csIterPoset M spec hβ).Le q (restrict r β)) :
    csIterConcat q β r ∈ (csIterPoset M spec hα).P ∧
    restrict (csIterConcat q β r) β = q ∧
    (csIterPoset M spec hα).Le (csIterConcat q β r) r ∧
    (csIterPoset M spec hα).Le (csIterConcat q β r) q := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hβOrd := csIter_isOrdinal spec hβ
  have hαOrd := csIter_isOrdinal spec hα
  have hβM := csIter_mem_M spec hβ
  have hαM := csIter_mem_M spec hα
  have hqSpec := (mem_csIterP spec hβ).mp hq
  have hrSpec := (mem_csIterP spec hα).mp hr
  let w := csIterConcat q β r
  have hwM : w ∈ M.carrier := csIterConcat_mem_M hqSpec.1 hβM hrSpec.1
  have hwFn : IsFunction w := by
    refine ⟨fun z hz => ?_, fun γ v₁ v₂ h1 h2 => ?_⟩
    · rcases ZFSet.mem_union.mp hz with hzq | hzr
      · exact hqSpec.2.1.1 z hzq
      · exact hrSpec.2.1.1 z (ZFSet.sep_subset hzr)
    · rcases ZFSet.mem_union.mp h1 with h1q | h1r <;>
        rcases ZFSet.mem_union.mp h2 with h2q | h2r
      · exact hqSpec.2.1.2 γ v₁ v₂ h1q h2q
      · obtain ⟨_, γ', v', hEq, hγNot⟩ := ZFSet.mem_sep.mp h2r
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact (hγNot (hqSpec.2.2.1 (mem_dom.mpr ⟨v₁, h1q⟩))).elim
      · obtain ⟨_, γ', v', hEq, hγNot⟩ := ZFSet.mem_sep.mp h1r
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact (hγNot (hqSpec.2.2.1 (mem_dom.mpr ⟨v₂, h2q⟩))).elim
      · exact hrSpec.2.1.2 γ v₁ v₂ (ZFSet.sep_subset h1r) (ZFSet.sep_subset h2r)
  have hwDom : ∀ γ, γ ∈ dom w ↔ γ ∈ dom q ∨ (γ ∈ dom r ∧ γ ∉ β) := fun γ => by
    simp only [mem_dom, w, csIterConcat, ZFSet.mem_union, ZFSet.mem_sep]
    constructor
    · rintro ⟨v, hq' | ⟨hr', γ', v', hEq, hNot⟩⟩
      · exact Or.inl ⟨v, hq'⟩
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact Or.inr ⟨⟨v, hr'⟩, hNot⟩
    · rintro (⟨v, hq'⟩ | ⟨⟨v, hr'⟩, hNot⟩)
      · exact ⟨v, Or.inl hq'⟩
      · exact ⟨v, Or.inr ⟨hr', γ, v, rfl, hNot⟩⟩
  have hwDomSub : dom w ⊆ α := fun γ hγ => by
    rcases (hwDom γ).mp hγ with hγq | ⟨hγr, _⟩
    · exact hβα (hqSpec.2.2.1 hγq)
    · exact hrSpec.2.2.1 hγr
  have hwDomCnt : IsCountableIn M.carrier (dom w) :=
    isCountableIn_of_subset (dom_mem hwM) (TransitiveModel.union_mem (dom_mem hqSpec.1)
      (dom_mem hrSpec.1)) (fun γ hγ => ZFSet.mem_union.mpr (by
        rcases (hwDom γ).mp hγ with h | ⟨h, _⟩ <;> [exact Or.inl h; exact Or.inr h]))
      (isCountableIn_union (dom_mem hqSpec.1) (dom_mem hrSpec.1) hqSpec.2.2.2.1 hrSpec.2.2.2.1)
  have hwRestrβ : restrict w β = q := by
    ext z; rw [mem_restrict]
    constructor
    · rintro ⟨hzw, γ, hγβ, v, rfl⟩
      rcases ZFSet.mem_union.mp hzw with hq' | hzr
      · exact hq'
      · obtain ⟨_, γ', v', hEq, hNot⟩ := ZFSet.mem_sep.mp hzr
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact (hNot hγβ).elim
    · intro hzq
      obtain ⟨γ, v, rfl⟩ := hqSpec.2.1.1 z hzq
      exact ⟨ZFSet.mem_union.mpr (Or.inl hzq), γ, hqSpec.2.2.1 (mem_dom.mpr ⟨v, hzq⟩), v, rfl⟩
  have hwRestrEq : ∀ {γ}, γ ∈ α → β ⊆ γ → restrict w γ = csIterConcat q β (restrict r γ) := by
    intro γ _ hβγ; ext z
    simp only [mem_restrict, w, csIterConcat, ZFSet.mem_union, ZFSet.mem_sep]
    constructor
    · rintro ⟨hzq | ⟨hzr, δ, v, rfl, hNot⟩, δ', hδ'γ, v', hEq⟩
      · exact Or.inl hzq
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact Or.inr ⟨⟨hzr, δ, hδ'γ, v, rfl⟩, δ, v, rfl, hNot⟩
    · rintro (hzq | ⟨⟨hzr', δ', hδ'γ, v', hEq⟩, δ, v, rfl, hNot⟩)
      · obtain ⟨δ, v, rfl⟩ := hqSpec.2.1.1 z hzq
        exact ⟨Or.inl hzq, δ, hβγ (hqSpec.2.2.1 (mem_dom.mpr ⟨v, hzq⟩)), v, rfl⟩
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact ⟨Or.inr ⟨hzr', δ, v, rfl, hNot⟩, δ, hδ'γ, v, rfl⟩
  -- Prove by well-founded induction on `δ ∈ insert α α` that `restrict w δ ∈ P_δ` and
  -- `restrict w δ ≤_δ restrict r δ`!
  have hMain : ∀ δ ∈ insert α α,
      restrict w δ ∈ csIterP M spec δ ∧
      ZFSet.pair (restrict w δ) (restrict r δ) ∈ csIterLe M spec δ := by
    intro δ hδ
    refine ZFSet.mem_wf.induction
      (C := fun δ => δ ∈ insert α α →
        restrict w δ ∈ csIterP M spec δ ∧
        ZFSet.pair (restrict w δ) (restrict r δ) ∈ csIterLe M spec δ)
      δ (fun δ ih hδ => ?_) hδ
    have hδSubα : δ ⊆ α := by
      rcases ZFSet.mem_insert_iff.mp hδ with rfl | hδα
      · exact fun _ h => h
      · exact hαOrd.isTransitive δ hδα
    have hδIn : δ ∈ insert κ κ := by
      rcases ZFSet.mem_insert_iff.mp hδ with rfl | hδα
      · exact hα
      · exact ZFSet.mem_insert_of_mem _ (csIter_subset_kappa spec hα hδα)
    have hδOrd := csIter_isOrdinal spec hδIn
    have hδM := csIter_mem_M spec hδIn
    have hrδ : restrict r δ ∈ (csIterPoset M spec hδIn).P :=
      csIterP_restrict_mem spec hδOrd hδM hαM hr
    have hwdM : restrict w δ ∈ M.carrier := restrict_mem hwM hδM
    have hwdFn : IsFunction (restrict w δ) :=
      ⟨fun z hz => hwFn.1 z (mem_restrict.mp hz).1,
       fun x y₁ y₂ h1 h2 => hwFn.2 x y₁ y₂ (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩
    have hwdDomSub : dom (restrict w δ) ⊆ δ := fun γ hγ => by
      obtain ⟨v, hγv⟩ := mem_dom.mp hγ
      obtain ⟨_, γ', hγ'δ, v', hEq⟩ := mem_restrict.mp hγv
      exact (ZFSet.pair_inj.mp hEq).1 ▸ hγ'δ
    have hwdDomSubW : dom (restrict w δ) ⊆ dom w := fun γ hγ => by
      obtain ⟨v, hγv⟩ := mem_dom.mp hγ; exact mem_dom.mpr ⟨v, (mem_restrict.mp hγv).1⟩
    have hwdP : restrict w δ ∈ (csIterPoset M spec hδIn).P := by
      refine (mem_csIterP spec hδIn).mpr ⟨hwdM, hwdFn, hwdDomSub,
        isCountableIn_of_subset (dom_mem hwdM) (dom_mem hwM) hwdDomSubW hwDomCnt,
        fun γ hγδ hγd => ?_⟩
      have hγα : γ ∈ α := hδSubα hγδ
      have hγκ : γ ∈ κ := csIter_subset_kappa spec hα hγα
      have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem _ hγκ
      have hγSubδ : γ ⊆ δ := hδOrd.isTransitive γ hγδ
      have hAppW : apply (restrict w δ) γ = apply w γ :=
        (apply_eq_of_mem hwFn (mem_restrict.mp (pair_apply_mem hwdFn hγd)).1).symm
      rw [restrict_restrict_of_subset hγSubδ, hAppW]
      rcases (hwDom γ).mp (hwdDomSubW hγd) with hγq | ⟨hγr, hγNotβ⟩
      · have hγβ : γ ∈ β := hqSpec.2.2.1 hγq
        have hγSubβ : γ ⊆ β := hβOrd.isTransitive γ hγβ
        have hAppQ : apply w γ = apply q γ :=
          apply_eq_of_mem hwFn (ZFSet.mem_union.mpr (Or.inl (pair_apply_mem hqSpec.2.1 hγq)))
        rw [← restrict_restrict_of_subset hγSubβ, hwRestrβ, hAppQ]
        exact hqSpec.2.2.2.2 γ hγβ hγq
      · have hAppR : apply w γ = apply r γ :=
          apply_eq_of_mem hwFn (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
            ⟨pair_apply_mem hrSpec.2.1 hγr, γ, apply r γ, rfl, hγNotβ⟩)))
        have ⟨_, hγLe⟩ := ih γ hγδ (ZFSet.mem_insert_of_mem _ hγα)
        have ⟨hvB, hFM⟩ := hrSpec.2.2.2.2 γ hγα hγr
        rw [hAppR]
        exact ⟨hvB, hFM.mono hγLe⟩
    refine ⟨hwdP, (csIterPoset_le_iff spec hδIn).mpr ⟨hwdP, hrδ, fun γ hγ => ?_,
        fun γ hγδ hγd => ?_⟩⟩
    · obtain ⟨v, hγv⟩ := mem_dom.mp hγ
      obtain ⟨hγvR, γ', hγ'δ, v', hEq⟩ := mem_restrict.mp hγv
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hγr : γ ∈ dom r := mem_dom.mpr ⟨v, hγvR⟩
      by_cases hγβ : γ ∈ β
      · have hγrβ : γ ∈ dom (restrict r β) :=
          mem_dom.mpr ⟨v, mem_restrict.mpr ⟨hγvR, γ, hγβ, v, rfl⟩⟩
        have hγq : γ ∈ dom q := ((csIterPoset_le_iff spec hβ).mp hqr).2.2.1 hγrβ
        exact mem_dom.mpr ⟨apply q γ, mem_restrict.mpr
          ⟨ZFSet.mem_union.mpr (Or.inl (pair_apply_mem hqSpec.2.1 hγq)), γ, hγ'δ, apply q γ, rfl⟩⟩
      · exact mem_dom.mpr ⟨v, mem_restrict.mpr
          ⟨ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr ⟨hγvR, γ, v, rfl, hγβ⟩)),
            γ, hγ'δ, v, rfl⟩⟩
    · obtain ⟨v, hγv⟩ := mem_dom.mp hγd
      obtain ⟨hγvR, γ', hγ'δ, v', hEq⟩ := mem_restrict.mp hγv
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hγr : γ ∈ dom r := mem_dom.mpr ⟨v, hγvR⟩
      have hγα : γ ∈ α := hδSubα hγδ
      have hγSubδ : γ ⊆ δ := hδOrd.isTransitive γ hγδ
      have hAppR : apply (restrict r δ) γ = apply r γ :=
        (apply_eq_of_mem ((mem_csIterP spec hδIn).mp hrδ).2.1 hγv).trans
          (apply_eq_of_mem hrSpec.2.1 hγvR).symm
      rw [restrict_restrict_of_subset hγSubδ, hAppR]
      by_cases hγβ : γ ∈ β
      · have hγrβ : γ ∈ dom (restrict r β) :=
          mem_dom.mpr ⟨v, mem_restrict.mpr ⟨hγvR, γ, hγβ, v, rfl⟩⟩
        have hγq : γ ∈ dom q := ((csIterPoset_le_iff spec hβ).mp hqr).2.2.1 hγrβ
        have hAppW : apply (restrict w δ) γ = apply q γ :=
          apply_eq_of_mem hwdFn (mem_restrict.mpr
            ⟨ZFSet.mem_union.mpr (Or.inl (pair_apply_mem hqSpec.2.1 hγq)), γ, hγδ, apply q γ, rfl⟩)
        have hAppRβ : apply (restrict r β) γ = apply r γ :=
          (apply_eq_of_mem
            ((mem_csIterP spec hβ).mp (csIterP_restrict_mem spec hβOrd hβM hαM hr)).2.1
            (mem_restrict.mpr ⟨hγvR, γ, hγβ, v, rfl⟩)).trans (apply_eq_of_mem hrSpec.2.1 hγvR).symm
        rw [hAppW, ← restrict_restrict_of_subset (hβOrd.isTransitive γ hγβ), hwRestrβ, ← hAppRβ]
        exact ((csIterPoset_le_iff spec hβ).mp hqr).2.2.2 γ hγβ hγrβ
      · have hAppW : apply (restrict w δ) γ = apply r γ :=
          apply_eq_of_mem hwdFn (mem_restrict.mpr
            ⟨ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
              ⟨pair_apply_mem hrSpec.2.1 hγr, γ, apply r γ, rfl, hγβ⟩)),
              γ, hγδ, apply r γ, rfl⟩)
        have ⟨_, hγLe⟩ := ih γ hγδ (ZFSet.mem_insert_of_mem _ hγα)
        have hReflR := ((csIterPoset_le_iff spec hα).mp
          ((csIterPoset M spec hα).le_refl r hr)).2.2.2 γ hγα hγr
        rw [hAppW]
        exact hReflR.mono hγLe
  have ⟨hwP', hwLe'⟩ := hMain α (ZFSet.mem_insert _ _)
  have hwEq : restrict w α = w := by
    ext z; rw [mem_restrict]
    exact ⟨fun h => h.1, fun hz => by
      obtain ⟨γ, v, rfl⟩ := hwFn.1 z hz
      exact ⟨hz, γ, hwDomSub (mem_dom.mpr ⟨v, hz⟩), v, rfl⟩⟩
  have hrEq : restrict r α = r := by
    ext z; rw [mem_restrict]
    exact ⟨fun h => h.1, fun hz => by
      obtain ⟨γ, v, rfl⟩ := hrSpec.2.1.1 z hz
      exact ⟨hz, γ, hrSpec.2.2.1 (mem_dom.mpr ⟨v, hz⟩), v, rfl⟩⟩
  rw [hwEq] at hwP' hwLe'; rw [hrEq] at hwLe'
  refine ⟨hwP', hwRestrβ, hwLe', ?_⟩
  have hSelf := csIter_le_restrict_self spec hβ hα hβα hwP'
  rwa [hwRestrβ] at hSelf

/-- Helper: the identity map `p ↦ p` from `csIterP β` to `csIterP α`. -/
def csIterInclFn (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    (β α : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ p ∈ csIterP M spec β, pr = ZFSet.pair p p)
    (ZFSet.prod (csIterP M spec β) (csIterP M spec α))

/-- The identity inclusion `P_β ↪ P_α` (`β ≤ α ≤ κ`) is a `CompleteEmbedding`! -/
def csIterInclEmbedding (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β α : ZFSet.{u}} (hβ : β ∈ insert κ κ) (hα : α ∈ insert κ κ) (hβα : β ⊆ α) :
    CompleteEmbedding (csIterPoset M spec hβ) (csIterPoset M spec hα) :=
  { fn := csIterInclFn M spec β α
    fn_mem := by
      have : TransitiveModel M.carrier := M.model
      have hTrans := TransitiveModel.trans (M := M.carrier)
      have hβM := csIter_mem_M spec hβ
      have hαM := csIter_mem_M spec hα
      exact TransitiveModel.sep_mem_of_definable
        ((Delta0Pred.bex_const hTrans (csIterP_mem spec hβM)
          (Delta0Pred.isPair hTrans TransitiveModel.nonempty 0 0 1)).toDefinable.of_iff
          fun _ _ => by simp only [envCons_zero, envCons_succ])
        (TransitiveModel.prod_mem (csIterP_mem spec hβM) (csIterP_mem spec hαM))
    isFunc := by
      have hβM := csIter_mem_M spec hβ
      have hαM := csIter_mem_M spec hα
      exact ⟨ZFSet.sep_subset, fun p hp =>
        ⟨p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, csIterP_mono spec hβM hαM hβα hp⟩,
          p, hp, rfl⟩, fun y hy => by
            obtain ⟨_, _, _, hEq⟩ := ZFSet.mem_sep.mp hy
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; rfl⟩⟩
    map_one := by
      have hβM := csIter_mem_M spec hβ
      have hαM := csIter_mem_M spec hα
      have hFunc : ZFSet.IsFunc (csIterP M spec β) (csIterP M spec α) (csIterInclFn M spec β α) :=
        ⟨ZFSet.sep_subset, fun p hp =>
          ⟨p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, csIterP_mono spec hβM hαM hβα hp⟩,
            p, hp, rfl⟩, fun y hy => by
              obtain ⟨_, _, _, hEq⟩ := ZFSet.mem_sep.mp hy
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; rfl⟩⟩
      exact apply_eq_of_mem (isFunction_of_isFunc hFunc) (ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨empty_mem_csIterP spec hβM, empty_mem_csIterP spec hαM⟩,
          ∅, empty_mem_csIterP spec hβM, rfl⟩)
    mono := fun p₁ hp₁ p₂ hp₂ h12 => by
      have hβM := csIter_mem_M spec hβ
      have hαM := csIter_mem_M spec hα
      have hApp : ∀ p ∈ csIterP M spec β, apply (csIterInclFn M spec β α) p = p := fun p hp => by
        have hFunc : IsFunction (csIterInclFn M spec β α) :=
          ⟨fun z hz => let ⟨_, q, _, hEq⟩ := ZFSet.mem_sep.mp hz; ⟨q, q, hEq⟩,
           fun x y₁ y₂ h1 h2 => by
             obtain ⟨_, q₁, _, hE1⟩ := ZFSet.mem_sep.mp h1
             obtain ⟨_, q₂, _, hE2⟩ := ZFSet.mem_sep.mp h2
             obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
             obtain ⟨hEq, rfl⟩ := ZFSet.pair_inj.mp hE2; exact hEq⟩
        exact apply_eq_of_mem hFunc (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hp, csIterP_mono spec hβM hαM hβα hp⟩, p, hp, rfl⟩)
      rw [hApp p₁ hp₁, hApp p₂ hp₂]
      exact (csIter_le_iff_of_mem spec hβ hα hβα hp₁ hp₂).mpr h12
    incompat := fun p₁ hp₁ p₂ hp₂ hInc ⟨w, hwP, hw1, hw2⟩ => by
      have hβOrd := csIter_isOrdinal spec hβ
      have hβM := csIter_mem_M spec hβ
      have hαM := csIter_mem_M spec hα
      have hApp : ∀ p ∈ csIterP M spec β, apply (csIterInclFn M spec β α) p = p := fun p hp => by
        have hFunc : IsFunction (csIterInclFn M spec β α) :=
          ⟨fun z hz => let ⟨_, q, _, hEq⟩ := ZFSet.mem_sep.mp hz; ⟨q, q, hEq⟩,
           fun x y₁ y₂ h1 h2 => by
             obtain ⟨_, q₁, _, hE1⟩ := ZFSet.mem_sep.mp h1
             obtain ⟨_, q₂, _, hE2⟩ := ZFSet.mem_sep.mp h2
             obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
             obtain ⟨hEq, rfl⟩ := ZFSet.pair_inj.mp hE2; exact hEq⟩
        exact apply_eq_of_mem hFunc (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hp, csIterP_mono spec hβM hαM hβα hp⟩, p, hp, rfl⟩)
      rw [hApp p₁ hp₁] at hw1; rw [hApp p₂ hp₂] at hw2
      have hRestrEq : ∀ p ∈ csIterP M spec β, restrict p β = p := fun p hp => by
        have hpS := (mem_csIterP spec hβ).mp hp
        ext z; rw [mem_restrict]
        exact ⟨fun h => h.1, fun hz => by
          obtain ⟨γ, v, rfl⟩ := hpS.2.1.1 z hz
          exact ⟨hz, γ, hpS.2.2.1 (mem_dom.mpr ⟨v, hz⟩), v, rfl⟩⟩
      exact hInc ⟨restrict w β, csIterP_restrict_mem spec hβOrd hβM hαM hwP,
        hRestrEq p₁ hp₁ ▸ csIter_le_restrict spec hβ hα hw1,
        hRestrEq p₂ hp₂ ▸ csIter_le_restrict spec hβ hα hw2⟩
    reduction := fun r hr =>
      have hβOrd := csIter_isOrdinal spec hβ
      have hβM := csIter_mem_M spec hβ
      have hαM := csIter_mem_M spec hα
      ⟨restrict r β, csIterP_restrict_mem spec hβOrd hβM hαM hr, fun q hq hqr => by
        have hFunc : IsFunction (csIterInclFn M spec β α) :=
          ⟨fun z hz => let ⟨_, q', _, hEq⟩ := ZFSet.mem_sep.mp hz; ⟨q', q', hEq⟩,
           fun x y₁ y₂ h1 h2 => by
             obtain ⟨_, q₁, _, hE1⟩ := ZFSet.mem_sep.mp h1
             obtain ⟨_, q₂, _, hE2⟩ := ZFSet.mem_sep.mp h2
             obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
             obtain ⟨hEq, rfl⟩ := ZFSet.pair_inj.mp hE2; exact hEq⟩
        have hAppQ : apply (csIterInclFn M spec β α) q = q := apply_eq_of_mem hFunc
          (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hq, csIterP_mono spec hβM hαM hβα hq⟩,
            q, hq, rfl⟩)
        rw [hAppQ]
        obtain ⟨hwP, _, hwR, hwQ⟩ := csIterConcat_props spec hβ hα hβα hq hr hqr
        exact ⟨csIterConcat q β r, hwP, hwQ, hwR⟩⟩ }

theorem csIterInclEmbedding_preimage {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β α : ZFSet.{u}} (hβ : β ∈ insert κ κ) (hα : α ∈ insert κ κ) (hβα : β ⊆ α)
    {G : Set ZFSet.{u}} :
    (csIterInclEmbedding M spec hβ hα hβα).preimage G =
      { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ G } := by
  have hβM := csIter_mem_M spec hβ
  have hαM := csIter_mem_M spec hα
  ext p
  change (p ∈ csIterP M spec β ∧ apply (csIterInclFn M spec β α) p ∈ G) ↔ _
  refine and_congr_right fun hp => ?_
  have hmem : ZFSet.pair p p ∈ csIterInclFn M spec β α :=
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, csIterP_mono spec hβM hαM hβα hp⟩, p, hp, rfl⟩
  have hfn : IsFunction (csIterInclFn M spec β α) :=
    isFunction_of_isFunc (csIterInclEmbedding M spec hβ hα hβα).isFunc
  rw [apply_eq_of_mem hfn hmem]

/-- Generic restriction: if `G` is `P_α`-generic over `M`, then `G ∩ P_β` is `P_β`-generic over `M`
for every `β ≤ α ≤ κ`. -/
theorem csIter_generic_restrict {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β α : ZFSet.{u}} (hβ : β ∈ insert κ κ) (hα : α ∈ insert κ κ) (hβα : β ⊆ α)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M spec hα) G) :
    IsGeneric (csIterPoset M spec hβ) { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ G } := by
  rw [← csIterInclEmbedding_preimage spec hβ hα hβα]
  exact (csIterInclEmbedding M spec hβ hα hβα).preimage_isGeneric hG

/-- Successor coordinate insertion: given `q ∈ P_γ` and `(q, τ) ∈ twoStepP M P_γ Q_γ`,
`insert (pair γ τ) q ∈ P_{γ+1}`, with `restrict _ γ = q` and `apply _ γ = τ`. -/
theorem csIter_succ_insert {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {γ q τ : ZFSet.{u}} (hγ : γ ∈ κ)
    (hγ1 : insert γ γ ∈ insert κ κ)
    (hqτ : ZFSet.pair q τ ∈ twoStepP M (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hγ))
      (csIterStageQ M spec hγ)) :
    insert (ZFSet.pair γ τ) q ∈ (csIterPoset M spec hγ1).P ∧
    restrict (insert (ZFSet.pair γ τ) q) γ = q ∧
    apply (insert (ZFSet.pair γ τ) q) γ = τ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem _ hγ
  have hγM : γ ∈ M.carrier := hTrans spec.κ_mem hγ
  obtain ⟨hqP, hτB, hqτF⟩ := mem_twoStepP.mp hqτ
  have hqS := (mem_csIterP spec hγIn).mp hqP
  have hτM := hTrans (csIterStageQ M spec hγ).B_mem hτB
  let p := insert (ZFSet.pair γ τ) q
  have hpM : p ∈ M.carrier :=
    TransitiveModel.insert_mem (TransitiveModel.pair_mem hγM hτM) hqS.1
  have hγNotDom : γ ∉ dom q := fun h => ZFSet.mem_irrefl γ (hqS.2.2.1 h)
  have hpFn : IsFunction p := by
    refine ⟨fun z hz => ?_, fun x y₁ y₂ h1 h2 => ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | hzq
      · exact ⟨γ, τ, rfl⟩
      · exact hqS.2.1.1 z hzq
    · rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1q <;>
        rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2q
      · exact (ZFSet.pair_inj.mp h1').2.trans (ZFSet.pair_inj.mp h2').2.symm
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
        exact (hγNotDom (mem_dom.mpr ⟨y₂, h2q⟩)).elim
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'
        exact (hγNotDom (mem_dom.mpr ⟨y₁, h1q⟩)).elim
      · exact hqS.2.1.2 x y₁ y₂ h1q h2q
  have hpDom : dom p = insert γ (dom q) := by
    ext x; simp only [mem_dom, p, ZFSet.mem_insert_iff]
    constructor
    · rintro ⟨v, hEq | hq'⟩
      · exact Or.inl (ZFSet.pair_inj.mp hEq).1
      · exact Or.inr ⟨v, hq'⟩
    · rintro (rfl | ⟨v, hq'⟩)
      · exact ⟨τ, Or.inl rfl⟩
      · exact ⟨v, Or.inr hq'⟩
  have hpRestr : restrict p γ = q := by
    ext z; rw [mem_restrict]
    constructor
    · rintro ⟨hzp, δ, hδγ, v, rfl⟩
      rcases ZFSet.mem_insert_iff.mp hzp with hEq | hzq
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact (ZFSet.mem_irrefl δ hδγ).elim
      · exact hzq
    · intro hzq
      obtain ⟨δ, v, rfl⟩ := hqS.2.1.1 z hzq
      exact ⟨ZFSet.mem_insert_of_mem _ hzq, δ, hqS.2.2.1 (mem_dom.mpr ⟨v, hzq⟩), v, rfl⟩
  have hpAppγ : apply p γ = τ := apply_eq_of_mem hpFn (ZFSet.mem_insert _ _)
  have hpP : p ∈ (csIterPoset M spec hγ1).P := by
    refine (mem_csIterP spec hγ1).mpr ⟨hpM, hpFn, fun δ hδ => ?_, ?_, fun δ hδ1 hδd => ?_⟩
    · rw [hpDom] at hδ
      rcases ZFSet.mem_insert_iff.mp hδ with rfl | hδq
      · exact ZFSet.mem_insert _ _
      · exact ZFSet.mem_insert_of_mem _ (hqS.2.2.1 hδq)
    · rw [hpDom]; exact isCountableIn_insert hγM (dom_mem hqS.1) hqS.2.2.2.1
    · rw [hpDom] at hδd
      rcases ZFSet.mem_insert_iff.mp hδd with rfl | hδq
      · rw [hpRestr, hpAppγ]; exact ⟨hτB, hqτF⟩
      · have hδγ : δ ∈ γ := hqS.2.2.1 hδq
        have hδSub : δ ⊆ γ := (spec.κ_ord.mem hγ).isTransitive δ hδγ
        have hAppδ : apply p δ = apply q δ :=
          apply_eq_of_mem hpFn (ZFSet.mem_insert_of_mem _ (pair_apply_mem hqS.2.1 hδq))
        rw [← restrict_restrict_of_subset hδSub, hpRestr, hAppδ]
        exact hqS.2.2.2.2 δ hδγ hδq
  exact ⟨hpP, hpRestr, hpAppγ⟩

/-- Limit union of a countable coherent family `R ∈ M.carrier` of conditions in `P_α`:
if every `r ∈ R` lies in `P_α`, `R` is countable in `M`, any two `r₁, r₂ ∈ R` agree on their
common domain, and `∀ r ∈ R, ∀ γ ∈ dom r, restrict (⋃₀ R) γ = restrict r γ`, then
`⋃₀ R ∈ P_α` and extends every `r ∈ R`! -/
theorem csIter_limit_union {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α R : ZFSet.{u}} (hα : α ∈ insert κ κ) (hRM : R ∈ M.carrier)
    (hRCnt : IsCountableIn M.carrier R)
    (hRSub : ∀ r ∈ R, r ∈ (csIterPoset M spec hα).P)
    (hRCompat : ∀ r₁ ∈ R, ∀ r₂ ∈ R, ∀ γ v₁ v₂,
      ZFSet.pair γ v₁ ∈ r₁ → ZFSet.pair γ v₂ ∈ r₂ → v₁ = v₂)
    (hRRestr : ∀ r ∈ R, ∀ γ ∈ dom r, restrict (ZFSet.sUnion R) γ = restrict r γ) :
    ZFSet.sUnion R ∈ (csIterPoset M spec hα).P ∧
    ∀ r ∈ R, (csIterPoset M spec hα).Le (ZFSet.sUnion R) r := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  let u := ZFSet.sUnion R
  have huM : u ∈ M.carrier := TransitiveModel.sUnion_mem hRM
  have huFn : IsFunction u := by
    refine ⟨fun z hz => ?_, fun γ v₁ v₂ h1 h2 => ?_⟩
    · obtain ⟨r, hrR, hzr⟩ := ZFSet.mem_sUnion.mp hz
      exact ((mem_csIterP spec hα).mp (hRSub r hrR)).2.1.1 z hzr
    · obtain ⟨r₁, hr₁R, h1r⟩ := ZFSet.mem_sUnion.mp h1
      obtain ⟨r₂, hr₂R, h2r⟩ := ZFSet.mem_sUnion.mp h2
      exact hRCompat r₁ hr₁R r₂ hr₂R γ v₁ v₂ h1r h2r
  have huDomSub : dom u ⊆ α := fun γ hγ => by
    obtain ⟨v, hγv⟩ := mem_dom.mp hγ
    obtain ⟨r, hrR, hγvr⟩ := ZFSet.mem_sUnion.mp hγv
    exact ((mem_csIterP spec hα).mp (hRSub r hrR)).2.2.1 (mem_dom.mpr ⟨v, hγvr⟩)
  -- `dom u = ⋃ { dom r | r ∈ R }` is a countable union of countable sets!
  have huDomCnt : IsCountableIn M.carrier (dom u) := by
    have hDomMap : Definable2 M.carrier (fun r d => d = dom r) :=
      (Delta0Pred.isDom hTrans TransitiveModel.nonempty 0 1).toDefinable
    obtain ⟨D, hDM, hDMem⟩ := TransitiveModel.replacement_of_definable hDomMap hRM fun r hr =>
      ⟨dom r, ⟨dom_mem (hTrans hRM hr), rfl⟩, fun _ ⟨_, h⟩ => h⟩
    have hSurj : HasSurjectionIn M.carrier R D := by
      let f := ZFSet.sep (fun pr => ∃ r ∈ R, ∃ d ∈ D, pr = ZFSet.pair r d ∧ d = dom r)
        (ZFSet.prod R D)
      have hfM : f ∈ M.carrier := TransitiveModel.sep_mem_of_definable
        ((DefinablePred.bex_const hTrans hRM (DefinablePred.bex_const hTrans hDM
          ((Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).toDefinable.and
            (Delta0Pred.isDom hTrans TransitiveModel.nonempty 1 0).toDefinable))).of_iff
          fun _ _ => by simp only [envCons_zero, envCons_succ])
        (TransitiveModel.prod_mem hRM hDM)
      refine ⟨f, hfM, ⟨ZFSet.sep_subset, fun r hr => ?_⟩, fun d hd => ?_⟩
      · have hdD : dom r ∈ D := (hDMem _).mpr ⟨dom_mem (hTrans hRM hr), r, hr, rfl⟩
        refine ⟨dom r, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hr, hdD⟩,
          r, hr, dom r, hdD, rfl, rfl⟩, fun d' hd' => ?_⟩
        obtain ⟨_, r', _, d'', _, hEq, hdom⟩ := ZFSet.mem_sep.mp hd'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hdom
      · obtain ⟨_, r, hr, rfl⟩ := (hDMem d).mp hd
        exact ⟨r, hr, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hr, hd⟩, r, hr, dom r, hd, rfl, rfl⟩⟩
    have hDCnt : IsCountableIn M.carrier D :=
      isCountableIn_of_hasSurjectionIn hDM hRM hSurj hRCnt
    have hDomEq : dom u = ZFSet.sUnion D := by
      ext γ; rw [mem_dom, ZFSet.mem_sUnion]
      constructor
      · rintro ⟨v, hγv⟩
        obtain ⟨r, hrR, hγvr⟩ := ZFSet.mem_sUnion.mp hγv
        exact ⟨dom r, (hDMem _).mpr ⟨dom_mem (hTrans hRM hrR), r, hrR, rfl⟩, mem_dom.mpr ⟨v, hγvr⟩⟩
      · rintro ⟨d, hdD, hγd⟩
        obtain ⟨_, r, hrR, rfl⟩ := (hDMem d).mp hdD
        obtain ⟨v, hγvr⟩ := mem_dom.mp hγd
        exact ⟨v, ZFSet.mem_sUnion.mpr ⟨r, hrR, hγvr⟩⟩
    rw [hDomEq]
    exact isCountableIn_sUnion_of_isCountableIn hDM hDCnt fun d hd => by
      obtain ⟨_, r, hrR, rfl⟩ := (hDMem d).mp hd
      exact ((mem_csIterP spec hα).mp (hRSub r hrR)).2.2.2.1
  have huP : u ∈ (csIterPoset M spec hα).P := by
    refine (mem_csIterP spec hα).mpr ⟨huM, huFn, huDomSub, huDomCnt, fun γ hγα hγd => ?_⟩
    obtain ⟨v, hγv⟩ := mem_dom.mp hγd
    obtain ⟨r, hrR, hγvr⟩ := ZFSet.mem_sUnion.mp hγv
    have hrS := (mem_csIterP spec hα).mp (hRSub r hrR)
    have hγdr : γ ∈ dom r := mem_dom.mpr ⟨v, hγvr⟩
    have hApp : apply u γ = apply r γ :=
      (apply_eq_of_mem huFn hγv).trans (apply_eq_of_mem hrS.2.1 hγvr).symm
    rw [hRRestr r hrR γ hγdr, hApp]
    exact hrS.2.2.2.2 γ hγα hγdr
  refine ⟨huP, fun r hrR => (csIterPoset_le_iff spec hα).mpr ⟨huP, hRSub r hrR, fun γ hγ => ?_,
      fun γ hγα hγ => ?_⟩⟩
  · obtain ⟨v, hγvr⟩ := mem_dom.mp hγ
    exact mem_dom.mpr ⟨v, ZFSet.mem_sUnion.mpr ⟨r, hrR, hγvr⟩⟩
  · have hrS := (mem_csIterP spec hα).mp (hRSub r hrR)
    have hApp : apply u γ = apply r γ :=
      apply_eq_of_mem huFn (ZFSet.mem_sUnion.mpr ⟨r, hrR, pair_apply_mem hrS.2.1 hγ⟩)
    rw [hRRestr r hrR γ hγ, hApp]
    exact ((csIterPoset_le_iff spec hα).mp ((csIterPoset M spec hα).le_refl r (hRSub r hrR))).2.2.2
      γ hγα hγ

/-- `κ` is recovered directly from `csIterP M spec κ` as `{ β | ∃ p ∈ P_κ, β ∈ dom p }`! -/
theorem mem_kappa_iff_exists_mem_dom {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    (β : ZFSet.{u}) :
    β ∈ κ ↔ ∃ p ∈ csIterP M spec κ, β ∈ dom p := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hκIn : κ ∈ insert κ κ := ZFSet.mem_insert _ _
  constructor
  · intro hβκ
    have hβM : β ∈ M.carrier := hTrans spec.κ_mem hβκ
    have hOneMem : ForcesMem (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hβκ)) ∅
        (csIterStageQ M spec hβκ).qOne (csIterStageQ M spec hβκ).qP := by
      rw [forcesMem_iff_forall_generic M _ (empty_mem_csIterP spec hβM)
        (csIterStageQ M spec hβκ).Q_one_mem (csIterStageQ M spec hβκ).Q_P_mem
        (csIterStageQ M spec hβκ).Q_one_name (csIterStageQ M spec hβκ).Q_P_name]
      intro G hG _
      rw [← (csIterStageQ M spec hβκ).eval_one hG, ← (csIterStageQ M spec hβκ).eval_P hG]
      exact ((csIterStageQ M spec hβκ).eval hG).one_mem_P
    let q1 := (csIterStageQ M spec hβκ).qOne
    let p : ZFSet.{u} := {ZFSet.pair β q1}
    have hpM : p ∈ M.carrier := TransitiveModel.singleton_mem
      (TransitiveModel.pair_mem hβM (csIterStageQ M spec hβκ).Q_one_mem)
    have hpFn : IsFunction p :=
      ⟨fun z hz => ⟨β, q1, ZFSet.mem_singleton.mp hz⟩,
       fun x y₁ y₂ h1 h2 =>
         (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h1)).2.trans
           (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h2)).2.symm⟩
    have hpDom : dom p = {β} := by
      ext x; rw [mem_dom, ZFSet.mem_singleton]
      exact ⟨fun ⟨v, h⟩ => (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)).1,
        fun h => ⟨q1, ZFSet.mem_singleton.mpr (h ▸ rfl)⟩⟩
    have hpRestr : restrict p β = ∅ := by
      ext z; rw [mem_restrict]
      exact ⟨fun ⟨hz, δ, hδβ, v, hEq⟩ => by
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((ZFSet.mem_singleton.mp hz).symm.trans hEq)
        exact (ZFSet.mem_irrefl β hδβ).elim, fun h => (ZFSet.notMem_empty _ h).elim⟩
    have hpApp : apply p β = q1 := apply_eq_of_mem hpFn (ZFSet.mem_singleton.mpr rfl)
    have hpP : p ∈ csIterP M spec κ := by
      refine (mem_csIterP spec hκIn).mpr ⟨hpM, hpFn, fun γ hγ => (ZFSet.mem_singleton.mp
        (hpDom ▸ hγ)) ▸ hβκ, by rw [hpDom]; exact isCountableIn_singleton hβM, fun γ hγκ hγd => ?_⟩
      have hγEq : γ = β := ZFSet.mem_singleton.mp (hpDom ▸ hγd)
      subst γ
      rw [hpRestr, hpApp]; exact ⟨(csIterStageQ M spec hβκ).Q_one_mem_B, hOneMem⟩
    exact ⟨p, hpP, hpDom ▸ ZFSet.mem_singleton.mpr rfl⟩
  · rintro ⟨p, hpP, hβd⟩
    exact ((mem_csIterP spec hκIn).mp hpP).2.2.1 hβd

end CSIteration

/-! ## Section 4: Shelah's Fundamental Properness Preservation Theorem -/

section ShelahPreservation

/-- Every stage `Q_β` (`β ∈ κ`) of a CS iteration is forced to be proper in `M[G_β]`. -/
def CSIterAllProper (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ) : Prop :=
  ∀ β (hβ : β ∈ κ) (G : Set ZFSet.{u})
    (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hβ)) G),
    IsProperIn (M.extend _ hG).carrier ((csIterStageQ M spec hβ).eval hG)

/-- For any `α ∈ insert κ κ`, `β ∈ α` iff `∃ p ∈ csIterP M spec α, β ∈ dom p`. -/
theorem mem_ord_iff_exists_mem_dom {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α : ZFSet.{u}} (hα : α ∈ insert κ κ) (β : ZFSet.{u}) :
    β ∈ α ↔ ∃ p ∈ csIterP M spec α, β ∈ dom p := by
  have : TransitiveModel M.carrier := M.model
  have hαSub := csIter_subset_kappa spec hα
  have hαOrd := csIter_isOrdinal spec hα
  have hαM := csIter_mem_M spec hα
  constructor
  · intro hβα
    have hβκ : β ∈ κ := hαSub hβα
    have hβM : β ∈ M.carrier := TransitiveModel.trans spec.κ_mem hβκ
    have hβ1Sub : insert β β ⊆ α := fun x hx => by
      rcases ZFSet.mem_insert_iff.mp hx with rfl | hxβ
      · exact hβα
      · exact hαOrd.isTransitive β hβα hxβ
    have hβ1In : insert β β ∈ insert κ κ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ (spec.κ_ord.mem hβκ))
        spec.κ_ord with h | h | h
      · exact ZFSet.mem_insert_of_mem κ h
      · exact h ▸ ZFSet.mem_insert _ _
      · exfalso
        rcases ZFSet.mem_insert_iff.mp h with hEq | hκβ
        · exact ZFSet.mem_irrefl κ (hEq ▸ hβκ)
        · exact ZFSet.mem_irrefl κ (spec.κ_ord.isTransitive.mem_trans hκβ hβκ)
    have hPair : ZFSet.pair (∅ : ZFSet.{u}) (csIterStageQ M spec hβκ).qOne ∈
        twoStepP M (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hβκ))
          (csIterStageQ M spec hβκ) :=
      pair_one_mem_twoStepP (empty_mem_csIterP spec hβM)
    obtain ⟨hpP, _, _⟩ := csIter_succ_insert spec hβκ hβ1In hPair
    exact ⟨insert (ZFSet.pair β (csIterStageQ M spec hβκ).qOne) ∅,
      csIterP_mono spec (TransitiveModel.insert_mem hβM hβM) hαM hβ1Sub hpP,
      mem_dom.mpr ⟨(csIterStageQ M spec hβκ).qOne, ZFSet.mem_insert _ _⟩⟩
  · rintro ⟨p, hpP, hβd⟩
    exact ((mem_csIterP spec hα).mp hpP).2.2.1 hβd

/-- Reflection of `α ∈ N` from `csIterP M spec α ∈ N` alone (via `mem_ord_iff_exists_mem_dom`). -/
theorem csIter_reflect_ord {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {θ N α : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hα : α ∈ insert κ κ) (hPαN : csIterP M spec α ∈ N) : α ∈ N := by
  have : TransitiveModel M.carrier := M.model
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hPαH : csIterP M spec α ∈ heredCardLtIn M.carrier θ := hEl.2.2.1 hPαN
  have hαH : α ∈ heredCardLtIn M.carrier θ := by
    have hU3H : ZFSet.sUnion (ZFSet.sUnion (ZFSet.sUnion (csIterP M spec α))) ∈
        heredCardLtIn M.carrier θ :=
      sUnion_mem_heredCardLtIn hθM hθReg hWθ
        (sUnion_mem_heredCardLtIn hθM hθReg hWθ
          (sUnion_mem_heredCardLtIn hθM hθReg hWθ hPαH))
    refine subset_mem_heredCardLtIn_of_mem hθM hθReg.1 (csIter_mem_M spec hα) hU3H fun β hβα => ?_
    obtain ⟨p, hpP, hβd⟩ := (mem_ord_iff_exists_mem_dom spec hα β).mp hβα
    obtain ⟨v, hβv⟩ := mem_dom.mp hβd
    exact ZFSet.mem_sUnion.mpr ⟨{β}, ZFSet.mem_sUnion.mpr ⟨ZFSet.pair β v,
      ZFSet.mem_sUnion.mpr ⟨p, hpP, hβv⟩, ZFSet.mem_pair.mpr (Or.inl rfl)⟩,
      ZFSet.mem_singleton.mpr rfl⟩
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ β ∈ ρ 0, ∃ p ∈ ρ 1, β ∈ dom p) ∧ (∀ p ∈ ρ 1, ∀ β ∈ dom p, β ∈ ρ 0)) :=
    (PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.mem_dom 1 0))).and
      (PureDelta0.ball 1 (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)))
  obtain ⟨φ, _, hφ⟩ := hRaw
  refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φ) (ρ := fun _ => csIterP M spec α)
    (fun _ => hPαN) hαH fun x hxH => ?_
  rw [hφ { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ hu hv => hHTrans _ hu hv) _
    (fun i => by cases i <;> [exact hxH; exact hPαH])]
  simp only [envCons_zero, envCons_succ]
  constructor
  · rintro ⟨h1, h2⟩; ext β; rw [mem_ord_iff_exists_mem_dom spec hα]
    exact ⟨h1 β, fun ⟨p, hp, hβd⟩ => h2 p hp β hβd⟩
  · rintro rfl
    exact ⟨fun β hβ => (mem_ord_iff_exists_mem_dom spec hα β).mp hβ,
      fun p hp β hβd => (mem_ord_iff_exists_mem_dom spec hα β).mpr ⟨p, hp, hβd⟩⟩

/-- Reflection of intermediate stages `P_β, le_β ∈ N` and `𝒫^M(P_β) ∈ H(θ)^M`
for `β ∈ N` with `β ⊆ α` (`α ∈ insert κ κ`). -/
theorem csIter_reflect_stage {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {θ N α β : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hα : α ∈ insert κ κ)
    (hPowαH : TransitiveModel.powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPαN : csIterP M spec α ∈ N) (hLeαN : csIterLe M spec α ∈ N)
    (hβ : β ∈ insert κ κ) (hβα : β ⊆ α) (hβN : β ∈ N) :
    csIterP M spec β ∈ N ∧ csIterLe M spec β ∈ N ∧
    TransitiveModel.powersetIn M.carrier (csIterP M spec β) ∈ heredCardLtIn M.carrier θ := by
  have : TransitiveModel M.carrier := M.model
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hαM := csIter_mem_M spec hα
  have hβM := csIter_mem_M spec hβ
  have hβOrd := csIter_isOrdinal spec hβ
  have hPαH := hEl.2.2.1 hPαN
  have hLeαH := hEl.2.2.1 hLeαN
  have hβH := hEl.2.2.1 hβN
  have hPβSub : csIterP M spec β ⊆ csIterP M spec α := csIterP_mono spec hβM hαM hβα
  have hPβIff : ∀ p, p ∈ csIterP M spec β ↔ p ∈ csIterP M spec α ∧ dom p ⊆ β := fun p => by
    constructor
    · intro hp
      exact ⟨hPβSub hp, ((mem_csIterP spec hβ).mp hp).2.2.1⟩
    · rintro ⟨hp, hDom⟩
      have hpS := (mem_csIterP spec hα).mp hp
      have hRestrEq : restrict p β = p := by
        ext z; rw [mem_restrict]
        exact ⟨fun h => h.1, fun hz => by
          obtain ⟨γ, v, rfl⟩ := hpS.2.1.1 z hz
          exact ⟨hz, γ, hDom (mem_dom.mpr ⟨v, hz⟩), v, rfl⟩⟩
      rw [← hRestrEq]
      exact csIterP_restrict_mem spec hβOrd hβM hαM hp
  have hPβH : csIterP M spec β ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 (csIterP_mem spec hβM) hPαH hPβSub
  have hPβN : csIterP M spec β ∈ N := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ p ∈ ρ 0, p ∈ ρ 1 ∧ ∀ γ ∈ dom p, γ ∈ ρ 2) ∧
        (∀ p ∈ ρ 1, (∀ γ ∈ dom p, γ ∈ ρ 2) → p ∈ ρ 0)) :=
      (PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
        (PureDelta0.ball_dom 0 (PureDelta0.mem 0 4)))).and
      (PureDelta0.ball 1 ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 4)).imp (PureDelta0.mem 0 1)))
    obtain ⟨φ, _, hφ⟩ := hRaw
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φ)
      (ρ := fun | 0 => csIterP M spec α | _ => β)
      (fun i => by cases i <;> [exact hPαN; exact hβN]) hPβH fun X hXH => ?_
    rw [hφ { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by rcases i with _ | _ | _ <;> [exact hXH; exact hPαH; exact hβH])]
    simp only [envCons_zero, envCons_succ]
    constructor
    · rintro ⟨h1, h2⟩; ext p; rw [hPβIff]
      exact ⟨fun hp => h1 p hp, fun ⟨hp, hD⟩ => h2 p hp hD⟩
    · rintro rfl
      exact ⟨fun p hp => (hPβIff p).mp hp, fun p hp hD => (hPβIff p).mpr ⟨hp, hD⟩⟩
  have hLeβIff : ∀ pr, pr ∈ csIterLe M spec β ↔
      pr ∈ csIterLe M spec α ∧ ∃ p' p, pr = ZFSet.pair p' p ∧
        p' ∈ csIterP M spec β ∧ p ∈ csIterP M spec β := fun pr => by
    constructor
    · intro hpr
      obtain ⟨p', hp', p, hp, rfl⟩ := ZFSet.mem_prod.mp ((csIterPoset M spec hβ).le_subset hpr)
      exact ⟨(csIter_le_iff_of_mem spec hβ hα hβα hp' hp).mpr hpr, p', p, rfl, hp', hp⟩
    · rintro ⟨hpr, p', p, rfl, hp', hp⟩
      exact (csIter_le_iff_of_mem spec hβ hα hβα hp' hp).mp hpr
  have hLeβH : csIterLe M spec β ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 (csIterLe_mem spec hβM) hLeαH fun pr hpr =>
      ((hLeβIff pr).mp hpr).1
  have hLeβN : csIterLe M spec β ∈ N := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ pr ∈ ρ 0, pr ∈ ρ 1 ∧ ∃ p' p, pr = ZFSet.pair p' p ∧ p' ∈ ρ 2 ∧ p ∈ ρ 2) ∧
        (∀ pr ∈ ρ 1, (∃ p' p, pr = ZFSet.pair p' p ∧ p' ∈ ρ 2 ∧ p ∈ ρ 2) → pr ∈ ρ 0)) :=
      (PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
        (PureDelta0.bex_pair 0 ((PureDelta0.mem 1 5).and (PureDelta0.mem 0 5))))).and
      (PureDelta0.ball 1 ((PureDelta0.bex_pair 0
        ((PureDelta0.mem 1 5).and (PureDelta0.mem 0 5))).imp (PureDelta0.mem 0 1)))
    obtain ⟨φ, _, hφ⟩ := hRaw
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φ)
      (ρ := fun | 0 => csIterLe M spec α | _ => csIterP M spec β)
      (fun i => by cases i <;> [exact hLeαN; exact hPβN]) hLeβH fun L hLH => ?_
    rw [hφ { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by rcases i with _ | _ | _ <;> [exact hLH; exact hLeαH; exact hPβH])]
    simp only [envCons_zero, envCons_succ]
    constructor
    · rintro ⟨h1, h2⟩; ext pr; rw [hLeβIff]; exact ⟨h1 pr, fun ⟨h1', h2'⟩ => h2 pr h1' h2'⟩
    · rintro rfl
      exact ⟨fun pr hpr => (hLeβIff pr).mp hpr, fun pr h1 h2 => (hLeβIff pr).mpr ⟨h1, h2⟩⟩
  have hPowβH : TransitiveModel.powersetIn M.carrier (csIterP M spec β) ∈
      heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1
      (TransitiveModel.powersetIn_mem (csIterP_mem spec hβM)) hPowαH fun A hA => by
        obtain ⟨hAM, hASub⟩ := (TransitiveModel.mem_powersetIn (csIterP_mem spec hβM)).mp hA
        exact (TransitiveModel.mem_powersetIn (csIterP_mem spec hαM)).mpr
          ⟨hAM, fun x hx => hPβSub (hASub hx)⟩
  exact ⟨hPβN, hLeβN, hPowβH⟩

/-- Helper: `insert γ γ ∈ insert κ κ` and `insert γ γ ∈ N` for `γ ∈ N ∩ κ`. -/
private theorem csIter_reflect_succ_ord {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {θ N γ : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hγ : γ ∈ κ) (hγN : γ ∈ N) :
    insert γ γ ∈ insert κ κ ∧ insert γ γ ∈ N := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hγ1In : insert γ γ ∈ insert κ κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous
      (ZFSet.isOrdinal_succ (spec.κ_ord.mem hγ)) spec.κ_ord with h | h | h
    · exact ZFSet.mem_insert_of_mem κ h
    · exact h ▸ ZFSet.mem_insert _ _
    · exfalso
      rcases ZFSet.mem_insert_iff.mp h with hEq | hκγ
      · exact ZFSet.mem_irrefl κ (hEq ▸ hγ)
      · exact ZFSet.mem_irrefl κ (spec.κ_ord.isTransitive.mem_trans hκγ hγ)
  have hγH := hEl.2.2.1 hγN
  have hγ1H : insert γ γ ∈ heredCardLtIn M.carrier θ :=
    insert_mem_heredCardLtIn hθM hθReg hWθ hγH hγH
  have hγ1N : insert γ γ ∈ N := by
    obtain ⟨φS, _, hφS⟩ := (PureDelta0.ball 0 ((PureDelta0.eq 0 2).or (PureDelta0.mem 0 2))).and
      ((PureDelta0.mem 1 0).and (PureDelta0.ball 1 (PureDelta0.mem 0 1)))
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φS) (ρ := fun _ => γ)
      (fun _ => hγN) hγ1H fun x hxH => ?_
    rw [hφS { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by cases i <;> [exact hxH; exact hγH])]
    simp only [envCons_zero, envCons_succ]
    constructor
    · rintro ⟨h1, h2, h3⟩; ext z; rw [ZFSet.mem_insert_iff]
      exact ⟨h1 z, fun h => h.elim (fun h => h ▸ h2) (h3 z)⟩
    · rintro rfl
      exact ⟨fun z hz => ZFSet.mem_insert_iff.mp hz, ZFSet.mem_insert _ _,
        fun z hz => ZFSet.mem_insert_of_mem _ hz⟩
  exact ⟨hγ1In, hγ1N⟩

/-- Reflection of `twoStepP M P_γ Q_γ ∈ N` and `𝒫^M(twoStepP M P_γ Q_γ) ∈ H(θ)^M`
for `γ ∈ N ∩ κ`. -/
private theorem csIter_reflect_twoStepP {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {θ N α γ : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hα : α ∈ insert κ κ)
    (hPowαH : TransitiveModel.powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPαN : csIterP M spec α ∈ N) (hLeαN : csIterLe M spec α ∈ N)
    (hγα : γ ∈ α) (hγN : γ ∈ N) :
    let hγ : γ ∈ κ := csIter_subset_kappa spec hα hγα
    let Pγ := csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγ)
    let Qγ := csIterStageQ M spec hγ
    twoStepP M Pγ Qγ ∈ N ∧
    TransitiveModel.powersetIn M.carrier (twoStepP M Pγ Qγ) ∈ heredCardLtIn M.carrier θ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hγ : γ ∈ κ := csIter_subset_kappa spec hα hγα
  have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγ
  obtain ⟨hγ1In, hγ1N⟩ := csIter_reflect_succ_ord spec hθM hθReg hWθ hEl hγ hγN
  have hγ1Subα : insert γ γ ⊆ α := fun x hx => by
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hxγ
    · exact hγα
    · exact (csIter_isOrdinal spec hα).isTransitive γ hγα hxγ
  have hγM : γ ∈ M.carrier := hTrans spec.κ_mem hγ
  have hγ1M : insert γ γ ∈ M.carrier := TransitiveModel.insert_mem hγM hγM
  have hγH := hEl.2.2.1 hγN
  obtain ⟨hPγ1N, _, hPowγ1H⟩ :=
    csIter_reflect_stage spec hθM hθReg hα hPowαH hEl hPαN hLeαN hγ1In hγ1Subα hγ1N
  have hPγ1H := hEl.2.2.1 hPγ1N
  let Pγ := csIterPoset M spec hγIn
  let Qγ := csIterStageQ M spec hγ
  have h2PIff : ∀ z, z ∈ twoStepP M Pγ Qγ ↔ ∃ q τ, z = ZFSet.pair q τ ∧
      ∃ p ∈ csIterP M spec (insert γ γ), ZFSet.pair γ τ ∈ p ∧ q = restrict p γ := fun z => by
    constructor
    · intro hz
      obtain ⟨q, _, τ, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
      obtain ⟨hpP, hpR, _⟩ := csIter_succ_insert spec hγ hγ1In hz
      exact ⟨q, τ, rfl, insert (ZFSet.pair γ τ) q, hpP, ZFSet.mem_insert _ _, hpR.symm⟩
    · rintro ⟨q, τ, rfl, p, hpP, hγτ, rfl⟩
      have hpS := (mem_csIterP spec hγ1In).mp hpP
      have hγd : γ ∈ dom p := mem_dom.mpr ⟨τ, hγτ⟩
      have hApp : apply p γ = τ := apply_eq_of_mem hpS.2.1 hγτ
      obtain ⟨hτB, hFM⟩ := hpS.2.2.2.2 γ (ZFSet.mem_insert _ _) hγd
      exact mem_twoStepP.mpr ⟨csIterP_restrict_mem spec (spec.κ_ord.mem hγ) hγM hγ1M hpP,
        hApp ▸ hτB, hApp ▸ hFM⟩
  have h2PInj : HasInjectionIn M.carrier (twoStepP M Pγ Qγ) (csIterP M spec (insert γ γ)) := by
    let mp := ZFSet.sep (fun pr => ∃ x ∈ twoStepP M Pγ Qγ, ∃ p ∈ csIterP M spec (insert γ γ),
        pr = ZFSet.pair x p ∧ ∃ q τ, x = ZFSet.pair q τ ∧
          ZFSet.pair γ τ ∈ p ∧ q = restrict p γ)
      (ZFSet.prod (twoStepP M Pγ Qγ) (csIterP M spec (insert γ γ)))
    have hmpM : mp ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ x ∈ ρ 1, ∃ p ∈ ρ 2, ρ 0 = ZFSet.pair x p ∧
            ∃ q τ, x = ZFSet.pair q τ ∧ ZFSet.pair (ρ 3) τ ∈ p ∧ q = restrict p (ρ 3)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex_pair 1 ((PureDelta0.pair_mem 7 0 2).and (pureDelta0_isRestrict 1 2 7)))))
      have hD1 := hRaw.toDefinable1 (M := M.carrier)
        [twoStepP M Pγ Qγ, csIterP M spec (insert γ γ), γ] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact twoStepP_mem M Pγ Qγ
          · exact csIterP_mem spec hγ1M
          · exact hγM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem (twoStepP_mem M Pγ Qγ) (csIterP_mem spec hγ1M))
    refine ⟨mp, hmpM, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun x₁ _ x₂ _ p _ h1 h2 => ?_⟩
    · obtain ⟨q, _, τ, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hx)
      obtain ⟨hpP, hpR, _⟩ := csIter_succ_insert spec hγ hγ1In hx
      refine ⟨insert (ZFSet.pair γ τ) q, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hpP⟩, _, hx, _, hpP, rfl, q, τ, rfl,
          ZFSet.mem_insert _ _, hpR.symm⟩, fun p' hp' => ?_⟩
      obtain ⟨_, _, _, _, hp'P, hEq, q', τ', hEq2, hγτ', hq'R⟩ := ZFSet.mem_sep.mp hp'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
      have hp'S := (mem_csIterP spec hγ1In).mp hp'P
      ext z; rw [ZFSet.mem_insert_iff]
      constructor
      · intro hzp'
        obtain ⟨δ, v, rfl⟩ := hp'S.2.1.1 z hzp'
        rcases ZFSet.mem_insert_iff.mp (hp'S.2.2.1 (mem_dom.mpr ⟨v, hzp'⟩)) with hδEq | hδγ
        · subst hδEq; exact Or.inl (by rw [hp'S.2.1.2 δ v τ hzp' hγτ'])
        · exact Or.inr (hq'R ▸ mem_restrict.mpr ⟨hzp', δ, hδγ, v, rfl⟩)
      · rintro (rfl | hzq)
        · exact hγτ'
        · exact (mem_restrict.mp (hq'R ▸ hzq)).1
    · obtain ⟨_, _, _, _, _, hE1, q₁, τ₁, rfl, hγ₁, hR1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, _, hpP, hE2, q₂, τ₂, rfl, hγ₂, hR2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
      have hpFn := ((mem_csIterP spec hγ1In).mp hpP).2.1
      rw [hR1, hR2, hpFn.2 γ τ₁ τ₂ hγ₁ hγ₂]
  have h2PH : twoStepP M Pγ Qγ ∈ heredCardLtIn M.carrier θ := by
    obtain ⟨κ₀, hκ₀θ, hInj⟩ := exists_mem_hasInjectionIn_of_mem_heredCardLtIn hθM hθReg.1 hPγ1H
    refine mem_heredCardLtIn_of_subset hθM hθReg hWθ (twoStepP_mem M Pγ Qγ) (fun z hz => ?_)
      ⟨κ₀, hκ₀θ, hasInjectionIn_trans (twoStepP_mem M Pγ Qγ) (csIterP_mem spec hγ1M)
        (hTrans hθM hκ₀θ) h2PInj hInj⟩
    obtain ⟨q, τ, rfl, p, hpP, hγτ, rfl⟩ := (h2PIff z).mp hz
    have hpH := hHTrans _ hPγ1H hpP
    have hτH := hHTrans _ (hHTrans _ (hHTrans _ hpH hγτ) (ZFSet.mem_pair.mpr (Or.inr rfl)))
      (ZFSet.mem_pair.mpr (Or.inr rfl))
    have hqH := subset_mem_heredCardLtIn_of_mem hθM hθReg.1
      (restrict_mem (((mem_csIterP spec hγ1In).mp hpP).1) hγM) hpH fun u hu =>
        (mem_restrict.mp hu).1
    exact pair_mem_heredCardLtIn hθM hθReg hWθ hqH hτH
  have hPow2H : TransitiveModel.powersetIn M.carrier (twoStepP M Pγ Qγ) ∈
      heredCardLtIn M.carrier θ := by
    obtain ⟨κ₀, hκ₀θ, hInj⟩ := exists_mem_hasInjectionIn_of_mem_heredCardLtIn hθM hθReg.1 hPowγ1H
    exact mem_heredCardLtIn_of_subset hθM hθReg hWθ
      (TransitiveModel.powersetIn_mem (twoStepP_mem M Pγ Qγ))
      (fun A hA => let ⟨hAM, hASub⟩ := (TransitiveModel.mem_powersetIn (twoStepP_mem M Pγ Qγ)).mp hA
        subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hAM h2PH hASub)
      ⟨κ₀, hκ₀θ, hasInjectionIn_trans (TransitiveModel.powersetIn_mem (twoStepP_mem M Pγ Qγ))
        (TransitiveModel.powersetIn_mem (csIterP_mem spec hγ1M)) (hTrans hθM hκ₀θ)
        (hasInjectionIn_powersetIn_of_hasInjectionIn (twoStepP_mem M Pγ Qγ)
          (csIterP_mem spec hγ1M) h2PInj) hInj⟩
  have h2PN : twoStepP M Pγ Qγ ∈ N := by
    have hRaw1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ z ∈ ρ 0, ∃ q τ, z = ZFSet.pair q τ ∧ ∃ p ∈ ρ 1, ZFSet.pair (ρ 2) τ ∈ p ∧
          q = restrict p (ρ 2)) :=
      PureDelta0.ball 0 (PureDelta0.bex_pair 0 (PureDelta0.bex 4
        ((PureDelta0.pair_mem 6 1 0).and (pureDelta0_isRestrict 2 0 6))))
    have hRaw2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ p ∈ ρ 1, ∀ τ ∈ ran p, ZFSet.pair (ρ 2) τ ∈ p →
          ∃ z ∈ ρ 0, ∃ q τ', z = ZFSet.pair q τ' ∧ τ' = τ ∧ q = restrict p (ρ 2)) :=
      PureDelta0.ball 1 (PureDelta0.ball_ran 0 ((PureDelta0.pair_mem 4 0 1).imp
        (PureDelta0.bex 2 (PureDelta0.bex_pair 0 ((PureDelta0.eq 0 3).and
          (pureDelta0_isRestrict 1 4 7))))))
    obtain ⟨φ, _, hφ⟩ := hRaw1.and hRaw2
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φ)
      (ρ := fun | 0 => csIterP M spec (insert γ γ) | _ => γ)
      (fun i => by cases i <;> [exact hPγ1N; exact hγN]) h2PH fun X hXH => ?_
    rw [hφ { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by rcases i with _ | _ | _ <;> [exact hXH; exact hPγ1H; exact hγH])]
    simp only [envCons_zero, envCons_succ]
    constructor
    · rintro ⟨h1, h2⟩; ext z; rw [h2PIff]
      constructor
      · intro hz; exact h1 z hz
      · rintro ⟨q, τ, rfl, p, hpP, hγτ, hqR⟩
        obtain ⟨z', hz', q', τ', rfl, rfl, hq'R⟩ := h2 p hpP τ (mem_ran.mpr ⟨γ, hγτ⟩) hγτ
        rwa [hqR, ← hq'R]
    · rintro rfl
      refine ⟨fun z hz => (h2PIff z).mp hz, fun p hpP τ _ hγτ =>
        ⟨ZFSet.pair (restrict p γ) τ, (h2PIff _).mpr ⟨restrict p γ, τ, rfl, p, hpP, hγτ, rfl⟩,
          restrict p γ, τ, rfl, rfl, rfl⟩⟩
  exact ⟨h2PN, hPow2H⟩

/-- Reflection of two-step poset data `twoStepP M P_γ Q_γ, twoStepLe M P_γ Q_γ ∈ N` and
`𝒫^M(twoStepP M P_γ Q_γ) ∈ H(θ)^M` for every `γ ∈ N ∩ κ`! -/
theorem csIter_reflect_twoStep {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {θ N α γ : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hα : α ∈ insert κ κ)
    (hPowαH : TransitiveModel.powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPαN : csIterP M spec α ∈ N) (hLeαN : csIterLe M spec α ∈ N)
    (hγα : γ ∈ α) (hγN : γ ∈ N) :
    let hγ : γ ∈ κ := csIter_subset_kappa spec hα hγα
    let Pγ := csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγ)
    let Qγ := csIterStageQ M spec hγ
    twoStepP M Pγ Qγ ∈ N ∧ twoStepLe M Pγ Qγ ∈ N ∧
    TransitiveModel.powersetIn M.carrier (twoStepP M Pγ Qγ) ∈ heredCardLtIn M.carrier θ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hγ : γ ∈ κ := csIter_subset_kappa spec hα hγα
  have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγ
  obtain ⟨hγ1In, hγ1N⟩ := csIter_reflect_succ_ord spec hθM hθReg hWθ hEl hγ hγN
  have hγ1Subα : insert γ γ ⊆ α := fun x hx => by
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hxγ
    · exact hγα
    · exact (csIter_isOrdinal spec hα).isTransitive γ hγα hxγ
  have hγM : γ ∈ M.carrier := hTrans spec.κ_mem hγ
  have hγ1M : insert γ γ ∈ M.carrier := TransitiveModel.insert_mem hγM hγM
  have hγH := hEl.2.2.1 hγN
  obtain ⟨h2PN, hPow2H⟩ :=
    csIter_reflect_twoStepP spec hθM hθReg hWθ hα hPowαH hEl hPαN hLeαN hγα hγN
  obtain ⟨_, hLeγ1N, _⟩ :=
    csIter_reflect_stage spec hθM hθReg hα hPowαH hEl hPαN hLeαN hγ1In hγ1Subα hγ1N
  have h2PH := hEl.2.2.1 h2PN
  have hLeγ1H := hEl.2.2.1 hLeγ1N
  let Pγ := csIterPoset M spec hγIn
  let Qγ := csIterStageQ M spec hγ
  have h2PIff : ∀ q τ, ZFSet.pair q τ ∈ twoStepP M Pγ Qγ ↔
      ∃ p ∈ csIterP M spec (insert γ γ), ZFSet.pair γ τ ∈ p ∧ q = restrict p γ := fun q τ => by
    constructor
    · intro hz
      obtain ⟨hpP, hpR, _⟩ := csIter_succ_insert spec hγ hγ1In hz
      exact ⟨insert (ZFSet.pair γ τ) q, hpP, ZFSet.mem_insert _ _, hpR.symm⟩
    · rintro ⟨p, hpP, hγτ, rfl⟩
      have hpS := (mem_csIterP spec hγ1In).mp hpP
      have hApp : apply p γ = τ := apply_eq_of_mem hpS.2.1 hγτ
      obtain ⟨hτB, hFM⟩ := hpS.2.2.2.2 γ (ZFSet.mem_insert _ _) (mem_dom.mpr ⟨τ, hγτ⟩)
      exact mem_twoStepP.mpr ⟨csIterP_restrict_mem spec (spec.κ_ord.mem hγ) hγM hγ1M hpP,
        hApp ▸ hτB, hApp ▸ hFM⟩
  have h2LeIff : ∀ u, u ∈ twoStepLe M Pγ Qγ ↔ ∃ x₁ x₂, u = ZFSet.pair x₁ x₂ ∧
      ∃ q₁ τ₁, x₁ = ZFSet.pair q₁ τ₁ ∧ ∃ q₂ τ₂, x₂ = ZFSet.pair q₂ τ₂ ∧
      ∃ pr ∈ csIterLe M spec (insert γ γ), ∃ p₁ p₂, pr = ZFSet.pair p₁ p₂ ∧
        ZFSet.pair γ τ₁ ∈ p₁ ∧ q₁ = restrict p₁ γ ∧
        ZFSet.pair γ τ₂ ∈ p₂ ∧ q₂ = restrict p₂ γ := fun u => by
    constructor
    · intro hu
      obtain ⟨x₁, hx₁, x₂, hx₂, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hu)
      obtain ⟨q₁, _, τ₁, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hx₁)
      obtain ⟨q₂, _, τ₂, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hx₂)
      obtain ⟨_, _, hq12, hτ12⟩ := twoStepPoset_le_iff.mp hu
      obtain ⟨hp₁P, hp₁R, hp₁A⟩ := csIter_succ_insert spec hγ hγ1In hx₁
      obtain ⟨hp₂P, hp₂R, hp₂A⟩ := csIter_succ_insert spec hγ hγ1In hx₂
      let p₁ := insert (ZFSet.pair γ τ₁) q₁
      let p₂ := insert (ZFSet.pair γ τ₂) q₂
      have hp₁S := (mem_csIterP spec hγ1In).mp hp₁P
      have hp₂S := (mem_csIterP spec hγ1In).mp hp₂P
      have hLe12 : ZFSet.pair p₁ p₂ ∈ csIterLe M spec (insert γ γ) := by
        refine (csIterPoset_le_iff spec hγ1In).mpr ⟨hp₁P, hp₂P, fun δ hδ => ?_,
            fun δ hδ1 hδd => ?_⟩
        · obtain ⟨v, hδv⟩ := mem_dom.mp hδ
          rcases ZFSet.mem_insert_iff.mp hδv with hEq | hq₂
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq
            exact mem_dom.mpr ⟨τ₁, ZFSet.mem_insert _ _⟩
          · have hδq₁ := ((csIterPoset_le_iff spec hγIn).mp hq12).2.2.1 (mem_dom.mpr ⟨v, hq₂⟩)
            obtain ⟨v₁, hv₁⟩ := mem_dom.mp hδq₁
            exact mem_dom.mpr ⟨v₁, ZFSet.mem_insert_of_mem _ hv₁⟩
        · obtain ⟨v, hδv⟩ := mem_dom.mp hδd
          rcases ZFSet.mem_insert_iff.mp hδv with hEq | hq₂
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
            rw [hp₁R, hp₁A, hp₂A]; exact hτ12
          · have hδq₂ : δ ∈ dom q₂ := mem_dom.mpr ⟨v, hq₂⟩
            have hδγ : δ ∈ γ := ((mem_csIterP spec hγIn).mp (mem_twoStepP.mp hx₂).1).2.2.1 hδq₂
            have hδq₁ : δ ∈ dom q₁ := ((csIterPoset_le_iff spec hγIn).mp hq12).2.2.1 hδq₂
            have ha₁ : apply p₁ δ = apply q₁ δ := apply_eq_of_mem hp₁S.2.1
              (ZFSet.mem_insert_of_mem _ (pair_apply_mem
                ((mem_csIterP spec hγIn).mp (mem_twoStepP.mp hx₁).1).2.1 hδq₁))
            have ha₂ : apply p₂ δ = apply q₂ δ := apply_eq_of_mem hp₂S.2.1
              (ZFSet.mem_insert_of_mem _ (pair_apply_mem
                ((mem_csIterP spec hγIn).mp (mem_twoStepP.mp hx₂).1).2.1 hδq₂))
            rw [← restrict_restrict_of_subset ((spec.κ_ord.mem hγ).isTransitive δ hδγ),
              hp₁R, ha₁, ha₂]
            exact ((csIterPoset_le_iff spec hγIn).mp hq12).2.2.2 δ hδγ hδq₂
      exact ⟨_, _, rfl, q₁, τ₁, rfl, q₂, τ₂, rfl, _, hLe12, p₁, p₂, rfl,
        ZFSet.mem_insert _ _, hp₁R.symm, ZFSet.mem_insert _ _, hp₂R.symm⟩
    · rintro ⟨_, _, rfl, q₁, τ₁, rfl, q₂, τ₂, rfl, _, hpr, p₁, p₂, rfl, hγ₁, hq₁, hγ₂, hq₂⟩
      obtain ⟨hp₁, hp₂, _, hAll⟩ := (csIterPoset_le_iff spec hγ1In).mp hpr
      have hp₁S := (mem_csIterP spec hγ1In).mp hp₁
      have hp₂S := (mem_csIterP spec hγ1In).mp hp₂
      have hx₁ : ZFSet.pair q₁ τ₁ ∈ twoStepP M Pγ Qγ :=
        (h2PIff q₁ τ₁).mpr ⟨p₁, hp₁, hγ₁, hq₁⟩
      have hx₂ : ZFSet.pair q₂ τ₂ ∈ twoStepP M Pγ Qγ :=
        (h2PIff q₂ τ₂).mpr ⟨p₂, hp₂, hγ₂, hq₂⟩
      refine twoStepPoset_le_iff.mpr ⟨hx₁, hx₂, hq₁ ▸ hq₂ ▸ csIter_le_restrict spec hγIn hγ1In hpr,
        ?_⟩
      have h1 := hAll γ (ZFSet.mem_insert _ _) (mem_dom.mpr ⟨τ₂, hγ₂⟩)
      dsimp only at h1
      rw [← hq₁, apply_eq_of_mem hp₁S.2.1 hγ₁, apply_eq_of_mem hp₂S.2.1 hγ₂] at h1
      exact h1
  have h2LeH : twoStepLe M Pγ Qγ ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 (twoStepLe_mem M Pγ Qγ)
      (prod_mem_heredCardLtIn hθM hθReg hWθ h2PH h2PH) ZFSet.sep_subset
  have h2LeN : twoStepLe M Pγ Qγ ∈ N := by
    -- `0=L, 1=le_{γ+1}, 2=γ`
    have hRaw1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ u ∈ ρ 0, ∃ x₁ x₂, u = ZFSet.pair x₁ x₂ ∧
          ∃ q₁ τ₁, x₁ = ZFSet.pair q₁ τ₁ ∧ ∃ q₂ τ₂, x₂ = ZFSet.pair q₂ τ₂ ∧
          ∃ pr ∈ ρ 1, ∃ p₁ p₂, pr = ZFSet.pair p₁ p₂ ∧
            ZFSet.pair (ρ 2) τ₁ ∈ p₁ ∧ q₁ = restrict p₁ (ρ 2) ∧
            ZFSet.pair (ρ 2) τ₂ ∈ p₂ ∧ q₂ = restrict p₂ (ρ 2)) :=
      PureDelta0.ball 0 (PureDelta0.bex_pair 0 (PureDelta0.bex_pair 1 (PureDelta0.bex_pair 2
        (PureDelta0.bex 8 (PureDelta0.bex_pair 0
          ((PureDelta0.pair_mem 12 5 1).and ((pureDelta0_isRestrict 6 1 12).and
            ((PureDelta0.pair_mem 12 3 0).and (pureDelta0_isRestrict 4 0 12)))))))))
    -- `ball 1 (pr)` (`0=pr, 1=L, 2=le, 3=γ`), `ball_pair 0` (`0=p₂, 1=p₁, 2=pr, 3=L, 4=le, 5=γ`),
    -- `ball_ran 1 (τ₁)` (`0=τ₁, 1=p₂, 2=p₁, 3=pr, 4=L, 5=le, 6=γ`),
    -- `ball_ran 1 (τ₂)` (`0=τ₂, 1=τ₁, 2=p₂, 3=p₁, 4=pr, 5=L, 6=le, 7=γ`),
    -- `bex 5 (u)` (`0=u, 1=τ₂, 2=τ₁, 3=p₂, 4=p₁, 5=pr, 6=L, 7=le, 8=γ`),
    -- `bex_pair 0` (`0=x₂, 1=x₁, 2=u, 3=τ₂, 4=τ₁, 5=p₂, 6=p₁, 7=pr, 8=L, 9=le, 10=γ`),
    -- `bex_pair 1`: `0=τ₁', 1=q₁, ..., 12=γ`
    -- `bex_pair 2`: `0=τ₂', 1=q₂, 2=τ₁', 3=q₁, ..., 14=γ`
    have hRaw2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ pr ∈ ρ 1, ∀ p₁ p₂, pr = ZFSet.pair p₁ p₂ →
          ∀ τ₁ ∈ ran p₁, ZFSet.pair (ρ 2) τ₁ ∈ p₁ →
          ∀ τ₂ ∈ ran p₂, ZFSet.pair (ρ 2) τ₂ ∈ p₂ →
          ∃ u ∈ ρ 0, ∃ x₁ x₂, u = ZFSet.pair x₁ x₂ ∧
            ∃ q₁ τ₁', x₁ = ZFSet.pair q₁ τ₁' ∧ τ₁' = τ₁ ∧ q₁ = restrict p₁ (ρ 2) ∧
            ∃ q₂ τ₂', x₂ = ZFSet.pair q₂ τ₂' ∧ τ₂' = τ₂ ∧ q₂ = restrict p₂ (ρ 2)) :=
      PureDelta0.ball 1 (PureDelta0.ball_pair 0 (PureDelta0.ball_ran 1
        ((PureDelta0.pair_mem 6 0 2).imp (PureDelta0.ball_ran 1
          ((PureDelta0.pair_mem 7 0 2).imp (PureDelta0.bex 5 (PureDelta0.bex_pair 0
            (PureDelta0.bex_pair 1 ((PureDelta0.eq 0 6).and ((pureDelta0_isRestrict 1 8 12).and
              (PureDelta0.bex_pair 2 ((PureDelta0.eq 0 7).and
                (pureDelta0_isRestrict 1 9 14)))))))))))))
    obtain ⟨φ, _, hφ⟩ := hRaw1.and hRaw2
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φ)
      (ρ := fun | 0 => csIterLe M spec (insert γ γ) | _ => γ)
      (fun i => by cases i <;> [exact hLeγ1N; exact hγN]) h2LeH fun L hLH => ?_
    rw [hφ { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by rcases i with _ | _ | _ <;> [exact hLH; exact hLeγ1H; exact hγH])]
    simp only [envCons_zero, envCons_succ]
    constructor
    · rintro ⟨h1, h2⟩; ext u; rw [h2LeIff]
      constructor
      · intro hu; exact h1 u hu
      · rintro ⟨x₁, x₂, rfl, q₁, τ₁, rfl, q₂, τ₂, rfl, pr, hpr, p₁, p₂, rfl, hγ₁, hq₁, hγ₂, hq₂⟩
        obtain ⟨u', hu', _, _, rfl, q₁', τ₁', rfl, rfl, hq₁', q₂', τ₂', rfl, rfl, hq₂'⟩ :=
          h2 _ hpr p₁ p₂ rfl τ₁ (mem_ran.mpr ⟨γ, hγ₁⟩) hγ₁ τ₂ (mem_ran.mpr ⟨γ, hγ₂⟩) hγ₂
        rwa [hq₁, ← hq₁', hq₂, ← hq₂']
    · rintro rfl
      refine ⟨fun u hu => (h2LeIff u).mp hu,
        fun pr hpr p₁ p₂ hEq τ₁ _ hγ₁ τ₂ _ hγ₂ => ?_⟩
      subst hEq
      exact ⟨ZFSet.pair (ZFSet.pair (restrict p₁ γ) τ₁) (ZFSet.pair (restrict p₂ γ) τ₂),
        (h2LeIff _).mpr ⟨_, _, rfl, _, τ₁, rfl, _, τ₂, rfl, _, hpr, p₁, p₂, rfl,
          hγ₁, rfl, hγ₂, rfl⟩,
        _, _, rfl, _, τ₁, rfl, rfl, rfl, _, τ₂, rfl, rfl, rfl⟩
  exact ⟨h2PN, h2LeN, hPow2H⟩

/-- `q ∈ P_β` forces the `P_β`-name `p_dot` to be a condition in `P_α` whose restriction to `β`
lies in `G_β`. -/
def CSIterForcesMemP (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β α : ZFSet.{u}} (hβ : β ∈ insert κ κ) (hα : α ∈ insert κ κ)
    (q p_dot : ZFSet.{u}) : Prop :=
  ∀ (G : Set ZFSet.{u}), IsGeneric (csIterPoset M spec hβ) G → q ∈ G →
    val G p_dot ∈ (csIterPoset M spec hα).P ∧ restrict (val G p_dot) β ∈ G

/-- Coordinatewise domination of a `P_β`-name `p_dot` by `r ∈ P_α` on `[β, α)`. -/
def CSIterCoordLe (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β α : ZFSet.{u}} (hβ : β ∈ insert κ κ) (hα : α ∈ insert κ κ)
    (r p_dot : ZFSet.{u}) : Prop :=
  ∀ γ (hγα : γ ∈ α), γ ∉ β →
    let hγκ : γ ∈ κ := csIter_subset_kappa spec hα hγα
    let hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγκ
    ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (csIterPoset M spec hγIn) K),
      restrict r γ ∈ K →
      let Kβ := { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ K }
      γ ∈ dom (val Kβ p_dot) →
        γ ∈ dom r ∧
        ((csIterStageQ M spec hγκ).eval hK).Le
          (val K (apply r γ)) (val K (apply (val Kβ p_dot) γ))

/-- Key lifting lemma (no induction needed!): if `r ∈ P_α` has
`r|_β ⊩ (p_dot ∈ P_α ∧ p_dot|_β ∈ G_β)` and `CSIterCoordLe M spec hβ hα r p_dot`,
then for every `P_α`-generic `G_α ∋ r`, `val (G_α ∩ P_β) p_dot ∈ G_α`! -/
theorem csIter_forces_mem_G_of_coord_le {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β α r p_dot : ZFSet.{u}} (hβ : β ∈ insert κ κ) (hα : α ∈ insert κ κ) (hβα : β ⊆ α)
    (hr : r ∈ (csIterPoset M spec hα).P)
    (hpM : p_dot ∈ M.carrier) (hpName : IsName (csIterPoset M spec hβ).P p_dot)
    (hFM : CSIterForcesMemP M spec hβ hα (restrict r β) p_dot)
    (hCL : CSIterCoordLe M spec hβ hα r p_dot)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M spec hα) G) (hrG : r ∈ G) :
    val { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ G } p_dot ∈ G := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hβOrd := csIter_isOrdinal spec hβ
  have hβM := csIter_mem_M spec hβ
  have hαM := csIter_mem_M spec hα
  let Pβ := csIterPoset M spec hβ
  let Pα := csIterPoset M spec hα
  let Gβ : Set ZFSet.{u} := { p | p ∈ Pβ.P ∧ p ∈ G }
  have hGβ : IsGeneric Pβ Gβ := csIter_generic_restrict spec hβ hα hβα hG
  have hrβP : restrict r β ∈ Pβ.P := csIterP_restrict_mem spec hβOrd hβM hαM hr
  have hrβG : restrict r β ∈ Gβ :=
    ⟨hrβP, hG.upward hrG (csIterP_mono spec hβM hαM hβα hrβP)
      (csIter_le_restrict_self spec hβ hα hβα hr)⟩
  obtain ⟨hvP, hvβGβ⟩ := hFM Gβ hGβ hrβG
  set v := val Gβ p_dot
  have hvM : v ∈ M.carrier := hTrans Pα.P_mem hvP
  have hvEqCk : val Gβ p_dot = val Gβ (check ∅ v) := (val_check hGβ.one_mem v).symm
  obtain ⟨u₀, hu₀Gβ, hu₀Eq⟩ :=
    (truth_eq hGβ hpM (check_mem Pβ.one_mem hvM) hpName (isName_check Pβ.one_mem_P v)).mp hvEqCk
  obtain ⟨u₁, hu₁Gβ, hu₁0, hu₁v⟩ := hGβ.directed hu₀Gβ hvβGβ
  obtain ⟨u, huGβ, hu1, hur⟩ := hGβ.directed hu₁Gβ hrβG
  have huEq : ForcesEq Pβ u p_dot (check ∅ v) := ForcesEq.mono hu₀Eq (hu1.trans hu₁0)
  have huvβ : Pβ.Le u (restrict v β) := hu1.trans hu₁v
  obtain ⟨w, hwG, hwr, hwu⟩ := hG.directed hrG huGβ.2
  have hwP := hG.subset hwG
  -- Show `Pα.Le w v`, whence `v ∈ G` by upward closure!
  have hwv : Pα.Le w v := by
    refine (csIterPoset_le_iff spec hα).mpr ⟨hwP, hvP, fun γ hγv => ?_, fun γ hγα hγv => ?_⟩
    · by_cases hγβ : γ ∈ β
      · have hγvβ : γ ∈ dom (restrict v β) := by
          obtain ⟨valγ, hγval⟩ := mem_dom.mp hγv
          exact mem_dom.mpr ⟨valγ, mem_restrict.mpr ⟨hγval, γ, hγβ, valγ, rfl⟩⟩
        have hγu := ((csIterPoset_le_iff spec hβ).mp huvβ).2.2.1 hγvβ
        exact ((csIterPoset_le_iff spec hα).mp hwu).2.2.1 hγu
      · have hγα : γ ∈ α := ((mem_csIterP spec hα).mp hvP).2.2.1 hγv
        have hγκ : γ ∈ κ := csIter_subset_kappa spec hα hγα
        have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγκ
        have hγSubα : γ ⊆ α := (csIter_isOrdinal spec hα).isTransitive γ hγα
        have hβSubγ : β ⊆ γ := by
          rcases ZFSet.IsOrdinal.mem_trichotomous hβOrd (spec.κ_ord.mem hγκ) with h | rfl | h
          · exact (spec.κ_ord.mem hγκ).isTransitive β h
          · exact fun _ hx => hx
          · exact (hγβ h).elim
        let Kγ : Set ZFSet.{u} := { p | p ∈ (csIterPoset M spec hγIn).P ∧ p ∈ G }
        have hKγ : IsGeneric (csIterPoset M spec hγIn) Kγ :=
          csIter_generic_restrict spec hγIn hα hγSubα hG
        have hrγP := csIterP_restrict_mem spec (spec.κ_ord.mem hγκ) (hTrans spec.κ_mem hγκ) hαM hr
        have hrγK : restrict r γ ∈ Kγ :=
          ⟨hrγP, hG.upward hrG (csIterP_mono spec (hTrans spec.κ_mem hγκ) hαM hγSubα hrγP)
            (csIter_le_restrict_self spec hγIn hα hγSubα hr)⟩
        have hKβEq : { p | p ∈ Pβ.P ∧ p ∈ Kγ } = Gβ := by
          ext p; simp only [Set.mem_ofPred_eq, Kγ, Gβ]
          exact ⟨fun ⟨hp, _, hpG⟩ => ⟨hp, hpG⟩,
            fun ⟨hp, hpG⟩ => ⟨hp, csIterP_mono spec hβM (hTrans spec.κ_mem hγκ) hβSubγ hp, hpG⟩⟩
        have hγr : γ ∈ dom r := (hCL γ hγα hγβ Kγ hKγ hrγK (hKβEq.symm ▸ hγv)).1
        exact ((csIterPoset_le_iff spec hα).mp hwr).2.2.1 hγr
    · have hγκ : γ ∈ κ := csIter_subset_kappa spec hα hγα
      have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγκ
      have hγM : γ ∈ M.carrier := hTrans spec.κ_mem hγκ
      have hγOrd := spec.κ_ord.mem hγκ
      let Pγ := csIterPoset M spec hγIn
      let Qγ := csIterStageQ M spec hγκ
      have hγw : γ ∈ dom w := by
        by_cases hγβ : γ ∈ β
        · obtain ⟨valγ, hγval⟩ := mem_dom.mp hγv
          exact ((csIterPoset_le_iff spec hα).mp hwu).2.2.1
            (((csIterPoset_le_iff spec hβ).mp huvβ).2.2.1
              (mem_dom.mpr ⟨valγ, mem_restrict.mpr ⟨hγval, γ, hγβ, valγ, rfl⟩⟩))
        · have hγSubα : γ ⊆ α := (csIter_isOrdinal spec hα).isTransitive γ hγα
          have hβSubγ : β ⊆ γ := by
            rcases ZFSet.IsOrdinal.mem_trichotomous hβOrd hγOrd with h | rfl | h
            · exact hγOrd.isTransitive β h
            · exact fun _ hx => hx
            · exact (hγβ h).elim
          let Kγ : Set ZFSet.{u} := { p | p ∈ Pγ.P ∧ p ∈ G }
          have hKγ := csIter_generic_restrict spec hγIn hα hγSubα hG
          have hrγP := csIterP_restrict_mem spec hγOrd hγM hαM hr
          have hrγK : restrict r γ ∈ Kγ :=
            ⟨hrγP, hG.upward hrG (csIterP_mono spec hγM hαM hγSubα hrγP)
              (csIter_le_restrict_self spec hγIn hα hγSubα hr)⟩
          have hKβEq : { p | p ∈ Pβ.P ∧ p ∈ Kγ } = Gβ := by
            ext p; simp only [Set.mem_ofPred_eq, Kγ, Gβ]
            exact ⟨fun ⟨hp, _, hpG⟩ => ⟨hp, hpG⟩,
              fun ⟨hp, hpG⟩ => ⟨hp, csIterP_mono spec hβM hγM hβSubγ hp, hpG⟩⟩
          exact ((csIterPoset_le_iff spec hα).mp hwr).2.2.1
            (hCL γ hγα hγβ Kγ hKγ hrγK (hKβEq.symm ▸ hγv)).1
      have hwγB := ((mem_csIterP spec hα).mp hwP).2.2.2.2 γ hγα hγw |>.1
      have hvγB := ((mem_csIterP spec hα).mp hvP).2.2.2.2 γ hγα hγv |>.1
      change ForcesMem Pγ (restrict w γ) (opairName Pγ.one (apply w γ) (apply v γ)) Qγ.qLe
      rw [forcesMem_iff_forall_generic M Pγ (csIterP_restrict_mem spec hγOrd hγM hαM hwP)
        (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hwγB) (hTrans Qγ.B_mem hvγB)) Qγ.Q_le_mem
        (isName_opairName Pγ.one_mem_P (Qγ.B_names _ hwγB) (Qγ.B_names _ hvγB)) Qγ.Q_le_name]
      intro K hK hwγK
      rw [val_opairName hK.one_mem, ← Qγ.eval_le hK]
      by_cases hγβ : γ ∈ β
      · have hγvβ : γ ∈ dom (restrict v β) := by
          obtain ⟨valγ, hγval⟩ := mem_dom.mp hγv
          exact mem_dom.mpr ⟨valγ, mem_restrict.mpr ⟨hγval, γ, hγβ, valγ, rfl⟩⟩
        have hγu := ((csIterPoset_le_iff spec hβ).mp huvβ).2.2.1 hγvβ
        have hwuF := ((csIterPoset_le_iff spec hα).mp hwu).2.2.2 γ hγα hγu
        have huγB := ((mem_csIterP spec hβ).mp huGβ.1).2.2.2.2 γ hγβ hγu |>.1
        have hLe1 : (Qγ.eval hK).Le (val K (apply w γ)) (val K (apply u γ)) := by
          change ZFSet.pair _ _ ∈ (Qγ.eval hK).le; rw [Qγ.eval_le hK, ← val_opairName hK.one_mem]
          exact (truth_mem hK
            (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hwγB) (hTrans Qγ.B_mem huγB))
            Qγ.Q_le_mem (isName_opairName Pγ.one_mem_P (Qγ.B_names _ hwγB) (Qγ.B_names _ huγB))
            Qγ.Q_le_name).mpr ⟨_, hwγK, hwuF⟩
        have huγK : restrict u γ ∈ K :=
          hK.upward hwγK (csIterP_restrict_mem spec hγOrd hγM hαM (hG.subset huGβ.2))
            (csIter_le_restrict spec hγIn hα hwu)
        have huvF := ((csIterPoset_le_iff spec hβ).mp huvβ).2.2.2 γ hγβ hγvβ
        have hvβApp : apply (restrict v β) γ = apply v γ :=
          (apply_eq_of_mem ((mem_csIterP spec hβ).mp
            (csIterP_restrict_mem spec hβOrd hβM hαM hvP)).2.1
            (mem_restrict.mpr ⟨pair_apply_mem ((mem_csIterP spec hα).mp hvP).2.1 hγv,
              γ, hγβ, apply v γ, rfl⟩)).symm.symm
        have hLe2 : (Qγ.eval hK).Le (val K (apply u γ)) (val K (apply v γ)) := by
          change ZFSet.pair _ _ ∈ (Qγ.eval hK).le; rw [Qγ.eval_le hK, ← val_opairName hK.one_mem]
          rw [hvβApp] at huvF
          exact (truth_mem hK
            (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem huγB) (hTrans Qγ.B_mem hvγB))
            Qγ.Q_le_mem (isName_opairName Pγ.one_mem_P (Qγ.B_names _ huγB) (Qγ.B_names _ hvγB))
            Qγ.Q_le_name).mpr ⟨_, huγK, huvF⟩
        exact hLe1.trans hLe2
      · have hβSubγ : β ⊆ γ := by
          rcases ZFSet.IsOrdinal.mem_trichotomous hβOrd hγOrd with h | rfl | h
          · exact hγOrd.isTransitive β h
          · exact fun _ hx => hx
          · exact (hγβ h).elim
        let Kβ : Set ZFSet.{u} := { p | p ∈ Pβ.P ∧ p ∈ K }
        have hKβ : IsGeneric Pβ Kβ := csIter_generic_restrict spec hβ hγIn hβSubγ hK
        have huRestrEq : restrict u γ = u := by
          have huS := (mem_csIterP spec hβ).mp huGβ.1
          ext z; rw [mem_restrict]
          exact ⟨fun h => h.1, fun hz => by
            obtain ⟨δ, valδ, rfl⟩ := huS.2.1.1 z hz
            exact ⟨hz, δ, hβSubγ (huS.2.2.1 (mem_dom.mpr ⟨valδ, hz⟩)), valδ, rfl⟩⟩
        have huKβ : u ∈ Kβ := ⟨huGβ.1, hK.upward hwγK (csIterP_mono spec hβM hγM hβSubγ huGβ.1)
          (huRestrEq ▸ csIter_le_restrict spec hγIn hα hwu)⟩
        have hvEqKβ : val Kβ p_dot = v :=
          ((truth_eq hKβ hpM (check_mem Pβ.one_mem hvM) hpName (isName_check Pβ.one_mem_P v)).mpr
            ⟨u, huKβ, huEq⟩).trans (val_check hKβ.one_mem v)
        have hrγK : restrict r γ ∈ K :=
          hK.upward hwγK (csIterP_restrict_mem spec hγOrd hγM hαM hr)
            (csIter_le_restrict spec hγIn hα hwr)
        obtain ⟨hγr, hLe2⟩ := hCL γ hγα hγβ K hK hrγK (hvEqKβ.symm ▸ hγv)
        rw [hvEqKβ] at hLe2
        have hrγB := ((mem_csIterP spec hα).mp hr).2.2.2.2 γ hγα hγr |>.1
        have hwrF := ((csIterPoset_le_iff spec hα).mp hwr).2.2.2 γ hγα hγr
        have hLe1 : (Qγ.eval hK).Le (val K (apply w γ)) (val K (apply r γ)) := by
          change ZFSet.pair _ _ ∈ (Qγ.eval hK).le; rw [Qγ.eval_le hK, ← val_opairName hK.one_mem]
          exact (truth_mem hK
            (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hwγB) (hTrans Qγ.B_mem hrγB))
            Qγ.Q_le_mem (isName_opairName Pγ.one_mem_P (Qγ.B_names _ hwγB) (Qγ.B_names _ hrγB))
            Qγ.Q_le_name).mpr ⟨_, hwγK, hwrF⟩
        exact hLe1.trans hLe2
  exact hG.upward hwG hvP hwv

/-- If `q ∈ P` is `(N, P)`-generic, `p_dot ∈ N` is a `P`-name, `X ∈ N`, `G ∋ q` is `P`-generic,
and `val G p_dot ∈ X`, then `val G p_dot ∈ N`! -/
theorem eval_mem_submodel_of_generic (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {θ N q p_dot X : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ)
    (hPowPH : TransitiveModel.powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPN : P.P ∈ N) (hLeN : P.le ∈ N) (hXN : X ∈ N) (hpN : p_dot ∈ N)
    (hpName : IsName P.P p_dot) (hqGen : IsNGenericIn M.carrier P N q)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) (hqG : q ∈ G)
    (hInX : val G p_dot ∈ X) : val G p_dot ∈ N := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hPH := hEl.2.2.1 hPN
  have hLeH := hEl.2.2.1 hLeN
  have hXH := hEl.2.2.1 hXN
  have hpH := hEl.2.2.1 hpN
  have hXM := ((mem_heredCardLtIn hθM hθReg.1).mp hXH).1
  have hpM := ((mem_heredCardLtIn hθM hθReg.1).mp hpH).1
  -- Reflect a top element `uTop ∈ P.P ∩ N` to form check names in `H(θ)`!
  obtain ⟨uTop, huTopN, huTopP, huTopMax⟩ : ∃ u ∈ N, u ∈ P.P ∧ ∀ v ∈ P.P, P.Le v u := by
    obtain ⟨φTop, _, hφTop⟩ :=
      (PureDelta0.mem 0 1).and (PureDelta0.ball 1 (PureDelta0.pair_mem 0 1 3))
    have hExH : ∃ u ∈ heredCardLtIn M.carrier θ,
        Realize { z | z ∈ heredCardLtIn M.carrier θ } φTop
          (envCons u (fun | 0 => P.P | _ => P.le)) := by
      have hOneH := hHTrans _ hPH P.one_mem_P
      refine ⟨P.one, hOneH, (hφTop _ (fun _ _ hu hv => hHTrans _ hu hv) _
        (fun i => by rcases i with _ | _ | _ <;> [exact hOneH; exact hPH; exact hLeH])).mpr
        ⟨P.one_mem_P, fun v hv => P.le_one v hv⟩⟩
    obtain ⟨u, huN, huR⟩ := elemSubmodel_witness hEl.2.2
      (ρ := fun | 0 => P.P | _ => P.le) (fun i => by cases i <;> [exact hPN; exact hLeN]) hExH
    have huSpec := (hφTop _ (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by rcases i with _ | _ | _ <;>
        [exact hEl.2.2.1 huN; exact hPH; exact hLeH])).mp huR
    exact ⟨u, huN, huSpec.1, huSpec.2⟩
  have huTopH := hEl.2.2.1 huTopN
  have huTopM := hTrans P.P_mem huTopP
  -- Dense set `E ∈ N` deciding `p_dot = check uTop s` for some `s ∈ X` (or refuting it)!
  let E := ZFSet.sep (fun u =>
    (∀ w ∈ P.P, P.Le w u → ∀ s ∈ X, ¬ ForcesEq P w p_dot (check uTop s)) ∨
    ∃ s ∈ X, ForcesEq P u p_dot (check uTop s)) P.P
  have hEM : E ∈ M.carrier := by
    have hFEq := definable3_forcesEq P
    have hCk := definable2_check (M := M.carrier) huTopM
    have hFEqP : Definable2 M.carrier (fun w s => ForcesEq P w p_dot (check uTop s)) :=
      (DefinablePred.ex ((hCk.reindex (fun | 0 => 2 | _ => 0)).and
        (((hFEq.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hpM).reindex
          (fun | 0 => 1 | _ => 0)))).of_iff fun ρ hρ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact ⟨fun ⟨c, _, hc, hF⟩ => hc ▸ hF,
          fun hF => ⟨check uTop (ρ 1), check_mem huTopM (hρ 1), rfl, hF⟩⟩
    have hP1 : Definable1 M.carrier (fun u =>
        ∀ w ∈ P.P, P.Le w u → ∀ s ∈ X, ¬ ForcesEq P w p_dot (check uTop s)) :=
      (DefinablePred.ball_const hTrans P.P_mem ((P.delta0_le 0 1).toDefinable.imp
        (DefinablePred.ball_const hTrans hXM
          ((hFEqP.reindex (fun | 0 => 1 | _ => 0)).not)))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hP2 : Definable1 M.carrier (fun u => ∃ s ∈ X, ForcesEq P u p_dot (check uTop s)) :=
      (DefinablePred.bex_const hTrans hXM
        (hFEqP.reindex (fun | 0 => 1 | _ => 0))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable ((hP1.or hP2).of_iff fun _ _ => Iff.rfl) P.P_mem
  have hEH : E ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hEM hPH ZFSet.sep_subset
  obtain ⟨φEq, hφEq⟩ := exists_formula_forcesEq (M := M.carrier)
  have hPF_eq : PureFormula (fun T ρ => Realize T φEq ρ) := ⟨φEq, fun _ _ _ _ => Iff.rfl⟩
  -- `0=u, 1=P, 2=le, 3=X, 4=p_dot, 5=uTop`
  -- `bex 3 (s)` (`0=s, 1=u, 2=P, 3=le, 4=X, 5=p_dot, 6=uTop`),
  -- `ex (c)` (`0=c, 1=s, 2=u, 3=P, 4=le, 5=X, 6=p_dot, 7=uTop`)
  let shCk : ℕ → ℕ := fun | 0 => 7 | 1 => 1 | _ => 0
  let shEq : ℕ → ℕ := fun | 0 => 3 | 1 => 4 | 2 => 2 | 3 => 6 | _ => 0
  have hPF_exC : PureFormula (fun T ρ =>
      ∃ c ∈ T, (∃ f ∈ T, IsCheckApprox (ρ 6) f ∧ ρ 0 ∈ dom f ∧ ZFSet.pair (ρ 0) c ∈ f) ∧
        Realize T φEq (envCons c ρ ∘ shEq)) :=
    (PureFormula.ex ((pureFormula_isCheck.reindex shCk).and (hPF_eq.reindex shEq))).of_iff
      fun _ _ _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, shCk]
  obtain ⟨φExC, hφExC⟩ := hPF_exC
  have hPF_dec : PureFormula (fun T ρ => ∃ s ∈ ρ 3, Realize T φExC (envCons s ρ)) :=
    PureFormula.bex 3 ⟨φExC, fun _ _ _ _ => Iff.rfl⟩
  let shDecW : ℕ → ℕ := fun | 0 => 0 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 5 | _ => 6
  have hPF1 := PureFormula.ball 1 ((PureDelta0.pair_mem 0 1 3).toPureFormula.imp
    (hPF_dec.reindex shDecW).not)
  obtain ⟨ψE, hψE⟩ := hPF1.or hPF_dec
  let paramsE : ℕ → ZFSet.{u} := fun | 0 => P.P | 1 => P.le | 2 => X | 3 => p_dot | _ => uTop
  have hParamsN : ∀ i, paramsE i ∈ N := fun i => by rcases i with _ | _ | _ | _ | _ <;> assumption
  have hExCIff : ∀ {u s}, u ∈ heredCardLtIn M.carrier θ → s ∈ heredCardLtIn M.carrier θ →
      (Realize { z | z ∈ heredCardLtIn M.carrier θ } φExC (envCons s (envCons u paramsE)) ↔
        ForcesEq P u p_dot (check uTop s)) := fun {u s} huH hsH => by
    rw [hφExC { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ ha hb => hHTrans _ ha hb) _
      (fun i => by rcases i with _ | _ | i <;>
        [exact hsH; exact huH; exact hEl.2.2.1 (hParamsN i)])]
    simp only [envCons_zero, envCons_succ, paramsE]
    constructor
    · rintro ⟨c, hcH, ⟨f, _, hfA, hsd, hsc⟩, hR⟩
      have hcEq : c = check uTop s := (apply_eq_of_mem hfA.1 hsc).symm.trans (hfA.apply_eq hsd)
      rw [hcEq] at hR hcH
      exact (hφEq hθM hθReg hWθ P hPowPH hLeH huH hpH hcH _ rfl rfl rfl rfl rfl fun k => by
        rcases k with _ | _ | _ | _ | _ <;>
          first | exact hPH | exact hLeH | exact huH | exact hpH | exact hcH).mp hR
    · intro hF
      obtain ⟨f, hfH, hfA, hsd, hsc⟩ :=
        exists_checkApprox_mem_heredCardLtIn hθM hθReg hWθ huTopH hsH
      have hcH := check_mem_heredCardLtIn hθM hθReg hWθ huTopH hsH
      refine ⟨check uTop s, hcH, ⟨f, hfH, hfA, hsd, hsc⟩, ?_⟩
      exact (hφEq hθM hθReg hWθ P hPowPH hLeH huH hpH hcH _ rfl rfl rfl rfl rfl fun k => by
        rcases k with _ | _ | _ | _ | _ <;>
          first | exact hPH | exact hLeH | exact huH | exact hpH | exact hcH).mpr hF
  have hEN : E ∈ N := by
    refine elemSubmodel_sep_mem hEl.2.2 hHTrans (φ := ψE) hParamsN hPN hEH ZFSet.sep_subset
      fun u huP => ?_
    have huH := hHTrans _ hPH huP
    rw [ZFSet.mem_sep, and_iff_right huP,
      hψE { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ ha hb => hHTrans _ ha hb) _
        (fun i => by cases i <;> [exact huH; exact hEl.2.2.1 (hParamsN _)])]
    simp only [envCons_zero, envCons_succ, paramsE, Function.comp_apply, shDecW]
    refine or_congr
      (forall_congr' fun w => imp_congr_right fun hwP => imp_congr_right fun _ => ?_) ?_
    · have hwH := hHTrans _ hPH hwP
      have hSame : (∀ s ∈ X, ¬ ForcesEq P w p_dot (check uTop s)) ↔
          ¬ ∃ s ∈ X, ForcesEq P w p_dot (check uTop s) := by push Not; rfl
      rw [hSame]
      refine not_congr (exists_congr fun s => and_congr_right fun hsX => ?_)
      have hEnvEq : envCons s (envCons w (envCons u paramsE) ∘ shDecW) =
          envCons s (envCons w paramsE) := by
        funext i; rcases i with _ | _ | _ | _ | _ | _ | _ <;> rfl
      rw [hEnvEq]
      exact (hExCIff hwH (hHTrans _ hXH hsX)).symm
    · exact exists_congr fun s => and_congr_right fun hsX =>
        (hExCIff huH (hHTrans _ hXH hsX)).symm
  have hEDense : P.IsDense E := fun u huP => by
    by_cases h : ∃ w ∈ P.P, P.Le w u ∧ ∃ s ∈ X, ForcesEq P w p_dot (check uTop s)
    · obtain ⟨w, hwP, hwu, s, hsX, hF⟩ := h
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, Or.inr ⟨s, hsX, hF⟩⟩, hwu⟩
    · push Not at h
      exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inl h⟩, P.le_refl u huP⟩
  obtain ⟨u, huG, huEN⟩ := generic_meets_dense_inter_submodel P hEl.1 hEM hEN
    ZFSet.sep_subset hEDense hqGen hG hqG
  obtain ⟨huE, huN⟩ := ZFSet.mem_inter.mp huEN
  have huTopG : uTop ∈ G := hG.upward hG.one_mem huTopP (huTopMax P.one P.one_mem_P)
  rcases (ZFSet.mem_sep.mp huE).2 with huNo | ⟨s₀, hs₀X, huEq₀⟩
  · exfalso
    have hValEq : val G p_dot = val G (check uTop (val G p_dot)) :=
      (val_check huTopG (val G p_dot)).symm
    obtain ⟨w₁, hw₁G, hw₁Eq⟩ := (truth_eq hG hpM (check_mem huTopM (hTrans hXM hInX)) hpName
      (isName_check huTopP (val G p_dot))).mp hValEq
    obtain ⟨w, hwG, hwu, hww₁⟩ := hG.directed huG hw₁G
    exact huNo w (hG.subset hwG) hwu (val G p_dot) hInX (ForcesEq.mono hw₁Eq hww₁)
  · let χS := (ZFFormula.mem 0 4).and φExC
    have hExH : ∃ s ∈ heredCardLtIn M.carrier θ,
        Realize { z | z ∈ heredCardLtIn M.carrier θ } χS (envCons s (envCons u paramsE)) :=
      ⟨s₀, hHTrans _ hXH hs₀X, hs₀X, (hExCIff (hEl.2.2.1 huN) (hHTrans _ hXH hs₀X)).mpr huEq₀⟩
    obtain ⟨s, hsN, hsReal⟩ := elemSubmodel_witness hEl.2.2
      (fun i => by cases i <;> [exact huN; exact hParamsN _]) hExH
    have huEq : ForcesEq P u p_dot (check uTop s) :=
      (hExCIff (hEl.2.2.1 huN) (hEl.2.2.1 hsN)).mp hsReal.2
    have hVal : val G p_dot = s :=
      ((truth_eq hG hpM (check_mem huTopM (hTrans hXM hsReal.1)) hpName
        (isName_check huTopP s)).mpr ⟨u, huG, huEq⟩).trans (val_check huTopG s)
    rwa [hVal]

/-- The inductive hypothesis of Shelah's Fundamental Properness Preservation Theorem at stage
`α ∈ insert κ κ`. -/
def CSIterShelahIH (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α : ZFSet.{u}} (hα : α ∈ insert κ κ) : Prop :=
  ∀ {θ N β q p_dot : ZFSet.{u}},
    θ ∈ M.carrier → IsRegularCardinalIn M.carrier θ → aleph1In M.carrier ∈ θ →
    TransitiveModel.powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ →
    IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ) →
    csIterP M spec α ∈ N → csIterLe M spec α ∈ N →
    (hβ : β ∈ insert κ κ) → β ⊆ α → β ∈ N →
    q ∈ (csIterPoset M spec hβ).P → IsNGenericIn M.carrier (csIterPoset M spec hβ) N q →
    p_dot ∈ N → IsName (csIterPoset M spec hβ).P p_dot →
    CSIterForcesMemP M spec hβ hα q p_dot →
    ∃ r ∈ (csIterPoset M spec hα).P,
      restrict r β = q ∧
      IsNGenericIn M.carrier (csIterPoset M spec hα) N r ∧
      CSIterCoordLe M spec hβ hα r p_dot

/-- `CSIterShelahIH M spec hα` immediately implies full unadorned properness of `P_α`! -/
theorem csIter_isProper_of_shelahIH {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α : ZFSet.{u}} (hα : α ∈ insert κ κ) (hIH : CSIterShelahIH M spec hα) :
    IsProperIn M.carrier (csIterPoset M spec hα) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  intro θ hθM hθReg h1θ hPowαH N hEl hPαN hLeαN p hpP hpN
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have h0In : (∅ : ZFSet.{u}) ∈ insert κ κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty spec.κ_ord with h | h | h
    · exact ZFSet.mem_insert_of_mem κ h
    · exact h ▸ ZFSet.mem_insert _ _
    · exact (ZFSet.notMem_empty κ h).elim
  have h0N : (∅ : ZFSet.{u}) ∈ N := elemSubmodel_empty_mem hθM hθReg hWθ hEl.2.2 ⟨_, hPαN⟩
  have h0P : (∅ : ZFSet.{u}) ∈ (csIterPoset M spec h0In).P :=
    empty_mem_csIterP spec (TransitiveModel.empty_mem M.carrier)
  have hP0_eq : ∀ u, u ∈ (csIterPoset M spec h0In).P → u = ∅ := fun u hu => by
    have huS := (mem_csIterP spec h0In).mp hu
    ext z; simp only [ZFSet.notMem_empty, iff_false]
    intro hz
    obtain ⟨γ, v, rfl⟩ := huS.2.1.1 z hz
    exact ZFSet.notMem_empty γ (huS.2.2.1 (mem_dom.mpr ⟨v, hz⟩))
  have h0Gen : IsNGenericIn M.carrier (csIterPoset M spec h0In) N ∅ := by
    refine ⟨h0P, fun D hDN hDSub hDDense w hwLe => ?_⟩
    obtain ⟨d, hdD, hdw⟩ := hDDense ∅ h0P
    have hd0 : d = ∅ := hP0_eq d (hDSub hdD)
    have hw0 : w = ∅ := hP0_eq w hwLe.mem_left
    exact ⟨∅, ZFSet.mem_inter.mpr ⟨hd0 ▸ hdD, h0N⟩, ∅, h0P,
      hw0.symm ▸ (csIterPoset M spec h0In).le_refl ∅ h0P,
      (csIterPoset M spec h0In).le_refl ∅ h0P⟩
  have hCkH : check (∅ : ZFSet.{u}) p ∈ heredCardLtIn M.carrier θ :=
    check_mem_heredCardLtIn hθM hθReg hWθ (hEl.2.2.1 h0N) (hEl.2.2.1 hpN)
  have hCkN : check (∅ : ZFSet.{u}) p ∈ N := by
    obtain ⟨φCk, hφCk⟩ := pureFormula_isCheck.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φCk)
      (ρ := fun | 0 => ∅ | _ => p) (fun i => by cases i <;> [exact h0N; exact hpN]) hCkH
      fun c hcH => ?_
    rw [hφCk { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ ha hb => hHTrans _ ha hb)
      (envCons c (fun | 0 => ∅ | _ => p))
      (fun i => by rcases i with _ | _ | _ <;>
        [exact hcH; exact hEl.2.2.1 h0N; exact hEl.2.2.1 hpN])]
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    constructor
    · rintro ⟨f, _, hfA, hpd, hpc⟩
      exact (apply_eq_of_mem hfA.1 hpc).symm.trans (hfA.apply_eq hpd)
    · rintro rfl
      exact exists_checkApprox_mem_heredCardLtIn hθM hθReg hWθ (hEl.2.2.1 h0N) (hEl.2.2.1 hpN)
  have hFM0 : CSIterForcesMemP M spec h0In hα ∅ (check ∅ p) := fun G hG _ => by
    rw [val_check (show (∅ : ZFSet.{u}) ∈ G from hG.one_mem) p]
    have hRestr0 : restrict p ∅ = ∅ := by
      ext z; simp only [mem_restrict, ZFSet.notMem_empty, false_and, exists_false, and_false]
    exact ⟨hpP, by rw [hRestr0]; exact hG.one_mem⟩
  obtain ⟨r, hrP, _, hrGen, hCL⟩ := hIH hθM hθReg h1θ hPowαH hEl hPαN hLeαN h0In
    (ZFSet.empty_subset α) h0N h0P h0Gen hCkN (isName_check h0P p) hFM0
  have hrLe : (csIterPoset M spec hα).Le r p := by
    refine (csIterPoset_le_iff spec hα).mpr ⟨hrP, hpP, fun γ hγp => ?_, fun γ hγα hγp => ?_⟩
    · have hγα : γ ∈ α := ((mem_csIterP spec hα).mp hpP).2.2.1 hγp
      have hγκ : γ ∈ κ := csIter_subset_kappa spec hα hγα
      have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγκ
      have hγM : γ ∈ M.carrier := hTrans spec.κ_mem hγκ
      obtain ⟨K, hK, hrγK⟩ := exists_generic M (csIterPoset M spec hγIn)
        (csIterP_restrict_mem spec (spec.κ_ord.mem hγκ) hγM (csIter_mem_M spec hα) hrP)
      have hK0 : IsGeneric (csIterPoset M spec h0In)
          { u | u ∈ (csIterPoset M spec h0In).P ∧ u ∈ K } :=
        csIter_generic_restrict spec h0In hγIn (ZFSet.empty_subset γ) hK
      have hValP : val { u | u ∈ (csIterPoset M spec h0In).P ∧ u ∈ K } (check ∅ p) = p :=
        val_check (show (∅ : ZFSet.{u}) ∈ _ from hK0.one_mem) p
      exact (hCL γ hγα (ZFSet.notMem_empty γ) K hK hrγK (hValP.symm ▸ hγp)).1
    · have hγκ : γ ∈ κ := csIter_subset_kappa spec hα hγα
      have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγκ
      have hγM : γ ∈ M.carrier := hTrans spec.κ_mem hγκ
      let Pγ := csIterPoset M spec hγIn
      let Qγ := csIterStageQ M spec hγκ
      have hrγP : restrict r γ ∈ Pγ.P :=
        csIterP_restrict_mem spec (spec.κ_ord.mem hγκ) hγM (csIter_mem_M spec hα) hrP
      have hγr : γ ∈ dom r := by
        obtain ⟨K, hK, hrγK⟩ := exists_generic M Pγ hrγP
        have hK0 : IsGeneric (csIterPoset M spec h0In)
            { u | u ∈ (csIterPoset M spec h0In).P ∧ u ∈ K } :=
          csIter_generic_restrict spec h0In hγIn (ZFSet.empty_subset γ) hK
        exact (hCL γ hγα (ZFSet.notMem_empty γ) K hK hrγK
          ((val_check (show (∅ : ZFSet.{u}) ∈ _ from hK0.one_mem) p).symm ▸ hγp)).1
      have hrγB := (((mem_csIterP spec hα).mp hrP).2.2.2.2 γ hγα hγr).1
      have hpγB := (((mem_csIterP spec hα).mp hpP).2.2.2.2 γ hγα hγp).1
      change ForcesMem Pγ (restrict r γ) (opairName Pγ.one (apply r γ) (apply p γ)) Qγ.qLe
      rw [forcesMem_iff_forall_generic M Pγ hrγP
        (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hrγB) (hTrans Qγ.B_mem hpγB)) Qγ.Q_le_mem
        (isName_opairName Pγ.one_mem_P (Qγ.B_names _ hrγB) (Qγ.B_names _ hpγB)) Qγ.Q_le_name]
      intro K hK hrγK
      have hK0 : IsGeneric (csIterPoset M spec h0In)
          { u | u ∈ (csIterPoset M spec h0In).P ∧ u ∈ K } :=
        csIter_generic_restrict spec h0In hγIn (ZFSet.empty_subset γ) hK
      have hValP : val { u | u ∈ (csIterPoset M spec h0In).P ∧ u ∈ K } (check ∅ p) = p :=
        val_check (show (∅ : ZFSet.{u}) ∈ _ from hK0.one_mem) p
      rw [val_opairName hK.one_mem, ← Qγ.eval_le hK]
      have hLe := (hCL γ hγα (ZFSet.notMem_empty γ) K hK hrγK (hValP.symm ▸ hγp)).2
      rwa [hValP] at hLe
  exact ⟨r, hrP, hrLe, hrGen⟩

/-- For any `U ∈ H(θ)^M`, the set `C = { check ∅ x | x ∈ U }` lies in `H(θ)^M`. -/
private theorem exists_checkImage_mem_heredCardLtIn {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ U : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hUH : U ∈ heredCardLtIn M θ) :
    ∃ C ∈ heredCardLtIn M θ, ∀ c, c ∈ C ↔ ∃ x ∈ U, c = check ∅ x := by
  have hTrans := TransitiveModel.trans (M := M)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hUM : U ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp hUH).1
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have h0H : (∅ : ZFSet.{u}) ∈ heredCardLtIn M θ := empty_mem_heredCardLtIn hθM hθReg.1 hWθ
  have hCkDef := definable2_check (M := M) h0M
  obtain ⟨C₀, hC₀M, hC₀⟩ := TransitiveModel.collection_of_definable hCkDef hUM
    (fun x hx => ⟨check ∅ x, check_mem h0M (hTrans hUM hx), rfl⟩)
  let C := ZFSet.sep (fun c => ∃ x ∈ U, c = check ∅ x) C₀
  have hCM : C ∈ M := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hUM
      (hCkDef.reindex (fun | 0 => 0 | _ => 1))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]) hC₀M
  have hCIff : ∀ c, c ∈ C ↔ ∃ x ∈ U, c = check ∅ x := fun c => by
    rw [ZFSet.mem_sep]
    exact ⟨fun h => h.2, fun ⟨x, hxU, hc⟩ => by
      obtain ⟨c', hc'C₀, hc'Eq⟩ := hC₀ x hxU
      exact ⟨hc ▸ hc'Eq.symm ▸ hc'C₀, x, hxU, hc⟩⟩
  have hCSubH : C ⊆ heredCardLtIn M θ := fun c hc => by
    obtain ⟨x, hxU, rfl⟩ := (hCIff c).mp hc
    exact check_mem_heredCardLtIn hθM hθReg hWθ h0H (hHTrans _ hUH hxU)
  let fC := ZFSet.sep (fun pr => ∃ x ∈ U, ∃ c ∈ C, pr = ZFSet.pair x c ∧ c = check ∅ x)
    (ZFSet.prod U C)
  have hfCM : fC ∈ M := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hUM (DefinablePred.bex_const hTrans hCM
      ((Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).toDefinable.and
        (hCkDef.reindex (fun | 0 => 1 | _ => 0))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem hUM hCM)
  have hfSurj : IsSurjection U C fC := by
    refine ⟨⟨ZFSet.sep_subset, fun x hxU => ?_⟩, fun c hcC => ?_⟩
    · refine ⟨check ∅ x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hxU, (hCIff _).mpr ⟨x, hxU, rfl⟩⟩, x, hxU, _, (hCIff _).mpr ⟨x, hxU, rfl⟩, rfl, rfl⟩,
        fun c' hc' => ?_⟩
      obtain ⟨_, x', _, c'', _, hEq, hEqC⟩ := ZFSet.mem_sep.mp hc'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact hEqC
    · obtain ⟨x, hxU, rfl⟩ := (hCIff c).mp hcC
      exact ⟨x, hxU, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxU, hcC⟩,
        x, hxU, _, hcC, rfl, rfl⟩⟩
  obtain ⟨κ₀, hκ₀θ, hUInj⟩ := exists_mem_hasInjectionIn_of_mem_heredCardLtIn hθM hθReg.1 hUH
  have hCH : C ∈ heredCardLtIn M θ := mem_heredCardLtIn_of_subset hθM hθReg hWθ hCM hCSubH
    ⟨κ₀, hκ₀θ, hasInjectionIn_trans hCM hUM (hTrans hθM hκ₀θ)
      (hasInjectionIn_of_hasSurjectionIn hCM hUM ⟨fC, hfCM, hfSurj⟩) hUInj⟩
  exact ⟨C, hCH, hCIff⟩

/-- Pure formula for `ForcesEq P w p_dot (check ∅ s)` inside `H(θ)^M` with variable order
`0 = w, 1 = s, 2 = P.P, 3 = P.le, 4 = p_dot, 5 = ∅`. -/
private theorem pureFormula_forcesEq_check {M : Set ZFSet.{u}} [TransitiveModel M] :
    ∃ φ : ZFFormula,
      ∀ {θ : ZFSet.{u}}, θ ∈ M → IsRegularCardinalIn M θ → ZFSet.omega.{u} ∈ θ →
        ∀ (P : ForcingPoset M),
          TransitiveModel.powersetIn M P.P ∈ heredCardLtIn M θ → P.le ∈ heredCardLtIn M θ →
          ∀ {w s p_dot : ZFSet.{u}},
            w ∈ heredCardLtIn M θ → s ∈ heredCardLtIn M θ → p_dot ∈ heredCardLtIn M θ →
            ∀ (ρ : ℕ → ZFSet.{u}),
              ρ 0 = w → ρ 1 = s → ρ 2 = P.P → ρ 3 = P.le → ρ 4 = p_dot → ρ 5 = ∅ →
              (∀ i, ρ i ∈ heredCardLtIn M θ) →
              (Realize { z | z ∈ heredCardLtIn M θ } φ ρ ↔ ForcesEq P w p_dot (check ∅ s)) := by
  obtain ⟨φEq, hφEq⟩ := exists_formula_forcesEq (M := M)
  have hPF_eq : PureFormula (fun T ρ => Realize T φEq ρ) := ⟨φEq, fun _ _ _ _ => Iff.rfl⟩
  let shCkF : ℕ → ℕ := fun | 0 => 6 | 1 => 2 | _ => 0
  let shEqF : ℕ → ℕ := fun | 0 => 3 | 1 => 4 | 2 => 1 | 3 => 5 | _ => 0
  obtain ⟨φF, hφF⟩ := PureFormula.ex ((pureFormula_isCheck.reindex shCkF).and
    (hPF_eq.reindex shEqF))
  refine ⟨φF, fun {θ} hθM hθReg hWθ P hPowPH hLeH {w s p_dot}
      hwH hsH hpH ρ h0 h1 h2 h3 h4 h5 hρH => ?_⟩
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have h0H : (∅ : ZFSet.{u}) ∈ heredCardLtIn M θ := empty_mem_heredCardLtIn hθM hθReg.1 hWθ
  rw [hφF { z | z ∈ heredCardLtIn M θ } (fun _ _ ha hb => hHTrans _ ha hb) ρ hρH]
  simp only [Function.comp_apply, envCons_zero, envCons_succ, shCkF, h1, h5]
  constructor
  · rintro ⟨c, hcH, ⟨f, _, hfA, hsd, hsc⟩, hR⟩
    have hcEq : c = check ∅ s := (apply_eq_of_mem hfA.1 hsc).symm.trans (hfA.apply_eq hsd)
    rw [hcEq] at hR hcH
    exact (hφEq hθM hθReg hWθ P hPowPH hLeH hwH hpH hcH _
      (by simp [shEqF, h2]) (by simp [shEqF, h3]) (by simp [shEqF, h0])
      (by simp [shEqF, h4]) (by simp [shEqF]) fun k => by
        rcases k with _ | _ | _ | _ | _ <;>
          simp only [Function.comp_apply, envCons_zero, envCons_succ, shEqF] <;>
          first | exact hρH _ | exact hcH).mp hR
  · intro hF
    obtain ⟨f, hfH, hfA, hsd, hsc⟩ := exists_checkApprox_mem_heredCardLtIn hθM hθReg hWθ h0H hsH
    have hcH := check_mem_heredCardLtIn hθM hθReg hWθ h0H hsH
    refine ⟨check ∅ s, hcH, ⟨f, hfH, hfA, hsd, hsc⟩, ?_⟩
    exact (hφEq hθM hθReg hWθ P hPowPH hLeH hwH hpH hcH _
      (by simp [shEqF, h2]) (by simp [shEqF, h3]) (by simp [shEqF, h0])
      (by simp [shEqF, h4]) (by simp [shEqF]) fun k => by
        rcases k with _ | _ | _ | _ | _ <;>
          simp only [Function.comp_apply, envCons_zero, envCons_succ, shEqF] <;>
          first | exact hρH _ | exact hcH).mpr hF

/-- Pure formula for `ForcesEq P (restrict u β) p_dot (check ∅ s)` inside `H(θ)^M` with variable
order `0 = u, 1 = s, 2 = P.P, 3 = P.le, 4 = β, 5 = p_dot, 6 = ∅`. -/
private theorem pureFormula_forcesEq_restrict_check {M : Set ZFSet.{u}} [TransitiveModel M] :
    ∃ φ : ZFFormula,
      ∀ {θ : ZFSet.{u}}, θ ∈ M → IsRegularCardinalIn M θ → ZFSet.omega.{u} ∈ θ →
        ∀ (P : ForcingPoset M),
          TransitiveModel.powersetIn M P.P ∈ heredCardLtIn M θ → P.le ∈ heredCardLtIn M θ →
          ∀ {u s β p_dot : ZFSet.{u}},
            u ∈ heredCardLtIn M θ → s ∈ heredCardLtIn M θ → β ∈ heredCardLtIn M θ →
            p_dot ∈ heredCardLtIn M θ →
            ∀ (ρ : ℕ → ZFSet.{u}),
              ρ 0 = u → ρ 1 = s → ρ 2 = P.P → ρ 3 = P.le → ρ 4 = β → ρ 5 = p_dot → ρ 6 = ∅ →
              (∀ i, ρ i ∈ heredCardLtIn M θ) →
              (Realize { z | z ∈ heredCardLtIn M θ } φ ρ ↔
                ForcesEq P (restrict u β) p_dot (check ∅ s)) := by
  obtain ⟨φFC, hφFC⟩ := pureFormula_forcesEq_check (M := M)
  have hPF_FC : PureFormula (fun T ρ => Realize T φFC ρ) := ⟨φFC, fun _ _ _ _ => Iff.rfl⟩
  let sh : ℕ → ℕ := fun | 0 => 0 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 6 | _ => 7
  obtain ⟨φ, hφ⟩ := PureFormula.ex ((pureDelta0_isRestrict 0 1 5).toPureFormula.and
    (hPF_FC.reindex sh))
  refine ⟨φ, fun {θ} hθM hθReg hWθ P hPowPH hLeH {u s β p_dot} huH hsH hβH hpH
      ρ h0 h1 h2 h3 h4 h5 h6 hρH => ?_⟩
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have huM := ((mem_heredCardLtIn hθM hθReg.1).mp huH).1
  have hβM := ((mem_heredCardLtIn hθM hθReg.1).mp hβH).1
  have hrH : restrict u β ∈ heredCardLtIn M θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 (restrict_mem huM hβM) huH
      fun z hz => (mem_restrict.mp hz).1
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ ha hb => hHTrans _ ha hb) ρ hρH]
  simp only [envCons_zero, envCons_succ, h0, h4]
  constructor
  · rintro ⟨w, hwH, rfl, hR⟩
    exact (hφFC hθM hθReg hWθ P hPowPH hLeH hrH hsH hpH _
      (by simp [sh]) (by simp [sh, h1]) (by simp [sh, h2]) (by simp [sh, h3])
      (by simp [sh, h5]) (by simp [sh, h6]) fun k => by
        rcases k with _ | _ | _ | _ | _ | _ <;>
          simp only [Function.comp_apply, envCons_zero, envCons_succ, sh] <;>
          first | exact hrH | exact hρH _).mp hR
  · intro hF
    refine ⟨restrict u β, hrH, rfl, ?_⟩
    exact (hφFC hθM hθReg hWθ P hPowPH hLeH hrH hsH hpH _
      (by simp [sh]) (by simp [sh, h1]) (by simp [sh, h2]) (by simp [sh, h3])
      (by simp [sh, h5]) (by simp [sh, h6]) fun k => by
        rcases k with _ | _ | _ | _ | _ | _ <;>
          simp only [Function.comp_apply, envCons_zero, envCons_succ, sh] <;>
          first | exact hrH | exact hρH _).mpr hF

/-- Given a `P_β`-name `p_dot ∈ N` for a condition in `P_α` and `β' ∈ N` (`β ⊆ β' ⊆ α`),
build a `P_β`-name `p_dot' ∈ N` such that whenever `val G p_dot ∈ P_α`,
`val G p_dot' = restrict (val G p_dot) β'`. -/
theorem csIter_restrict_name_in_submodel {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {θ N α β β' p_dot : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hα : α ∈ insert κ κ)
    (hPowαH : TransitiveModel.powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPαN : csIterP M spec α ∈ N) (hLeαN : csIterLe M spec α ∈ N)
    (hβ : β ∈ insert κ κ) (hβα : β ⊆ α) (hβN : β ∈ N) (hβ'N : β' ∈ N)
    (hpN : p_dot ∈ N) (hpName : IsName (csIterPoset M spec hβ).P p_dot) :
    ∃ p_dot' ∈ N, IsName (csIterPoset M spec hβ).P p_dot' ∧
      ∀ (G : Set ZFSet.{u}), IsGeneric (csIterPoset M spec hβ) G →
        val G p_dot ∈ (csIterPoset M spec hα).P →
        val G p_dot' = restrict (val G p_dot) β' := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  let Pα := csIterPoset M spec hα
  let Pβ := csIterPoset M spec hβ
  obtain ⟨hPβN, hLeβN, hPowβH⟩ :=
    csIter_reflect_stage spec hθM hθReg hα hPowαH hEl hPαN hLeαN hβ hβα hβN
  have h0N : (∅ : ZFSet.{u}) ∈ N := elemSubmodel_empty_mem hθM hθReg hWθ hEl.2.2 ⟨_, hPαN⟩
  have h0H := hEl.2.2.1 h0N
  have hPαH := hEl.2.2.1 hPαN
  have hPβH := hEl.2.2.1 hPβN
  have hLeβH := hEl.2.2.1 hLeβN
  have hβ'H := hEl.2.2.1 hβ'N
  have hpH := hEl.2.2.1 hpN
  have hpM := ((mem_heredCardLtIn hθM hθReg.1).mp hpH).1
  have hβ'M := ((mem_heredCardLtIn hθM hθReg.1).mp hβ'H).1
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  let U := ZFSet.sUnion Pα.P
  have hUH : U ∈ heredCardLtIn M.carrier θ := sUnion_mem_heredCardLtIn hθM hθReg hWθ hPαH
  obtain ⟨C, hCH, hCIff⟩ := exists_checkImage_mem_heredCardLtIn hθM hθReg hWθ hUH
  have hCM : C ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hCH).1
  have hCkDef := definable2_check (M := M.carrier) h0M
  let p_dot' := ZFSet.sep (fun z => ∃ c ∈ C, ∃ w ∈ Pβ.P, z = ZFSet.pair c w ∧
      ∃ s ∈ Pα.P, ForcesEq Pβ w p_dot (check ∅ s) ∧
        ∃ x ∈ s, (∃ γ v, x = ZFSet.pair γ v ∧ γ ∈ β') ∧ c = check ∅ x)
    (ZFSet.prod C Pβ.P)
  have hp'M : p_dot' ∈ M.carrier := by
    have hFEq := definable3_forcesEq Pβ
    have hFEqP : Definable2 M.carrier (fun w s => ForcesEq Pβ w p_dot (check ∅ s)) :=
      (DefinablePred.ex ((hCkDef.reindex (fun | 0 => 2 | _ => 0)).and
        (((hFEq.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hpM).reindex
          (fun | 0 => 1 | _ => 0)))).of_iff fun ρ hρ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact ⟨fun ⟨c, _, hc, hF⟩ => hc ▸ hF,
          fun hF => ⟨check ∅ (ρ 1), check_mem h0M (hρ 1), rfl, hF⟩⟩
    have hDomMem : DefinablePred M.carrier (fun ρ => ∃ γ v, ρ 0 = ZFSet.pair γ v ∧ γ ∈ β') :=
      (DefinablePred.bex_pair_ 0
        ((DefinablePred.mem TransitiveModel.nonempty 2 0).spec hβ'M)).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hPred : Definable1 M.carrier (fun z => ∃ c ∈ C, ∃ w ∈ Pβ.P, z = ZFSet.pair c w ∧
        ∃ s ∈ Pα.P, ForcesEq Pβ w p_dot (check ∅ s) ∧
          ∃ x ∈ s, (∃ γ v, x = ZFSet.pair γ v ∧ γ ∈ β') ∧ c = check ∅ x) :=
      (DefinablePred.bex_const hTrans hCM (DefinablePred.bex_const hTrans Pβ.P_mem
        ((Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).toDefinable.and
          (DefinablePred.bex_const hTrans Pα.P_mem
            ((hFEqP.reindex (fun | 0 => 1 | _ => 0)).and
              (DefinablePred.bex hTrans 0
                (hDomMem.and (hCkDef.reindex (fun | 0 => 0 | _ => 3))))))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hPred (TransitiveModel.prod_mem hCM Pβ.P_mem)
  have hp'H : p_dot' ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hp'M
      (prod_mem_heredCardLtIn hθM hθReg hWθ hCH hPβH) ZFSet.sep_subset
  have hp'Iff : ∀ z, z ∈ p_dot' ↔ ∃ c w, z = ZFSet.pair c w ∧ w ∈ Pβ.P ∧
      ∃ s ∈ Pα.P, ForcesEq Pβ w p_dot (check ∅ s) ∧
        ∃ x ∈ s, (∃ γ v, x = ZFSet.pair γ v ∧ γ ∈ β') ∧ c = check ∅ x := fun z => by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨_, c, _, w, hwP, rfl, hRest⟩; exact ⟨c, w, rfl, hwP, hRest⟩
    · rintro ⟨c, w, rfl, hwP, s, hsP, hF, x, hxs, hxβ', rfl⟩
      have hcC : check ∅ x ∈ C := (hCIff _).mpr ⟨x, ZFSet.mem_sUnion.mpr ⟨s, hsP, hxs⟩, rfl⟩
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hcC, hwP⟩, _, hcC, w, hwP, rfl,
        s, hsP, hF, x, hxs, hxβ', rfl⟩
  have hp'N : p_dot' ∈ N := by
    obtain ⟨φF, hφF⟩ := pureFormula_forcesEq_check (M := M.carrier)
    have hPF_F' : PureFormula (fun T ρ => Realize T φF ρ) := ⟨φF, fun _ _ _ _ => Iff.rfl⟩
    let params : ℕ → ZFSet.{u} := fun
      | 0 => Pβ.P | 1 => Pβ.le | 2 => Pα.P | 3 => β' | 4 => p_dot | _ => ∅
    have hParamsN : ∀ i, params i ∈ N := fun i => by
      rcases i with _ | _ | _ | _ | _ | _ <;> assumption
    let shF1 : ℕ → ℕ := fun | 0 => 1 | 1 => 0 | 2 => 5 | 3 => 6 | 4 => 9 | _ => 10
    let shCk1 : ℕ → ℕ := fun | 0 => 11 | 1 => 0 | _ => 3
    have hPF1 := PureFormula.ball 0 (PureFormula.bex_pair 0
      ((PureDelta0.mem 0 4).toPureFormula.and
        (PureFormula.bex 6 ((hPF_F'.reindex shF1).and
          (PureFormula.bex 0 (((PureDelta0.bex_pair 0 (PureDelta0.mem 1 11)).toPureFormula).and
            (pureFormula_isCheck.reindex shCk1)))))))
    let shF2 : ℕ → ℕ := fun | 0 => 1 | 1 => 0 | 2 => 3 | 3 => 4 | 4 => 7 | _ => 8
    let shCk2 : ℕ → ℕ := fun | 0 => 10 | 1 => 1 | _ => 0
    have hPF2 := PureFormula.ball 1 (PureFormula.ball 4 ((hPF_F'.reindex shF2).imp
      (PureFormula.ball 0 ((PureDelta0.bex_pair 0 (PureDelta0.mem 1 9)).toPureFormula.imp
        (PureFormula.ex ((pureFormula_isCheck.reindex shCk2).and
          (PureDelta0.pair_mem 0 3 4).toPureFormula))))))
    obtain ⟨φU, hφU⟩ := hPF1.and hPF2
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φU) hParamsN hp'H fun X hXH => ?_
    rw [hφU { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ ha hb => hHTrans _ ha hb) _
      (fun i => by cases i <;> [exact hXH; exact hEl.2.2.1 (hParamsN _)])]
    simp only [Function.comp_apply, envCons_zero, envCons_succ, shCk1, shCk2, params]
    have hF1Iff : ∀ z c w s, w ∈ Pβ.P → s ∈ Pα.P →
        (Realize { z | z ∈ heredCardLtIn M.carrier θ } φF
          (envCons s (envCons w (envCons c (envCons z (envCons X params)))) ∘ shF1) ↔
          ForcesEq Pβ w p_dot (check ∅ s)) := fun z c w s hwP hsP =>
      hφF hθM hθReg hWθ Pβ hPowβH hLeβH (hHTrans _ hPβH hwP) (hHTrans _ hPαH hsP) hpH _
        rfl rfl rfl rfl rfl rfl fun k => by
          rcases k with _ | _ | _ | _ | _ | _ <;>
            simp only [Function.comp_apply, envCons_zero, envCons_succ, shF1, params] <;>
            first | exact hHTrans _ hPβH hwP | exact hHTrans _ hPαH hsP |
              exact hPβH | exact hLeβH | exact hpH | exact h0H
    have hF2Iff : ∀ w s, w ∈ Pβ.P → s ∈ Pα.P →
        (Realize { z | z ∈ heredCardLtIn M.carrier θ } φF
          (envCons s (envCons w (envCons X params)) ∘ shF2) ↔
          ForcesEq Pβ w p_dot (check ∅ s)) := fun w s hwP hsP =>
      hφF hθM hθReg hWθ Pβ hPowβH hLeβH (hHTrans _ hPβH hwP) (hHTrans _ hPαH hsP) hpH _
        rfl rfl rfl rfl rfl rfl fun k => by
          rcases k with _ | _ | _ | _ | _ | _ <;>
            simp only [Function.comp_apply, envCons_zero, envCons_succ, shF2, params] <;>
            first | exact hHTrans _ hPβH hwP | exact hHTrans _ hPαH hsP |
              exact hPβH | exact hLeβH | exact hpH | exact h0H
    constructor
    · rintro ⟨h1, h2⟩; ext z; rw [hp'Iff]
      constructor
      · intro hzX
        obtain ⟨c, w, rfl, hwP, s, hsP, hRF, x, hxs, hxβ', f, _, hfA, hxd, hxc⟩ := h1 z hzX
        exact ⟨c, w, rfl, hwP, s, hsP, (hF1Iff _ _ w s hwP hsP).mp hRF, x, hxs, hxβ',
          (apply_eq_of_mem hfA.1 hxc).symm.trans (hfA.apply_eq hxd)⟩
      · rintro ⟨c, w, rfl, hwP, s, hsP, hF, x, hxs, hxβ', rfl⟩
        obtain ⟨c', _, ⟨f, _, hfA, hxd, hxc'⟩, hc'w⟩ :=
          h2 w hwP s hsP ((hF2Iff w s hwP hsP).mpr hF) x hxs hxβ'
        have hc'Eq : c' = check ∅ x := (apply_eq_of_mem hfA.1 hxc').symm.trans (hfA.apply_eq hxd)
        rwa [hc'Eq] at hc'w
    · rintro rfl
      refine ⟨fun z hz => ?_, fun w hwP s hsP hRF x hxs hxβ' => ?_⟩
      · obtain ⟨c, w, rfl, hwP, s, hsP, hF, x, hxs, hxβ', rfl⟩ := (hp'Iff z).mp hz
        exact ⟨_, w, rfl, hwP, s, hsP, (hF1Iff _ _ w s hwP hsP).mpr hF, x, hxs, hxβ',
          exists_checkApprox_mem_heredCardLtIn hθM hθReg hWθ h0H
            (hHTrans _ (hHTrans _ hPαH hsP) hxs)⟩
      · have hxH := hHTrans _ (hHTrans _ hPαH hsP) hxs
        exact ⟨check ∅ x, check_mem_heredCardLtIn hθM hθReg hWθ h0H hxH,
          exists_checkApprox_mem_heredCardLtIn hθM hθReg hWθ h0H hxH,
          (hp'Iff _).mpr ⟨_, w, rfl, hwP, s, hsP, (hF2Iff w s hwP hsP).mp hRF, x, hxs, hxβ', rfl⟩⟩
  have hp'Name : IsName Pβ.P p_dot' := by
    rw [isName_iff]; intro z hz
    obtain ⟨c, w, rfl, hwP, _, _, _, x, _, _, rfl⟩ := (hp'Iff z).mp hz
    exact ⟨check ∅ x, w, rfl, hwP, isName_check Pβ.one_mem_P x⟩
  refine ⟨p_dot', hp'N, hp'Name, fun G hG hValP => ?_⟩
  ext y; rw [mem_val, mem_restrict]
  constructor
  · rintro ⟨c, w, hcw, hwG, rfl⟩
    obtain ⟨c', w', hEq, _, s, hsP, hF, x, hxs, ⟨γ, v, rfl, hγβ'⟩, rfl⟩ := (hp'Iff _).mp hcw
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hsEq : val G p_dot = s :=
      ((truth_eq hG hpM (check_mem h0M (hTrans Pα.P_mem hsP)) hpName
        (isName_check Pβ.one_mem_P s)).mpr ⟨w, hwG, hF⟩).trans (val_check hG.one_mem s)
    rw [val_check (show (∅ : ZFSet.{u}) ∈ G from hG.one_mem), hsEq]
    exact ⟨hxs, γ, hγβ', v, rfl⟩
  · rintro ⟨hy, γ, hγβ', v, rfl⟩
    let s := val G p_dot
    have hsM : s ∈ M.carrier := hTrans Pα.P_mem hValP
    have h0G : (∅ : ZFSet.{u}) ∈ G := hG.one_mem
    obtain ⟨w, hwG, hF⟩ := (truth_eq hG hpM (check_mem h0M hsM) hpName
      (isName_check Pβ.one_mem_P s)).mp (val_check h0G s).symm
    exact ⟨check ∅ (ZFSet.pair γ v), w,
      (hp'Iff _).mpr ⟨_, w, rfl, hG.subset hwG, s, hValP, hF, _, hy, ⟨γ, v, rfl, hγβ'⟩, rfl⟩,
      hwG, val_check h0G _⟩

/-- Helper for `csIter_dense_extension_name_in_submodel`: builds the dense subset `E ∈ N` of
`P_{β'}` deciding whether `p_dot` can be extended into `D ∈ N` compatibly with `u ∈ P_{β'}`. -/
private theorem csIter_dense_ext_set_in_submodel {M : CTM.{u}} {κ : ZFSet.{u}}
    (spec : CSIterSpec M κ) {θ N α β β' D p_dot : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hα : α ∈ insert κ κ)
    (hPowαH : TransitiveModel.powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPαN : csIterP M spec α ∈ N) (hLeαN : csIterLe M spec α ∈ N)
    (hβ : β ∈ insert κ κ) (hβ' : β' ∈ insert κ κ) (hββ' : β ⊆ β') (hβ'α : β' ⊆ α)
    (hβN : β ∈ N) (hβ'N : β' ∈ N)
    (hDN : D ∈ N) (hDSub : D ⊆ (csIterPoset M spec hα).P)
    (hDDense : (csIterPoset M spec hα).IsDense D) (hpN : p_dot ∈ N) :
    let Pα := csIterPoset M spec hα
    let Pβ := csIterPoset M spec hβ
    let Pβ' := csIterPoset M spec hβ'
    let E := ZFSet.sep (fun u =>
      (∃ s ∈ Pα.P, ForcesEq Pβ (restrict u β) p_dot (check ∅ s) ∧
        ∃ d ∈ D, Pα.Le d s ∧ Pβ'.Le u (restrict d β')) ∨
      (∀ v ∈ Pβ'.P, Pβ'.Le v u →
        ∀ s ∈ Pα.P, ForcesEq Pβ (restrict v β) p_dot (check ∅ s) →
          ¬ Pβ'.Le v (restrict s β'))) Pβ'.P
    E ∈ N ∧ Pβ'.IsDense E := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  let Pα := csIterPoset M spec hα
  let Pβ := csIterPoset M spec hβ
  let Pβ' := csIterPoset M spec hβ'
  have hβα : β ⊆ α := fun x hx => hβ'α (hββ' hx)
  obtain ⟨hPβN, hLeβN, hPowβH⟩ :=
    csIter_reflect_stage spec hθM hθReg hα hPowαH hEl hPαN hLeαN hβ hβα hβN
  obtain ⟨hPβ'N, hLeβ'N, _⟩ :=
    csIter_reflect_stage spec hθM hθReg hα hPowαH hEl hPαN hLeαN hβ' hβ'α hβ'N
  have h0N : (∅ : ZFSet.{u}) ∈ N := elemSubmodel_empty_mem hθM hθReg hWθ hEl.2.2 ⟨_, hPαN⟩
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have hβM := csIter_mem_M spec hβ
  have hβ'M := csIter_mem_M spec hβ'
  have hαM := csIter_mem_M spec hα
  have hβ'Ord := csIter_isOrdinal spec hβ'
  have hDM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hDN)).1
  have hpM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hpN)).1
  let E := ZFSet.sep (fun u =>
    (∃ s ∈ Pα.P, ForcesEq Pβ (restrict u β) p_dot (check ∅ s) ∧
      ∃ d ∈ D, Pα.Le d s ∧ Pβ'.Le u (restrict d β')) ∨
    (∀ v ∈ Pβ'.P, Pβ'.Le v u →
      ∀ s ∈ Pα.P, ForcesEq Pβ (restrict v β) p_dot (check ∅ s) →
        ¬ Pβ'.Le v (restrict s β'))) Pβ'.P
  have hEM : E ∈ M.carrier := by
    have hCkDef := definable2_check (M := M.carrier) h0M
    have hFEq := definable3_forcesEq Pβ
    have hFRC : Definable2 M.carrier (fun u s => ForcesEq Pβ (restrict u β) p_dot (check ∅ s)) :=
      (DefinablePred.ex (DefinablePred.ex
        (((pureDelta0_isRestrict 1 2 0).toDefinablePred.spec hβM).reindex
            (fun | 0 => 1 | 1 => 2 | _ => 0) |>.and
          ((hCkDef.reindex (fun | 0 => 3 | _ => 0)).and
            (((hFEq.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hpM).reindex
              (fun | 0 => 1 | _ => 0)))))).of_iff fun ρ hρ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact ⟨fun ⟨w, _, c, _, hw, hc, hF⟩ => hw ▸ hc ▸ hF,
          fun hF => ⟨restrict (ρ 0) β, restrict_mem (hρ 0) hβM, check ∅ (ρ 1),
            check_mem h0M (hρ 1), rfl, rfl, hF⟩⟩
    have hLeRestr : Definable2 M.carrier (fun u x => Pβ'.Le u (restrict x β')) :=
      (DefinablePred.ex
        ((((pureDelta0_isRestrict 1 2 0).toDefinablePred.spec hβ'M).reindex
            (fun | 0 => 0 | _ => 2)).and (Pβ'.delta0_le 1 0).toDefinable)).of_iff fun ρ hρ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact ⟨fun ⟨r, _, hr, hLe⟩ => hr ▸ hLe,
          fun hLe => ⟨restrict (ρ 1) β', restrict_mem (hρ 1) hβ'M, rfl, hLe⟩⟩
    have hD1 : Definable1 M.carrier (fun u =>
        ∃ s ∈ Pα.P, ForcesEq Pβ (restrict u β) p_dot (check ∅ s) ∧
          ∃ d ∈ D, Pα.Le d s ∧ Pβ'.Le u (restrict d β')) :=
      (DefinablePred.bex_const hTrans Pα.P_mem
        ((hFRC.reindex (fun | 0 => 1 | _ => 0)).and
          (DefinablePred.bex_const hTrans hDM
            ((Pα.delta0_le 0 1).toDefinable.and
              (hLeRestr.reindex (fun | 0 => 2 | _ => 0)))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hD2 : Definable1 M.carrier (fun u =>
        ∀ v ∈ Pβ'.P, Pβ'.Le v u →
          ∀ s ∈ Pα.P, ForcesEq Pβ (restrict v β) p_dot (check ∅ s) →
            ¬ Pβ'.Le v (restrict s β')) :=
      (DefinablePred.ball_const hTrans Pβ'.P_mem ((Pβ'.delta0_le 0 1).toDefinable.imp
        (DefinablePred.ball_const hTrans Pα.P_mem
          ((hFRC.reindex (fun | 0 => 1 | _ => 0)).imp
            (hLeRestr.reindex (fun | 0 => 1 | _ => 0)).not)))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable ((hD1.or hD2).of_iff fun _ _ => Iff.rfl) Pβ'.P_mem
  have hEH : E ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hEM (hEl.2.2.1 hPβ'N) ZFSet.sep_subset
  have hEN : E ∈ N := by
    obtain ⟨φFRC, hφFRC⟩ := pureFormula_forcesEq_restrict_check (M := M.carrier)
    have hPF_FRC : PureFormula (fun T ρ => Realize T φFRC ρ) := ⟨φFRC, fun _ _ _ _ => Iff.rfl⟩
    let params : ℕ → ZFSet.{u} := fun
      | 0 => Pβ'.P | 1 => Pβ'.le | 2 => Pβ.P | 3 => Pβ.le | 4 => Pα.P
      | 5 => Pα.le | 6 => β | 7 => β' | 8 => D | 9 => p_dot | _ => ∅
    have hParamsN : ∀ i, params i ∈ N := fun i => by
      rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ <;> assumption
    let shFRC1 : ℕ → ℕ := fun | 0 => 1 | 1 => 0 | 2 => 4 | 3 => 5 | 4 => 8 | 5 => 11 | _ => 12
    have hPF1 := PureFormula.bex 5 ((hPF_FRC.reindex shFRC1).and
      (PureFormula.bex 10 ((PureDelta0.pair_mem 0 1 8).toPureFormula.and
        (PureFormula.ex ((pureDelta0_isRestrict 0 1 11).toPureFormula.and
          (PureDelta0.pair_mem 3 0 5).toPureFormula)))))
    let shFRC2 : ℕ → ℕ := fun | 0 => 1 | 1 => 0 | 2 => 5 | 3 => 6 | 4 => 9 | 5 => 12 | _ => 13
    have hPF2 := PureFormula.ball 1 ((PureDelta0.pair_mem 0 1 3).toPureFormula.imp
      (PureFormula.ball 6 ((hPF_FRC.reindex shFRC2).imp
        (PureFormula.ex ((pureDelta0_isRestrict 0 1 11).toPureFormula.and
          (PureDelta0.pair_mem 2 0 5).toPureFormula)).not)))
    obtain ⟨ψE, hψE⟩ := hPF1.or hPF2
    refine elemSubmodel_sep_mem hEl.2.2 hHTrans (φ := ψE) hParamsN hPβ'N hEH ZFSet.sep_subset
      fun u huP => ?_
    have huH := hHTrans _ (hEl.2.2.1 hPβ'N) huP
    rw [ZFSet.mem_sep, and_iff_right (show u ∈ Pβ'.P from huP),
      hψE { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ ha hb => hHTrans _ ha hb) _
        (fun i => by cases i <;> [exact huH; exact hEl.2.2.1 (hParamsN _)])]
    simp only [envCons_zero, envCons_succ, params]
    have hRestrH : ∀ {x}, x ∈ heredCardLtIn M.carrier θ →
        restrict x β' ∈ heredCardLtIn M.carrier θ := fun {x} hxH =>
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1
        (restrict_mem ((mem_heredCardLtIn hθM hθReg.1).mp hxH).1 hβ'M) hxH
        fun z hz => (mem_restrict.mp hz).1
    refine or_congr (exists_congr fun s => and_congr_right fun hsP => ?_)
      (forall_congr' fun v => imp_congr_right fun hvP => imp_congr_right fun _ =>
        forall_congr' fun s => imp_congr_right fun hsP => ?_)
    · have hsH := hHTrans _ (hEl.2.2.1 hPαN) hsP
      have hF1 := hφFRC hθM hθReg hWθ Pβ hPowβH (hEl.2.2.1 hLeβN) huH hsH
        (hEl.2.2.1 hβN) (hEl.2.2.1 hpN) (envCons s (envCons u params) ∘ shFRC1)
        rfl rfl rfl rfl rfl rfl rfl fun k => by
          rcases k with _ | _ | _ | _ | _ | _ | _ <;>
            simp only [Function.comp_apply, envCons_zero, envCons_succ, shFRC1, params] <;>
            first | exact huH | exact hsH | exact hEl.2.2.1 hPβN | exact hEl.2.2.1 hLeβN |
              exact hEl.2.2.1 hβN | exact hEl.2.2.1 hpN | exact hEl.2.2.1 h0N
      refine and_congr hF1.symm (exists_congr fun d => and_congr_right fun hdD =>
        and_congr_right fun _ => ?_)
      have hdH := hHTrans _ (hEl.2.2.1 hDN) hdD
      exact ⟨fun hLe => ⟨restrict d β', hRestrH hdH, rfl, hLe⟩,
        fun ⟨_, _, rfl, hLe⟩ => hLe⟩
    · have hvH := hHTrans _ (hEl.2.2.1 hPβ'N) hvP
      have hsH := hHTrans _ (hEl.2.2.1 hPαN) hsP
      have hF2 := hφFRC hθM hθReg hWθ Pβ hPowβH (hEl.2.2.1 hLeβN) hvH hsH
        (hEl.2.2.1 hβN) (hEl.2.2.1 hpN) (envCons s (envCons v (envCons u params)) ∘ shFRC2)
        rfl rfl rfl rfl rfl rfl rfl fun k => by
          rcases k with _ | _ | _ | _ | _ | _ | _ <;>
            simp only [Function.comp_apply, envCons_zero, envCons_succ, shFRC2, params] <;>
            first | exact hvH | exact hsH | exact hEl.2.2.1 hPβN | exact hEl.2.2.1 hLeβN |
              exact hEl.2.2.1 hβN | exact hEl.2.2.1 hpN | exact hEl.2.2.1 h0N
      exact imp_congr hF2.symm (not_congr
        ⟨fun hLe => ⟨restrict s β', hRestrH hsH, rfl, hLe⟩, fun ⟨_, _, rfl, hLe⟩ => hLe⟩)
  have hEDense : Pβ'.IsDense E := fun w hwP => by
    by_cases h : ∃ v ∈ Pβ'.P, Pβ'.Le v w ∧ ∃ s ∈ Pα.P,
        ForcesEq Pβ (restrict v β) p_dot (check ∅ s) ∧ Pβ'.Le v (restrict s β')
    · obtain ⟨v, hvP, hvw, s, hsP, hvEq, hvs⟩ := h
      obtain ⟨hcatP, hcatR, hcatLe, _⟩ := csIterConcat_props spec hβ' hα hβ'α hvP hsP hvs
      obtain ⟨d, hdD, hdCat⟩ := hDDense _ hcatP
      have hdP := hDSub hdD
      have huP : restrict d β' ∈ Pβ'.P := csIterP_restrict_mem spec hβ'Ord hβ'M hαM hdP
      have huv : Pβ'.Le (restrict d β') v := hcatR ▸ csIter_le_restrict spec hβ' hα hdCat
      have huEq : ForcesEq Pβ (restrict (restrict d β') β) p_dot (check ∅ s) :=
        hvEq.mono (csIter_le_restrict spec hβ hβ' huv)
      exact ⟨restrict d β', ZFSet.mem_sep.mpr ⟨huP, Or.inl ⟨s, hsP, huEq, d, hdD,
        hdCat.trans hcatLe, Pβ'.le_refl _ huP⟩⟩, huv.trans hvw⟩
    · push Not at h
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, Or.inr h⟩, Pβ'.le_refl w hwP⟩
  exact ⟨hEN, hEDense⟩

/-- Helper for `csIter_dense_extension_name_in_submodel`: reflects a choice function
`f ∈ N` (`ZFSet.IsFunc A P_α f`) selecting witness extensions in `D` for conditions `u ∈ A`. -/
private theorem csIter_dense_ext_choice_in_submodel {M : CTM.{u}} {κ : ZFSet.{u}}
    (spec : CSIterSpec M κ) {θ N α β β' D p_dot A : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hα : α ∈ insert κ κ)
    (hPowαH : TransitiveModel.powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPαN : csIterP M spec α ∈ N) (hLeαN : csIterLe M spec α ∈ N)
    (hβ : β ∈ insert κ κ) (hβ' : β' ∈ insert κ κ) (hββ' : β ⊆ β') (hβ'α : β' ⊆ α)
    (hβN : β ∈ N) (hβ'N : β' ∈ N) (hDN : D ∈ N) (hpN : p_dot ∈ N) (hAN : A ∈ N) :
    let Pα := csIterPoset M spec hα
    let Pβ := csIterPoset M spec hβ
    let Pβ' := csIterPoset M spec hβ'
    let Good (u d : ZFSet.{u}) : Prop :=
      d ∈ D ∧ Pβ'.Le u (restrict d β') ∧
      ∃ s ∈ Pα.P, ForcesEq Pβ (restrict u β) p_dot (check ∅ s) ∧ Pα.Le d s
    ∃ f ∈ N, ZFSet.IsFunc A Pα.P f ∧
      ∀ u ∈ A, (∃ d ∈ Pα.P, Good u d) → Good u (apply f u) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  let Pα := csIterPoset M spec hα
  let Pβ := csIterPoset M spec hβ
  let Pβ' := csIterPoset M spec hβ'
  have hβα : β ⊆ α := fun x hx => hβ'α (hββ' hx)
  obtain ⟨hPβN, hLeβN, hPowβH⟩ :=
    csIter_reflect_stage spec hθM hθReg hα hPowαH hEl hPαN hLeαN hβ hβα hβN
  obtain ⟨_, hLeβ'N, _⟩ :=
    csIter_reflect_stage spec hθM hθReg hα hPowαH hEl hPαN hLeαN hβ' hβ'α hβ'N
  have h0N : (∅ : ZFSet.{u}) ∈ N := elemSubmodel_empty_mem hθM hθReg hWθ hEl.2.2 ⟨_, hPαN⟩
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have hβM := csIter_mem_M spec hβ; have hβ'M := csIter_mem_M spec hβ'
  have hDM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hDN)).1
  have hpM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hpN)).1
  have hAH := hEl.2.2.1 hAN; have hAM := ((mem_heredCardLtIn hθM hθReg.1).mp hAH).1
  let Good (u d : ZFSet.{u}) : Prop :=
    d ∈ D ∧ Pβ'.Le u (restrict d β') ∧
    ∃ s ∈ Pα.P, ForcesEq Pβ (restrict u β) p_dot (check ∅ s) ∧ Pα.Le d s
  have hCkDef := definable2_check (M := M.carrier) h0M; have hFEq := definable3_forcesEq Pβ
  have hFRC : Definable2 M.carrier (fun u s => ForcesEq Pβ (restrict u β) p_dot (check ∅ s)) :=
    (DefinablePred.ex (DefinablePred.ex
      (((pureDelta0_isRestrict 1 2 0).toDefinablePred.spec hβM).reindex
          (fun | 0 => 1 | 1 => 2 | _ => 0) |>.and
        ((hCkDef.reindex (fun | 0 => 3 | _ => 0)).and
          (((hFEq.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hpM).reindex
            (fun | 0 => 1 | _ => 0)))))).of_iff fun ρ hρ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact ⟨fun ⟨w, _, c, _, hw, hc, hF⟩ => hw ▸ hc ▸ hF,
        fun hF => ⟨restrict (ρ 0) β, restrict_mem (hρ 0) hβM, check ∅ (ρ 1),
          check_mem h0M (hρ 1), rfl, rfl, hF⟩⟩
  have hLeRestr : Definable2 M.carrier (fun u x => Pβ'.Le u (restrict x β')) :=
    (DefinablePred.ex
      ((((pureDelta0_isRestrict 1 2 0).toDefinablePred.spec hβ'M).reindex
          (fun | 0 => 0 | _ => 2)).and (Pβ'.delta0_le 1 0).toDefinable)).of_iff fun ρ hρ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact ⟨fun ⟨r, _, hr, hLe⟩ => hr ▸ hLe,
        fun hLe => ⟨restrict (ρ 1) β', restrict_mem (hρ 1) hβ'M, rfl, hLe⟩⟩
  have hGoodDef : Definable2 M.carrier Good :=
    (((DefinablePred.mem TransitiveModel.nonempty 2 0).spec hDM).and
      (hLeRestr.and (DefinablePred.bex_const hTrans Pα.P_mem
        ((hFRC.reindex (fun | 0 => 1 | _ => 0)).and
          (Pα.delta0_le 2 0).toDefinable)))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, Good]
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice Pα.P_mem
  let f₀ := ZFSet.sep (fun pr => ∃ u ∈ A, ∃ d ∈ Pα.P, pr = ZFSet.pair u d ∧
      ((Good u d ∧ ∃ ξ ∈ γ, ZFSet.pair ξ d ∈ e ∧
          ∀ η ∈ ξ, ∀ d' ∈ Pα.P, ZFSet.pair η d' ∈ e → ¬ Good u d') ∨
       ((∀ d' ∈ Pα.P, ¬ Good u d') ∧ d = ∅))) (ZFSet.prod A Pα.P)
  have hf₀M : f₀ ∈ M.carrier := by
    have hMin : Definable2 M.carrier (fun u d =>
        Good u d ∧ ∃ ξ ∈ γ, ZFSet.pair ξ d ∈ e ∧
          ∀ η ∈ ξ, ∀ d' ∈ Pα.P, ZFSet.pair η d' ∈ e → ¬ Good u d') :=
      (hGoodDef.and (DefinablePred.bex_const hTrans hγM
        (((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty heM 0 2).toDefinable).and
          (DefinablePred.ball hTrans 0 (DefinablePred.ball_const hTrans Pα.P_mem
            ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty heM 1 0).toDefinable.imp
              (hGoodDef.reindex (fun | 0 => 3 | _ => 0)).not)))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hNone : Definable2 M.carrier (fun u d => (∀ d' ∈ Pα.P, ¬ Good u d') ∧ d = ∅) :=
      ((DefinablePred.ball_const hTrans Pα.P_mem
        (hGoodDef.reindex (fun | 0 => 1 | _ => 0)).not).and
        ((DefinablePred.eq TransitiveModel.nonempty 2 0).spec h0M)).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hPred : Definable1 M.carrier (fun pr => ∃ u ∈ A, ∃ d ∈ Pα.P, pr = ZFSet.pair u d ∧
        ((Good u d ∧ ∃ ξ ∈ γ, ZFSet.pair ξ d ∈ e ∧
            ∀ η ∈ ξ, ∀ d' ∈ Pα.P, ZFSet.pair η d' ∈ e → ¬ Good u d') ∨
         ((∀ d' ∈ Pα.P, ¬ Good u d') ∧ d = ∅))) :=
      (DefinablePred.bex_const hTrans hAM (DefinablePred.bex_const hTrans Pα.P_mem
        ((Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).toDefinable.and
          ((hMin.or hNone).reindex (fun | 0 => 1 | _ => 0))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hPred (TransitiveModel.prod_mem hAM Pα.P_mem)
  have hf₀H : f₀ ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hf₀M
      (prod_mem_heredCardLtIn hθM hθReg hWθ hAH (hEl.2.2.1 hPαN)) ZFSet.sep_subset
  have hf₀Func : ZFSet.IsFunc A Pα.P f₀ := by
    refine ⟨ZFSet.sep_subset, fun u huA => ?_⟩
    by_cases hEx : ∃ d ∈ Pα.P, Good u d
    · obtain ⟨d₀, hd₀P, hd₀G⟩ := hEx
      obtain ⟨ξ₀, hξ₀γ, hξ₀d₀⟩ := heSurj d₀ hd₀P
      let S : Set Ordinal.{u} :=
        { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ d ∈ Pα.P, ZFSet.pair ξ d ∈ e ∧ Good u d }
      obtain ⟨ξ, hξγ, hξrk, d, hdP, hξd, hdG⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
          ⟨ξ₀.rank, ξ₀, hξ₀γ, rfl, d₀, hd₀P, hξ₀d₀, hd₀G⟩
      have hMin : ∀ η ∈ ξ, ∀ d' ∈ Pα.P, ZFSet.pair η d' ∈ e → ¬ Good u d' :=
        fun η hη d' hd' hηd' hG' => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨η, hγOrd.isTransitive _ hξγ hη, rfl, d', hd', hηd', hG'⟩
          (hξrk ▸ ZFSet.rank_lt_of_mem hη)
      refine ⟨d, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨huA, hdP⟩, u, huA, d, hdP, rfl,
        Or.inl ⟨hdG, ξ, hξγ, hξd, hMin⟩⟩, fun d' hd' => ?_⟩
      obtain ⟨_, u', _, d'', hd''P, hEq, hCase⟩ := ZFSet.mem_sep.mp hd'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases hCase with ⟨hd'G, ξ', hξ'γ, hξ'd', hMin'⟩ | ⟨hNo, _⟩
      · rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξγ) (hγOrd.mem hξ'γ) with
          hLt | rfl | hGt
        · exact (hMin' ξ hLt d hdP hξd hdG).elim
        · exact (isFunction_of_isFunc heFunc).2 ξ d' d hξ'd' hξd
        · exact (hMin ξ' hGt d' hd''P hξ'd' hd'G).elim
      · exact (hNo d hdP hdG).elim
    · push Not at hEx
      refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨huA, empty_mem_csIterP spec (csIter_mem_M spec hα)⟩, u, huA, ∅,
        empty_mem_csIterP spec (csIter_mem_M spec hα), rfl, Or.inr ⟨hEx, rfl⟩⟩, fun d' hd' => ?_⟩
      obtain ⟨_, u', _, d'', hd''P, hEq, hCase⟩ := ZFSet.mem_sep.mp hd'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases hCase with ⟨hd'G, _⟩ | ⟨_, rfl⟩
      · exact (hEx d' hd''P hd'G).elim
      · rfl
  have hf₀Spec : ∀ u ∈ A, (∃ d ∈ Pα.P, Good u d) → Good u (apply f₀ u) := fun u huA hEx => by
    have hPair := pair_apply_mem (isFunction_of_isFunc hf₀Func)
      ((dom_eq_of_isFunc hf₀Func).symm ▸ huA)
    obtain ⟨_, _, _, _, _, hEq, hCase⟩ := ZFSet.mem_sep.mp hPair
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    rcases hCase with ⟨hG, _⟩ | ⟨hNo, _⟩
    · exact hG
    · obtain ⟨d, hdP, hdG⟩ := hEx; exact (hNo d hdP hdG).elim
  obtain ⟨φFRC, hφFRC⟩ := pureFormula_forcesEq_restrict_check (M := M.carrier)
  have hPF_FRC : PureFormula (fun T ρ => Realize T φFRC ρ) := ⟨φFRC, fun _ _ _ _ => Iff.rfl⟩
  let params : ℕ → ZFSet.{u} := fun
    | 0 => A | 1 => Pα.P | 2 => Pα.le | 3 => Pβ.P | 4 => Pβ.le
    | 5 => Pβ'.le | 6 => β | 7 => β' | 8 => D | 9 => p_dot | _ => ∅
  have hParamsN : ∀ i, params i ∈ N := fun i => by
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ <;> assumption
  let shFRC : ℕ → ℕ := fun | 0 => 2 | 1 => 0 | 2 => 7 | 3 => 8 | 4 => 10 | 5 => 13 | _ => 14
  have hPFGood := (PureDelta0.mem 0 11).toPureFormula.and
    ((PureFormula.ex ((pureDelta0_isRestrict 0 1 11).toPureFormula.and
      (PureDelta0.pair_mem 2 0 9).toPureFormula)).and
    (PureFormula.bex 4 ((hPF_FRC.reindex shFRC).and
      (PureDelta0.pair_mem 1 0 6).toPureFormula)))
  obtain ⟨φG, hφG⟩ := hPFGood
  have hPF_G : PureFormula (fun T ρ => Realize T φG ρ) := ⟨φG, fun _ _ _ _ => Iff.rfl⟩
  have hPFFunc := (PureDelta0.isFunc 1 2 0).toPureFormula.and
    (PureFormula.ball 1 ((PureFormula.bex 3 hPF_G).imp
      (PureFormula.bex 3 ((PureDelta0.pair_mem 1 0 2).toPureFormula.and hPF_G))))
  obtain ⟨φW, hφW⟩ := hPFFunc
  have hGIff : ∀ {f' u d}, f' ∈ heredCardLtIn M.carrier θ → u ∈ A → d ∈ Pα.P →
      (Realize { z | z ∈ heredCardLtIn M.carrier θ } φG
        (envCons d (envCons u (envCons f' params))) ↔ Good u d) := fun {f' u d} hf'H huA hdP => by
    have huH := hHTrans _ hAH huA
    have hdH := hHTrans _ (hEl.2.2.1 hPαN) hdP
    rw [hφG { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ ha hb => hHTrans _ ha hb) _
      (fun i => by rcases i with _ | _ | _ | i <;>
        [exact hdH; exact huH; exact hf'H; exact hEl.2.2.1 (hParamsN i)])]
    simp only [envCons_zero, envCons_succ, params, Good]
    have hdRestrH : restrict d β' ∈ heredCardLtIn M.carrier θ :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1
        (restrict_mem (hTrans Pα.P_mem hdP) hβ'M) hdH fun z hz => (mem_restrict.mp hz).1
    refine and_congr_right fun _ => and_congr
      ⟨fun ⟨_, _, rfl, hLe⟩ => hLe, fun hLe => ⟨restrict d β', hdRestrH, rfl, hLe⟩⟩
      (exists_congr fun s => and_congr_right fun hsP => and_congr_left fun _ => ?_)
    have hsH := hHTrans _ (hEl.2.2.1 hPαN) hsP
    exact hφFRC hθM hθReg hWθ Pβ hPowβH (hEl.2.2.1 hLeβN) huH hsH
      (hEl.2.2.1 hβN) (hEl.2.2.1 hpN) _ rfl rfl rfl rfl rfl rfl rfl fun k => by
        rcases k with _ | _ | _ | _ | _ | _ | _ <;>
          simp only [Function.comp_apply, envCons_zero, envCons_succ, shFRC] <;>
          first | exact huH | exact hsH | exact hEl.2.2.1 hPβN | exact hEl.2.2.1 hLeβN |
            exact hEl.2.2.1 hβN | exact hEl.2.2.1 hpN | exact hEl.2.2.1 h0N
  have hExH : ∃ f' ∈ heredCardLtIn M.carrier θ,
      Realize { z | z ∈ heredCardLtIn M.carrier θ } φW (envCons f' params) := by
    refine ⟨f₀, hf₀H, ?_⟩
    rw [hφW { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ ha hb => hHTrans _ ha hb) _
      (fun i => by cases i <;> [exact hf₀H; exact hEl.2.2.1 (hParamsN _)])]
    simp only [envCons_zero, envCons_succ, params]
    refine ⟨hf₀Func, fun u huA ⟨d, hdP, hdR⟩ => ?_⟩
    have hdG := (hGIff hf₀H huA hdP).mp hdR
    have haP := apply_mem_codomain hf₀Func huA
    exact ⟨apply f₀ u, haP, pair_apply_mem (isFunction_of_isFunc hf₀Func)
      ((dom_eq_of_isFunc hf₀Func).symm ▸ huA),
      (hGIff hf₀H huA haP).mpr (hf₀Spec u huA ⟨d, hdP, hdG⟩)⟩
  obtain ⟨f, hfN, hfR⟩ := elemSubmodel_witness hEl.2.2 hParamsN hExH
  have hfH := hEl.2.2.1 hfN
  rw [hφW { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ ha hb => hHTrans _ ha hb) _
    (fun i => by cases i <;> [exact hfH; exact hEl.2.2.1 (hParamsN _)])] at hfR
  simp only [envCons_zero, envCons_succ, params] at hfR
  refine ⟨f, hfN, hfR.1, fun u huA ⟨d, hdP, hdG⟩ => ?_⟩
  obtain ⟨d', hd'P, hud', hd'R⟩ := hfR.2 u huA ⟨d, hdP, (hGIff hfH huA hdP).mpr hdG⟩
  have hd'Eq : apply f u = d' := apply_eq_of_mem (isFunction_of_isFunc hfR.1) hud'
  rw [hd'Eq]; exact (hGIff hfH huA hd'P).mp hd'R

/-- Given a dense `D ∈ N` in `P_α`, `β ⊆ β' ⊆ α` (`β, β' ∈ N`), a `P_β`-name `p_dot ∈ N`,
and `r' ∈ P_{β'}` forcing `p_dot ∈ P_α` and `p_dot|_{β'} ∈ G_{β'}`, build a `P_{β'}`-name
`p_next ∈ N` such that for every `P_{β'}`-generic `G' ∋ r'`, `val G' p_next ∈ D`,
`val G' p_next ≤_α val (G' ∩ P_β) p_dot`, and `restrict (val G' p_next) β' ∈ G'`. -/
theorem csIter_dense_extension_name_in_submodel {M : CTM.{u}} {κ : ZFSet.{u}}
    (spec : CSIterSpec M κ) {θ N α β β' D r' p_dot : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hα : α ∈ insert κ κ)
    (hPowαH : TransitiveModel.powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPαN : csIterP M spec α ∈ N) (hLeαN : csIterLe M spec α ∈ N)
    (hβ : β ∈ insert κ κ) (hβ' : β' ∈ insert κ κ) (hββ' : β ⊆ β') (hβ'α : β' ⊆ α)
    (hβN : β ∈ N) (hβ'N : β' ∈ N)
    (hDN : D ∈ N) (hDSub : D ⊆ (csIterPoset M spec hα).P)
    (hDDense : (csIterPoset M spec hα).IsDense D)
    (hpN : p_dot ∈ N) (hpName : IsName (csIterPoset M spec hβ).P p_dot)
    (hr'Force : ∀ (G' : Set ZFSet.{u}), IsGeneric (csIterPoset M spec hβ') G' → r' ∈ G' →
      let Gβ := { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ G' }
      val Gβ p_dot ∈ (csIterPoset M spec hα).P ∧ restrict (val Gβ p_dot) β' ∈ G') :
    ∃ p_next ∈ N, IsName (csIterPoset M spec hβ').P p_next ∧
      ∀ (G' : Set ZFSet.{u}), IsGeneric (csIterPoset M spec hβ') G' → r' ∈ G' →
        let Gβ := { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ G' }
        val G' p_next ∈ D ∧
        (csIterPoset M spec hα).Le (val G' p_next) (val Gβ p_dot) ∧
        restrict (val G' p_next) β' ∈ G' := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  let Pα := csIterPoset M spec hα
  let Pβ := csIterPoset M spec hβ
  let Pβ' := csIterPoset M spec hβ'
  obtain ⟨hPβ'N, hLeβ'N, _⟩ :=
    csIter_reflect_stage spec hθM hθReg hα hPowαH hEl hPαN hLeαN hβ' hβ'α hβ'N
  have h0N : (∅ : ZFSet.{u}) ∈ N := elemSubmodel_empty_mem hθM hθReg hWθ hEl.2.2 ⟨_, hPαN⟩
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have h0H := hEl.2.2.1 h0N
  have hβM := csIter_mem_M spec hβ
  have hβ'M := csIter_mem_M spec hβ'
  have hpM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hpN)).1
  obtain ⟨hEN, hEDense⟩ := csIter_dense_ext_set_in_submodel spec hθM hθReg hWθ hα hPowαH hEl
    hPαN hLeαN hβ hβ' hββ' hβ'α hβN hβ'N hDN hDSub hDDense hpN
  obtain ⟨A, hAN, hAMax, hASubE⟩ := elemSubmodel_exists_maxAntichain_in hθM hθReg hEl.2.2 Pβ'
    hPβ'N hLeβ'N hEN ZFSet.sep_subset hEDense
  have hAH := hEl.2.2.1 hAN
  have hAM := ((mem_heredCardLtIn hθM hθReg.1).mp hAH).1
  obtain ⟨f, hfN, hfFunc, hfSpec⟩ := csIter_dense_ext_choice_in_submodel spec hθM hθReg hWθ hα
    hPowαH hEl hPαN hLeαN hβ hβ' hββ' hβ'α hβN hβ'N hDN hpN hAN
  have hfM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hfN)).1
  have hUH : ZFSet.sUnion Pα.P ∈ heredCardLtIn M.carrier θ :=
    sUnion_mem_heredCardLtIn hθM hθReg hWθ (hEl.2.2.1 hPαN)
  obtain ⟨C, hCH, hCIff⟩ := exists_checkImage_mem_heredCardLtIn hθM hθReg hWθ hUH
  have hCM := ((mem_heredCardLtIn hθM hθReg.1).mp hCH).1
  have hCkDef := definable2_check (M := M.carrier) h0M
  let p_next := ZFSet.sep (fun z => ∃ c ∈ C, ∃ u ∈ A, z = ZFSet.pair c u ∧
      ∃ d ∈ Pα.P, ZFSet.pair u d ∈ f ∧ ∃ x ∈ d, c = check ∅ x) (ZFSet.prod C A)
  have hpnM : p_next ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hCM (DefinablePred.bex_const hTrans hAM
      ((Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).toDefinable.and
        (DefinablePred.bex_const hTrans Pα.P_mem
          ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hfM 1 0).toDefinable.and
            (DefinablePred.bex hTrans 0 (hCkDef.reindex (fun | 0 => 0 | _ => 3)))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem hCM hAM)
  have hpnH : p_next ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hpnM
      (prod_mem_heredCardLtIn hθM hθReg hWθ hCH hAH) ZFSet.sep_subset
  have hpnIff : ∀ z, z ∈ p_next ↔ ∃ c u, z = ZFSet.pair c u ∧ u ∈ A ∧
      ∃ d ∈ Pα.P, ZFSet.pair u d ∈ f ∧ ∃ x ∈ d, c = check ∅ x := fun z => by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨_, c, _, u, huA, rfl, hRest⟩; exact ⟨c, u, rfl, huA, hRest⟩
    · rintro ⟨c, u, rfl, huA, d, hdP, hud, x, hxd, rfl⟩
      have hcC : check ∅ x ∈ C := (hCIff _).mpr ⟨x, ZFSet.mem_sUnion.mpr ⟨d, hdP, hxd⟩, rfl⟩
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hcC, huA⟩, _, hcC, u, huA, rfl, d, hdP, hud, x, hxd, rfl⟩
  have hpnN : p_next ∈ N := by
    let paramsP : ℕ → ZFSet.{u} := fun | 0 => A | 1 => Pα.P | 2 => f | _ => ∅
    have hPPN : ∀ i, paramsP i ∈ N := fun i => by rcases i with _ | _ | _ | _ <;> assumption
    let shCk1 : ℕ → ℕ := fun | 0 => 9 | 1 => 0 | _ => 3
    have hPF1 := PureFormula.ball 0 (PureFormula.bex_pair 0
      ((PureDelta0.mem 0 4).toPureFormula.and
        (PureFormula.bex 5 ((PureDelta0.pair_mem 1 0 7).toPureFormula.and
          (PureFormula.bex 0 (pureFormula_isCheck.reindex shCk1))))))
    let shCk2 : ℕ → ℕ := fun | 0 => 8 | 1 => 1 | _ => 0
    have hPF2 := PureFormula.ball 1 (PureFormula.ball 3
      ((PureDelta0.pair_mem 1 0 5).toPureFormula.imp
        (PureFormula.ball 0 (PureFormula.ex ((pureFormula_isCheck.reindex shCk2).and
          (PureDelta0.pair_mem 0 3 4).toPureFormula)))))
    obtain ⟨φU, hφU⟩ := hPF1.and hPF2
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φU) hPPN hpnH fun X hXH => ?_
    rw [hφU { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ ha hb => hHTrans _ ha hb) _
      (fun i => by cases i <;> [exact hXH; exact hEl.2.2.1 (hPPN _)])]
    simp only [Function.comp_apply, envCons_zero, envCons_succ, shCk1, shCk2, paramsP]
    constructor
    · rintro ⟨h1, h2⟩; ext z; rw [hpnIff]
      constructor
      · intro hzX
        obtain ⟨c, u, rfl, huA, d, hdP, hud, x, hxd, f', _, hfA, hxd', hxc⟩ := h1 z hzX
        exact ⟨c, u, rfl, huA, d, hdP, hud, x, hxd,
          (apply_eq_of_mem hfA.1 hxc).symm.trans (hfA.apply_eq hxd')⟩
      · rintro ⟨c, u, rfl, huA, d, hdP, hud, x, hxd, rfl⟩
        obtain ⟨c', _, ⟨f', _, hfA, hxd', hxc'⟩, hc'u⟩ := h2 u huA d hdP hud x hxd
        have hc'Eq : c' = check ∅ x := (apply_eq_of_mem hfA.1 hxc').symm.trans (hfA.apply_eq hxd')
        rwa [hc'Eq] at hc'u
    · rintro rfl
      refine ⟨fun z hz => ?_, fun u huA d hdP hud x hxd => ?_⟩
      · obtain ⟨c, u, rfl, huA, d, hdP, hud, x, hxd, rfl⟩ := (hpnIff z).mp hz
        exact ⟨_, u, rfl, huA, d, hdP, hud, x, hxd,
          exists_checkApprox_mem_heredCardLtIn hθM hθReg hWθ h0H
            (hHTrans _ (hHTrans _ (hEl.2.2.1 hPαN) hdP) hxd)⟩
      · have hxH := hHTrans _ (hHTrans _ (hEl.2.2.1 hPαN) hdP) hxd
        exact ⟨check ∅ x, check_mem_heredCardLtIn hθM hθReg hWθ h0H hxH,
          exists_checkApprox_mem_heredCardLtIn hθM hθReg hWθ h0H hxH,
          (hpnIff _).mpr ⟨_, u, rfl, huA, d, hdP, hud, x, hxd, rfl⟩⟩
  have hpnName : IsName Pβ'.P p_next := by
    rw [isName_iff]; intro z hz
    obtain ⟨c, u, rfl, huA, _, _, _, x, _, rfl⟩ := (hpnIff z).mp hz
    exact ⟨check ∅ x, u, rfl, hAMax.1.1 huA, isName_check Pβ'.one_mem_P x⟩
  refine ⟨p_next, hpnN, hpnName, fun G' hG' hr'G' => ?_⟩
  let Gβ := { p | p ∈ Pβ.P ∧ p ∈ G' }
  have hGβ : IsGeneric Pβ Gβ := csIter_generic_restrict spec hβ hβ' hββ' hG'
  have h0G' : (∅ : ZFSet.{u}) ∈ G' := hG'.one_mem
  have h0Gβ : (∅ : ZFSet.{u}) ∈ Gβ := hGβ.one_mem
  obtain ⟨u, huA, huG'⟩ : ∃ u ∈ A, u ∈ G' := by
    let EA := ZFSet.sep (fun w => ∃ a ∈ A, Pβ'.Le w a) Pβ'.P
    have hEAM : EA ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((Delta0Pred.bex_const hTrans hAM (Pβ'.delta0_le 1 0)).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) Pβ'.P_mem
    have hEADense : Pβ'.IsDense EA := fun p hpP => by
      obtain ⟨a, haA, w, hwP, hwp, hwa⟩ := hAMax.2 p hpP
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, a, haA, hwa⟩, hwp⟩
    obtain ⟨w, hwG', hwEA⟩ := hG'.meets_dense EA hEAM hEADense
    obtain ⟨_, a, haA, hwa⟩ := ZFSet.mem_sep.mp hwEA
    exact ⟨a, haA, hG'.upward hwG' (hAMax.1.1 haA) hwa⟩
  have hValNext : val G' p_next = apply f u := by
    ext y; rw [mem_val]
    have hPairF := pair_apply_mem (isFunction_of_isFunc hfFunc)
      ((dom_eq_of_isFunc hfFunc).symm ▸ huA)
    constructor
    · rintro ⟨c, u', hcu', hu'G', rfl⟩
      obtain ⟨c', u'', hEq, hu'A, d, hdP, hu'd, x, hxd, rfl⟩ := (hpnIff _).mp hcu'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have huEq : u' = u := by
        by_contra hNe
        obtain ⟨w, hwG', hwu', hwu⟩ := hG'.directed hu'G' huG'
        exact hAMax.1.2 u' hu'A u huA hNe ⟨w, hG'.subset hwG', hwu', hwu⟩
      subst huEq
      rw [val_check h0G', apply_eq_of_mem (isFunction_of_isFunc hfFunc) hu'd]
      exact hxd
    · intro hy
      exact ⟨check ∅ y, u, (hpnIff _).mpr ⟨_, u, rfl, huA, apply f u,
        apply_mem_codomain hfFunc huA, hPairF, y, hy, rfl⟩, huG', val_check h0G' y⟩
  have huE := hASubE huA
  obtain ⟨hsP, hsRestrG'⟩ := hr'Force G' hG' hr'G'
  let s₀ := val Gβ p_dot
  rcases (ZFSet.mem_sep.mp huE).2 with ⟨s, hsP', huEq, d, hdD, hds, hud⟩ | huNo
  · obtain ⟨hfuD, hufR, s', hs'P, huEq', hfus'⟩ :=
      hfSpec u huA ⟨d, hDSub hdD, hdD, hud, s, hsP', huEq, hds⟩
    have huβGβ : restrict u β ∈ Gβ :=
      ⟨csIterP_restrict_mem spec (csIter_isOrdinal spec hβ) hβM hβ'M (hG'.subset huG'),
        hG'.upward huG' (csIterP_mono spec hβM hβ'M hββ'
          (csIterP_restrict_mem spec (csIter_isOrdinal spec hβ) hβM hβ'M (hG'.subset huG')))
          (csIter_le_restrict_self spec hβ hβ' hββ' (hG'.subset huG'))⟩
    have hs'Eq : s₀ = s' :=
      ((truth_eq hGβ hpM (check_mem h0M (hTrans Pα.P_mem hs'P)) hpName
        (isName_check Pβ.one_mem_P s')).mpr ⟨restrict u β, huβGβ, huEq'⟩).trans (val_check h0Gβ s')
    rw [hValNext]
    exact ⟨hfuD, show Pα.Le (apply f u) s₀ from hs'Eq.symm ▸ hfus',
      hG'.upward huG' hufR.mem_right hufR⟩
  · exfalso
    obtain ⟨w₁, hw₁Gβ, hw₁Eq⟩ := (truth_eq hGβ hpM (check_mem h0M (hTrans Pα.P_mem hsP)) hpName
      (isName_check Pβ.one_mem_P s₀)).mp (val_check h0Gβ s₀).symm
    obtain ⟨v₁, hv₁G', hv₁u, hv₁w₁⟩ := hG'.directed huG' hw₁Gβ.2
    obtain ⟨v, hvG', hvv₁, hvs⟩ := hG'.directed hv₁G' hsRestrG'
    have hvβw₁ : Pβ.Le (restrict v β) w₁ := by
      have hvw₁ : Pβ'.Le v w₁ := hvv₁.trans hv₁w₁
      have hRestrW : restrict w₁ β = w₁ := by
        have hwS := (mem_csIterP spec hβ).mp hw₁Gβ.1
        ext z; rw [mem_restrict]
        exact ⟨fun h => h.1, fun hz => by
          obtain ⟨γ, valγ, rfl⟩ := hwS.2.1.1 z hz
          exact ⟨hz, γ, hwS.2.2.1 (mem_dom.mpr ⟨valγ, hz⟩), valγ, rfl⟩⟩
      rw [← hRestrW]; exact csIter_le_restrict spec hβ hβ' hvw₁
    exact huNo v (hG'.subset hvG') (hvv₁.trans hv₁u) s₀ hsP (hw₁Eq.mono hvβw₁) hvs

/-- Restricting an `(N, P_γ)`-generic condition `r₀ ∈ P_γ` to `β ∈ N` (`β ⊆ γ`) yields an
`(N, P_β)`-generic condition `restrict r₀ β ∈ P_β`. -/
private theorem csIter_restrict_isNGeneric {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {θ N γ β r₀ : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hγ : γ ∈ insert κ κ) (hβ : β ∈ insert κ κ) (hβγ : β ⊆ γ)
    (hPγN : csIterP M spec γ ∈ N) (hβN : β ∈ N)
    (hr₀P : r₀ ∈ (csIterPoset M spec hγ).P)
    (hr₀Gen : IsNGenericIn M.carrier (csIterPoset M spec hγ) N r₀) :
    IsNGenericIn M.carrier (csIterPoset M spec hβ) N (restrict r₀ β) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  let Pγ := csIterPoset M spec hγ
  let Pβ := csIterPoset M spec hβ
  have hβM := csIter_mem_M spec hβ
  have hγM := csIter_mem_M spec hγ
  have hr₀βP := csIterP_restrict_mem spec (csIter_isOrdinal spec hβ) hβM hγM hr₀P
  refine ⟨hr₀βP, fun D hDN hDSub hDDense w hwLe => ?_⟩
  let D' := ZFSet.sep (fun u => restrict u β ∈ D) Pγ.P
  have hD'M : D' ∈ M.carrier := by
    have hDM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hDN)).1
    exact TransitiveModel.sep_mem_of_definable
      ((DefinablePred.ex (((pureDelta0_isRestrict 1 2 0).toDefinablePred.spec hβM).and
        ((DefinablePred.mem TransitiveModel.nonempty 1 0).spec hDM))).of_iff fun ρ hρ => by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨r, _, hr, hrD⟩ => hr ▸ hrD,
          fun hD => ⟨restrict (ρ 0) β, restrict_mem (hρ 0) hβM, rfl, hD⟩⟩) Pγ.P_mem
  have hD'H := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hD'M (hEl.2.2.1 hPγN) ZFSet.sep_subset
  have hD'N : D' ∈ N := by
    obtain ⟨φR, hφR⟩ := PureFormula.ex ((pureDelta0_isRestrict 0 1 2).toPureFormula.and
      (PureDelta0.mem 0 3).toPureFormula)
    refine elemSubmodel_sep_mem hEl.2.2 hHTrans (φ := φR)
      (ρ := fun | 0 => β | _ => D) (fun i => by cases i <;> [exact hβN; exact hDN])
      hPγN hD'H ZFSet.sep_subset fun u huP => ?_
    have huH := hHTrans _ (hEl.2.2.1 hPγN) huP
    have hrH : restrict u β ∈ heredCardLtIn M.carrier θ :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 (restrict_mem (hTrans Pγ.P_mem huP) hβM) huH
        fun z hz => (mem_restrict.mp hz).1
    rw [ZFSet.mem_sep, and_iff_right (show u ∈ Pγ.P from huP),
      hφR { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ ha hb => hHTrans _ ha hb) _
        (fun i => by rcases i with _ | _ | _ <;>
          [exact huH; exact hEl.2.2.1 hβN; exact hEl.2.2.1 hDN])]
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun hD => ⟨restrict u β, hrH, rfl, hD⟩, fun ⟨_, _, rfl, hD⟩ => hD⟩
  have hD'Dense : Pγ.IsDense D' := fun u huP => by
    obtain ⟨d, hdD, hdu⟩ := hDDense (restrict u β)
      (csIterP_restrict_mem spec (csIter_isOrdinal spec hβ) hβM hγM huP)
    obtain ⟨hcatP, hcatR, hcatLe, _⟩ := csIterConcat_props spec hβ hγ hβγ (hDSub hdD) huP hdu
    exact ⟨csIterConcat d β u, ZFSet.mem_sep.mpr ⟨hcatP, hcatR.symm ▸ hdD⟩, hcatLe⟩
  obtain ⟨hcatP, hcatR, hcatLe, _⟩ := csIterConcat_props spec hβ hγ hβγ hwLe.mem_left hr₀P hwLe
  obtain ⟨a, haInt, v, hvP, hvc, hva⟩ := hr₀Gen.2 D' hD'N ZFSet.sep_subset hD'Dense _ hcatLe
  obtain ⟨haD', haN⟩ := ZFSet.mem_inter.mp haInt
  have haR_N : restrict a β ∈ N := by
    obtain ⟨φR, _, hφR⟩ := pureDelta0_isRestrict 0 1 2
    have haH := hEl.2.2.1 haN
    have hrH := subset_mem_heredCardLtIn_of_mem hθM hθReg.1
      (restrict_mem ((mem_heredCardLtIn hθM hθReg.1).mp haH).1 hβM) haH
      fun z hz => (mem_restrict.mp hz).1
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φR) (ρ := fun | 0 => a | _ => β)
      (fun i => by cases i <;> [exact haN; exact hβN]) hrH fun x hxH => ?_
    rw [hφR { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by rcases i with _ | _ | _ <;> [exact hxH; exact haH; exact hEl.2.2.1 hβN])]
    simp only [envCons_zero, envCons_succ]
  exact ⟨restrict a β, ZFSet.mem_inter.mpr ⟨(ZFSet.mem_sep.mp haD').2, haR_N⟩,
    restrict v β, csIterP_restrict_mem spec (csIter_isOrdinal spec hβ) hβM hγM hvP,
    hcatR ▸ csIter_le_restrict spec hβ hγ hvc, csIter_le_restrict spec hβ hγ hva⟩

/-- If `f, x ∈ N` (`N ≺ H(θ)`), `IsFunction f`, and `x ∈ dom f`, then `apply f x ∈ N`. -/
private theorem elemSubmodel_apply_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N f x : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N) (hfN : f ∈ N) (hxN : x ∈ N)
    (hfFn : IsFunction f) (hxd : x ∈ dom f) : apply f x ∈ N := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  obtain ⟨φP, _, hφP⟩ := PureDelta0.pair_mem 1 0 2
  have hPairM := pair_apply_mem hfFn hxd
  have hAppH := hHTrans _ (hHTrans _ (hHTrans _ (hEl.1 hfN) hPairM)
    (ZFSet.mem_pair.mpr (Or.inr rfl))) (ZFSet.mem_pair.mpr (Or.inr rfl))
  obtain ⟨v, hvN, hvR⟩ := elemSubmodel_witness hEl (φ := φP) (ρ := fun | 0 => x | _ => f)
    (fun i => by cases i <;> [exact hxN; exact hfN])
    ⟨apply f x, hAppH, (hφP _ (fun _ _ ha hb => hHTrans _ ha hb) _
      (fun i => by rcases i with _ | _ | _ <;>
        [exact hAppH; exact hEl.1 hxN; exact hEl.1 hfN])).mpr hPairM⟩
  have hvIn : ZFSet.pair x v ∈ f := (hφP _ (fun _ _ ha hb => hHTrans _ ha hb) _
    (fun i => by rcases i with _ | _ | _ <;>
      [exact hEl.1 hvN; exact hEl.1 hxN; exact hEl.1 hfN])).mp hvR
  rwa [apply_eq_of_mem hfFn hvIn]

/-- Helper: reflect a valid default coordinate name `τ_top ∈ Q_γ.B ∩ N` with
`∅ ⊩ τ_top ∈ Q_γ.qP`. -/
private theorem csIter_reflect_tau_top {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {θ N γ : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hγ : γ ∈ κ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (h2PN : twoStepP M (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγ))
      (csIterStageQ M spec hγ) ∈ N) :
    let Pγ := csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγ)
    let Qγ := csIterStageQ M spec hγ
    ∃ τ ∈ N, τ ∈ Qγ.B ∧ ForcesMem Pγ ∅ τ Qγ.qP := by
  have : TransitiveModel M.carrier := M.model
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  let Pγ := csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγ)
  let Qγ := csIterStageQ M spec hγ
  have h0N : (∅ : ZFSet.{u}) ∈ N := elemSubmodel_empty_mem hθM hθReg hWθ hEl.2.2 ⟨_, h2PN⟩
  obtain ⟨φT, _, hφT⟩ := PureDelta0.pair_mem 1 0 2
  have hPair1 : ZFSet.pair (∅ : ZFSet.{u}) Qγ.qOne ∈ twoStepP M Pγ Qγ :=
    pair_one_mem_twoStepP (empty_mem_csIterP spec (TransitiveModel.trans spec.κ_mem hγ))
  have hOneH := hHTrans _ (hHTrans _ (hHTrans _ (hEl.2.2.1 h2PN) hPair1)
    (ZFSet.mem_pair.mpr (Or.inr rfl))) (ZFSet.mem_pair.mpr (Or.inr rfl))
  have hExH : ∃ τ ∈ heredCardLtIn M.carrier θ,
      Realize { z | z ∈ heredCardLtIn M.carrier θ } φT
        (envCons τ (fun | 0 => ∅ | _ => twoStepP M Pγ Qγ)) :=
    ⟨Qγ.qOne, hOneH, (hφT _ (fun _ _ ha hb => hHTrans _ ha hb) _
      (fun i => by rcases i with _ | _ | _ <;>
        [exact hOneH; exact hEl.2.2.1 h0N; exact hEl.2.2.1 h2PN])).mpr hPair1⟩
  obtain ⟨τ, hτN, hτR⟩ := elemSubmodel_witness hEl.2.2
    (ρ := fun | 0 => ∅ | _ => twoStepP M Pγ Qγ)
    (fun i => by cases i <;> [exact h0N; exact h2PN]) hExH
  have hPairT : ZFSet.pair (∅ : ZFSet.{u}) τ ∈ twoStepP M Pγ Qγ :=
    (hφT _ (fun _ _ ha hb => hHTrans _ ha hb) _
      (fun i => by rcases i with _ | _ | _ <;>
        [exact hEl.2.2.1 hτN; exact hEl.2.2.1 h0N; exact hEl.2.2.1 h2PN])).mp hτR
  exact ⟨τ, hτN, (mem_twoStepP.mp hPairT).2.1, (mem_twoStepP.mp hPairT).2.2⟩

/-- Helper for `csIter_shelah_succ_step`: given `(N, P_γ)`-generic `r₀ ∈ P_γ` forcing
`p_dot ∈ P_{γ+1}` and `restrict p_dot γ ∈ G_γ`, builds a `P_γ`-name `τ₀ ∈ Q_γ.B` forced by `r₀`
to lie in `Q_γ.P ∩ N[G_γ]` and to equal `apply (val (G_γ ∩ P_β) p_dot) γ` whenever `γ` lies in
its domain! -/
private theorem csIter_succ_coord_name {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {θ N γ β r₀ p_dot : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hγ : γ ∈ κ) (hγ1In : insert γ γ ∈ insert κ κ)
    (hPowγ1H : TransitiveModel.powersetIn M.carrier (csIterP M spec (insert γ γ)) ∈
      heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPγ1N : csIterP M spec (insert γ γ) ∈ N) (hLeγ1N : csIterLe M spec (insert γ γ) ∈ N)
    (hγN : γ ∈ N) (hβ : β ∈ insert κ κ) (hβγ : β ⊆ γ) (hβN : β ∈ N)
    (hr₀P : r₀ ∈ (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγ)).P)
    (hr₀Gen : IsNGenericIn M.carrier (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγ)) N r₀)
    (hpN : p_dot ∈ N) (hpName : IsName (csIterPoset M spec hβ).P p_dot)
    (hr₀Force : ∀ (G : Set ZFSet.{u}),
      IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγ)) G → r₀ ∈ G →
      let Gβ := { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ G }
      val Gβ p_dot ∈ (csIterPoset M spec hγ1In).P ∧ restrict (val Gβ p_dot) γ ∈ G) :
    let hγIn := ZFSet.mem_insert_of_mem κ hγ
    let Pγ := csIterPoset M spec hγIn
    let Qγ := csIterStageQ M spec hγ
    ∃ τ₀ ∈ Qγ.B, ForcesMem Pγ r₀ τ₀ Qγ.qP ∧
      (∀ (G : Set ZFSet.{u}), IsGeneric Pγ G → r₀ ∈ G →
        val G τ₀ ∈ genericSubmodel Pγ N G) ∧
      (∀ (G : Set ZFSet.{u}), IsGeneric Pγ G → r₀ ∈ G →
        let Gβ := { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ G }
        γ ∈ dom (val Gβ p_dot) → val G τ₀ = val G (apply (val Gβ p_dot) γ)) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγ
  have hγSub : γ ⊆ insert γ γ := fun x hx => ZFSet.mem_insert_of_mem γ hx
  have hβSub : β ⊆ insert γ γ := fun x hx => hγSub (hβγ hx)
  let Pγ := csIterPoset M spec hγIn
  let Pγ1 := csIterPoset M spec hγ1In
  let Pβ := csIterPoset M spec hβ
  let Qγ := csIterStageQ M spec hγ
  obtain ⟨hPβN, hLeβN, hPowβH⟩ :=
    csIter_reflect_stage spec hθM hθReg hγ1In hPowγ1H hEl hPγ1N hLeγ1N hβ hβSub hβN
  obtain ⟨h2PN, _, _⟩ := csIter_reflect_twoStep spec hθM hθReg hWθ hγ1In hPowγ1H hEl
    hPγ1N hLeγ1N (ZFSet.mem_insert γ γ) hγN
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have hβM := csIter_mem_M spec hβ; have hγM : γ ∈ M.carrier := hTrans spec.κ_mem hγ
  have hpM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hpN)).1
  obtain ⟨τ_top, hτtN, hτtB, hτtMem⟩ := csIter_reflect_tau_top spec hθM hθReg hWθ hγ hEl h2PN
  have hτtM := hTrans Qγ.B_mem hτtB
  -- Mix over `Pγ` below `r₀`!
  let Φ (w σ : ZFSet.{u}) : Prop :=
    ∃ s ∈ Pγ1.P, ForcesEq Pβ (restrict w β) p_dot (check ∅ s) ∧
      ((ZFSet.pair γ σ ∈ s ∧ ForcesMem Pγ w σ Qγ.qP) ∨
       ((∀ v ∈ ran s, ZFSet.pair γ v ∉ s) ∧ σ = τ_top))
  have hΦDef : Definable2 M.carrier Φ := by
    have hCkDef := definable2_check (M := M.carrier) h0M
    have hFEq := definable3_forcesEq Pβ
    have hFMem := definable3_forcesMem Pγ
    have hFRC : Definable2 M.carrier (fun w s => ForcesEq Pβ (restrict w β) p_dot (check ∅ s)) :=
      (DefinablePred.ex (DefinablePred.ex
        (((pureDelta0_isRestrict 1 2 0).toDefinablePred.spec hβM).reindex
            (fun | 0 => 1 | 1 => 2 | _ => 0) |>.and
          ((hCkDef.reindex (fun | 0 => 3 | _ => 0)).and
            (((hFEq.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hpM).reindex
              (fun | 0 => 1 | _ => 0)))))).of_iff fun ρ hρ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact ⟨fun ⟨u, _, c, _, hu, hc, hF⟩ => hu ▸ hc ▸ hF,
          fun hF => ⟨restrict (ρ 0) β, restrict_mem (hρ 0) hβM, check ∅ (ρ 1),
            check_mem h0M (hρ 1), rfl, rfl, hF⟩⟩
    have hFMQ : Definable2 M.carrier (fun w σ => ForcesMem Pγ w σ Qγ.qP) :=
      ((hFMem.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec Qγ.Q_P_mem).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    -- `0=s, 1=w, 2=σ`
    have hC1 : DefinablePred M.carrier (fun ρ =>
        ZFSet.pair γ (ρ 2) ∈ ρ 0 ∧ ForcesMem Pγ (ρ 1) (ρ 2) Qγ.qP) :=
      (((PureDelta0.pair_mem 0 3 1).toDefinablePred.spec hγM).and
        (hFMQ.reindex (fun | 0 => 1 | _ => 2))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hC2 : DefinablePred M.carrier (fun ρ =>
        (∀ v ∈ ran (ρ 0), ZFSet.pair γ v ∉ ρ 0) ∧ ρ 2 = τ_top) :=
      ((DefinablePred.ball_ran_ 0
        (((PureDelta0.pair_mem 0 1 2).toDefinablePred.spec hγM).not)).and
        ((DefinablePred.eq TransitiveModel.nonempty 3 0).spec hτtM)).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact (DefinablePred.bex_const hTrans Pγ1.P_mem
      ((hFRC.reindex (fun | 0 => 1 | _ => 0)).and (hC1.or hC2))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, Φ]
  have hΦDense : ∀ w ∈ Pγ.P, Pγ.Le w r₀ → ∃ w' ∈ Pγ.P, Pγ.Le w' w ∧ ∃ σ ∈ Qγ.B, Φ w' σ := by
    intro w hwP hwr₀
    obtain ⟨G, hG, hwG⟩ := exists_generic M Pγ hwP
    have hr₀G : r₀ ∈ G := hG.upward hwG hr₀P hwr₀
    let Gβ := { p | p ∈ Pβ.P ∧ p ∈ G }
    have hGβ : IsGeneric Pβ Gβ := csIter_generic_restrict spec hβ hγIn hβγ hG
    have h0Gβ : (∅ : ZFSet.{u}) ∈ Gβ := hGβ.one_mem
    obtain ⟨hsP, hsRestrG⟩ := hr₀Force G hG hr₀G
    let s := val Gβ p_dot
    obtain ⟨u₁, hu₁Gβ, hu₁Eq⟩ := (truth_eq hGβ hpM (check_mem h0M (hTrans Pγ1.P_mem hsP)) hpName
      (isName_check Pβ.one_mem_P s)).mp (val_check h0Gβ s).symm
    obtain ⟨w₁, hw₁G, hw₁w, hw₁u₁⟩ := hG.directed hwG hu₁Gβ.2
    obtain ⟨w', hw'G, hw'1, hw's⟩ := hG.directed hw₁G hsRestrG
    have hw'P := hG.subset hw'G
    have hw'βu₁ : Pβ.Le (restrict w' β) u₁ := by
      have hRestrU : restrict u₁ β = u₁ := by
        have huS := (mem_csIterP spec hβ).mp hu₁Gβ.1
        ext z; rw [mem_restrict]
        exact ⟨fun h => h.1, fun hz => by
          obtain ⟨δ, valδ, rfl⟩ := huS.2.1.1 z hz
          exact ⟨hz, δ, huS.2.2.1 (mem_dom.mpr ⟨valδ, hz⟩), valδ, rfl⟩⟩
      rw [← hRestrU]; exact csIter_le_restrict spec hβ hγIn (hw'1.trans hw₁u₁)
    have hw'Eq : ForcesEq Pβ (restrict w' β) p_dot (check ∅ s) := hu₁Eq.mono hw'βu₁
    by_cases hγd : γ ∈ dom s
    · have hsS := (mem_csIterP spec hγ1In).mp hsP
      obtain ⟨hσB, hσMem⟩ := hsS.2.2.2.2 γ (ZFSet.mem_insert _ _) hγd
      refine ⟨w', hw'P, hw'1.trans hw₁w, apply s γ, hσB, s, hsP, hw'Eq,
        Or.inl ⟨pair_apply_mem hsS.2.1 hγd, hσMem.mono hw's⟩⟩
    · refine ⟨w', hw'P, hw'1.trans hw₁w, τ_top, hτtB, s, hsP, hw'Eq,
        Or.inr ⟨fun v _ hγv => hγd (mem_dom.mpr ⟨v, hγv⟩), rfl⟩⟩
  obtain ⟨A, τ_mix, hAM, hAAnti, hASpec, hAPred, hτmM, hτmName⟩ :=
    mixName_exists M Pγ hr₀P Qγ.B_mem Qγ.B_names hΦDef hΦDense
  have hGMeetsA : ∀ (G : Set ZFSet.{u}), IsGeneric Pγ G → r₀ ∈ G → ∃ a ∈ A, a ∈ G := by
    intro G hG hr₀G
    let E := ZFSet.sep (fun w => ∃ a ∈ A, Pγ.Le w a) Pγ.P
    have hEM : E ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((Delta0Pred.bex_const hTrans hAM (Pγ.delta0_le 1 0)).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) Pγ.P_mem
    have hEDense : Pγ.IsDenseBelow r₀ E := fun u _ hur₀ => by
      obtain ⟨a, haA, w, hwP, hwu, hwa⟩ := hAPred u hur₀
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, a, haA, hwa⟩, hwu⟩
    obtain ⟨w, hwG, hwE, _⟩ := hG.meets_denseBelow hr₀G hEM hEDense
    obtain ⟨_, a, haA, hwa⟩ := ZFSet.mem_sep.mp hwE
    exact ⟨a, haA, hG.upward hwG (hAAnti.1 haA) hwa⟩
  have hr₀MixMem : ForcesMem Pγ r₀ τ_mix Qγ.qP := by
    rw [forcesMem_iff_forall_generic M Pγ hr₀P hτmM Qγ.Q_P_mem hτmName Qγ.Q_P_name]
    intro G hG hr₀G
    obtain ⟨a, haA, haG⟩ := hGMeetsA G hG hr₀G
    obtain ⟨_, σ, hσB, ⟨s, _, _, hCase⟩, haEq⟩ := hASpec a haA
    rw [(truth_eq hG hτmM (hTrans Qγ.B_mem hσB) hτmName (Qγ.B_names σ hσB)).mpr ⟨a, haG, haEq⟩]
    rcases hCase with ⟨_, hFM⟩ | ⟨_, hEq⟩
    · exact (truth_mem hG (hTrans Qγ.B_mem hσB) Qγ.Q_P_mem (Qγ.B_names σ hσB) Qγ.Q_P_name).mpr
        ⟨a, haG, hFM⟩
    · rw [hEq]
      exact (truth_mem hG hτtM Qγ.Q_P_mem (Qγ.B_names τ_top hτtB) Qγ.Q_P_name).mpr
        ⟨∅, hG.one_mem, hτtMem⟩
  obtain ⟨τ₀, hτ₀B, hr₀Eq⟩ := Qγ.B_full r₀ hr₀P τ_mix hτmM hτmName hr₀MixMem
  have hτ₀M := hTrans Qγ.B_mem hτ₀B
  have hr₀τ₀Mem : ForcesMem Pγ r₀ τ₀ Qγ.qP := by
    rw [forcesMem_iff_forall_generic M Pγ hr₀P hτ₀M Qγ.Q_P_mem (Qγ.B_names τ₀ hτ₀B) Qγ.Q_P_name]
    intro G hG hr₀G
    rw [(truth_eq hG hτ₀M hτmM (Qγ.B_names τ₀ hτ₀B) hτmName).mpr ⟨r₀, hr₀G, hr₀Eq⟩]
    exact (truth_mem hG hτmM Qγ.Q_P_mem hτmName Qγ.Q_P_name).mpr ⟨r₀, hr₀G, hr₀MixMem⟩
  -- Helper: evaluate `τ₀` in any `G ∋ r₀`!
  have hEvalτ₀ : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric Pγ G), r₀ ∈ G →
      let Gβ := { p | p ∈ Pβ.P ∧ p ∈ G }
      (γ ∈ dom (val Gβ p_dot) → val G τ₀ = val G (apply (val Gβ p_dot) γ)) ∧
      (γ ∉ dom (val Gβ p_dot) → val G τ₀ = val G τ_top) := by
    intro G hG hr₀G
    let Gβ := { p | p ∈ Pβ.P ∧ p ∈ G }
    have hGβ : IsGeneric Pβ Gβ := csIter_generic_restrict spec hβ hγIn hβγ hG
    have h0Gβ : (∅ : ZFSet.{u}) ∈ Gβ := hGβ.one_mem
    obtain ⟨a, haA, haG⟩ := hGMeetsA G hG hr₀G
    obtain ⟨_, σ, hσB, ⟨s, hsP, haEqS, hCase⟩, haEq⟩ := hASpec a haA
    have haP := hG.subset haG
    have haβGβ : restrict a β ∈ Gβ :=
      ⟨csIterP_restrict_mem spec (csIter_isOrdinal spec hβ) hβM hγM haP,
        hG.upward haG (csIterP_mono spec hβM hγM hβγ
          (csIterP_restrict_mem spec (csIter_isOrdinal spec hβ) hβM hγM haP))
          (csIter_le_restrict_self spec hβ hγIn hβγ haP)⟩
    have hsEq : val Gβ p_dot = s :=
      ((truth_eq hGβ hpM (check_mem h0M (hTrans Pγ1.P_mem hsP)) hpName
        (isName_check Pβ.one_mem_P s)).mpr ⟨restrict a β, haβGβ, haEqS⟩).trans (val_check h0Gβ s)
    have hValEq : val G τ₀ = val G σ :=
      ((truth_eq hG hτ₀M hτmM (Qγ.B_names τ₀ hτ₀B) hτmName).mpr ⟨r₀, hr₀G, hr₀Eq⟩).trans
        ((truth_eq hG hτmM (hTrans Qγ.B_mem hσB) hτmName (Qγ.B_names σ hσB)).mpr ⟨a, haG, haEq⟩)
    dsimp only; rw [hsEq, hValEq]
    rcases hCase with ⟨hγσ, _⟩ | ⟨hNo, rfl⟩
    · have hsFn := ((mem_csIterP spec hγ1In).mp hsP).2.1
      exact ⟨fun _ => by rw [apply_eq_of_mem hsFn hγσ],
        fun hNot => (hNot (mem_dom.mpr ⟨σ, hγσ⟩)).elim⟩
    · exact ⟨fun hIn => by
        obtain ⟨v, hγv⟩ := mem_dom.mp hIn; exact (hNo v (mem_ran.mpr ⟨γ, hγv⟩) hγv).elim,
        fun _ => rfl⟩
  refine ⟨τ₀, hτ₀B, hr₀τ₀Mem, fun G hG hr₀G => ?_, fun G hG hr₀G hγd => (hEvalτ₀ G hG hr₀G).1 hγd⟩
  let Gβ := { p | p ∈ Pβ.P ∧ p ∈ G }
  have hGβ : IsGeneric Pβ Gβ := csIter_generic_restrict spec hβ hγIn hβγ hG
  obtain ⟨hPγN, _, _⟩ :=
    csIter_reflect_stage spec hθM hθReg hγ1In hPowγ1H hEl hPγ1N hLeγ1N hγIn hγSub hγN
  have hr₀βGen : IsNGenericIn M.carrier Pβ N (restrict r₀ β) :=
    csIter_restrict_isNGeneric spec hθM hθReg hEl hγIn hβ hβγ hPγN hβN hr₀P hr₀Gen
  have hr₀βGβ : restrict r₀ β ∈ Gβ :=
    ⟨csIterP_restrict_mem spec (csIter_isOrdinal spec hβ) hβM hγM hr₀P,
      hG.upward hr₀G (csIterP_mono spec hβM hγM hβγ
        (csIterP_restrict_mem spec (csIter_isOrdinal spec hβ) hβM hγM hr₀P))
        (csIter_le_restrict_self spec hβ hγIn hβγ hr₀P)⟩
  have hsN : val Gβ p_dot ∈ N := eval_mem_submodel_of_generic M Pβ hθM hθReg hWθ hPowβH hEl
    hPβN hLeβN hPγ1N hpN hpName hr₀βGen hGβ hr₀βGβ (hr₀Force G hG hr₀G).1
  by_cases hγd : γ ∈ dom (val Gβ p_dot)
  · rw [(hEvalτ₀ G hG hr₀G).1 hγd]
    have hsP := (hr₀Force G hG hr₀G).1
    have hsFn := ((mem_csIterP spec hγ1In).mp hsP).2.1
    have hAppB := (((mem_csIterP spec hγ1In).mp hsP).2.2.2.2 γ (ZFSet.mem_insert _ _) hγd).1
    have hAppN : apply (val Gβ p_dot) γ ∈ N :=
      elemSubmodel_apply_mem hθM hθReg hEl.2.2 hsN hγN hsFn hγd
    exact (mem_genericSubmodel_iff Pγ hG.one_mem).mpr ⟨apply (val Gβ p_dot) γ, hAppN,
      Qγ.B_names _ hAppB, rfl⟩
  · rw [(hEvalτ₀ G hG hr₀G).2 hγd]
    exact (mem_genericSubmodel_iff Pγ hG.one_mem).mpr ⟨τ_top, hτtN, Qγ.B_names _ hτtB, rfl⟩

/-- Transfer `(N, twoStepPoset M P_γ Q_γ)`-genericity of `(r₀, τ)` to `(N, P_{γ+1})`-genericity
of `insert (γ, τ) r₀`. -/
private theorem csIter_succ_isNGeneric_of_twoStep {M : CTM.{u}} {κ : ZFSet.{u}}
    (spec : CSIterSpec M κ) {θ N γ r₀ τ : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hγ : γ ∈ κ) (hγ1In : insert γ γ ∈ insert κ κ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hγN : γ ∈ N)
    (h2PN : twoStepP M (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγ))
      (csIterStageQ M spec hγ) ∈ N)
    (hPairMem : ZFSet.pair r₀ τ ∈ twoStepP M
      (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγ)) (csIterStageQ M spec hγ))
    (hr₀τGen : IsNGenericIn M.carrier
      (twoStepPoset M (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγ)) (csIterStageQ M spec hγ))
      N (ZFSet.pair r₀ τ)) :
    IsNGenericIn M.carrier (csIterPoset M spec hγ1In) N (insert (ZFSet.pair γ τ) r₀) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγ
  have hγM : γ ∈ M.carrier := hTrans spec.κ_mem hγ
  have hγ1M : insert γ γ ∈ M.carrier := TransitiveModel.insert_mem hγM hγM
  let Pγ := csIterPoset M spec hγIn
  let Pγ1 := csIterPoset M spec hγ1In
  let Qγ := csIterStageQ M spec hγ
  obtain ⟨hrP, hrRestrγ, hrAppγ⟩ := csIter_succ_insert spec hγ hγ1In hPairMem
  refine ⟨hrP, fun D hDN hDSub hDDense w hwLe => ?_⟩
  let D₂ := ZFSet.sep (fun z => ∃ u σ, z = ZFSet.pair u σ ∧
      insert (ZFSet.pair γ σ) u ∈ D) (twoStepP M Pγ Qγ)
  have hDM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hDN)).1
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ u σ, ρ 0 = ZFSet.pair u σ ∧ ∃ p ∈ ρ 2,
        (∀ x ∈ p, x = ZFSet.pair (ρ 1) σ ∨ x ∈ u) ∧
        ZFSet.pair (ρ 1) σ ∈ p ∧ ∀ x ∈ u, x ∈ p) :=
    PureDelta0.bex_pair 0 (PureDelta0.bex 4
      ((PureDelta0.ball 0 ((PureDelta0.isPair 5 2 0).or (PureDelta0.mem 0 3))).and
        ((PureDelta0.pair_mem 4 1 0).and (PureDelta0.ball 2 (PureDelta0.mem 0 1)))))
  have hD₂M : D₂ ∈ M.carrier := by
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [γ, D] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> [exact hγM; exact hDM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun u => exists_congr fun σ => and_congr_right fun _ => ?_
      constructor
      · rintro ⟨p, hpD, h1, h2, h3⟩
        have hpEq : p = insert (ZFSet.pair γ σ) u := by
          ext x; rw [ZFSet.mem_insert_iff]
          exact ⟨h1 x, fun hx => hx.elim (fun h => h ▸ h2) (h3 x)⟩
        rwa [← hpEq]
      · intro hIn
        exact ⟨insert (ZFSet.pair γ σ) u, hIn, fun x hx => ZFSet.mem_insert_iff.mp hx,
          ZFSet.mem_insert _ _, fun x hx => ZFSet.mem_insert_of_mem _ hx⟩)
      (twoStepP_mem M Pγ Qγ)
  have hD₂H := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hD₂M (hEl.2.2.1 h2PN) ZFSet.sep_subset
  have hD₂N : D₂ ∈ N := by
    obtain ⟨φD₂, _, hφD₂⟩ := hRaw
    refine elemSubmodel_sep_mem hEl.2.2 hHTrans (φ := φD₂) (ρ := fun | 0 => γ | _ => D)
      (fun i => by cases i <;> [exact hγN; exact hDN]) h2PN hD₂H ZFSet.sep_subset fun z hz2 => ?_
    rw [ZFSet.mem_sep, and_iff_right hz2,
      hφD₂ { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ ha hb => hHTrans _ ha hb) _
        (fun i => by rcases i with _ | _ | _ <;>
          [exact hHTrans _ (hEl.2.2.1 h2PN) hz2; exact hEl.2.2.1 hγN; exact hEl.2.2.1 hDN])]
    simp only [envCons_zero, envCons_succ]
    refine exists_congr fun u => exists_congr fun σ => and_congr_right fun _ => ?_
    constructor
    · intro hIn
      exact ⟨insert (ZFSet.pair γ σ) u, hIn, fun x hx => ZFSet.mem_insert_iff.mp hx,
        ZFSet.mem_insert _ _, fun x hx => ZFSet.mem_insert_of_mem _ hx⟩
    · rintro ⟨p, hpD, h1, h2, h3⟩
      have hpEq : p = insert (ZFSet.pair γ σ) u := by
        ext x; rw [ZFSet.mem_insert_iff]
        exact ⟨h1 x, fun hx => hx.elim (fun h => h ▸ h2) (h3 x)⟩
      rwa [← hpEq]
  have hD₂Dense : (twoStepPoset M Pγ Qγ).IsDense D₂ := fun z hz2 => by
    obtain ⟨u, _, σ, _, rfl⟩ :=
      ZFSet.mem_prod.mp (ZFSet.sep_subset (show z ∈ twoStepP M Pγ Qγ from hz2))
    obtain ⟨hpP, hpR, hpA⟩ := csIter_succ_insert spec hγ hγ1In hz2
    obtain ⟨d, hdD, hdp⟩ := hDDense _ hpP
    have hdP := hDSub hdD; have hdS := (mem_csIterP spec hγ1In).mp hdP
    have hγd : γ ∈ dom d := ((csIterPoset_le_iff spec hγ1In).mp hdp).2.2.1
      (mem_dom.mpr ⟨σ, ZFSet.mem_insert _ _⟩)
    have hdEq : insert (ZFSet.pair γ (apply d γ)) (restrict d γ) = d := by
      ext x; rw [ZFSet.mem_insert_iff, mem_restrict]
      constructor
      · rintro (rfl | ⟨hxd, _⟩)
        · exact pair_apply_mem hdS.2.1 hγd
        · exact hxd
      · intro hxd
        obtain ⟨δ, v, rfl⟩ := hdS.2.1.1 x hxd
        rcases ZFSet.mem_insert_iff.mp (hdS.2.2.1 (mem_dom.mpr ⟨v, hxd⟩)) with rfl | hδγ
        · exact Or.inl (by rw [apply_eq_of_mem hdS.2.1 hxd])
        · exact Or.inr ⟨hxd, δ, hδγ, v, rfl⟩
    have hd2 : ZFSet.pair (restrict d γ) (apply d γ) ∈ twoStepP M Pγ Qγ :=
      mem_twoStepP.mpr ⟨csIterP_restrict_mem spec (spec.κ_ord.mem hγ) hγM hγ1M hdP,
        (hdS.2.2.2.2 γ (ZFSet.mem_insert _ _) hγd).1, (hdS.2.2.2.2 γ (ZFSet.mem_insert _ _) hγd).2⟩
    have hdLe2 : (twoStepPoset M Pγ Qγ).Le (ZFSet.pair (restrict d γ) (apply d γ))
        (ZFSet.pair u σ) := by
      refine twoStepPoset_le_iff.mpr ⟨hd2, hz2, hpR ▸ csIter_le_restrict spec hγIn hγ1In hdp, ?_⟩
      have h1 := ((csIterPoset_le_iff spec hγ1In).mp hdp).2.2.2 γ (ZFSet.mem_insert _ _)
        (mem_dom.mpr ⟨σ, ZFSet.mem_insert _ _⟩)
      dsimp only at h1; rwa [hpA] at h1
    exact ⟨ZFSet.pair (restrict d γ) (apply d γ),
      ZFSet.mem_sep.mpr ⟨hd2, restrict d γ, apply d γ, rfl, hdEq.symm ▸ hdD⟩, hdLe2⟩
  have hwP := hwLe.mem_left; have hwS := (mem_csIterP spec hγ1In).mp hwP
  have hγw : γ ∈ dom w := ((csIterPoset_le_iff spec hγ1In).mp hwLe).2.2.1
    (mem_dom.mpr ⟨τ, ZFSet.mem_insert _ _⟩)
  have hw2 : ZFSet.pair (restrict w γ) (apply w γ) ∈ twoStepP M Pγ Qγ :=
    mem_twoStepP.mpr ⟨csIterP_restrict_mem spec (spec.κ_ord.mem hγ) hγM hγ1M hwP,
      (hwS.2.2.2.2 γ (ZFSet.mem_insert _ _) hγw).1, (hwS.2.2.2.2 γ (ZFSet.mem_insert _ _) hγw).2⟩
  have hwLe2 : (twoStepPoset M Pγ Qγ).Le (ZFSet.pair (restrict w γ) (apply w γ))
      (ZFSet.pair r₀ τ) := by
    refine twoStepPoset_le_iff.mpr ⟨hw2, hPairMem,
      hrRestrγ ▸ csIter_le_restrict spec hγIn hγ1In hwLe, ?_⟩
    have h1 := ((csIterPoset_le_iff spec hγ1In).mp hwLe).2.2.2 γ (ZFSet.mem_insert _ _)
      (mem_dom.mpr ⟨τ, ZFSet.mem_insert _ _⟩)
    dsimp only at h1; rwa [hrAppγ] at h1
  obtain ⟨z, hzInt, v2, hv2P, hv2w, hv2z⟩ := hr₀τGen.2 D₂ hD₂N ZFSet.sep_subset hD₂Dense _ hwLe2
  obtain ⟨hzD₂, hzN⟩ := ZFSet.mem_inter.mp hzInt
  obtain ⟨hz2, u, σ, rfl, huσD⟩ := ZFSet.mem_sep.mp hzD₂
  obtain ⟨v, _, ρ, _, rfl⟩ :=
    ZFSet.mem_prod.mp (ZFSet.sep_subset (show v2 ∈ twoStepP M Pγ Qγ from hv2P))
  obtain ⟨huN, hσN⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl.2.2 hzN
  have huσN : insert (ZFSet.pair γ σ) u ∈ N :=
    elemSubmodel_insert_mem hθM hθReg hWθ hEl.2.2
      (elemSubmodel_pair_mem hθM hθReg hWθ hEl.2.2 hγN hσN) huN
  obtain ⟨hvP, hvR, hvA⟩ := csIter_succ_insert spec hγ hγ1In hv2P
  have hInsLe : ∀ {x : ZFSet.{u}}, x ∈ Pγ1.P → γ ∈ dom x →
      (twoStepPoset M Pγ Qγ).Le (ZFSet.pair v ρ) (ZFSet.pair (restrict x γ) (apply x γ)) →
      Pγ1.Le (insert (ZFSet.pair γ ρ) v) x := fun {x} hxP hγx hLe2 => by
    obtain ⟨_, _, hvx, hρx⟩ := twoStepPoset_le_iff.mp hLe2
    have hxS := (mem_csIterP spec hγ1In).mp hxP; have hvS := (mem_csIterP spec hγ1In).mp hvP
    refine (csIterPoset_le_iff spec hγ1In).mpr ⟨hvP, hxP, fun δ hδx => ?_, fun δ hδ1 hδx => ?_⟩
    · rcases ZFSet.mem_insert_iff.mp (hxS.2.2.1 hδx) with rfl | hδγ
      · exact mem_dom.mpr ⟨ρ, ZFSet.mem_insert _ _⟩
      · have hδR : δ ∈ dom (restrict x γ) := by
          obtain ⟨valδ, hδv⟩ := mem_dom.mp hδx
          exact mem_dom.mpr ⟨valδ, mem_restrict.mpr ⟨hδv, δ, hδγ, valδ, rfl⟩⟩
        obtain ⟨valδ, hδv⟩ := mem_dom.mp (((csIterPoset_le_iff spec hγIn).mp hvx).2.2.1 hδR)
        exact mem_dom.mpr ⟨valδ, ZFSet.mem_insert_of_mem _ hδv⟩
    · rcases ZFSet.mem_insert_iff.mp hδ1 with rfl | hδγ
      · dsimp only; rw [hvR, hvA]; exact hρx
      · have hδR : δ ∈ dom (restrict x γ) := by
          obtain ⟨valδ, hδv⟩ := mem_dom.mp hδx
          exact mem_dom.mpr ⟨valδ, mem_restrict.mpr ⟨hδv, δ, hδγ, valδ, rfl⟩⟩
        have h1 := ((csIterPoset_le_iff spec hγIn).mp hvx).2.2.2 δ hδγ hδR
        have hAppV : apply (insert (ZFSet.pair γ ρ) v) δ = apply v δ :=
          apply_eq_of_mem hvS.2.1 (ZFSet.mem_insert_of_mem _ (pair_apply_mem
            ((mem_csIterP spec hγIn).mp (mem_twoStepP.mp hv2P).1).2.1
            (((csIterPoset_le_iff spec hγIn).mp hvx).2.2.1 hδR)))
        have hAppX : apply (restrict x γ) δ = apply x δ :=
          apply_eq_of_mem ((mem_csIterP spec hγIn).mp
            (csIterP_restrict_mem spec (spec.κ_ord.mem hγ) hγM hγ1M hxP)).2.1
            (mem_restrict.mpr ⟨pair_apply_mem hxS.2.1 hδx, δ, hδγ, apply x δ, rfl⟩)
        dsimp only at h1 ⊢
        rw [← restrict_restrict_of_subset ((spec.κ_ord.mem hγ).isTransitive δ hδγ), hvR, hAppV]
        rwa [hAppX] at h1
  obtain ⟨huσP, huσR, huσA⟩ := csIter_succ_insert spec hγ hγ1In hz2
  exact ⟨insert (ZFSet.pair γ σ) u, ZFSet.mem_inter.mpr ⟨huσD, huσN⟩,
    insert (ZFSet.pair γ ρ) v, hvP, hInsLe hwP hγw hv2w,
    hInsLe huσP (mem_dom.mpr ⟨σ, ZFSet.mem_insert _ _⟩) (by rwa [huσR, huσA])⟩

/-- **Successor Step of Shelah's Fundamental Properness Preservation Theorem**:
if `CSIterAllProper M spec` and `CSIterShelahIH M spec γ`, then `CSIterShelahIH M spec (γ + 1)`. -/
theorem csIter_shelah_succ_step {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    (hAllProp : CSIterAllProper M spec) {γ : ZFSet.{u}} (hγ : γ ∈ κ)
    (hγ1In : insert γ γ ∈ insert κ κ)
    (hIH : CSIterShelahIH M spec (ZFSet.mem_insert_of_mem κ hγ)) :
    CSIterShelahIH M spec hγ1In := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγ
  have hγM : γ ∈ M.carrier := hTrans spec.κ_mem hγ
  have hγ1M : insert γ γ ∈ M.carrier := TransitiveModel.insert_mem hγM hγM
  have hγSub : γ ⊆ insert γ γ := fun x hx => ZFSet.mem_insert_of_mem γ hx
  let Pγ := csIterPoset M spec hγIn
  let Pγ1 := csIterPoset M spec hγ1In
  let Qγ := csIterStageQ M spec hγ
  intro θ N β q p_dot hθM hθReg h1θ hPowγ1H hEl hPγ1N hLeγ1N hβ hβSub hβN hqP hqGen hpN hpName hFM
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  by_cases hβEq : β = insert γ γ
  · subst hβEq
    have hqRestr : restrict q (insert γ γ) = q := by
      have hqS := (mem_csIterP spec hγ1In).mp hqP
      ext z; rw [mem_restrict]
      exact ⟨fun h => h.1, fun hz => by
        obtain ⟨δ, v, rfl⟩ := hqS.2.1.1 z hz
        exact ⟨hz, δ, hqS.2.2.1 (mem_dom.mpr ⟨v, hz⟩), v, rfl⟩⟩
    exact ⟨q, hqP, hqRestr, hqGen, fun δ hδ hδNot => (hδNot hδ).elim⟩
  have hβγ : β ⊆ γ := fun x hx => by
    have hx1 := hβSub hx
    rcases ZFSet.mem_insert_iff.mp hx1 with hEq | hxγ
    · exfalso; apply hβEq
      ext z; refine ⟨fun hz => hβSub hz, fun hz => ?_⟩
      rcases ZFSet.mem_insert_iff.mp hz with hEqZ | hzγ
      · exact hEqZ.symm ▸ hEq ▸ hx
      · exact (csIter_isOrdinal spec hβ).isTransitive γ (hEq ▸ hx) hzγ
    · exact hxγ
  have hγ1N : insert γ γ ∈ N := csIter_reflect_ord spec hθM hθReg hWθ hEl hγ1In hPγ1N
  have hγN : γ ∈ N := by
    obtain ⟨φPred, _, hφPred⟩ := (PureDelta0.mem 0 1).and
      ((PureDelta0.ball 1 ((PureDelta0.eq 0 1).or (PureDelta0.mem 0 1))).and
        (PureDelta0.ball 0 (PureDelta0.mem 0 2)))
    have hγH := hHTrans _ (hEl.2.2.1 hγ1N) (ZFSet.mem_insert γ γ)
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φPred) (ρ := fun _ => insert γ γ)
      (fun _ => hγ1N) hγH fun x hxH => ?_
    rw [hφPred { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ ha hb => hHTrans _ ha hb) _
      (fun i => by cases i <;> [exact hxH; exact hEl.2.2.1 hγ1N])]
    simp only [envCons_zero, envCons_succ]
    constructor
    · rintro ⟨hxIn, h1, _⟩
      rcases ZFSet.mem_insert_iff.mp hxIn with hEq | hxγ
      · exact hEq
      · exfalso
        rcases h1 γ (ZFSet.mem_insert γ γ) with hEq | hγx
        · exact ZFSet.mem_irrefl γ (hEq ▸ hxγ)
        · exact ZFSet.mem_irrefl γ ((spec.κ_ord.mem hγ).isTransitive x hxγ hγx)
    · rintro rfl
      exact ⟨ZFSet.mem_insert x x, fun z hz => ZFSet.mem_insert_iff.mp hz,
        fun z hz => ZFSet.mem_insert_of_mem x hz⟩
  obtain ⟨hPγN, hLeγN, hPowγH⟩ :=
    csIter_reflect_stage spec hθM hθReg hγ1In hPowγ1H hEl hPγ1N hLeγ1N hγIn hγSub hγN
  obtain ⟨h2PN, h2LeN, hPow2H⟩ := csIter_reflect_twoStep spec hθM hθReg hWθ hγ1In hPowγ1H hEl
    hPγ1N hLeγ1N (ZFSet.mem_insert γ γ) hγN
  obtain ⟨p_dot', hp'N, hp'Name, hp'Val⟩ := csIter_restrict_name_in_submodel spec hθM hθReg hWθ
    hγ1In hPowγ1H hEl hPγ1N hLeγ1N hβ hβSub hβN hγN hpN hpName
  have hFM' : CSIterForcesMemP M spec hβ hγIn q p_dot' := fun G hG hqG => by
    obtain ⟨hvP, hvR⟩ := hFM G hG hqG
    rw [hp'Val G hG hvP, restrict_restrict_of_subset hβγ]
    exact ⟨csIterP_restrict_mem spec (spec.κ_ord.mem hγ) hγM hγ1M hvP, hvR⟩
  obtain ⟨r₀, hr₀P, hr₀R, hr₀Gen, hr₀CL⟩ := hIH hθM hθReg h1θ hPowγH hEl hPγN hLeγN hβ hβγ hβN
    hqP hqGen hp'N hp'Name hFM'
  have hr₀Force : ∀ (G : Set ZFSet.{u}), IsGeneric Pγ G → r₀ ∈ G →
      let Gβ := { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ G }
      val Gβ p_dot ∈ Pγ1.P ∧ restrict (val Gβ p_dot) γ ∈ G := by
    intro G hG hr₀G
    let Gβ := { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ G }
    have hGβ : IsGeneric (csIterPoset M spec hβ) Gβ := csIter_generic_restrict spec hβ hγIn hβγ hG
    have hqGβ : q ∈ Gβ := ⟨hqP, hr₀R ▸ hG.upward hr₀G
      (csIterP_mono spec (csIter_mem_M spec hβ) hγM hβγ
        (csIterP_restrict_mem spec (csIter_isOrdinal spec hβ) (csIter_mem_M spec hβ) hγM hr₀P))
      (csIter_le_restrict_self spec hβ hγIn hβγ hr₀P)⟩
    have hvP := (hFM Gβ hGβ hqGβ).1
    have hv'G := csIter_forces_mem_G_of_coord_le spec hβ hγIn hβγ hr₀P
      ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hp'N)).1 hp'Name
      (hr₀R.symm ▸ hFM') hr₀CL hG hr₀G
    rw [hp'Val Gβ hGβ hvP] at hv'G
    exact ⟨hvP, hv'G⟩
  obtain ⟨τ₀, hτ₀B, hr₀τ₀Mem, hτ₀NG, hτ₀Eq⟩ := csIter_succ_coord_name spec hθM hθReg hWθ hγ hγ1In
    hPowγ1H hEl hPγ1N hLeγ1N hγN hβ hβγ hβN hr₀P hr₀Gen hpN hpName hr₀Force
  obtain ⟨τ, hτB, hr₀τMem, hr₀τLe, _, hr₀τGen⟩ := twoStep_exists_generic_coord M Pγ Qγ hθM hθReg
    h1θ hPow2H hEl h2PN h2LeN hPγN hLeγN (csIter_isProper_of_shelahIH spec hγIn hIH)
    hr₀P hr₀Gen hτ₀B hτ₀NG hr₀τ₀Mem (fun G hG _ => hAllProp γ hγ G hG)
  have hPairMem : ZFSet.pair r₀ τ ∈ twoStepP M Pγ Qγ := mem_twoStepP.mpr ⟨hr₀P, hτB, hr₀τMem⟩
  obtain ⟨hrP, hrRestrγ, hrAppγ⟩ := csIter_succ_insert spec hγ hγ1In hPairMem
  let r := insert (ZFSet.pair γ τ) r₀
  have hrRestrβ : restrict r β = q := by rw [← restrict_restrict_of_subset hβγ, hrRestrγ, hr₀R]
  have hrGen : IsNGenericIn M.carrier Pγ1 N r :=
    csIter_succ_isNGeneric_of_twoStep spec hθM hθReg hWθ hγ hγ1In hEl hγN h2PN hPairMem hr₀τGen
  have hrCL : CSIterCoordLe M spec hβ hγ1In r p_dot := by
    intro δ hδ1 hδβ; dsimp only; intro K hK hrδK hδd
    rcases ZFSet.mem_insert_iff.mp hδ1 with hEq | hδγ
    · subst δ; rw [hrRestrγ] at hrδK
      have hrγIn : γ ∈ dom r := mem_dom.mpr ⟨τ, ZFSet.mem_insert _ _⟩
      refine ⟨hrγIn, ?_⟩
      rw [hrAppγ, ← hτ₀Eq K hK hrδK hδd]
      change ZFSet.pair _ _ ∈ (Qγ.eval hK).le
      rw [Qγ.eval_le hK, ← val_opairName hK.one_mem]
      exact (truth_mem hK (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hτB) (hTrans Qγ.B_mem hτ₀B))
        Qγ.Q_le_mem (isName_opairName Pγ.one_mem_P (Qγ.B_names τ hτB) (Qγ.B_names τ₀ hτ₀B))
        Qγ.Q_le_name).mpr ⟨r₀, hrδK, hr₀τLe⟩
    · have hδSub : δ ⊆ γ := (spec.κ_ord.mem hγ).isTransitive δ hδγ
      have hrδEq : restrict r δ = restrict r₀ δ := by
        rw [← restrict_restrict_of_subset hδSub, hrRestrγ]
      rw [hrδEq] at hrδK
      have hβSubδ : β ⊆ δ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (csIter_isOrdinal spec hβ)
          ((spec.κ_ord.mem hγ).mem hδγ) with h | rfl | h
        · exact ((spec.κ_ord.mem hγ).mem hδγ).isTransitive β h
        · exact fun _ hx => hx
        · exact (hδβ h).elim
      let Kβ := { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ K }
      have hKβ : IsGeneric (csIterPoset M spec hβ) Kβ := csIter_generic_restrict spec hβ _ hβSubδ hK
      have hqKβ : q ∈ Kβ := by
        have hr₀δR : restrict (restrict r₀ δ) β = q := by
          rw [restrict_restrict_of_subset hβSubδ, hr₀R]
        exact ⟨hqP, hr₀δR ▸ hK.upward hrδK (csIterP_mono spec (csIter_mem_M spec hβ)
          (hTrans hγM hδγ) hβSubδ (csIterP_restrict_mem spec (csIter_isOrdinal spec hβ)
            (csIter_mem_M spec hβ) (hTrans hγM hδγ) (hK.subset hrδK)))
          (csIter_le_restrict_self spec hβ _ hβSubδ (hK.subset hrδK))⟩
      have hvP := (hFM Kβ hKβ hqKβ).1
      have hδd' : δ ∈ dom (val Kβ p_dot') := by
        rw [hp'Val Kβ hKβ hvP]
        obtain ⟨valδ, hδv⟩ := mem_dom.mp hδd
        exact mem_dom.mpr ⟨valδ, mem_restrict.mpr ⟨hδv, δ, hδγ, valδ, rfl⟩⟩
      obtain ⟨hδr₀, hLeδ⟩ := hr₀CL δ hδγ hδβ K hK hrδK hδd'
      have hAppR : apply r δ = apply r₀ δ := apply_eq_of_mem ((mem_csIterP spec hγ1In).mp hrP).2.1
        (ZFSet.mem_insert_of_mem _ (pair_apply_mem ((mem_csIterP spec hγIn).mp hr₀P).2.1 hδr₀))
      have hAppV : apply (val Kβ p_dot') δ = apply (val Kβ p_dot) δ := by
        rw [hp'Val Kβ hKβ hvP]
        exact apply_eq_of_mem ((mem_csIterP spec hγIn).mp
          (csIterP_restrict_mem spec (spec.κ_ord.mem hγ) hγM hγ1M hvP)).2.1
          (mem_restrict.mpr ⟨pair_apply_mem ((mem_csIterP spec hγ1In).mp hvP).2.1 hδd,
            δ, hδγ, apply (val Kβ p_dot) δ, rfl⟩)
      refine ⟨by obtain ⟨v, hv⟩ := mem_dom.mp hδr₀
                 exact mem_dom.mpr ⟨v, ZFSet.mem_insert_of_mem _ hv⟩, ?_⟩
      rw [hAppR, ← hAppV]; exact hLeδ
  exact ⟨r, hrP, hrRestrβ, hrGen, hrCL⟩

/-- Two-variable definability of `IsName P τ` inside `M`. -/
private theorem definable2_isName {M : Set ZFSet.{u}} [TransitiveModel M] :
    Definable2 M (fun P τ => IsName P τ) := by
  have hTrans := TransitiveModel.trans (M := M)
  -- `0=S, 1=P, 2=τ`: `IsNameSet (ρ 1) (ρ 0)`
  have hNS : Delta0Pred M (fun ρ => IsNameSet (ρ 1) (ρ 0)) :=
    (Delta0Pred.ball hTrans 0 (Delta0Pred.ball hTrans 0
      (Delta0Pred.bex hTrans 2 (Delta0Pred.bex hTrans 4
        (Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2))))).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, IsNameSet]
  exact (DefinablePred.ex ((DefinablePred.mem TransitiveModel.nonempty 2 0).and
    hNS.toDefinable)).of_iff fun ρ hρ => by
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun ⟨S, _, hτS, hS⟩ => hS.isName hτS, fun h => h.exists_nameSet_mem (hρ 0) (hρ 1)⟩

/-- `r' ∈ P_{β'}` forces `p_next ∈ D` and `p_next ≤_α p_dot`. -/
def CSIterForcesDenseLe (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β β' α : ZFSet.{u}} (hβ : β ∈ insert κ κ) (hβ' : β' ∈ insert κ κ) (hα : α ∈ insert κ κ)
    (D r' p_dot p_next : ZFSet.{u}) : Prop :=
  ∀ (G' : Set ZFSet.{u}), IsGeneric (csIterPoset M spec hβ') G' → r' ∈ G' →
    let Gβ := { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ G' }
    val G' p_next ∈ D ∧ (csIterPoset M spec hα).Le (val G' p_next) (val Gβ p_dot)

/-- Uniform internal characterization of `CSIterForcesMemP` (quantifying only over `M`). -/
private theorem csIterForcesMemP_iff_uniform {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β α q p_dot : ZFSet.{u}} (hβ : β ∈ insert κ κ) (hα : α ∈ insert κ κ)
    (hqP : q ∈ (csIterPoset M spec hβ).P) (hpM : p_dot ∈ M.carrier)
    (hpName : IsName (csIterPoset M spec hβ).P p_dot) :
    CSIterForcesMemP M spec hβ hα q p_dot ↔
    ∀ w ∈ (csIterPoset M spec hβ).P, (csIterPoset M spec hβ).Le w q →
      ∃ u ∈ (csIterPoset M spec hβ).P, (csIterPoset M spec hβ).Le u w ∧
        ∃ s ∈ (csIterPoset M spec hα).P,
          (csIterPoset M spec hβ).Le u (restrict s β) ∧
          UniformForcesEq M.carrier (csIterPoset M spec hβ).P (csIterPoset M spec hβ).le
            u p_dot (check ∅ s) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  let Pβ := csIterPoset M spec hβ
  let Pα := csIterPoset M spec hα
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have hβM := csIter_mem_M spec hβ
  constructor
  · intro hFM w hwP hwq
    obtain ⟨G, hG, hwG⟩ := exists_generic M Pβ hwP
    have hqG : q ∈ G := hG.upward hwG hqP hwq
    obtain ⟨hsP, hsRG⟩ := hFM G hG hqG
    let s := val G p_dot
    have h0G : (∅ : ZFSet.{u}) ∈ G := hG.one_mem
    obtain ⟨u₁, hu₁G, hu₁Eq⟩ := (truth_eq hG hpM (check_mem h0M (hTrans Pα.P_mem hsP)) hpName
      (isName_check Pβ.one_mem_P s)).mp (val_check h0G s).symm
    obtain ⟨u₂, hu₂G, hu₂w, hu₂1⟩ := hG.directed hwG hu₁G
    obtain ⟨u, huG, hu2, hus⟩ := hG.directed hu₂G hsRG
    refine ⟨u, hG.subset huG, hu2.trans hu₂w, s, hsP, hus, ?_⟩
    exact (uniformForcesEq_iff_forcesEq Pβ (hTrans Pβ.P_mem (hG.subset huG)) hpM
      (check_mem h0M (hTrans Pα.P_mem hsP))).mpr (hu₁Eq.mono (hu2.trans hu₂1))
  · intro hU G hG hqG
    let E := ZFSet.sep (fun u => ∃ s ∈ Pα.P, Pβ.Le u (restrict s β) ∧
        ForcesEq Pβ u p_dot (check ∅ s)) Pβ.P
    have hEM : E ∈ M.carrier := by
      have hCkDef := definable2_check (M := M.carrier) h0M
      have hFEq := definable3_forcesEq Pβ
      have hFEqP : Definable2 M.carrier (fun u s => ForcesEq Pβ u p_dot (check ∅ s)) :=
        (DefinablePred.ex ((hCkDef.reindex (fun | 0 => 2 | _ => 0)).and
          (((hFEq.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hpM).reindex
            (fun | 0 => 1 | _ => 0)))).of_iff fun ρ hρ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
          exact ⟨fun ⟨c, _, hc, hF⟩ => hc ▸ hF,
            fun hF => ⟨check ∅ (ρ 1), check_mem h0M (hρ 1), rfl, hF⟩⟩
      have hLeR : Definable2 M.carrier (fun u s => Pβ.Le u (restrict s β)) :=
        (DefinablePred.ex ((((pureDelta0_isRestrict 1 2 0).toDefinablePred.spec hβM).reindex
            (fun | 0 => 0 | _ => 2)).and (Pβ.delta0_le 1 0).toDefinable)).of_iff fun ρ hρ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
          exact ⟨fun ⟨r, _, hr, hLe⟩ => hr ▸ hLe,
            fun hLe => ⟨restrict (ρ 1) β, restrict_mem (hρ 1) hβM, rfl, hLe⟩⟩
      exact TransitiveModel.sep_mem_of_definable
        ((DefinablePred.bex_const hTrans Pα.P_mem
          ((hLeR.reindex (fun | 0 => 1 | _ => 0)).and
            (hFEqP.reindex (fun | 0 => 1 | _ => 0)))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]) Pβ.P_mem
    have hEDense : Pβ.IsDenseBelow q E := fun w hwP hwq => by
      obtain ⟨u, huP, huw, s, hsP, hus, hUF⟩ := hU w hwP hwq
      exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, s, hsP, hus,
        (uniformForcesEq_iff_forcesEq Pβ (hTrans Pβ.P_mem huP) hpM
          (check_mem h0M (hTrans Pα.P_mem hsP))).mp hUF⟩,
        huw⟩
    obtain ⟨u, huG, huE, _⟩ := hG.meets_denseBelow hqG hEM hEDense
    obtain ⟨_, s, hsP, hus, huEq⟩ := ZFSet.mem_sep.mp huE
    have h0G : (∅ : ZFSet.{u}) ∈ G := hG.one_mem
    have hsEq : val G p_dot = s :=
      ((truth_eq hG hpM (check_mem h0M (hTrans Pα.P_mem hsP)) hpName
        (isName_check Pβ.one_mem_P s)).mpr ⟨u, huG, huEq⟩).trans (val_check h0G s)
    rw [hsEq]
    exact ⟨hsP, hG.upward huG hus.mem_right hus⟩

/-- Uniform internal characterization of `CSIterCoordLe` (quantifying only over `M`). -/
private theorem csIterCoordLe_iff_uniform {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β α r p_dot : ZFSet.{u}} (hβ : β ∈ insert κ κ) (hα : α ∈ insert κ κ) (_hβα : β ⊆ α)
    (hrP : r ∈ (csIterPoset M spec hα).P) (hpM : p_dot ∈ M.carrier)
    (hpName : IsName (csIterPoset M spec hβ).P p_dot)
    (hFM : CSIterForcesMemP M spec hβ hα (restrict r β) p_dot) :
    CSIterCoordLe M spec hβ hα r p_dot ↔
    ∀ s ∈ (csIterPoset M spec hα).P, ∀ w ∈ (csIterPoset M spec hβ).P,
      (csIterPoset M spec hβ).Le w (restrict r β) →
      UniformForcesEq M.carrier (csIterPoset M spec hβ).P (csIterPoset M spec hβ).le
        w p_dot (check ∅ s) →
      ∀ (γ : ZFSet.{u}) (hγα : γ ∈ α), γ ∉ β → ∀ vs ∈ ran s, ZFSet.pair γ vs ∈ s →
        ∃ vr ∈ ran r, ZFSet.pair γ vr ∈ r ∧
          let hγκ := csIter_subset_kappa spec hα hγα
          let Pγ := csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγκ)
          ∀ u ∈ Pγ.P, Pγ.Le u (restrict r γ) →
            (csIterPoset M spec hβ).Le (restrict u β) w →
            UniformForcesMem M.carrier Pγ.P Pγ.le u (opairName ∅ vr vs)
              (csIterStageQ M spec hγκ).qLe := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  let Pβ := csIterPoset M spec hβ
  let Pα := csIterPoset M spec hα
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have hβM := csIter_mem_M spec hβ; have hαM := csIter_mem_M spec hα
  have hβOrd := csIter_isOrdinal spec hβ; have hαOrd := csIter_isOrdinal spec hα
  constructor
  · intro hCL s hsP w hwP hwr hUw γ hγα hγβ vs _ hγvs
    have hγκ := csIter_subset_kappa spec hα hγα
    have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγκ
    have hγOrd := spec.κ_ord.mem hγκ
    have hγM : γ ∈ M.carrier := hTrans spec.κ_mem hγκ
    have hβSubγ : β ⊆ γ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous hβOrd hγOrd with h | rfl | h
      · exact hγOrd.isTransitive β h
      · exact fun _ hx => hx
      · exact (hγβ h).elim
    let Pγ := csIterPoset M spec hγIn; let Qγ := csIterStageQ M spec hγκ
    have hrγP : restrict r γ ∈ Pγ.P := csIterP_restrict_mem spec hγOrd hγM hαM hrP
    have hwEq : ForcesEq Pβ w p_dot (check ∅ s) :=
      (uniformForcesEq_iff_forcesEq Pβ (hTrans Pβ.P_mem hwP) hpM
        (check_mem h0M (hTrans Pα.P_mem hsP))).mp hUw
    have hwrγ : Pβ.Le w (restrict (restrict r γ) β) := by
      rw [restrict_restrict_of_subset hβSubγ]; exact hwr
    obtain ⟨hcatP, hcatR, hcatLe, _⟩ := csIterConcat_props spec hβ hγIn hβSubγ hwP hrγP hwrγ
    obtain ⟨K₀, hK₀, hcatK₀⟩ := exists_generic M Pγ hcatP
    have hK₀β : IsGeneric Pβ { p | p ∈ Pβ.P ∧ p ∈ K₀ } :=
      csIter_generic_restrict spec hβ hγIn hβSubγ hK₀
    have hwK₀β : w ∈ { p | p ∈ Pβ.P ∧ p ∈ K₀ } :=
      ⟨hwP, hcatR ▸ hK₀.upward hcatK₀ (csIterP_mono spec hβM hγM hβSubγ
        (csIterP_restrict_mem spec hβOrd hβM hγM hcatP))
        (csIter_le_restrict_self spec hβ hγIn hβSubγ hcatP)⟩
    have hsVal₀ : val { p | p ∈ Pβ.P ∧ p ∈ K₀ } p_dot = s :=
      ((truth_eq hK₀β hpM (check_mem h0M (hTrans Pα.P_mem hsP)) hpName
        (isName_check Pβ.one_mem_P s)).mpr ⟨w, hwK₀β, hwEq⟩).trans
        (val_check (show (∅ : ZFSet.{u}) ∈ _ from hK₀β.one_mem) s)
    have hγr : γ ∈ dom r :=
      (hCL γ hγα hγβ K₀ hK₀ (hK₀.upward hcatK₀ hrγP hcatLe)
        (hsVal₀.symm ▸ mem_dom.mpr ⟨vs, hγvs⟩)).1
    have hrS := (mem_csIterP spec hα).mp hrP
    have hsS := (mem_csIterP spec hα).mp hsP
    have hPairR := pair_apply_mem hrS.2.1 hγr
    have hAppS : apply s γ = vs := apply_eq_of_mem hsS.2.1 hγvs
    refine ⟨apply r γ, mem_ran.mpr ⟨γ, hPairR⟩, hPairR, fun u huP hur huβw => ?_⟩
    have hvrB := (hrS.2.2.2.2 γ hγα hγr).1
    have hvsB : vs ∈ Qγ.B := hAppS ▸ (hsS.2.2.2.2 γ hγα (mem_dom.mpr ⟨vs, hγvs⟩)).1
    refine (uniformForcesMem_iff_forcesMem Pγ (hTrans Pγ.P_mem huP)
      (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hvrB) (hTrans Qγ.B_mem hvsB)) Qγ.Q_le_mem).mpr ?_
    rw [forcesMem_iff_forall_generic M Pγ huP
      (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hvrB) (hTrans Qγ.B_mem hvsB)) Qγ.Q_le_mem
      (isName_opairName Pγ.one_mem_P (Qγ.B_names _ hvrB) (Qγ.B_names _ hvsB)) Qγ.Q_le_name]
    intro K hK huK
    have hKβ : IsGeneric Pβ { p | p ∈ Pβ.P ∧ p ∈ K } :=
      csIter_generic_restrict spec hβ hγIn hβSubγ hK
    have huβKβ : restrict u β ∈ { p | p ∈ Pβ.P ∧ p ∈ K } :=
      ⟨csIterP_restrict_mem spec hβOrd hβM hγM huP,
        hK.upward huK (csIterP_mono spec hβM hγM hβSubγ
          (csIterP_restrict_mem spec hβOrd hβM hγM huP))
          (csIter_le_restrict_self spec hβ hγIn hβSubγ huP)⟩
    have hwKβ : w ∈ { p | p ∈ Pβ.P ∧ p ∈ K } := hKβ.upward huβKβ hwP huβw
    have hsVal : val { p | p ∈ Pβ.P ∧ p ∈ K } p_dot = s :=
      ((truth_eq hKβ hpM (check_mem h0M (hTrans Pα.P_mem hsP)) hpName
        (isName_check Pβ.one_mem_P s)).mpr ⟨w, hwKβ, hwEq⟩).trans
        (val_check (show (∅ : ZFSet.{u}) ∈ _ from hKβ.one_mem) s)
    have hLe := (hCL γ hγα hγβ K hK (hK.upward huK hrγP hur)
      (hsVal.symm ▸ mem_dom.mpr ⟨vs, hγvs⟩)).2
    rw [hsVal, hAppS] at hLe
    rw [val_opairName hK.one_mem, ← Qγ.eval_le hK]
    exact hLe
  · intro hU γ hγα hγβ; dsimp only; intro K hK hrγK hγd
    have hγκ := csIter_subset_kappa spec hα hγα
    have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγκ
    have hγOrd := spec.κ_ord.mem hγκ
    have hγM : γ ∈ M.carrier := hTrans spec.κ_mem hγκ
    have hβSubγ : β ⊆ γ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous hβOrd hγOrd with h | rfl | h
      · exact hγOrd.isTransitive β h
      · exact fun _ hx => hx
      · exact (hγβ h).elim
    let Pγ := csIterPoset M spec hγIn; let Qγ := csIterStageQ M spec hγκ
    let Kβ := { p | p ∈ Pβ.P ∧ p ∈ K }
    have hKβ : IsGeneric Pβ Kβ := csIter_generic_restrict spec hβ hγIn hβSubγ hK
    have hrβKβ : restrict r β ∈ Kβ := by
      have hrγR : restrict (restrict r γ) β = restrict r β := restrict_restrict_of_subset hβSubγ
      exact ⟨csIterP_restrict_mem spec hβOrd hβM hαM hrP,
        hrγR ▸ hK.upward hrγK (csIterP_mono spec hβM hγM hβSubγ
          (csIterP_restrict_mem spec hβOrd hβM hγM (hK.subset hrγK)))
          (csIter_le_restrict_self spec hβ hγIn hβSubγ (hK.subset hrγK))⟩
    have hsP := (hFM Kβ hKβ hrβKβ).1
    let s := val Kβ p_dot
    have hsS := (mem_csIterP spec hα).mp hsP
    have h0Kβ : (∅ : ZFSet.{u}) ∈ Kβ := hKβ.one_mem
    obtain ⟨w₁, hw₁Kβ, hw₁Eq⟩ := (truth_eq hKβ hpM (check_mem h0M (hTrans Pα.P_mem hsP)) hpName
      (isName_check Pβ.one_mem_P s)).mp (val_check h0Kβ s).symm
    obtain ⟨w, hwKβ, hwr, hw1⟩ := hKβ.directed hrβKβ hw₁Kβ
    have hwU := (uniformForcesEq_iff_forcesEq Pβ (hTrans Pβ.P_mem hwKβ.1) hpM
      (check_mem h0M (hTrans Pα.P_mem hsP))).mpr (hw₁Eq.mono hw1)
    have hPairS := pair_apply_mem hsS.2.1 hγd
    obtain ⟨vr, _, hγvr, hForU⟩ := hU s hsP w hwKβ.1 hwr hwU γ hγα hγβ (apply s γ)
      (mem_ran.mpr ⟨γ, hPairS⟩) hPairS
    have hγr : γ ∈ dom r := mem_dom.mpr ⟨vr, hγvr⟩
    have hrS := (mem_csIterP spec hα).mp hrP
    have hAppR : apply r γ = vr := apply_eq_of_mem hrS.2.1 hγvr
    obtain ⟨u, huK, hur, huw⟩ := hK.directed hrγK hwKβ.2
    have huβw : Pβ.Le (restrict u β) w := by
      have hRestrW : restrict w β = w := by
        have hwS := (mem_csIterP spec hβ).mp hwKβ.1
        ext z; rw [mem_restrict]
        exact ⟨fun h => h.1, fun hz => by
          obtain ⟨δ, valδ, rfl⟩ := hwS.2.1.1 z hz
          exact ⟨hz, δ, hwS.2.2.1 (mem_dom.mpr ⟨valδ, hz⟩), valδ, rfl⟩⟩
      rw [← hRestrW]; exact csIter_le_restrict spec hβ hγIn huw
    have hvrB : vr ∈ Qγ.B := hAppR ▸ (hrS.2.2.2.2 γ hγα hγr).1
    have hvsB : apply s γ ∈ Qγ.B := (hsS.2.2.2.2 γ hγα hγd).1
    have huFM : ForcesMem Pγ u (opairName ∅ vr (apply s γ)) Qγ.qLe :=
      (uniformForcesMem_iff_forcesMem Pγ (hTrans Pγ.P_mem (hK.subset huK))
        (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hvrB) (hTrans Qγ.B_mem hvsB)) Qγ.Q_le_mem).mp
        (hForU u (hK.subset huK) hur huβw)
    refine ⟨hγr, ?_⟩
    rw [hAppR]; change ZFSet.pair _ _ ∈ (Qγ.eval hK).le
    rw [Qγ.eval_le hK, ← val_opairName hK.one_mem]
    exact (truth_mem hK (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hvrB) (hTrans Qγ.B_mem hvsB))
      Qγ.Q_le_mem (isName_opairName Pγ.one_mem_P (Qγ.B_names _ hvrB) (Qγ.B_names _ hvsB))
      Qγ.Q_le_name).mpr ⟨u, huK, huFM⟩

/-- Uniform internal characterization of `CSIterForcesDenseLe` (quantifying only over `M`). -/
private theorem csIterForcesDenseLe_iff_uniform {M : CTM.{u}} {κ : ZFSet.{u}}
    (spec : CSIterSpec M κ) {β β' α D r' p_dot p_next : ZFSet.{u}}
    (hβ : β ∈ insert κ κ) (hβ' : β' ∈ insert κ κ) (hα : α ∈ insert κ κ) (hββ' : β ⊆ β')
    (hDM : D ∈ M.carrier) (hr'P : r' ∈ (csIterPoset M spec hβ').P)
    (hpM : p_dot ∈ M.carrier) (hpName : IsName (csIterPoset M spec hβ).P p_dot)
    (hpnM : p_next ∈ M.carrier) (hpnName : IsName (csIterPoset M spec hβ').P p_next)
    (hFMβ : CSIterForcesMemP M spec hβ hα (restrict r' β) p_dot) :
    CSIterForcesDenseLe M spec hβ hβ' hα D r' p_dot p_next ↔
    ∀ w ∈ (csIterPoset M spec hβ').P, (csIterPoset M spec hβ').Le w r' →
      ∃ u ∈ (csIterPoset M spec hβ').P, (csIterPoset M spec hβ').Le u w ∧
        ∃ s₁ ∈ D, ∃ s₂ ∈ (csIterPoset M spec hα).P, (csIterPoset M spec hα).Le s₁ s₂ ∧
          UniformForcesEq M.carrier (csIterPoset M spec hβ').P (csIterPoset M spec hβ').le
            u p_next (check ∅ s₁) ∧
          UniformForcesEq M.carrier (csIterPoset M spec hβ).P (csIterPoset M spec hβ).le
            (restrict u β) p_dot (check ∅ s₂) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  let Pβ := csIterPoset M spec hβ
  let Pβ' := csIterPoset M spec hβ'
  let Pα := csIterPoset M spec hα
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have hβM := csIter_mem_M spec hβ; have hβ'M := csIter_mem_M spec hβ'
  have hβOrd := csIter_isOrdinal spec hβ
  constructor
  · intro hFD w hwP hwr'
    obtain ⟨G', hG', hwG'⟩ := exists_generic M Pβ' hwP
    have hr'G' : r' ∈ G' := hG'.upward hwG' hr'P hwr'
    let Gβ := { p | p ∈ Pβ.P ∧ p ∈ G' }
    have hGβ : IsGeneric Pβ Gβ := csIter_generic_restrict spec hβ hβ' hββ' hG'
    have hr'βGβ : restrict r' β ∈ Gβ :=
      ⟨csIterP_restrict_mem spec hβOrd hβM hβ'M hr'P,
        hG'.upward hr'G' (csIterP_mono spec hβM hβ'M hββ'
          (csIterP_restrict_mem spec hβOrd hβM hβ'M hr'P))
          (csIter_le_restrict_self spec hβ hβ' hββ' hr'P)⟩
    obtain ⟨hs₁D, hLe12⟩ := hFD G' hG' hr'G'
    have hs₂P := (hFMβ Gβ hGβ hr'βGβ).1
    let s₁ := val G' p_next; let s₂ := val Gβ p_dot
    have h0G' : (∅ : ZFSet.{u}) ∈ G' := hG'.one_mem
    have h0Gβ : (∅ : ZFSet.{u}) ∈ Gβ := hGβ.one_mem
    obtain ⟨u₁, hu₁G', hu₁Eq⟩ := (truth_eq hG' hpnM (check_mem h0M (hTrans hDM hs₁D)) hpnName
      (isName_check Pβ'.one_mem_P s₁)).mp (val_check h0G' s₁).symm
    obtain ⟨u₂, hu₂Gβ, hu₂Eq⟩ := (truth_eq hGβ hpM (check_mem h0M (hTrans Pα.P_mem hs₂P)) hpName
      (isName_check Pβ.one_mem_P s₂)).mp (val_check h0Gβ s₂).symm
    obtain ⟨v₁, hv₁G', hv₁w, hv₁1⟩ := hG'.directed hwG' hu₁G'
    obtain ⟨u, huG', huv₁, hu2⟩ := hG'.directed hv₁G' hu₂Gβ.2
    have huβ2 : Pβ.Le (restrict u β) u₂ := by
      have hRestr2 : restrict u₂ β = u₂ := by
        have huS := (mem_csIterP spec hβ).mp hu₂Gβ.1
        ext z; rw [mem_restrict]
        exact ⟨fun h => h.1, fun hz => by
          obtain ⟨δ, valδ, rfl⟩ := huS.2.1.1 z hz
          exact ⟨hz, δ, huS.2.2.1 (mem_dom.mpr ⟨valδ, hz⟩), valδ, rfl⟩⟩
      rw [← hRestr2]; exact csIter_le_restrict spec hβ hβ' hu2
    refine ⟨u, hG'.subset huG', huv₁.trans hv₁w, s₁, hs₁D, s₂, hs₂P, hLe12,
      (uniformForcesEq_iff_forcesEq Pβ' (hTrans Pβ'.P_mem (hG'.subset huG')) hpnM
        (check_mem h0M (hTrans hDM hs₁D))).mpr (hu₁Eq.mono (huv₁.trans hv₁1)),
      (uniformForcesEq_iff_forcesEq Pβ
        (hTrans Pβ.P_mem (csIterP_restrict_mem spec hβOrd hβM hβ'M (hG'.subset huG'))) hpM
        (check_mem h0M (hTrans Pα.P_mem hs₂P))).mpr (hu₂Eq.mono huβ2)⟩
  · intro hU G' hG' hr'G'
    let E := ZFSet.sep (fun u => ∃ s₁ ∈ D, ∃ s₂ ∈ Pα.P, Pα.Le s₁ s₂ ∧
        ForcesEq Pβ' u p_next (check ∅ s₁) ∧ ForcesEq Pβ (restrict u β) p_dot (check ∅ s₂)) Pβ'.P
    have hEM : E ∈ M.carrier := by
      have hCkDef := definable2_check (M := M.carrier) h0M
      have hFEq1 := definable3_forcesEq Pβ'
      have hFEq2 := definable3_forcesEq Pβ
      have hF1 : Definable2 M.carrier (fun u s₁ => ForcesEq Pβ' u p_next (check ∅ s₁)) :=
        (DefinablePred.ex ((hCkDef.reindex (fun | 0 => 2 | _ => 0)).and
          (((hFEq1.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hpnM).reindex
            (fun | 0 => 1 | _ => 0)))).of_iff fun ρ hρ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
          exact ⟨fun ⟨c, _, hc, hF⟩ => hc ▸ hF,
            fun hF => ⟨check ∅ (ρ 1), check_mem h0M (hρ 1), rfl, hF⟩⟩
      have hF2 : Definable2 M.carrier (fun u s₂ => ForcesEq Pβ (restrict u β) p_dot (check ∅ s₂)) :=
        (DefinablePred.ex (DefinablePred.ex
          (((pureDelta0_isRestrict 1 2 0).toDefinablePred.spec hβM).reindex
              (fun | 0 => 1 | 1 => 2 | _ => 0) |>.and
            ((hCkDef.reindex (fun | 0 => 3 | _ => 0)).and
              (((hFEq2.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hpM).reindex
                (fun | 0 => 1 | _ => 0)))))).of_iff fun ρ hρ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
          exact ⟨fun ⟨w, _, c, _, hw, hc, hF⟩ => hw ▸ hc ▸ hF,
            fun hF => ⟨restrict (ρ 0) β, restrict_mem (hρ 0) hβM, check ∅ (ρ 1),
              check_mem h0M (hρ 1), rfl, rfl, hF⟩⟩
      exact TransitiveModel.sep_mem_of_definable
        ((DefinablePred.bex_const hTrans hDM (DefinablePred.bex_const hTrans Pα.P_mem
          ((Pα.delta0_le 1 0).toDefinable.and
            ((hF1.reindex (fun | 0 => 2 | _ => 1)).and
              (hF2.reindex (fun | 0 => 2 | _ => 0)))))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]) Pβ'.P_mem
    have hEDense : Pβ'.IsDenseBelow r' E := fun w hwP hwr' => by
      obtain ⟨u, huP, huw, s₁, hs₁D, s₂, hs₂P, hLe12, hU1, hU2⟩ := hU w hwP hwr'
      exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, s₁, hs₁D, s₂, hs₂P, hLe12,
        (uniformForcesEq_iff_forcesEq Pβ' (hTrans Pβ'.P_mem huP) hpnM
          (check_mem h0M (hTrans hDM hs₁D))).mp hU1,
        (uniformForcesEq_iff_forcesEq Pβ
          (hTrans Pβ.P_mem (csIterP_restrict_mem spec hβOrd hβM hβ'M huP)) hpM
          (check_mem h0M (hTrans Pα.P_mem hs₂P))).mp hU2⟩, huw⟩
    obtain ⟨u, huG', huE, _⟩ := hG'.meets_denseBelow hr'G' hEM hEDense
    obtain ⟨_, s₁, hs₁D, s₂, hs₂P, hLe12, hF1, hF2⟩ := ZFSet.mem_sep.mp huE
    let Gβ := { p | p ∈ Pβ.P ∧ p ∈ G' }
    have hGβ : IsGeneric Pβ Gβ := csIter_generic_restrict spec hβ hβ' hββ' hG'
    have huβGβ : restrict u β ∈ Gβ :=
      ⟨csIterP_restrict_mem spec hβOrd hβM hβ'M (hG'.subset huG'),
        hG'.upward huG' (csIterP_mono spec hβM hβ'M hββ'
          (csIterP_restrict_mem spec hβOrd hβM hβ'M (hG'.subset huG')))
          (csIter_le_restrict_self spec hβ hβ' hββ' (hG'.subset huG'))⟩
    have hs₁Eq : val G' p_next = s₁ :=
      ((truth_eq hG' hpnM (check_mem h0M (hTrans hDM hs₁D)) hpnName
        (isName_check Pβ'.one_mem_P s₁)).mpr ⟨u, huG', hF1⟩).trans
        (val_check (show (∅ : ZFSet.{u}) ∈ G' from hG'.one_mem) s₁)
    have hs₂Eq : val Gβ p_dot = s₂ :=
      ((truth_eq hGβ hpM (check_mem h0M (hTrans Pα.P_mem hs₂P)) hpName
        (isName_check Pβ.one_mem_P s₂)).mpr ⟨restrict u β, huβGβ, hF2⟩).trans
        (val_check (show (∅ : ZFSet.{u}) ∈ Gβ from hGβ.one_mem) s₂)
    dsimp only; rw [hs₁Eq, hs₂Eq]; exact ⟨hs₁D, hLe12⟩

/-- For a limit ordinal `α` and `β ∈ N ∩ α`, builds a weakly increasing `ω`-sequence `β_seq ∈ M`
in `N ∩ α` starting at `β` that is cofinal in `N ∩ α`. -/
private theorem csIter_limit_cofinal_seq {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N α β : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hEl : IsCountableElemSubmodel M N (heredCardLtIn M θ))
    (hαM : α ∈ M) (hαOrd : ZFSet.IsOrdinal α) (hαLim : ∀ γ ∈ α, insert γ γ ∈ α)
    (hβ : β ∈ α) (hβN : β ∈ N) :
    ∃ β_seq ∈ M, ZFSet.IsFunc ZFSet.omega.{u} (N ∩ α) β_seq ∧
      apply β_seq (zfNat.{u} 0) = β ∧
      (∀ m : ℕ, apply β_seq (zfNat.{u} m) ∈ apply β_seq (zfNat.{u} (m + 1))) ∧
      (∀ γ ∈ N, γ ∈ α → ∃ m : ℕ, γ ∈ apply β_seq (zfNat.{u} m)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let I := N ∩ α
  have hIM : I ∈ M := TransitiveModel.inter_mem hEl.1 hαM
  have hICnt : IsCountableIn M I :=
    isCountableIn_of_subset hIM hEl.1 (fun _ hx => (ZFSet.mem_inter.mp hx).1) hEl.2.1
  obtain ⟨e, heM, heSurj⟩ :=
    hasSurjectionIn_of_hasInjectionIn hIM hW (ZFSet.mem_inter.mpr ⟨hβN, hβ⟩) hICnt
  -- Step function `H(n, r) = if n = ∅ then β else insert (r(k) ∪ e(k)) (r(k) ∪ e(k))`!
  let H : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r =>
    ZFSet.sUnion (ZFSet.sep (fun y =>
      (n = ∅ ∧ y = β) ∨
      (∃ k ∈ n, n = insert k k ∧ ∃ a ∈ ran r, ZFSet.pair k a ∈ r ∧
        ∃ b ∈ ran e, ZFSet.pair k b ∈ e ∧ y = insert (a ∪ b) (a ∪ b))) α)
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (ρ 1 = ∅ ∧ ρ 0 = ρ 3) ∨
      (∃ k ∈ ρ 1, ρ 1 = insert k k ∧ ∃ a ∈ ran (ρ 2), ZFSet.pair k a ∈ ρ 2 ∧
        ∃ b ∈ ran (ρ 4), ZFSet.pair k b ∈ ρ 4 ∧ ρ 0 = insert (a ∪ b) (a ∪ b))) := by
    have hIsSucc : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 1 = insert (ρ 0) (ρ 0)) :=
      ((PureDelta0.ball 1 ((PureDelta0.eq 0 1).or (PureDelta0.mem 0 1))).and
        ((PureDelta0.mem 0 1).and (PureDelta0.ball 0 (PureDelta0.mem 0 2)))).of_iff fun _ => by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨h1, h2, h3⟩ => ZFSet.ext fun z => by
          rw [ZFSet.mem_insert_iff]; exact ⟨h1 z, fun hz => hz.elim (fun h => h ▸ h2) (h3 z)⟩,
          fun h => h ▸ ⟨fun z hz => ZFSet.mem_insert_iff.mp hz, ZFSet.mem_insert _ _,
            fun z hz => ZFSet.mem_insert_of_mem _ hz⟩⟩
    have hIsSuccUnion : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ 0 = insert (ρ 1 ∪ ρ 2) (ρ 1 ∪ ρ 2)) :=
      ((PureDelta0.ball 0 ((((PureDelta0.ball 0 ((PureDelta0.mem 0 3).or (PureDelta0.mem 0 4))).and
          ((PureDelta0.ball 2 (PureDelta0.mem 0 1)).and
            (PureDelta0.ball 3 (PureDelta0.mem 0 1)))).or
          ((PureDelta0.mem 0 2).or (PureDelta0.mem 0 3))))).and
        ((PureDelta0.bex 0 ((PureDelta0.ball 0 ((PureDelta0.mem 0 3).or (PureDelta0.mem 0 4))).and
          ((PureDelta0.ball 2 (PureDelta0.mem 0 1)).and
            (PureDelta0.ball 3 (PureDelta0.mem 0 1))))).and
        ((PureDelta0.ball 1 (PureDelta0.mem 0 1)).and
          (PureDelta0.ball 2 (PureDelta0.mem 0 1))))).of_iff fun ρ => by
        simp only [envCons_zero, envCons_succ]
        have hUn : ∀ x, ((∀ z ∈ x, z ∈ ρ 1 ∨ z ∈ ρ 2) ∧ (∀ z ∈ ρ 1, z ∈ x) ∧
            (∀ z ∈ ρ 2, z ∈ x)) ↔ x = ρ 1 ∪ ρ 2 := fun x =>
          ⟨fun ⟨h1, h2, h3⟩ => ZFSet.ext fun z => by
            rw [ZFSet.mem_union]; exact ⟨h1 z, fun hz => hz.elim (h2 z) (h3 z)⟩,
            fun h => h ▸ ⟨fun z hz => ZFSet.mem_union.mp hz,
              fun z hz => ZFSet.mem_union.mpr (Or.inl hz),
              fun z hz => ZFSet.mem_union.mpr (Or.inr hz)⟩⟩
        simp only [hUn]
        constructor
        · rintro ⟨h1, ⟨u, hu0, rfl⟩, h2, h3⟩
          ext z; rw [ZFSet.mem_insert_iff, ZFSet.mem_union]
          exact ⟨h1 z, fun hz => hz.elim (fun h => h ▸ hu0) (fun h => h.elim (h2 z) (h3 z))⟩
        · intro hEq; rw [hEq]
          exact ⟨fun z hz => by rw [ZFSet.mem_insert_iff, ZFSet.mem_union] at hz; exact hz,
            ⟨ρ 1 ∪ ρ 2, ZFSet.mem_insert _ _, rfl⟩,
            fun z hz => ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inl hz)),
            fun z hz => ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inr hz))⟩
    exact (((PureDelta0.ball 1 (PureDelta0.mem 0 0)).of_iff fun ρ => by
        simp only [envCons_zero]
        exact ⟨fun h => ZFSet.ext fun z => ⟨fun hz => (ZFSet.mem_irrefl z (h z hz)).elim,
          fun hz => (ZFSet.notMem_empty z hz).elim⟩,
          fun h z hz => (ZFSet.notMem_empty z (h ▸ hz)).elim⟩).and
        (PureDelta0.eq 0 3)).or
      (PureDelta0.bex 1 ((hIsSucc.reindex (fun | 0 => 0 | _ => 2)).and
        (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
          (PureDelta0.bex_ran 6 ((PureDelta0.pair_mem 2 0 7).and
            (hIsSuccUnion.reindex (fun | 0 => 3 | 1 => 1 | _ => 0))))))))
  let l := [β, e]
  have hl : ∀ z ∈ l, z ∈ M := fun z hz => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl <;> [exact hTrans hαM hβ; exact heM]
  obtain ⟨hSM, hSDef⟩ := sep_wfRec_mem_and_def hRaw hαM l hl
  have hHM : ∀ n ∈ M, ∀ r ∈ M, H n r ∈ M := fun n hn r hr => by
    have hEq := hSM n hn r hr
    simp only [l, envOfList, List.getD_cons_zero, List.getD_cons_succ, envCons_zero,
      envCons_succ] at hEq
    exact TransitiveModel.sUnion_mem hEq
  have hHDef : Definable3 M (fun n r z => z = H n r) :=
    (DefinablePred.ex ((hSDef.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).and
      (PureDelta0.isSUnion 0 3).toDefinablePred)).of_iff fun ρ hρ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, H, l, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
      exact ⟨fun ⟨s, _, hs, hz⟩ => by rw [hz, hs], fun hz => ⟨_, hSM _ (hρ 0) _ (hρ 1), rfl, hz⟩⟩
  let β_seq := wfRecGraph H ZFSet.omega.{u}
  have hSeqM : β_seq ∈ M := wfRecGraph_mem hHM hHDef hW
  have hStage : ∀ m : ℕ, wfRec H (zfNat.{u} m) ∈ I ∧
      (m = 0 → wfRec H (zfNat.{u} 0) = β) ∧
      (∀ j : ℕ, m = j + 1 → wfRec H (zfNat.{u} (j + 1)) =
        insert (wfRec H (zfNat.{u} j) ∪ apply e (zfNat.{u} j))
          (wfRec H (zfNat.{u} j) ∪ apply e (zfNat.{u} j))) := by
    intro m; induction m with
    | zero =>
      have h0 : wfRec H (zfNat.{u} 0) = β := by
        rw [wfRec_eq]; change ZFSet.sUnion (ZFSet.sep _ α) = β
        have hEq : ZFSet.sep (fun y =>
            (zfNat.{u} 0 = ∅ ∧ y = β) ∨
            (∃ k ∈ zfNat.{u} 0, zfNat.{u} 0 = insert k k ∧
              ∃ a ∈ ran (wfRecGraph H (zfNat.{u} 0)), ZFSet.pair k a ∈ wfRecGraph H (zfNat.{u} 0) ∧
              ∃ b ∈ ran e, ZFSet.pair k b ∈ e ∧ y = insert (a ∪ b) (a ∪ b))) α = {β} := by
          ext y; simp only [ZFSet.mem_sep, ZFSet.mem_singleton, zfNat]
          exact ⟨fun ⟨_, h⟩ => h.elim (fun h1 => h1.2)
              (fun ⟨k, hk, _⟩ => (ZFSet.notMem_empty k hk).elim),
            fun h => ⟨h ▸ hβ, Or.inl ⟨trivial, h⟩⟩⟩
        rw [hEq, ZFSet.sUnion_singleton]
      exact ⟨h0.symm ▸ ZFSet.mem_inter.mpr ⟨hβN, hβ⟩, fun _ => h0, fun _ h => by omega⟩
    | succ j ih =>
      obtain ⟨hjI, _, _⟩ := ih
      obtain ⟨hjN, hjα⟩ := ZFSet.mem_inter.mp hjI
      have hejI : apply e (zfNat.{u} j) ∈ I := apply_mem_codomain heSurj.1 (zfNat_mem_omega j)
      obtain ⟨hejN, hejα⟩ := ZFSet.mem_inter.mp hejI
      have hUnα : wfRec H (zfNat.{u} j) ∪ apply e (zfNat.{u} j) ∈ α :=
        union_mem_of_isOrdinal hαOrd hjα hejα
      have hNextα : insert (wfRec H (zfNat.{u} j) ∪ apply e (zfNat.{u} j))
          (wfRec H (zfNat.{u} j) ∪ apply e (zfNat.{u} j)) ∈ α := hαLim _ hUnα
      have hUnN : wfRec H (zfNat.{u} j) ∪ apply e (zfNat.{u} j) ∈ N :=
        elemSubmodel_union_mem hθM hθReg hWθ hEl.2.2 hjN hejN
      have hNextN : insert (wfRec H (zfNat.{u} j) ∪ apply e (zfNat.{u} j))
          (wfRec H (zfNat.{u} j) ∪ apply e (zfNat.{u} j)) ∈ N :=
        elemSubmodel_insert_mem hθM hθReg hWθ hEl.2.2 hUnN hUnN
      have hEqS : wfRec H (zfNat.{u} (j + 1)) =
          insert (wfRec H (zfNat.{u} j) ∪ apply e (zfNat.{u} j))
            (wfRec H (zfNat.{u} j) ∪ apply e (zfNat.{u} j)) := by
        rw [wfRec_eq]; change ZFSet.sUnion (ZFSet.sep _ α) = _
        have hne0 : zfNat.{u} (j + 1) ≠ ∅ := fun h =>
          ZFSet.notMem_empty (zfNat j) (h ▸ ZFSet.mem_insert _ _)
        have hPairR : ZFSet.pair (zfNat.{u} j) (wfRec H (zfNat.{u} j)) ∈
            wfRecGraph H (zfNat.{u} (j + 1)) :=
          mem_wfRecGraph.mpr ⟨zfNat.{u} j, ZFSet.mem_insert _ _, rfl⟩
        have hPairE : ZFSet.pair (zfNat.{u} j) (apply e (zfNat.{u} j)) ∈ e :=
          pair_apply_mem (isFunction_of_isFunc heSurj.1)
            ((dom_eq_of_isFunc heSurj.1).symm ▸ zfNat_mem_omega j)
        have hSep : ZFSet.sep (fun y =>
            (zfNat.{u} (j + 1) = ∅ ∧ y = β) ∨
            (∃ k ∈ zfNat.{u} (j + 1), zfNat.{u} (j + 1) = insert k k ∧
              ∃ a ∈ ran (wfRecGraph H (zfNat.{u} (j + 1))),
                ZFSet.pair k a ∈ wfRecGraph H (zfNat.{u} (j + 1)) ∧
              ∃ b ∈ ran e, ZFSet.pair k b ∈ e ∧ y = insert (a ∪ b) (a ∪ b))) α =
            {insert (wfRec H (zfNat.{u} j) ∪ apply e (zfNat.{u} j))
              (wfRec H (zfNat.{u} j) ∪ apply e (zfNat.{u} j))} := by
          ext y; simp only [ZFSet.mem_sep, ZFSet.mem_singleton]
          constructor
          · rintro ⟨_, ⟨h0, _⟩ | ⟨k, hk, hkeq, a, _, hka, b, _, hkb, rfl⟩⟩
            · exact (hne0 h0).elim
            · obtain ⟨i, rfl⟩ := mem_omega_iff.mp
                (isOrdinal_omega.isTransitive.mem_trans hk (zfNat_mem_omega (j + 1)))
              have hij : i = j := Nat.succ.inj (zfNat_injective hkeq.symm)
              subst hij
              have haEq : a = wfRec H (zfNat.{u} i) := by
                obtain ⟨k', _, hPairEq⟩ := mem_wfRecGraph.mp hka
                obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hPairEq; rfl
              have hbEq : b = apply e (zfNat.{u} i) :=
                apply_eq_of_mem (isFunction_of_isFunc heSurj.1) hkb |>.symm
              rw [haEq, hbEq]
          · rintro rfl
            exact ⟨hNextα, Or.inr ⟨zfNat j, ZFSet.mem_insert _ _, rfl, _,
              mem_ran.mpr ⟨_, hPairR⟩, hPairR, _, mem_ran.mpr ⟨_, hPairE⟩, hPairE, rfl⟩⟩
        rw [hSep, ZFSet.sUnion_singleton]
      exact ⟨hEqS.symm ▸ ZFSet.mem_inter.mpr ⟨hNextN, hNextα⟩, fun h => by omega,
        fun j' h => by obtain rfl : j' = j := (Nat.succ.inj h).symm; exact hEqS⟩
  have hSeqFunc : ZFSet.IsFunc ZFSet.omega.{u} I β_seq := by
    refine ⟨fun z hz => ?_, fun n hn => ?_⟩
    · obtain ⟨n, hn, rfl⟩ := mem_wfRecGraph.mp hz
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      exact ZFSet.pair_mem_prod.mpr ⟨hn, (hStage m).1⟩
    · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      refine ⟨wfRec H (zfNat.{u} m), mem_wfRecGraph.mpr ⟨zfNat m, hn, rfl⟩, fun y hy => ?_⟩
      obtain ⟨n', _, hEq⟩ := mem_wfRecGraph.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; rfl
  have hSeqApp : ∀ m : ℕ, apply β_seq (zfNat.{u} m) = wfRec H (zfNat.{u} m) := fun m =>
    apply_eq_of_mem (isFunction_of_isFunc hSeqFunc)
      (mem_wfRecGraph.mpr ⟨zfNat m, zfNat_mem_omega m, rfl⟩)
  refine ⟨β_seq, hSeqM, hSeqFunc, (hSeqApp 0).trans ((hStage 0).2.1 rfl), fun m => ?_,
    fun γ hγN hγα => ?_⟩
  · rw [hSeqApp m, hSeqApp (m + 1), (hStage (m + 1)).2.2 m rfl]
    have hUnSub : wfRec H (zfNat.{u} m) ⊆ wfRec H (zfNat.{u} m) ∪ apply e (zfNat.{u} m) :=
      fun z hz => ZFSet.mem_union.mpr (Or.inl hz)
    have hOrd1 := hαOrd.mem (ZFSet.mem_inter.mp (hStage m).1).2
    have hOrd2 := isOrdinal_union hOrd1 (hαOrd.mem (ZFSet.mem_inter.mp
      (apply_mem_codomain heSurj.1 (zfNat_mem_omega m))).2)
    rcases ZFSet.IsOrdinal.mem_trichotomous hOrd1 hOrd2 with hLt | hEq | hGt
    · exact ZFSet.mem_insert_of_mem _ hLt
    · exact hEq ▸ ZFSet.mem_insert _ _
    · exact (ZFSet.mem_irrefl _ (hUnSub hGt)).elim
  · obtain ⟨n, hnW, hnγ⟩ := heSurj.2 γ (ZFSet.mem_inter.mpr ⟨hγN, hγα⟩)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
    have hAppE : apply e (zfNat.{u} m) = γ := apply_eq_of_mem (isFunction_of_isFunc heSurj.1) hnγ
    refine ⟨m + 1, ?_⟩
    rw [hSeqApp (m + 1), (hStage (m + 1)).2.2 m rfl, hAppE]
    have hOrd1 := hαOrd.mem hγα
    have hOrd2 := isOrdinal_union (hαOrd.mem (ZFSet.mem_inter.mp (hStage m).1).2) hOrd1
    rcases ZFSet.IsOrdinal.mem_trichotomous hOrd1 hOrd2 with hLt | hEq | hGt
    · exact ZFSet.mem_insert_of_mem _ hLt
    · exact hEq ▸ ZFSet.mem_insert _ _
    · exact (ZFSet.mem_irrefl _ (ZFSet.mem_union.mpr (Or.inr hGt))).elim

/-- Internal step relation for the `ω`-recursion inside `M` in the limit case of Shelah's
Fundamental Properness Preservation Theorem. -/
private def CSIterLimitStep (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    (α N β_seq D_seq k st st' : ZFSet.{u}) : Prop :=
  ∃ r p r' p', st = ZFSet.pair r p ∧ st' = ZFSet.pair r' p' ∧
  ∃ β₀ ∈ α, ZFSet.pair k β₀ ∈ β_seq ∧
  ∃ β₁ ∈ α, ZFSet.pair (insert k k) β₁ ∈ β_seq ∧
  ∃ D ∈ N, ZFSet.pair k D ∈ D_seq ∧
  ∃ pr₀ ∈ ran (csIterGraph M spec), ZFSet.pair β₀ pr₀ ∈ csIterGraph M spec ∧
  ∃ P₀ le₀, pr₀ = ZFSet.pair P₀ le₀ ∧
  ∃ pr₁ ∈ ran (csIterGraph M spec), ZFSet.pair β₁ pr₁ ∈ csIterGraph M spec ∧
  ∃ P₁ le₁, pr₁ = ZFSet.pair P₁ le₁ ∧
  r' ∈ P₁ ∧ restrict r' β₀ = r ∧ p' ∈ N ∧ IsName P₁ p' ∧
  -- (1) `(N, P₁)`-generic:
  (∀ E ∈ N, (E ⊆ P₁ ∧ ∀ x ∈ P₁, ∃ y ∈ E, ZFSet.pair y x ∈ le₁) →
    ∀ w ∈ P₁, ZFSet.pair w r' ∈ le₁ →
      ∃ a ∈ E, a ∈ N ∧ ∃ v ∈ P₁, ZFSet.pair v w ∈ le₁ ∧ ZFSet.pair v a ∈ le₁) ∧
  -- (2) `CSIterForcesMemP` (uniform):
  (∀ w ∈ P₁, ZFSet.pair w r' ∈ le₁ →
    ∃ u ∈ P₁, ZFSet.pair u w ∈ le₁ ∧ ∃ s ∈ csIterP M spec α,
      ZFSet.pair u (restrict s β₁) ∈ le₁ ∧
      UniformForcesEq M.carrier P₁ le₁ u p' (check ∅ s)) ∧
  -- (3) `CSIterCoordLe` for `β₀ → β₁` (uniform):
  (∀ s ∈ csIterP M spec α, ∀ w ∈ P₀, ZFSet.pair w r ∈ le₀ →
    UniformForcesEq M.carrier P₀ le₀ w p (check ∅ s) →
    ∀ γ ∈ β₁, γ ∉ β₀ → ∀ vs ∈ ran s, ZFSet.pair γ vs ∈ s →
      ∃ vr ∈ ran r', ZFSet.pair γ vr ∈ r' ∧
        ∃ prγ ∈ ran (csIterGraph M spec), ZFSet.pair γ prγ ∈ csIterGraph M spec ∧
        ∃ Pγ leγ, prγ = ZFSet.pair Pγ leγ ∧
        ∃ Qle ∈ M.carrier, Qle = spec.stageQle γ Pγ leγ ∧
        ∀ u ∈ Pγ, ZFSet.pair u (restrict r' γ) ∈ leγ →
          ZFSet.pair (restrict u β₀) w ∈ le₀ →
          UniformForcesMem M.carrier Pγ leγ u (opairName ∅ vr vs) Qle) ∧
  -- (4) `CSIterForcesDenseLe` for `β₀ → β₁` (uniform):
  (∀ w ∈ P₁, ZFSet.pair w r' ∈ le₁ →
    ∃ u ∈ P₁, ZFSet.pair u w ∈ le₁ ∧ ∃ s₁ ∈ D, ∃ s₂ ∈ csIterP M spec α,
      ZFSet.pair s₁ s₂ ∈ csIterLe M spec α ∧
      UniformForcesEq M.carrier P₁ le₁ u p' (check ∅ s₁) ∧
      UniformForcesEq M.carrier P₀ le₀ (restrict u β₀) p (check ∅ s₂))

private theorem definable_ufeq_check {M : Set ZFSet.{u}} [TransitiveModel M] :
    DefinablePred M (fun ρ => UniformForcesEq M (ρ 0) (ρ 1) (ρ 2) (ρ 3) (check ∅ (ρ 4))) := by
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hCk0 := definable2_check (M := M) h0M
  have hUFEq := definable5_uniformForcesEq (M := M)
  exact (DefinablePred.ex ((hCk0.reindex (fun | 0 => 5 | _ => 0)).and
    (hUFEq.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | _ => 0)))).of_iff fun ρ hρ => by
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact ⟨fun ⟨c, _, hc, hF⟩ => hc ▸ hF, fun hF => ⟨check ∅ (ρ 4), check_mem h0M (hρ 4), rfl, hF⟩⟩

private theorem definable_le_restrict {M : Set ZFSet.{u}} [TransitiveModel M] :
    DefinablePred M (fun ρ => ZFSet.pair (ρ 0) (restrict (ρ 1) (ρ 2)) ∈ ρ 3) :=
  (DefinablePred.ex ((pureDelta0_isRestrict 0 2 3).toDefinablePred.and
    (PureDelta0.pair_mem 1 0 4).toDefinablePred)).of_iff fun ρ hρ => by
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun ⟨r, _, hr, hLe⟩ => hr ▸ hLe,
      fun hLe => ⟨restrict (ρ 1) (ρ 2), restrict_mem (hρ 1) (hρ 2), rfl, hLe⟩⟩

private theorem definable_csIterStep_c1 {M : Set ZFSet.{u}} [TransitiveModel M]
    {N : ZFSet.{u}} (hNM : N ∈ M) :
    DefinablePred M (fun ρ =>
      ∀ E ∈ N, (E ⊆ ρ 0 ∧ ∀ x ∈ ρ 0, ∃ y ∈ E, ZFSet.pair y x ∈ ρ 1) →
        ∀ w ∈ ρ 0, ZFSet.pair w (ρ 2) ∈ ρ 1 →
          ∃ a ∈ E, a ∈ N ∧ ∃ v ∈ ρ 0, ZFSet.pair v w ∈ ρ 1 ∧ ZFSet.pair v a ∈ ρ 1) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNG := pureDelta0_isNGeneric.toDefinablePred (M := M)
  have hS := ((hNG.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | _ => 3)).spec hNM)
  -- `hS` is `ρ 2 ∈ ρ 0 ∧ (the exact ∀ E ∈ N ... clause)`. Drop the `ρ 2 ∈ ρ 0` conjunct directly:
  have hSub := DefinablePred.ball_const hTrans hNM
    (((PureDelta0.ball 0 (PureDelta0.mem 0 2)).and
      (PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 4)))).toDefinablePred.imp
      (DefinablePred.ball hTrans 1 ((PureDelta0.pair_mem 0 4 3).toDefinablePred.imp
        (DefinablePred.bex hTrans 1 (((DefinablePred.mem TransitiveModel.nonempty 1 0).spec hNM).and
          (DefinablePred.bex hTrans 3 ((PureDelta0.pair_mem 0 2 5).and
            (PureDelta0.pair_mem 0 1 5)).toDefinablePred))))))
  exact hSub.of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]; rfl

private theorem definable_csIterStep_c2 {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α : ZFSet.{u}} (hαM : α ∈ M.carrier) :
    DefinablePred M.carrier (fun ρ =>
      ∀ w ∈ ρ 0, ZFSet.pair w (ρ 3) ∈ ρ 1 →
        ∃ u ∈ ρ 0, ZFSet.pair u w ∈ ρ 1 ∧ ∃ s ∈ csIterP M spec α,
          ZFSet.pair u (restrict s (ρ 2)) ∈ ρ 1 ∧
          UniformForcesEq M.carrier (ρ 0) (ρ 1) u (ρ 4) (check ∅ s)) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hPαM := csIterP_mem spec hαM
  -- `0=P₁, 1=le₁, 2=β₁, 3=r', 4=p'`
  -- `ball 0 (w)`: `0=w, 1=P₁, 2=le₁, 3=β₁, 4=r', 5=p'`
  -- `bex 1 (u)`: `0=u, 1=w, 2=P₁, 3=le₁, 4=β₁, 5=r', 6=p'`
  -- `bex_const Pα (s)`: `0=s, 1=u, 2=w, 3=P₁, 4=le₁, 5=β₁, 6=r', 7=p'`
  exact (DefinablePred.ball hTrans 0 ((PureDelta0.pair_mem 0 4 2).toDefinablePred.imp
    (DefinablePred.bex hTrans 1 ((PureDelta0.pair_mem 0 1 3).toDefinablePred.and
      (DefinablePred.bex_const hTrans hPαM
        ((definable_le_restrict.reindex (fun | 0 => 1 | 1 => 0 | 2 => 5 | _ => 4)).and
          (definable_ufeq_check.reindex
            (fun | 0 => 3 | 1 => 4 | 2 => 1 | 3 => 7 | _ => 0)))))))).of_iff
    fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]

private theorem definable_csIterStep_c3 {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α : ZFSet.{u}} (hαM : α ∈ M.carrier) :
    DefinablePred M.carrier (fun ρ =>
      ∀ s ∈ csIterP M spec α, ∀ w ∈ ρ 0, ZFSet.pair w (ρ 4) ∈ ρ 1 →
        UniformForcesEq M.carrier (ρ 0) (ρ 1) w (ρ 5) (check ∅ s) →
        ∀ γ ∈ ρ 3, γ ∉ ρ 2 → ∀ vs ∈ ran s, ZFSet.pair γ vs ∈ s →
          ∃ vr ∈ ran (ρ 6), ZFSet.pair γ vr ∈ ρ 6 ∧
            ∃ prγ ∈ ran (csIterGraph M spec), ZFSet.pair γ prγ ∈ csIterGraph M spec ∧
            ∃ Pγ leγ, prγ = ZFSet.pair Pγ leγ ∧
            ∃ Qle ∈ M.carrier, Qle = spec.stageQle γ Pγ leγ ∧
            ∀ u ∈ Pγ, ZFSet.pair u (restrict (ρ 6) γ) ∈ leγ →
              ZFSet.pair (restrict u (ρ 2)) w ∈ ρ 1 →
              UniformForcesMem M.carrier Pγ leγ u (opairName ∅ vr vs) Qle) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have hPαM := csIterP_mem spec hαM
  have hGM := csIterGraph_mem spec
  have hOp0 := definable3_opairName (M := M.carrier) h0M
  have hUFMem := definable5_uniformForcesMem (M := M.carrier)
  -- `0=Pγ, 1=leγ, 2=u, 3=vr, 4=vs, 5=Qle`: `UniformForcesMem M Pγ leγ u (opairName ∅ vr vs) Qle`
  have hUFMOp : DefinablePred M.carrier (fun ρ =>
      UniformForcesMem M.carrier (ρ 0) (ρ 1) (ρ 2) (opairName ∅ (ρ 3) (ρ 4)) (ρ 5)) :=
    (DefinablePred.ex ((hOp0.reindex (fun | 0 => 4 | 1 => 5 | _ => 0)).and
      (hUFMem.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 0 | _ => 6)))).of_iff fun ρ hρ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact ⟨fun ⟨op, _, hop, hF⟩ => hop ▸ hF,
        fun hF => ⟨opairName ∅ (ρ 3) (ρ 4), opairName_mem h0M (hρ 3) (hρ 4), rfl, hF⟩⟩
  have hRestrLe : DefinablePred M.carrier
      (fun ρ => ZFSet.pair (restrict (ρ 0) (ρ 1)) (ρ 2) ∈ ρ 3) :=
    (DefinablePred.ex ((pureDelta0_isRestrict 0 1 2).toDefinablePred.and
      (PureDelta0.pair_mem 0 3 4).toDefinablePred)).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨r, _, hr, hLe⟩ => hr ▸ hLe,
        fun hLe => ⟨restrict (ρ 0) (ρ 1), restrict_mem (hρ 0) (hρ 1), rfl, hLe⟩⟩
  -- `0=Qle, 1=leγ, 2=Pγ, 3=prγ, 4=vr, 5=vs, 6=γ, 7=w, 8=s, 9=P₀, ..., 15=r'`
  have hInner : DefinablePred M.carrier (fun ρ =>
      ρ 0 = spec.stageQle (ρ 6) (ρ 2) (ρ 1) ∧
      ∀ u ∈ ρ 2, ZFSet.pair u (restrict (ρ 15) (ρ 6)) ∈ ρ 1 →
        ZFSet.pair (restrict u (ρ 11)) (ρ 7) ∈ ρ 10 →
        UniformForcesMem M.carrier (ρ 2) (ρ 1) u (opairName ∅ (ρ 4) (ρ 5)) (ρ 0)) :=
    ((spec.stageQle_def.reindex (fun | 0 => 6 | 1 => 2 | 2 => 1 | _ => 0)).and
      (DefinablePred.ball hTrans 2
        ((definable_le_restrict.reindex (fun | 0 => 0 | 1 => 16 | 2 => 7 | _ => 2)).imp
          ((hRestrLe.reindex (fun | 0 => 0 | 1 => 12 | 2 => 8 | _ => 11)).imp
            (hUFMOp.reindex (fun | 0 => 3 | 1 => 2 | 2 => 0 | 3 => 5 | 4 => 6 | _ => 1)))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  -- Outer quantifiers from `0=P₀, 1=le₀, 2=β₀, 3=β₁, 4=r, 5=p, 6=r'`:
  -- `ball_const Pα (s)` -> `ball 1 (w)` -> `ball 5 (γ)` -> `ball_ran 2 (vs)` ->
  -- `bex_ran 10 (vr)` -> `bex_ran_const G (prγ)` -> `bex_pair_ 0 (Pγ, leγ)` -> `ex (Qle)`
  have hGraphMem : DefinablePred M.carrier (fun ρ =>
      ∃ prγ ∈ ran (csIterGraph M spec), ZFSet.pair (ρ 2) prγ ∈ csIterGraph M spec ∧
        ∃ Pγ leγ, prγ = ZFSet.pair Pγ leγ ∧
        ∃ Qle ∈ M.carrier, Qle = spec.stageQle (ρ 2) Pγ leγ ∧
          ∀ u ∈ Pγ, ZFSet.pair u (restrict (ρ 11) (ρ 2)) ∈ leγ →
            ZFSet.pair (restrict u (ρ 7)) (ρ 3) ∈ ρ 6 →
            UniformForcesMem M.carrier Pγ leγ u (opairName ∅ (ρ 0) (ρ 1)) Qle) := by
    have hRanG : ran (csIterGraph M spec) ∈ M.carrier := ran_mem hGM
    exact (DefinablePred.bex_const hTrans hRanG
      (((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hGM 3 0).toDefinable).and
        (DefinablePred.bex_pair_ 0 (DefinablePred.ex hInner)))).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]
  exact (DefinablePred.ball_const hTrans hPαM (DefinablePred.ball hTrans 1
    ((PureDelta0.pair_mem 0 6 3).toDefinablePred.imp
      ((definable_ufeq_check.reindex (fun | 0 => 2 | 1 => 3 | 2 => 0 | 3 => 7 | _ => 1)).imp
        (DefinablePred.ball hTrans 5 ((PureDelta0.mem 0 5).toDefinablePred.not.imp
          (DefinablePred.ball_ran_ 2 ((PureDelta0.pair_mem 1 0 3).toDefinablePred.imp
            (DefinablePred.bex_ran_ 10
              ((PureDelta0.pair_mem 2 0 11).toDefinablePred.and hGraphMem)))))))))).of_iff
    fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]

private theorem definable_csIterStep_c4 {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α : ZFSet.{u}} (hαM : α ∈ M.carrier) :
    DefinablePred M.carrier (fun ρ =>
      ∀ w ∈ ρ 3, ZFSet.pair w (ρ 6) ∈ ρ 4 →
        ∃ u ∈ ρ 3, ZFSet.pair u w ∈ ρ 4 ∧ ∃ s₁ ∈ ρ 5, ∃ s₂ ∈ csIterP M spec α,
          ZFSet.pair s₁ s₂ ∈ csIterLe M spec α ∧
          UniformForcesEq M.carrier (ρ 3) (ρ 4) u (ρ 8) (check ∅ s₁) ∧
          UniformForcesEq M.carrier (ρ 0) (ρ 1) (restrict u (ρ 2)) (ρ 7) (check ∅ s₂)) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hPαM := csIterP_mem spec hαM; have hLeαM := csIterLe_mem spec hαM
  -- `0=P₀, 1=le₀, 2=β₀, 3=u, 4=p, 5=s₂`: `UFEq M P₀ le₀ (restrict u β₀) p (check ∅ s₂)`
  have hUF_R : DefinablePred M.carrier (fun ρ =>
      UniformForcesEq M.carrier (ρ 0) (ρ 1) (restrict (ρ 3) (ρ 2)) (ρ 4) (check ∅ (ρ 5))) :=
    (DefinablePred.ex ((pureDelta0_isRestrict 0 4 3).toDefinablePred.and
      (definable_ufeq_check.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | 3 => 5 | _ => 6)))).of_iff
      fun ρ hρ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact ⟨fun ⟨u₀, _, hu₀, hF⟩ => hu₀ ▸ hF,
          fun hF => ⟨restrict (ρ 3) (ρ 2), restrict_mem (hρ 3) (hρ 2), rfl, hF⟩⟩
  -- `0=P₀, 1=le₀, 2=β₀, 3=P₁, 4=le₁, 5=D, 6=r', 7=p, 8=p'`
  -- `ball 3 (w)`: `0=w, 1=P₀, 2=le₀, 3=β₀, 4=P₁, 5=le₁, 6=D, 7=r', 8=p, 9=p'`
  -- `bex 4 (u)`: `0=u, 1=w, 2=P₀, 3=le₀, 4=β₀, 5=P₁, 6=le₁, 7=D, 8=r', 9=p, 10=p'`
  -- `bex 7 (s₁)`: `0=s₁, 1=u, 2=w, 3=P₀, 4=le₀, 5=β₀, 6=P₁, 7=le₁, 8=D, 9=r', 10=p, 11=p'`
  -- `bex_const Pα (s₂)`: `0=s₂, 1=s₁, 2=u, 3=w, 4=P₀, ..., 12=p'`
  exact (DefinablePred.ball hTrans 3 ((PureDelta0.pair_mem 0 7 5).toDefinablePred.imp
    (DefinablePred.bex hTrans 4 ((PureDelta0.pair_mem 0 1 6).toDefinablePred.and
      (DefinablePred.bex hTrans 7 (DefinablePred.bex_const hTrans hPαM
        (((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hLeαM 1 0).toDefinable).and
          ((definable_ufeq_check.reindex (fun | 0 => 7 | 1 => 8 | 2 => 2 | 3 => 12 | _ => 1)).and
            (hUF_R.reindex
              (fun | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 2 | 4 => 11 | _ => 0)))))))))).of_iff
    fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]

private theorem definable3_csIterLimitStep {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α N β_seq D_seq : ZFSet.{u}} (hαM : α ∈ M.carrier) (hNM : N ∈ M.carrier)
    (hβsM : β_seq ∈ M.carrier) (hDsM : D_seq ∈ M.carrier) :
    Definable3 M.carrier (CSIterLimitStep M spec α N β_seq D_seq) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hGM := csIterGraph_mem spec
  have hRanGM : ran (csIterGraph M spec) ∈ M.carrier := ran_mem hGM
  -- Inner level: `0=le₁, 1=P₁, 2=pr₁, 3=le₀, 4=P₀, 5=pr₀, 6=D, 7=β₁, 8=β₀, 9=p', 10=r', 11=p, 12=r`
  have hBody : DefinablePred M.carrier (fun ρ =>
      ρ 10 ∈ ρ 1 ∧ restrict (ρ 10) (ρ 8) = ρ 12 ∧ ρ 9 ∈ N ∧ IsName (ρ 1) (ρ 9) ∧
      (∀ E ∈ N, (E ⊆ ρ 1 ∧ ∀ x ∈ ρ 1, ∃ y ∈ E, ZFSet.pair y x ∈ ρ 0) →
        ∀ w ∈ ρ 1, ZFSet.pair w (ρ 10) ∈ ρ 0 →
          ∃ a ∈ E, a ∈ N ∧ ∃ v ∈ ρ 1, ZFSet.pair v w ∈ ρ 0 ∧ ZFSet.pair v a ∈ ρ 0) ∧
      (∀ w ∈ ρ 1, ZFSet.pair w (ρ 10) ∈ ρ 0 →
        ∃ u ∈ ρ 1, ZFSet.pair u w ∈ ρ 0 ∧ ∃ s ∈ csIterP M spec α,
          ZFSet.pair u (restrict s (ρ 7)) ∈ ρ 0 ∧
          UniformForcesEq M.carrier (ρ 1) (ρ 0) u (ρ 9) (check ∅ s)) ∧
      (∀ s ∈ csIterP M spec α, ∀ w ∈ ρ 4, ZFSet.pair w (ρ 12) ∈ ρ 3 →
        UniformForcesEq M.carrier (ρ 4) (ρ 3) w (ρ 11) (check ∅ s) →
        ∀ γ ∈ ρ 7, γ ∉ ρ 8 → ∀ vs ∈ ran s, ZFSet.pair γ vs ∈ s →
          ∃ vr ∈ ran (ρ 10), ZFSet.pair γ vr ∈ ρ 10 ∧
            ∃ prγ ∈ ran (csIterGraph M spec), ZFSet.pair γ prγ ∈ csIterGraph M spec ∧
            ∃ Pγ leγ, prγ = ZFSet.pair Pγ leγ ∧
            ∃ Qle ∈ M.carrier, Qle = spec.stageQle γ Pγ leγ ∧
            ∀ u ∈ Pγ, ZFSet.pair u (restrict (ρ 10) γ) ∈ leγ →
              ZFSet.pair (restrict u (ρ 8)) w ∈ ρ 3 →
              UniformForcesMem M.carrier Pγ leγ u (opairName ∅ vr vs) Qle) ∧
      (∀ w ∈ ρ 1, ZFSet.pair w (ρ 10) ∈ ρ 0 →
        ∃ u ∈ ρ 1, ZFSet.pair u w ∈ ρ 0 ∧ ∃ s₁ ∈ ρ 6, ∃ s₂ ∈ csIterP M spec α,
          ZFSet.pair s₁ s₂ ∈ csIterLe M spec α ∧
          UniformForcesEq M.carrier (ρ 1) (ρ 0) u (ρ 9) (check ∅ s₁) ∧
          UniformForcesEq M.carrier (ρ 4) (ρ 3) (restrict u (ρ 8)) (ρ 11) (check ∅ s₂))) :=
    ((PureDelta0.mem 10 1).toDefinablePred.and
      ((pureDelta0_isRestrict 12 10 8).toDefinablePred.and
        (((DefinablePred.mem TransitiveModel.nonempty 10 0).spec hNM).and
          ((definable2_isName.reindex (fun | 0 => 1 | _ => 9)).and
            ((definable_csIterStep_c1 hNM |>.reindex (fun | 0 => 1 | 1 => 0 | _ => 10)).and
              ((definable_csIterStep_c2 spec hαM |>.reindex
                  (fun | 0 => 1 | 1 => 0 | 2 => 7 | 3 => 10 | _ => 9)).and
                ((definable_csIterStep_c3 spec hαM |>.reindex
                    (fun | 0 => 4 | 1 => 3 | 2 => 8 | 3 => 7 | 4 => 12 | 5 => 11 | _ => 10)).and
                  (definable_csIterStep_c4 spec hαM |>.reindex
                    (fun | 0 => 4 | 1 => 3 | 2 => 8 | 3 => 1 | 4 => 0 | 5 => 6 | 6 => 10
                         | 7 => 11 | _ => 9)))))))))
      |>.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, eq_comm]
  have hInsPair : DefinablePred M.carrier
      (fun ρ => ZFSet.pair (insert (ρ 1) (ρ 1)) (ρ 0) ∈ β_seq) := by
    have hIsSucc : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 0 = insert (ρ 1) (ρ 1)) :=
      ((PureDelta0.ball 0 ((PureDelta0.eq 0 2).or (PureDelta0.mem 0 2))).and
        ((PureDelta0.mem 1 0).and (PureDelta0.ball 1 (PureDelta0.mem 0 1)))).of_iff fun _ => by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨h1, h2, h3⟩ => ZFSet.ext fun z => by
          rw [ZFSet.mem_insert_iff]; exact ⟨h1 z, fun hz => hz.elim (fun h => h ▸ h2) (h3 z)⟩,
          fun h => h ▸ ⟨fun z hz => ZFSet.mem_insert_iff.mp hz, ZFSet.mem_insert _ _,
            fun z hz => ZFSet.mem_insert_of_mem _ hz⟩⟩
    exact (DefinablePred.ex ((hIsSucc.reindex (fun | 0 => 0 | _ => 2)).toDefinablePred.and
      (Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hβsM 0 1).toDefinable)).of_iff
      fun ρ hρ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact ⟨fun ⟨k', _, hk', hp⟩ => hk' ▸ hp,
          fun hp => ⟨insert (ρ 1) (ρ 1), TransitiveModel.insert_mem (hρ 1) (hρ 1), rfl, hp⟩⟩
  -- Unpack outer quantifiers from `0=k, 1=st, 2=st'`:
  -- `bex_pair_ 1` (`0=p, 1=r, 2=k, 3=st, 4=st'`)
  -- `bex_pair_ 4` (`0=p', 1=r', 2=p, 3=r, 4=k, 5=st, 6=st'`)
  -- `bex_const α (β₀)` (`0=β₀, 1=p', 2=r', 3=p, 4=r, 5=k, 6=st, 7=st'`)
  -- `bex_const α (β₁)` (`0=β₁, 1=β₀, 2=p', 3=r', 4=p, 5=r, 6=k, 7=st, 8=st'`)
  -- `bex_const N (D)` (`0=D, 1=β₁, 2=β₀, 3=p', 4=r', 5=p, 6=r, 7=k, 8=st, 9=st'`)
  -- `bex_const ranG (pr₀)` -> `bex_pair_ 0` -> `bex_const ranG (pr₁)` -> `bex_pair_ 0` -> `hBody`
  exact (DefinablePred.bex_pair_ 1 (DefinablePred.bex_pair_ 4
    (DefinablePred.bex_const hTrans hαM
      (((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hβsM 5 0).toDefinable).and
        (DefinablePred.bex_const hTrans hαM
          ((hInsPair.reindex (fun | 0 => 0 | _ => 6)).and
            (DefinablePred.bex_const hTrans hNM
              ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hDsM 7 0).toDefinable.and
                (DefinablePred.bex_const hTrans hRanGM
                  ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hGM 3 0).toDefinable
                    |>.and (DefinablePred.bex_pair_ 0
                      (DefinablePred.bex_const hTrans hRanGM
                        ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hGM 5 0)
                          |>.toDefinable.and (DefinablePred.bex_pair_ 0 hBody)))))))))))))).of_iff
    fun _ _ => by
    simp only [Function.comp_apply, envCons_zero, envCons_succ, CSIterLimitStep]
    exact ⟨fun ⟨r, p, h1, r', p', h2, hRest⟩ => ⟨r, p, r', p', h1, h2, hRest⟩,
      fun ⟨r, p, r', p', h1, h2, hRest⟩ => ⟨r, p, h1, r', p', h2, hRest⟩⟩

/-- Builds an `ω`-sequence `seq ∈ M` in `P_α × N` starting at `(q, p_dot)` via `wfRec` +
`TransitiveModel.choice`, whenever step 0 and every reachable step have a `CSIterLimitStep`
successor. -/
private theorem csIter_limit_build_seq {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α N β_seq D_seq q p_dot : ZFSet.{u}} (hαM : α ∈ M.carrier) (hNM : N ∈ M.carrier)
    (hβsM : β_seq ∈ M.carrier) (hDsM : D_seq ∈ M.carrier)
    (hqP : q ∈ csIterP M spec α) (hpN : p_dot ∈ N)
    (hStep0 : ∃ z ∈ ZFSet.prod (csIterP M spec α) N,
      CSIterLimitStep M spec α N β_seq D_seq (zfNat.{u} 0) (ZFSet.pair q p_dot) z)
    (hStepSucc : ∀ (j : ℕ) (st₀ st : ZFSet.{u}),
      st ∈ ZFSet.prod (csIterP M spec α) N →
      CSIterLimitStep M spec α N β_seq D_seq (zfNat.{u} j) st₀ st →
      ∃ z ∈ ZFSet.prod (csIterP M spec α) N,
        CSIterLimitStep M spec α N β_seq D_seq (zfNat.{u} (j + 1)) st z) :
    ∃ seq ∈ M.carrier, ZFSet.IsFunc ZFSet.omega.{u} (ZFSet.prod (csIterP M spec α) N) seq ∧
      apply seq (zfNat.{u} 0) = ZFSet.pair q p_dot ∧
      ∀ m : ℕ, CSIterLimitStep M spec α N β_seq D_seq (zfNat.{u} m)
        (apply seq (zfNat.{u} m)) (apply seq (zfNat.{u} (m + 1))) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  let B := ZFSet.prod (csIterP M spec α) N
  have hBM : B ∈ M.carrier := TransitiveModel.prod_mem (csIterP_mem spec hαM) hNM
  have hInitB : ZFSet.pair q p_dot ∈ B := ZFSet.pair_mem_prod.mpr ⟨hqP, hpN⟩
  have hInitM : ZFSet.pair q p_dot ∈ M.carrier := hTrans hBM hInitB
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hBM
  have hStepDef := definable3_csIterLimitStep spec hαM hNM hβsM hDsM
  let Ψ (n rec st' : ZFSet.{u}) : Prop :=
    (n = ∅ ∧ st' = ZFSet.pair q p_dot) ∨
    (∃ k ∈ n, n = insert k k ∧ ∃ prev ∈ ran rec, ZFSet.pair k prev ∈ rec ∧
      CSIterLimitStep M spec α N β_seq D_seq k prev st' ∧
      ∃ ξ ∈ γ, ZFSet.pair ξ st' ∈ e ∧
        ∀ η ∈ ξ, ∀ z ∈ B, ZFSet.pair η z ∈ e →
          ¬ CSIterLimitStep M spec α N β_seq D_seq k prev z)
  have hΨDef : Definable3 M.carrier Ψ := by
    have hIsSucc : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 1 = insert (ρ 0) (ρ 0)) :=
      ((PureDelta0.ball 1 ((PureDelta0.eq 0 1).or (PureDelta0.mem 0 1))).and
        ((PureDelta0.mem 0 1).and (PureDelta0.ball 0 (PureDelta0.mem 0 2)))).of_iff fun _ => by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨h1, h2, h3⟩ => ZFSet.ext fun z => by
          rw [ZFSet.mem_insert_iff]; exact ⟨h1 z, fun hz => hz.elim (fun h => h ▸ h2) (h3 z)⟩,
          fun h => h ▸ ⟨fun z hz => ZFSet.mem_insert_iff.mp hz, ZFSet.mem_insert _ _,
            fun z hz => ZFSet.mem_insert_of_mem _ hz⟩⟩
    have hD1 : Definable3 M.carrier (fun n _ st' => n = ∅ ∧ st' = ZFSet.pair q p_dot) :=
      (((PureDelta0.ball 0 (PureDelta0.mem 0 0)).of_iff fun ρ => by
          simp only [envCons_zero]
          exact ⟨fun h => ZFSet.ext fun z => ⟨fun hz => (ZFSet.mem_irrefl z (h z hz)).elim,
            fun hz => (ZFSet.notMem_empty z hz).elim⟩,
            fun h z hz => (ZFSet.notMem_empty z (h ▸ hz)).elim⟩).toDefinablePred.and
        ((DefinablePred.eq TransitiveModel.nonempty 3 0).spec hInitM)).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hD2 : Definable3 M.carrier (fun n rec st' =>
        ∃ k ∈ n, n = insert k k ∧ ∃ prev ∈ ran rec, ZFSet.pair k prev ∈ rec ∧
          CSIterLimitStep M spec α N β_seq D_seq k prev st' ∧
          ∃ ξ ∈ γ, ZFSet.pair ξ st' ∈ e ∧
            ∀ η ∈ ξ, ∀ z ∈ B, ZFSet.pair η z ∈ e →
              ¬ CSIterLimitStep M spec α N β_seq D_seq k prev z) :=
      (DefinablePred.bex hTrans 0 ((hIsSucc.toDefinablePred).and
        (DefinablePred.bex_ran_ 2 ((PureDelta0.pair_mem 1 0 3).toDefinablePred.and
          ((hStepDef.reindex (fun | 0 => 1 | 1 => 0 | _ => 4)).and
            (DefinablePred.bex_const hTrans hγM
              ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty heM 0 5).toDefinable.and
                (DefinablePred.ball hTrans 0 (DefinablePred.ball_const hTrans hBM
                  ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty heM 1 0).toDefinable
                    |>.imp (hStepDef.reindex (fun | 0 => 4 | 1 => 3 | _ => 0)).not)))))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact (hD1.or hD2).of_iff fun _ _ => Iff.rfl
  let H : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n rec => ZFSet.sUnion (ZFSet.sep (Ψ n rec) B)
  have hGM : ∀ n ∈ M.carrier, ∀ rec ∈ M.carrier, ZFSet.sep (Ψ n rec) B ∈ M.carrier :=
    fun n hn rec hr => TransitiveModel.sep_mem_of_definable
      (((hΨDef.spec hn).spec hr).of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]) hBM
  have hHM : ∀ n ∈ M.carrier, ∀ rec ∈ M.carrier, H n rec ∈ M.carrier := fun n hn rec hr =>
    TransitiveModel.sUnion_mem (hGM n hn rec hr)
  have hHDef : Definable3 M.carrier (fun n rec z => z = H n rec) := by
    have hGDef : Definable3 M.carrier (fun n rec s => s = ZFSet.sep (Ψ n rec) B) :=
      ((DefinablePred.ball hTrans 2
        (((DefinablePred.mem TransitiveModel.nonempty 1 0).spec hBM).and
          (hΨDef.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)))).and
        (DefinablePred.ball_const hTrans hBM
          ((hΨDef.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).imp
            (PureDelta0.mem 0 3).toDefinablePred))).of_iff fun ρ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun x => by
            rw [ZFSet.mem_sep]; exact ⟨h1 x, fun ⟨hxB, hxΨ⟩ => h2 x hxB hxΨ⟩,
          fun h => h ▸ ⟨fun x hx => ZFSet.mem_sep.mp hx,
            fun x hxB hxΨ => ZFSet.mem_sep.mpr ⟨hxB, hxΨ⟩⟩⟩
    exact (DefinablePred.ex ((hGDef.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).and
      (PureDelta0.isSUnion 0 3).toDefinablePred)).of_iff fun ρ hρ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, H]
      exact ⟨fun ⟨s, _, hs, hz⟩ => by rw [hz, hs], fun hz => ⟨_, hGM _ (hρ 0) _ (hρ 1), rfl, hz⟩⟩
  let seq := wfRecGraph H ZFSet.omega.{u}
  have hSeqM : seq ∈ M.carrier := wfRecGraph_mem hHM hHDef hW
  have hStage : ∀ m : ℕ, wfRec H (zfNat.{u} m) ∈ B ∧
      (m = 0 → wfRec H (zfNat.{u} 0) = ZFSet.pair q p_dot) ∧
      (∀ j : ℕ, m = j + 1 → CSIterLimitStep M spec α N β_seq D_seq (zfNat.{u} j)
        (wfRec H (zfNat.{u} j)) (wfRec H (zfNat.{u} (j + 1)))) := by
    intro m; induction m with
    | zero =>
      have h0 : wfRec H (zfNat.{u} 0) = ZFSet.pair q p_dot := by
        rw [wfRec_eq]; change ZFSet.sUnion (ZFSet.sep _ B) = ZFSet.pair q p_dot
        have hSep : ZFSet.sep (Ψ (zfNat.{u} 0) (wfRecGraph H (zfNat.{u} 0))) B =
            {ZFSet.pair q p_dot} := by
          ext z; simp only [ZFSet.mem_sep, ZFSet.mem_singleton, Ψ, zfNat]
          exact ⟨fun ⟨_, h⟩ => h.elim (fun h1 => h1.2)
              (fun ⟨k, hk, _⟩ => (ZFSet.notMem_empty k hk).elim),
            fun h => ⟨h ▸ hInitB, Or.inl ⟨trivial, h⟩⟩⟩
        rw [hSep, ZFSet.sUnion_singleton]
      exact ⟨h0.symm ▸ hInitB, fun _ => h0, fun _ h => by omega⟩
    | succ j ih =>
      obtain ⟨hjB, hj0, hjSucc⟩ := ih
      have hExNext : ∃ z ∈ B, CSIterLimitStep M spec α N β_seq D_seq (zfNat.{u} j)
          (wfRec H (zfNat.{u} j)) z := by
        rcases j with _ | i
        · rw [hj0 rfl]; exact hStep0
        · exact hStepSucc i _ _ hjB (hjSucc i rfl)
      obtain ⟨z₀, hz₀B, hz₀St⟩ := hExNext
      obtain ⟨ξ₀, hξ₀γ, hξ₀z₀⟩ := heSurj z₀ hz₀B
      let S : Set Ordinal.{u} :=
        { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ z ∈ B, ZFSet.pair ξ z ∈ e ∧
          CSIterLimitStep M spec α N β_seq D_seq (zfNat.{u} j) (wfRec H (zfNat.{u} j)) z }
      obtain ⟨ξ, hξγ, hξrk, z₁, hz₁B, hξz₁, hz₁St⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
          ⟨ξ₀.rank, ξ₀, hξ₀γ, rfl, z₀, hz₀B, hξ₀z₀, hz₀St⟩
      have hMin : ∀ η ∈ ξ, ∀ z ∈ B, ZFSet.pair η z ∈ e →
          ¬ CSIterLimitStep M spec α N β_seq D_seq (zfNat.{u} j) (wfRec H (zfNat.{u} j)) z :=
        fun η hη z hzB hηz hSt => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨η, hγOrd.isTransitive _ hξγ hη, rfl, z, hzB, hηz, hSt⟩
          (hξrk ▸ ZFSet.rank_lt_of_mem hη)
      have hEqS : wfRec H (zfNat.{u} (j + 1)) = z₁ := by
        rw [wfRec_eq]; change ZFSet.sUnion (ZFSet.sep _ B) = z₁
        have hne0 : zfNat.{u} (j + 1) ≠ ∅ := fun h =>
          ZFSet.notMem_empty (zfNat j) (h ▸ ZFSet.mem_insert _ _)
        have hPairR : ZFSet.pair (zfNat.{u} j) (wfRec H (zfNat.{u} j)) ∈
            wfRecGraph H (zfNat.{u} (j + 1)) :=
          mem_wfRecGraph.mpr ⟨zfNat j, ZFSet.mem_insert _ _, rfl⟩
        have hSep : ZFSet.sep (Ψ (zfNat.{u} (j + 1)) (wfRecGraph H (zfNat.{u} (j + 1)))) B =
            {z₁} := by
          ext z; simp only [ZFSet.mem_sep, ZFSet.mem_singleton, Ψ]
          constructor
          · rintro ⟨hzB, ⟨h0, _⟩ | ⟨k, hk, hkeq, prev, _, hkp, hSt, ξ', hξ'γ, hξ'z, hMin'⟩⟩
            · exact (hne0 h0).elim
            · obtain ⟨i, rfl⟩ := mem_omega_iff.mp
                (isOrdinal_omega.isTransitive.mem_trans hk (zfNat_mem_omega (j + 1)))
              have hij : i = j := Nat.succ.inj (zfNat_injective hkeq.symm)
              subst hij
              have hPrevEq : prev = wfRec H (zfNat.{u} i) := by
                obtain ⟨k', _, hEq⟩ := mem_wfRecGraph.mp hkp
                obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; rfl
              rw [hPrevEq] at hSt hMin'
              rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξγ) (hγOrd.mem hξ'γ) with
                hLt | rfl | hGt
              · exact (hMin' ξ hLt z₁ hz₁B hξz₁ hz₁St).elim
              · exact (isFunction_of_isFunc heFunc).2 ξ z z₁ hξ'z hξz₁
              · exact (hMin ξ' hGt z hzB hξ'z hSt).elim
          · rintro rfl
            exact ⟨hz₁B, Or.inr ⟨zfNat j, ZFSet.mem_insert _ _, rfl, _,
              mem_ran.mpr ⟨_, hPairR⟩, hPairR, hz₁St, ξ, hξγ, hξz₁, hMin⟩⟩
        rw [hSep, ZFSet.sUnion_singleton]
      exact ⟨hEqS.symm ▸ hz₁B, fun h => by omega,
        fun j' h => by obtain rfl : j' = j := (Nat.succ.inj h).symm; exact hEqS.symm ▸ hz₁St⟩
  have hSeqFunc : ZFSet.IsFunc ZFSet.omega.{u} B seq := by
    refine ⟨fun z hz => ?_, fun n hn => ?_⟩
    · obtain ⟨n, hn, rfl⟩ := mem_wfRecGraph.mp hz
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      exact ZFSet.pair_mem_prod.mpr ⟨hn, (hStage m).1⟩
    · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      refine ⟨wfRec H (zfNat.{u} m), mem_wfRecGraph.mpr ⟨zfNat m, hn, rfl⟩, fun y hy => ?_⟩
      obtain ⟨n', _, hEq⟩ := mem_wfRecGraph.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; rfl
  have hSeqApp : ∀ m : ℕ, apply seq (zfNat.{u} m) = wfRec H (zfNat.{u} m) := fun m =>
    apply_eq_of_mem (isFunction_of_isFunc hSeqFunc)
      (mem_wfRecGraph.mpr ⟨zfNat m, zfNat_mem_omega m, rfl⟩)
  exact ⟨seq, hSeqM, hSeqFunc, (hSeqApp 0).trans ((hStage 0).2.1 rfl),
    fun m => by rw [hSeqApp m, hSeqApp (m + 1)]; exact (hStage (m + 1)).2.2 m rfl⟩

/-- Helper for `csIter_shelah_limit_step`: given a valid stage-`m` state `(r₀, p₀)` and the IH at
`β₁ = β_seq(m+1) ∈ α`, produces a stage-`(m+1)` state `(r₁, p₁)` satisfying `CSIterLimitStep`. -/
private theorem csIter_limit_step_exists {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {θ N α β_seq D_seq r₀ p₀ : ZFSet.{u}} {m : ℕ}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ) (h1θ : aleph1In M.carrier ∈ θ)
    (hα : α ∈ insert κ κ)
    (hPowαH : TransitiveModel.powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPαN : csIterP M spec α ∈ N) (hLeαN : csIterLe M spec α ∈ N)
    (hβFunc : ZFSet.IsFunc ZFSet.omega.{u} (N ∩ α) β_seq)
    (hβInc : apply β_seq (zfNat.{u} m) ∈ apply β_seq (zfNat.{u} (m + 1)))
    (hDFunc : ZFSet.IsFunc ZFSet.omega.{u}
      (ZFSet.sep (fun D => D ⊆ csIterP M spec α ∧ (csIterPoset M spec hα).IsDense D) N) D_seq)
    (hIH1 : CSIterShelahIH M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega (m + 1)))).2)))
    (hr₀P : r₀ ∈ (csIterPoset M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2))).P)
    (hr₀Gen : IsNGenericIn M.carrier (csIterPoset M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2))) N r₀)
    (hp₀N : p₀ ∈ N)
    (hp₀Name : IsName (csIterPoset M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2))).P p₀)
    (hFM₀ : CSIterForcesMemP M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2)) hα r₀ p₀) :
    ∃ z ∈ ZFSet.prod (csIterP M spec α) N,
      CSIterLimitStep M spec α N β_seq D_seq (zfNat.{u} m) (ZFSet.pair r₀ p₀) z := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  let β₀ := apply β_seq (zfNat.{u} m)
  let β₁ := apply β_seq (zfNat.{u} (m + 1))
  let D := apply D_seq (zfNat.{u} m)
  have hβ₀I := ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega m))
  have hβ₁I := ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega (m + 1)))
  have hDI := ZFSet.mem_sep.mp (apply_mem_codomain hDFunc (zfNat_mem_omega m))
  have hβ₀κ : β₀ ∈ κ := csIter_subset_kappa spec hα hβ₀I.2
  have hβ₁κ : β₁ ∈ κ := csIter_subset_kappa spec hα hβ₁I.2
  have hβ₀In : β₀ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hβ₀κ
  have hβ₁In : β₁ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hβ₁κ
  have hαOrd := csIter_isOrdinal spec hα
  have hβ₀α : β₀ ⊆ α := hαOrd.isTransitive β₀ hβ₀I.2
  have hβ₁α : β₁ ⊆ α := hαOrd.isTransitive β₁ hβ₁I.2
  have hβ₀β₁ : β₀ ⊆ β₁ := (hαOrd.mem hβ₁I.2).isTransitive β₀ hβInc
  have hβ₀M := csIter_mem_M spec hβ₀In; have hβ₁M := csIter_mem_M spec hβ₁In
  have hαM := csIter_mem_M spec hα
  let P₀ := csIterPoset M spec hβ₀In; let P₁ := csIterPoset M spec hβ₁In
  let Pα := csIterPoset M spec hα
  obtain ⟨hP₁N, hLe₁N, hPow₁H⟩ :=
    csIter_reflect_stage spec hθM hθReg hα hPowαH hEl hPαN hLeαN hβ₁In hβ₁α hβ₁I.1
  -- 1. Build `p₀' ∈ N` evaluating to `restrict (val G p₀) β₁`, apply IH to `β₁`!
  obtain ⟨p₀', hp₀'N, hp₀'Name, hp₀'Val⟩ := csIter_restrict_name_in_submodel spec hθM hθReg hWθ hα
    hPowαH hEl hPαN hLeαN hβ₀In hβ₀α hβ₀I.1 hβ₁I.1 hp₀N hp₀Name
  have hFM' : CSIterForcesMemP M spec hβ₀In hβ₁In r₀ p₀' := fun G hG hr₀G => by
    obtain ⟨hvP, hvR⟩ := hFM₀ G hG hr₀G
    rw [hp₀'Val G hG hvP, restrict_restrict_of_subset hβ₀β₁]
    exact ⟨csIterP_restrict_mem spec (hαOrd.mem hβ₁I.2) hβ₁M hαM hvP, hvR⟩
  obtain ⟨r₁, hr₁P, hr₁R, hr₁Gen, hr₁CL⟩ := hIH1 hθM hθReg h1θ hPow₁H hEl hP₁N hLe₁N hβ₀In hβ₀β₁
    hβ₀I.1 hr₀P hr₀Gen hp₀'N hp₀'Name hFM'
  -- 2. `r₁` forces `restrict (val (G' ∩ P₀) p₀) β₁ ∈ G'` via `csIter_forces_mem_G_of_coord_le`!
  have hr₁Force : ∀ (G' : Set ZFSet.{u}), IsGeneric P₁ G' → r₁ ∈ G' →
      let Gβ := { p | p ∈ P₀.P ∧ p ∈ G' }
      val Gβ p₀ ∈ Pα.P ∧ restrict (val Gβ p₀) β₁ ∈ G' := by
    intro G' hG' hr₁G'
    let Gβ := { p | p ∈ P₀.P ∧ p ∈ G' }
    have hGβ : IsGeneric P₀ Gβ := csIter_generic_restrict spec hβ₀In hβ₁In hβ₀β₁ hG'
    have hr₀Gβ : r₀ ∈ Gβ := ⟨hr₀P, hr₁R ▸ hG'.upward hr₁G'
      (csIterP_mono spec hβ₀M hβ₁M hβ₀β₁
        (csIterP_restrict_mem spec (hαOrd.mem hβ₀I.2) hβ₀M hβ₁M hr₁P))
      (csIter_le_restrict_self spec hβ₀In hβ₁In hβ₀β₁ hr₁P)⟩
    have hvP := (hFM₀ Gβ hGβ hr₀Gβ).1
    have hv'G := csIter_forces_mem_G_of_coord_le spec hβ₀In hβ₁In hβ₀β₁ hr₁P
      ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hp₀'N)).1 hp₀'Name
      (hr₁R.symm ▸ hFM') hr₁CL hG' hr₁G'
    rw [hp₀'Val Gβ hGβ hvP] at hv'G; exact ⟨hvP, hv'G⟩
  -- 3. Build `p₁ ∈ N` via `csIter_dense_extension_name_in_submodel`!
  obtain ⟨p₁, hp₁N, hp₁Name, hp₁Spec⟩ := csIter_dense_extension_name_in_submodel spec hθM hθReg hWθ
    hα hPowαH hEl hPαN hLeαN hβ₀In hβ₁In hβ₀β₁ hβ₁α hβ₀I.1 hβ₁I.1 hDI.1 hDI.2.1 hDI.2.2
    hp₀N hp₀Name hr₁Force
  have hFM₁ : CSIterForcesMemP M spec hβ₁In hα r₁ p₁ := fun G' hG' hr₁G' =>
    ⟨hDI.2.1 (hp₁Spec G' hG' hr₁G').1, (hp₁Spec G' hG' hr₁G').2.2⟩
  have hFD : CSIterForcesDenseLe M spec hβ₀In hβ₁In hα D r₁ p₀ p₁ := fun G' hG' hr₁G' =>
    ⟨(hp₁Spec G' hG' hr₁G').1, (hp₁Spec G' hG' hr₁G').2.1⟩
  have hp₀M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hp₀N)).1
  have hp₁M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hp₁N)).1
  have hp₀'M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hp₀'N)).1
  have hDM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hDI.1)).1
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  -- 4. Package into `CSIterLimitStep`!
  have hGraph0 : ZFSet.pair β₀ (ZFSet.pair P₀.P P₀.le) ∈ csIterGraph M spec :=
    (pair_mem_wfRecGraph_csIter spec).mpr ⟨hβ₀In, rfl, rfl⟩
  have hGraph1 : ZFSet.pair β₁ (ZFSet.pair P₁.P P₁.le) ∈ csIterGraph M spec :=
    (pair_mem_wfRecGraph_csIter spec).mpr ⟨hβ₁In, rfl, rfl⟩
  refine ⟨ZFSet.pair r₁ p₁, ZFSet.pair_mem_prod.mpr ⟨csIterP_mono spec hβ₁M hαM hβ₁α hr₁P, hp₁N⟩,
    r₀, p₀, r₁, p₁, rfl, rfl,
    β₀, hβ₀I.2, pair_apply_mem (isFunction_of_isFunc hβFunc)
      ((dom_eq_of_isFunc hβFunc).symm ▸ zfNat_mem_omega m),
    β₁, hβ₁I.2, pair_apply_mem (isFunction_of_isFunc hβFunc)
      ((dom_eq_of_isFunc hβFunc).symm ▸ zfNat_mem_omega (m + 1)),
    D, hDI.1, pair_apply_mem (isFunction_of_isFunc hDFunc)
      ((dom_eq_of_isFunc hDFunc).symm ▸ zfNat_mem_omega m),
    _, mem_ran.mpr ⟨β₀, hGraph0⟩, hGraph0, P₀.P, P₀.le, rfl,
    _, mem_ran.mpr ⟨β₁, hGraph1⟩, hGraph1, P₁.P, P₁.le, rfl,
    hr₁P, hr₁R, hp₁N, hp₁Name, ?_, ?_, ?_, ?_⟩
  · intro E hEN ⟨hESub, hEDense⟩ w hwP hwr₁
    obtain ⟨a, haInt, v, hvP, hvw, hva⟩ := hr₁Gen.2 E hEN hESub hEDense w hwr₁
    obtain ⟨haE, haN⟩ := ZFSet.mem_inter.mp haInt
    exact ⟨a, haE, haN, v, hvP, hvw, hva⟩
  · exact (csIterForcesMemP_iff_uniform spec hβ₁In hα hr₁P hp₁M hp₁Name).mp hFM₁
  · intro s hsP w hwP hwr₀ hUw γ hγβ₁ hγβ₀ vs hvsRan hγvs
    have hγOrd := (hαOrd.mem hβ₁I.2).mem hγβ₁
    have hγκ : γ ∈ κ := csIter_subset_kappa spec hβ₁In hγβ₁
    have hRestrP : restrict s β₁ ∈ P₁.P := csIterP_restrict_mem spec (hαOrd.mem hβ₁I.2) hβ₁M hαM hsP
    have hwEq : ForcesEq P₀ w p₀ (check ∅ s) :=
      (uniformForcesEq_iff_forcesEq P₀ (hTrans P₀.P_mem hwP) hp₀M
        (check_mem h0M (hTrans Pα.P_mem hsP))).mp hUw
    have hwEq' : ForcesEq P₀ w p₀' (check ∅ (restrict s β₁)) := by
      rw [forcesEq_iff_forall_generic M P₀ hwP hp₀'M (check_mem h0M (hTrans P₁.P_mem hRestrP))
        hp₀'Name (isName_check P₀.one_mem_P _)]
      intro G hG hwG
      have h0G : (∅ : ZFSet.{u}) ∈ G := hG.one_mem
      have hsVal : val G p₀ = s :=
        ((truth_eq hG hp₀M (check_mem h0M (hTrans Pα.P_mem hsP)) hp₀Name
          (isName_check P₀.one_mem_P s)).mpr ⟨w, hwG, hwEq⟩).trans (val_check h0G s)
      rw [hp₀'Val G hG (hsVal.symm ▸ hsP), hsVal, val_check h0G]
    have hUw' := (uniformForcesEq_iff_forcesEq P₀ (hTrans P₀.P_mem hwP) hp₀'M
      (check_mem h0M (hTrans P₁.P_mem hRestrP))).mpr hwEq'
    have hγvsR : ZFSet.pair γ vs ∈ restrict s β₁ := mem_restrict.mpr ⟨hγvs, γ, hγβ₁, vs, rfl⟩
    have hU3 := (csIterCoordLe_iff_uniform spec hβ₀In hβ₁In hβ₀β₁ hr₁P hp₀'M hp₀'Name
      (hr₁R.symm ▸ hFM')).mp hr₁CL
    obtain ⟨vr, hvrRan, hγvr, hForU⟩ := hU3 (restrict s β₁) hRestrP w hwP (hr₁R.symm ▸ hwr₀) hUw'
      γ hγβ₁ hγβ₀ vs (mem_ran.mpr ⟨γ, hγvsR⟩) hγvsR
    have hGraphγ : ZFSet.pair γ (ZFSet.pair (csIterP M spec γ) (csIterLe M spec γ)) ∈
        csIterGraph M spec :=
      (pair_mem_wfRecGraph_csIter spec).mpr ⟨ZFSet.mem_insert_of_mem κ hγκ, rfl, rfl⟩
    exact ⟨vr, hvrRan, hγvr, _, mem_ran.mpr ⟨γ, hGraphγ⟩, hGraphγ,
      csIterP M spec γ, csIterLe M spec γ, rfl,
      (csIterStageQ M spec hγκ).qLe, (csIterStageQ M spec hγκ).Q_le_mem,
      csIterStageQ_Qle spec hγκ, hForU⟩
  · exact (csIterForcesDenseLe_iff_uniform spec hβ₀In hβ₁In hα hβ₀β₁ hDM hr₁P hp₀M hp₀Name
      hp₁M hp₁Name (hr₁R.symm ▸ hFM₀)).mp hFD

/-- Helper for `csIter_shelah_limit_step`: unpacks a `CSIterLimitStep` at stage `m` back into
semantic properties (`IsNGenericIn`, `CSIterForcesMemP`, coordinatewise dominance, and
`CSIterForcesDenseLe`). -/
private theorem csIter_limit_unpack_step {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α N β_seq D_seq r₀ p₀ r₁ p₁ : ZFSet.{u}} {m : ℕ}
    (hα : α ∈ insert κ κ) (hNM : N ∈ M.carrier)
    (hβFunc : ZFSet.IsFunc ZFSet.omega.{u} (N ∩ α) β_seq)
    (hβInc : apply β_seq (zfNat.{u} m) ∈ apply β_seq (zfNat.{u} (m + 1)))
    (hDFunc : ZFSet.IsFunc ZFSet.omega.{u}
      (ZFSet.sep (fun D => D ⊆ csIterP M spec α ∧ (csIterPoset M spec hα).IsDense D) N) D_seq)
    (hp₀M : p₀ ∈ M.carrier)
    (hp₀Name : IsName (csIterPoset M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2))).P p₀)
    (hFM₀ : CSIterForcesMemP M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2)) hα r₀ p₀)
    (hSt : CSIterLimitStep M spec α N β_seq D_seq (zfNat.{u} m)
      (ZFSet.pair r₀ p₀) (ZFSet.pair r₁ p₁)) :
    let β₀ := apply β_seq (zfNat.{u} m)
    let β₁ := apply β_seq (zfNat.{u} (m + 1))
    let hβ₀In := ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα
      (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2)
    let hβ₁In := ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα
      (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega (m + 1)))).2)
    r₁ ∈ (csIterPoset M spec hβ₁In).P ∧ restrict r₁ β₀ = r₀ ∧
    p₁ ∈ N ∧ IsName (csIterPoset M spec hβ₁In).P p₁ ∧
    IsNGenericIn M.carrier (csIterPoset M spec hβ₁In) N r₁ ∧
    CSIterForcesMemP M spec hβ₁In hα r₁ p₁ ∧
    CSIterForcesDenseLe M spec hβ₀In hβ₁In hα (apply D_seq (zfNat.{u} m)) r₁ p₀ p₁ ∧
    (∀ (γ : ZFSet.{u}) (hγβ₁ : γ ∈ β₁), γ ∉ β₀ →
      let hγκ := csIter_subset_kappa spec hβ₁In hγβ₁
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγκ)) K),
        restrict r₁ γ ∈ K →
        let K₀ := { p | p ∈ (csIterPoset M spec hβ₀In).P ∧ p ∈ K }
        γ ∈ dom (val K₀ p₀) →
          γ ∈ dom r₁ ∧ ((csIterStageQ M spec hγκ).eval hK).Le
            (val K (apply r₁ γ)) (val K (apply (val K₀ p₀) γ))) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  let β₀ := apply β_seq (zfNat.{u} m); let β₁ := apply β_seq (zfNat.{u} (m + 1))
  let D := apply D_seq (zfNat.{u} m)
  have hβ₀I := ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega m))
  have hβ₁I := ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega (m + 1)))
  have hDI := ZFSet.mem_sep.mp (apply_mem_codomain hDFunc (zfNat_mem_omega m))
  have hβ₀κ := csIter_subset_kappa spec hα hβ₀I.2
  have hβ₁κ := csIter_subset_kappa spec hα hβ₁I.2
  have hβ₀In : β₀ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hβ₀κ
  have hβ₁In : β₁ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hβ₁κ
  have hαOrd := csIter_isOrdinal spec hα
  have hβ₀β₁ : β₀ ⊆ β₁ := (hαOrd.mem hβ₁I.2).isTransitive β₀ hβInc
  let P₀ := csIterPoset M spec hβ₀In; let P₁ := csIterPoset M spec hβ₁In
  let Pα := csIterPoset M spec hα
  obtain ⟨r0', p0', r1', p1', hE0, hE1, β₀', _, hβ₀'P, β₁', _, hβ₁'P, D', _, hD'P,
    pr₀, _, hGr0, P₀', le₀', rfl, pr₁, _, hGr1, P₁', le₁', rfl,
    hr₁P, hr₁R, hp₁N, hp₁Name, hC1, hC2, hC3, hC4⟩ := hSt
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE0
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
  have hβ₀Eq : β₀' = β₀ := (apply_eq_of_mem (isFunction_of_isFunc hβFunc) hβ₀'P).symm
  have hβ₁Eq : β₁' = β₁ := (apply_eq_of_mem (isFunction_of_isFunc hβFunc) hβ₁'P).symm
  have hDEq : D' = D := (apply_eq_of_mem (isFunction_of_isFunc hDFunc) hD'P).symm
  subst hβ₀Eq; subst hβ₁Eq; subst hDEq
  obtain ⟨_, rfl, rfl⟩ := (pair_mem_wfRecGraph_csIter spec).mp hGr0
  obtain ⟨_, rfl, rfl⟩ := (pair_mem_wfRecGraph_csIter spec).mp hGr1
  have hr₁Gen : IsNGenericIn M.carrier P₁ N r₁ := ⟨hr₁P, fun E hEN hESub hEDense w hwr₁ => by
    obtain ⟨a, haE, haN, v, hvP, hvw, hva⟩ := hC1 E hEN ⟨hESub, hEDense⟩ w hwr₁.mem_left hwr₁
    exact ⟨a, ZFSet.mem_inter.mpr ⟨haE, haN⟩, v, hvP, hvw, hva⟩⟩
  have hFM₁ : CSIterForcesMemP M spec hβ₁In hα r₁ p₁ :=
    (csIterForcesMemP_iff_uniform spec hβ₁In hα hr₁P (hTrans hNM hp₁N) hp₁Name).mpr hC2
  have hFD : CSIterForcesDenseLe M spec hβ₀In hβ₁In hα D r₁ p₀ p₁ :=
    (csIterForcesDenseLe_iff_uniform spec hβ₀In hβ₁In hα hβ₀β₁ (hTrans hNM hDI.1) hr₁P hp₀M hp₀Name
      (hTrans hNM hp₁N) hp₁Name (hr₁R.symm ▸ hFM₀)).mpr hC4
  refine ⟨hr₁P, hr₁R, hp₁N, hp₁Name, hr₁Gen, hFM₁, hFD, fun γ hγβ₁ hγβ₀ => ?_⟩
  dsimp only; intro K hK hr₁γK hγd
  have hγκ := csIter_subset_kappa spec hβ₁In hγβ₁
  have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγκ
  have hγOrd := spec.κ_ord.mem hγκ
  have hβ₀Ord := hαOrd.mem hβ₀I.2
  have hβ₀M := csIter_mem_M spec hβ₀In; have hγM : γ ∈ M.carrier := hTrans spec.κ_mem hγκ
  have hβ₀Subγ : β₀ ⊆ γ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hβ₀Ord hγOrd with h | rfl | h
    · exact hγOrd.isTransitive β₀ h
    · exact fun _ hx => hx
    · exact (hγβ₀ h).elim
  let Pγ := csIterPoset M spec hγIn; let Qγ := csIterStageQ M spec hγκ
  let K₀ := { p | p ∈ P₀.P ∧ p ∈ K }
  have hK₀ : IsGeneric P₀ K₀ := csIter_generic_restrict spec hβ₀In hγIn hβ₀Subγ hK
  have hr₀K₀ : r₀ ∈ K₀ := by
    have hRestr0 : restrict (restrict r₁ γ) β₀ = r₀ := by
      rw [restrict_restrict_of_subset hβ₀Subγ, hr₁R]
    exact ⟨hr₁R ▸ csIterP_restrict_mem spec hβ₀Ord hβ₀M (csIter_mem_M spec hβ₁In) hr₁P,
      hRestr0 ▸ hK.upward hr₁γK (csIterP_mono spec hβ₀M hγM hβ₀Subγ
        (csIterP_restrict_mem spec hβ₀Ord hβ₀M hγM (hK.subset hr₁γK)))
        (csIter_le_restrict_self spec hβ₀In hγIn hβ₀Subγ (hK.subset hr₁γK))⟩
  have hsP := (hFM₀ K₀ hK₀ hr₀K₀).1
  let s := val K₀ p₀; have hsS := (mem_csIterP spec hα).mp hsP
  have h0K₀ : (∅ : ZFSet.{u}) ∈ K₀ := hK₀.one_mem
  obtain ⟨w₁, hw₁K₀, hw₁Eq⟩ := (truth_eq hK₀ hp₀M (check_mem h0M (hTrans Pα.P_mem hsP)) hp₀Name
    (isName_check P₀.one_mem_P s)).mp (val_check h0K₀ s).symm
  obtain ⟨w, hwK₀, hwr₀, hw1⟩ := hK₀.directed hr₀K₀ hw₁K₀
  have hUw := (uniformForcesEq_iff_forcesEq P₀ (hTrans P₀.P_mem hwK₀.1) hp₀M
    (check_mem h0M (hTrans Pα.P_mem hsP))).mpr (hw₁Eq.mono hw1)
  have hPairS := pair_apply_mem hsS.2.1 hγd
  obtain ⟨vr, _, hγvr, prγ, _, hGrγ, Pγ', leγ', rfl, Qle, _, hQleEq, hForU⟩ :=
    hC3 s hsP w hwK₀.1 hwr₀ hUw γ hγβ₁ hγβ₀ (apply s γ) (mem_ran.mpr ⟨γ, hPairS⟩) hPairS
  obtain ⟨_, rfl, rfl⟩ := (pair_mem_wfRecGraph_csIter spec).mp hGrγ
  have hQleEq' : Qle = Qγ.qLe := hQleEq.trans (csIterStageQ_Qle spec hγκ).symm
  subst hQleEq'
  have hγr₁ : γ ∈ dom r₁ := mem_dom.mpr ⟨vr, hγvr⟩
  have hr₁S := (mem_csIterP spec hβ₁In).mp hr₁P
  have hAppR₁ : apply r₁ γ = vr := apply_eq_of_mem hr₁S.2.1 hγvr
  obtain ⟨u, huK, hur₁, huw⟩ := hK.directed hr₁γK hwK₀.2
  have huβ₀w : P₀.Le (restrict u β₀) w := by
    have hRestrW : restrict w β₀ = w := by
      have hwS := (mem_csIterP spec hβ₀In).mp hwK₀.1
      ext z; rw [mem_restrict]
      exact ⟨fun h => h.1, fun hz => by
        obtain ⟨δ, valδ, rfl⟩ := hwS.2.1.1 z hz
        exact ⟨hz, δ, hwS.2.2.1 (mem_dom.mpr ⟨valδ, hz⟩), valδ, rfl⟩⟩
    rw [← hRestrW]; exact csIter_le_restrict spec hβ₀In hγIn huw
  have hvrB : vr ∈ Qγ.B := hAppR₁ ▸ (hr₁S.2.2.2.2 γ hγβ₁ hγr₁).1
  have hvsB : apply s γ ∈ Qγ.B := (hsS.2.2.2.2 γ (hαOrd.isTransitive β₁ hβ₁I.2 hγβ₁) hγd).1
  have huFM : ForcesMem Pγ u (opairName ∅ vr (apply s γ)) Qγ.qLe :=
    (uniformForcesMem_iff_forcesMem Pγ (hTrans Pγ.P_mem (hK.subset huK))
      (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hvrB) (hTrans Qγ.B_mem hvsB)) Qγ.Q_le_mem).mp
      (hForU u (hK.subset huK) hur₁ huβ₀w)
  refine ⟨hγr₁, ?_⟩
  rw [hAppR₁]; change ZFSet.pair _ _ ∈ (Qγ.eval hK).le
  rw [Qγ.eval_le hK, ← val_opairName hK.one_mem]
  exact (truth_mem hK (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hvrB) (hTrans Qγ.B_mem hvsB))
    Qγ.Q_le_mem (isName_opairName Pγ.one_mem_P (Qγ.B_names _ hvrB) (Qγ.B_names _ hvsB))
    Qγ.Q_le_name).mpr ⟨u, huK, huFM⟩

/-- Helper for `csIter_shelah_limit_step`: forms the countable union `r = ⋃_m rSeq m ∈ P_α`
from the internal `ω`-sequence `seq : ω → P_α × N`. -/
private theorem csIter_limit_union_of_seq {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α N β_seq seq : ZFSet.{u}} (hα : α ∈ insert κ κ) (hNM : N ∈ M.carrier)
    (hSeqM : seq ∈ M.carrier) (hβFunc : ZFSet.IsFunc ZFSet.omega.{u} (N ∩ α) β_seq)
    (hβInc : ∀ m : ℕ, apply β_seq (zfNat.{u} m) ∈ apply β_seq (zfNat.{u} (m + 1)))
    (hSeqFunc : ZFSet.IsFunc ZFSet.omega.{u} (ZFSet.prod (csIterP M spec α) N) seq)
    (rSeq pSeq : ℕ → ZFSet.{u})
    (hSeqEq : ∀ m : ℕ, apply seq (zfNat.{u} m) = ZFSet.pair (rSeq m) (pSeq m))
    (hrIn : ∀ m : ℕ, rSeq m ∈ (csIterPoset M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2))).P)
    (hpN : ∀ m : ℕ, pSeq m ∈ N)
    (hStepR : ∀ m : ℕ, restrict (rSeq (m + 1)) (apply β_seq (zfNat.{u} m)) = rSeq m) :
    ∃ r ∈ (csIterPoset M spec hα).P,
      (∀ m : ℕ, restrict r (apply β_seq (zfNat.{u} m)) = rSeq m) ∧
      (∀ m : ℕ, rSeq m ⊆ r) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hαM := csIter_mem_M spec hα; have hαOrd := csIter_isOrdinal spec hα
  let Pα := csIterPoset M spec hα
  have hβIn : ∀ m : ℕ, apply β_seq (zfNat.{u} m) ∈ insert κ κ := fun m =>
    ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα
      (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2)
  have hβMono : ∀ {m n : ℕ}, m ≤ n → apply β_seq (zfNat.{u} m) ⊆ apply β_seq (zfNat.{u} n) := by
    intro m n hmn; induction hmn with
    | refl => exact fun _ hx => hx
    | @step k _ ih =>
      exact fun x hx => (hαOrd.mem (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega (k + 1)))).2).isTransitive _ (hβInc k) (ih hx)
  have hRestrStep : ∀ {m n : ℕ}, m ≤ n →
      restrict (rSeq n) (apply β_seq (zfNat.{u} m)) = rSeq m := by
    intro m n hmn; induction hmn with
    | refl =>
      have hrS := (mem_csIterP spec (hβIn m)).mp (hrIn m)
      ext z; rw [mem_restrict]
      exact ⟨fun h => h.1, fun hz => by
        obtain ⟨δ, v, rfl⟩ := hrS.2.1.1 z hz
        exact ⟨hz, δ, hrS.2.2.1 (mem_dom.mpr ⟨v, hz⟩), v, rfl⟩⟩
    | @step k hmk ih => rw [← restrict_restrict_of_subset (hβMono hmk), hStepR k, ih]
  let R := ZFSet.sep (fun x => ∃ n ∈ ZFSet.omega.{u}, ∃ p ∈ N,
      ZFSet.pair n (ZFSet.pair x p) ∈ seq) Pα.P
  have hRM : R ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hW (DefinablePred.bex_const hTrans hNM
      (DefinablePred.ex ((Delta0Pred.isPair hTrans TransitiveModel.nonempty 3 1 0).toDefinable.and
        (Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hSeqM 2 0).toDefinable)))).of_iff
      fun ρ hρ => by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨n, hn, p, hp, pr, _, hpr, hIn⟩ => ⟨n, hn, p, hp, hpr ▸ hIn⟩,
          fun ⟨n, hn, p, hp, hIn⟩ => ⟨n, hn, p, hp, ZFSet.pair (ρ 0) p,
            TransitiveModel.pair_mem (hρ 0) (hTrans hNM hp), rfl, hIn⟩⟩) Pα.P_mem
  have hRIff : ∀ x, x ∈ R ↔ ∃ m : ℕ, x = rSeq m := fun x => by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨_, n, hnW, p, _, hIn⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
      have hEq : ZFSet.pair x p = apply seq (zfNat.{u} m) :=
        (apply_eq_of_mem (isFunction_of_isFunc hSeqFunc) hIn).symm
      rw [hSeqEq m] at hEq; exact ⟨m, (ZFSet.pair_inj.mp hEq).1⟩
    · rintro ⟨m, rfl⟩
      have hβmSub := hαOrd.isTransitive _
        (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2
      have hxmP := csIterP_mono spec (csIter_mem_M spec (hβIn m)) hαM hβmSub (hrIn m)
      have hPairS := pair_apply_mem (isFunction_of_isFunc hSeqFunc)
        ((dom_eq_of_isFunc hSeqFunc).symm ▸ zfNat_mem_omega m)
      rw [hSeqEq m] at hPairS
      exact ⟨hxmP, zfNat m, zfNat_mem_omega m, pSeq m, hpN m, hPairS⟩
  have hRCnt : IsCountableIn M.carrier R := by
    let fR := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ x ∈ R, pr = ZFSet.pair n x ∧
        ∃ p ∈ N, ZFSet.pair n (ZFSet.pair x p) ∈ seq) (ZFSet.prod ZFSet.omega.{u} R)
    have hfRM : fR ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((DefinablePred.bex_const hTrans hW (DefinablePred.bex_const hTrans hRM
        ((Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).toDefinable.and
          (DefinablePred.bex_const hTrans hNM (DefinablePred.ex
            ((Delta0Pred.isPair hTrans TransitiveModel.nonempty 2 1 0).toDefinable.and
              (Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hSeqM 3 0).toDefinable)))))
        |>.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ]
          exact exists_congr fun n => and_congr_right fun _ => exists_congr fun x =>
            and_congr_right fun hxR => and_congr_right fun _ => exists_congr fun p =>
              and_congr_right fun hp' =>
                ⟨fun ⟨pr, _, hpr, hIn⟩ => hpr ▸ hIn, fun hIn => ⟨ZFSet.pair x p,
                  TransitiveModel.pair_mem (hTrans hRM hxR) (hTrans hNM hp'), rfl, hIn⟩⟩))
      (TransitiveModel.prod_mem hW hRM)
    have hfRSurj : IsSurjection ZFSet.omega.{u} R fR := by
      refine ⟨⟨ZFSet.sep_subset, fun n hn => ?_⟩, fun x hxR => ?_⟩
      · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
        have hPairS := pair_apply_mem (isFunction_of_isFunc hSeqFunc)
          ((dom_eq_of_isFunc hSeqFunc).symm ▸ hn)
        rw [hSeqEq m] at hPairS
        refine ⟨rSeq m, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, (hRIff _).mpr ⟨m, rfl⟩⟩,
          zfNat m, hn, rSeq m, (hRIff _).mpr ⟨m, rfl⟩, rfl, pSeq m, hpN m, hPairS⟩, fun y hy => ?_⟩
        obtain ⟨_, _, _, _, _, hEq, p', _, hIn'⟩ := ZFSet.mem_sep.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hSeqFunc).2 _ _ _ hIn' hPairS)).1
      · obtain ⟨m, rfl⟩ := (hRIff x).mp hxR
        have hPairS := pair_apply_mem (isFunction_of_isFunc hSeqFunc)
          ((dom_eq_of_isFunc hSeqFunc).symm ▸ zfNat_mem_omega m)
        rw [hSeqEq m] at hPairS
        exact ⟨zfNat m, zfNat_mem_omega m, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨zfNat_mem_omega m, hxR⟩, zfNat m, zfNat_mem_omega m, rSeq m, hxR, rfl,
          pSeq m, hpN m, hPairS⟩⟩
    exact hasInjectionIn_of_hasSurjectionIn hRM hW ⟨fR, hfRM, hfRSurj⟩
  let r := ZFSet.sUnion R
  have hrRestrM : ∀ m : ℕ, restrict r (apply β_seq (zfNat.{u} m)) = rSeq m := fun m => by
    ext z; rw [mem_restrict, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨⟨x, hxR, hzx⟩, γ, hγβ, v, rfl⟩
      obtain ⟨n, rfl⟩ := (hRIff x).mp hxR
      rcases Nat.le_total m n with hmn | hnm
      · rw [← hRestrStep hmn]; exact mem_restrict.mpr ⟨hzx, γ, hγβ, v, rfl⟩
      · rw [← hRestrStep hnm] at hzx; exact (mem_restrict.mp hzx).1
    · intro hzm
      have hrS := (mem_csIterP spec (hβIn m)).mp (hrIn m)
      obtain ⟨γ, v, rfl⟩ := hrS.2.1.1 z hzm
      exact ⟨⟨rSeq m, (hRIff _).mpr ⟨m, rfl⟩, hzm⟩, γ, hrS.2.2.1 (mem_dom.mpr ⟨v, hzm⟩), v, rfl⟩
  have hUnion := csIter_limit_union spec hα hRM hRCnt
    (fun x hxR => by
      obtain ⟨m, rfl⟩ := (hRIff x).mp hxR
      have hβmI := ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega m))
      exact csIterP_mono spec (csIter_mem_M spec (hβIn m)) hαM
        (hαOrd.isTransitive _ hβmI.2) (hrIn m))
    (fun x₁ hx₁ x₂ hx₂ γ v₁ v₂ h1 h2 => by
      obtain ⟨m₁, rfl⟩ := (hRIff x₁).mp hx₁; obtain ⟨m₂, rfl⟩ := (hRIff x₂).mp hx₂
      rcases Nat.le_total m₁ m₂ with hle | hle
      · rw [← hRestrStep hle] at h1
        exact ((mem_csIterP spec (hβIn m₂)).mp (hrIn m₂)).2.1.2 γ v₁ v₂ (mem_restrict.mp h1).1 h2
      · rw [← hRestrStep hle] at h2
        exact ((mem_csIterP spec (hβIn m₁)).mp (hrIn m₁)).2.1.2 γ v₁ v₂ h1 (mem_restrict.mp h2).1)
    (fun x hxR γ hγd => by
      obtain ⟨m, rfl⟩ := (hRIff x).mp hxR
      have hγβm := ((mem_csIterP spec (hβIn m)).mp (hrIn m)).2.2.1 hγd
      have hγSub := (hαOrd.mem (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2).isTransitive γ hγβm
      rw [← restrict_restrict_of_subset hγSub, hrRestrM m])
  exact ⟨r, hUnion.1, hrRestrM,
    fun m z hz => ZFSet.mem_sUnion.mpr ⟨rSeq m, (hRIff _).mpr ⟨m, rfl⟩, hz⟩⟩

/-- Helper for `csIter_limit_coord_le`: given `γ ∈ β_{k+1} \ β_k` and `restrict r γ ∈ K`,
shows `restrict (val Kk (pSeq k)) γ ∈ K`. -/
private theorem csIter_limit_restrict_in_K {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {θ N α β_seq r : ZFSet.{u}} (hθM : θ ∈ M.carrier)
    (hθReg : IsRegularCardinalIn M.carrier θ) (hWθ : ZFSet.omega.{u} ∈ θ) (hα : α ∈ insert κ κ)
    (hPowαH : TransitiveModel.powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPαN : csIterP M spec α ∈ N) (hLeαN : csIterLe M spec α ∈ N)
    (hβFunc : ZFSet.IsFunc ZFSet.omega.{u} (N ∩ α) β_seq)
    (rSeq pSeq : ℕ → ZFSet.{u}) (hrP : r ∈ (csIterPoset M spec hα).P)
    (hrRestrM : ∀ m : ℕ, restrict r (apply β_seq (zfNat.{u} m)) = rSeq m)
    (hrSubM : ∀ m : ℕ, rSeq m ⊆ r)
    (hrIn : ∀ m : ℕ, rSeq m ∈ (csIterPoset M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2))).P)
    (hpN : ∀ m : ℕ, pSeq m ∈ N)
    (hpName : ∀ m : ℕ, IsName (csIterPoset M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2))).P (pSeq m))
    (hFM : ∀ m : ℕ, CSIterForcesMemP M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2)) hα (rSeq m) (pSeq m))
    (hStepCL : ∀ (k : ℕ) (γ : ZFSet.{u}) (hγβ1 : γ ∈ apply β_seq (zfNat.{u} (k + 1))),
      γ ∉ apply β_seq (zfNat.{u} k) →
      let hβkIn := ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα
        (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega k))).2)
      let hγκ := csIter_subset_kappa spec hα ((csIter_isOrdinal spec hα).isTransitive _
        (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega (k + 1)))).2 hγβ1)
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγκ)) K),
        restrict (rSeq (k + 1)) γ ∈ K →
        let Kk := { p | p ∈ (csIterPoset M spec hβkIn).P ∧ p ∈ K }
        γ ∈ dom (val Kk (pSeq k)) →
          γ ∈ dom (rSeq (k + 1)) ∧ ((csIterStageQ M spec hγκ).eval hK).Le
            (val K (apply (rSeq (k + 1)) γ)) (val K (apply (val Kk (pSeq k)) γ)))
    {k : ℕ} {γ : ZFSet.{u}} (hγα : γ ∈ α) (hγN : γ ∈ N)
    (hγβk1 : γ ∈ apply β_seq (zfNat.{u} (k + 1)))
    (hβkSubγ : apply β_seq (zfNat.{u} k) ⊆ γ)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric
      (csIterPoset M spec (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα hγα))) K)
    (hrγK : restrict r γ ∈ K) :
    let hβkIn := ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα
      (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega k))).2)
    restrict (val { p | p ∈ (csIterPoset M spec hβkIn).P ∧ p ∈ K } (pSeq k)) γ ∈ K := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hαM := csIter_mem_M spec hα; have hαOrd := csIter_isOrdinal spec hα
  have hγκ := csIter_subset_kappa spec hα hγα
  have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγκ
  have hγOrd := spec.κ_ord.mem hγκ; have hγM : γ ∈ M.carrier := hTrans spec.κ_mem hγκ
  have hβIn : ∀ j : ℕ, apply β_seq (zfNat.{u} j) ∈ insert κ κ := fun j =>
    ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα
      (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega j))).2)
  have hγSubβk1 : γ ⊆ apply β_seq (zfNat.{u} (k + 1)) := (hαOrd.mem (ZFSet.mem_inter.mp
    (apply_mem_codomain hβFunc (zfNat_mem_omega (k + 1)))).2).isTransitive γ hγβk1
  let Kk := { p | p ∈ (csIterPoset M spec (hβIn k)).P ∧ p ∈ K }
  have hKk : IsGeneric (csIterPoset M spec (hβIn k)) Kk :=
    csIter_generic_restrict spec (hβIn k) hγIn hβkSubγ hK
  have hrkKk : rSeq k ∈ Kk := by
    have hR : restrict (restrict r γ) (apply β_seq (zfNat.{u} k)) = rSeq k := by
      rw [restrict_restrict_of_subset hβkSubγ, hrRestrM k]
    exact ⟨hrIn k, hR ▸ hK.upward hrγK (csIterP_mono spec (csIter_mem_M spec (hβIn k)) hγM hβkSubγ
      (csIterP_restrict_mem spec (csIter_isOrdinal spec (hβIn k))
        (csIter_mem_M spec (hβIn k)) hγM (hK.subset hrγK)))
      (csIter_le_restrict_self spec (hβIn k) hγIn hβkSubγ (hK.subset hrγK))⟩
  have hdkP := (hFM k Kk hKk hrkKk).1
  have hβkI := ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega k))
  obtain ⟨pkγ, hpkγN, hpkγName, hpkγVal⟩ := csIter_restrict_name_in_submodel spec hθM hθReg hWθ
    hα hPowαH hEl hPαN hLeαN (hβIn k) (hαOrd.isTransitive _ hβkI.2) hβkI.1 hγN (hpN k) (hpName k)
  have hRrk : restrict (restrict r γ) (apply β_seq (zfNat.{u} k)) = rSeq k := by
    rw [restrict_restrict_of_subset hβkSubγ, hrRestrM k]
  have hFMkγ : CSIterForcesMemP M spec (hβIn k) hγIn
      (restrict (restrict r γ) (apply β_seq (zfNat.{u} k))) pkγ := by
    rw [hRrk]; intro G hG hrkG
    obtain ⟨hvP, hvR⟩ := hFM k G hG hrkG
    rw [hpkγVal G hG hvP, restrict_restrict_of_subset hβkSubγ]
    exact ⟨csIterP_restrict_mem spec hγOrd hγM hαM hvP, hvR⟩
  have hCLkγ : CSIterCoordLe M spec (hβIn k) hγIn (restrict r γ) pkγ := by
    intro δ hδγ hδβk; dsimp only; intro K' hK' hrγδK' hδd'
    have hδβk1 : δ ∈ apply β_seq (zfNat.{u} (k + 1)) := hγSubβk1 hδγ
    have hδSubγ : δ ⊆ γ := hγOrd.isTransitive δ hδγ
    have hδSubβk1 : δ ⊆ apply β_seq (zfNat.{u} (k + 1)) := fun x hx => hγSubβk1 (hδSubγ hx)
    have hRδEq : restrict (rSeq (k + 1)) δ = restrict (restrict r γ) δ := by
      rw [restrict_restrict_of_subset hδSubγ, ← hrRestrM (k + 1),
        restrict_restrict_of_subset hδSubβk1]
    have hβkSubδ : apply β_seq (zfNat.{u} k) ⊆ δ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (csIter_isOrdinal spec (hβIn k)) (hγOrd.mem hδγ)
        with h | rfl | h
      · exact (hγOrd.mem hδγ).isTransitive _ h
      · exact fun _ hx => hx
      · exact (hδβk h).elim
    let K'k := { p | p ∈ (csIterPoset M spec (hβIn k)).P ∧ p ∈ K' }
    have hK'k : IsGeneric (csIterPoset M spec (hβIn k)) K'k :=
      csIter_generic_restrict spec (hβIn k) _ hβkSubδ hK'
    have hrkK'k : rSeq k ∈ K'k := by
      have hR0 : restrict (restrict (restrict r γ) δ) (apply β_seq (zfNat.{u} k)) = rSeq k := by
        rw [restrict_restrict_of_subset hβkSubδ, restrict_restrict_of_subset hβkSubγ, hrRestrM k]
      exact ⟨hrIn k, hR0 ▸ hK'.upward hrγδK' (csIterP_mono spec (csIter_mem_M spec (hβIn k))
        (hTrans hγM hδγ) hβkSubδ (csIterP_restrict_mem spec (csIter_isOrdinal spec (hβIn k))
          (csIter_mem_M spec (hβIn k)) (hTrans hγM hδγ) (hK'.subset hrγδK')))
        (csIter_le_restrict_self spec (hβIn k) _ hβkSubδ (hK'.subset hrγδK'))⟩
    have hvP := (hFM k K'k hK'k hrkK'k).1
    rw [hpkγVal K'k hK'k hvP] at hδd'
    have hδdFull : δ ∈ dom (val K'k (pSeq k)) := by
      obtain ⟨v, hv⟩ := mem_dom.mp hδd'; exact mem_dom.mpr ⟨v, (mem_restrict.mp hv).1⟩
    obtain ⟨hδrk1, hLeδ⟩ := hStepCL k δ hδβk1 hδβk K' hK' (hRδEq.symm ▸ hrγδK') hδdFull
    have hAppR : apply (restrict r γ) δ = apply (rSeq (k + 1)) δ := by
      have hPair := pair_apply_mem ((mem_csIterP spec (hβIn (k + 1))).mp (hrIn (k + 1))).2.1 hδrk1
      have hInR : ZFSet.pair δ (apply (rSeq (k + 1)) δ) ∈ restrict r γ :=
        mem_restrict.mpr ⟨hrSubM (k + 1) hPair, δ, hδγ, _, rfl⟩
      exact apply_eq_of_mem ((mem_csIterP spec hγIn).mp
        (csIterP_restrict_mem spec hγOrd hγM hαM hrP)).2.1 hInR
    have hAppV : apply (val K'k pkγ) δ = apply (val K'k (pSeq k)) δ := by
      rw [hpkγVal K'k hK'k hvP]
      exact apply_eq_of_mem ((mem_csIterP spec hγIn).mp
        (csIterP_restrict_mem spec hγOrd hγM hαM hvP)).2.1
        (mem_restrict.mpr ⟨pair_apply_mem ((mem_csIterP spec hα).mp hvP).2.1 hδdFull,
          δ, hδγ, _, rfl⟩)
    have hδInRγ : δ ∈ dom (restrict r γ) := by
      obtain ⟨v, hv⟩ := mem_dom.mp hδrk1
      exact mem_dom.mpr ⟨v, mem_restrict.mpr ⟨hrSubM (k + 1) hv, δ, hδγ, v, rfl⟩⟩
    exact ⟨hδInRγ, by rw [hAppR, hAppV]; exact hLeδ⟩
  have hMem := csIter_forces_mem_G_of_coord_le spec (hβIn k) hγIn hβkSubγ
    (csIterP_restrict_mem spec hγOrd hγM hαM hrP) (hTrans hEl.1 hpkγN) hpkγName hFMkγ hCLkγ
    hK hrγK
  rwa [hpkγVal Kk hKk hdkP] at hMem

/-- Helper for `csIter_shelah_limit_step`: proves `CSIterCoordLe M spec (hβIn m) hα r (pSeq m)`
for every `m : ℕ` along the countable limit union `r`. -/
private theorem csIter_limit_coord_le {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {θ N α β_seq D_seq r : ZFSet.{u}} (hθM : θ ∈ M.carrier)
    (hθReg : IsRegularCardinalIn M.carrier θ) (hWθ : ZFSet.omega.{u} ∈ θ) (hα : α ∈ insert κ κ)
    (hPowαH : TransitiveModel.powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPαN : csIterP M spec α ∈ N) (hLeαN : csIterLe M spec α ∈ N)
    (hβFunc : ZFSet.IsFunc ZFSet.omega.{u} (N ∩ α) β_seq)
    (hβInc : ∀ m : ℕ, apply β_seq (zfNat.{u} m) ∈ apply β_seq (zfNat.{u} (m + 1)))
    (hβCof : ∀ γ ∈ N, γ ∈ α → ∃ m : ℕ, γ ∈ apply β_seq (zfNat.{u} m))
    (rSeq pSeq : ℕ → ZFSet.{u}) (hrP : r ∈ (csIterPoset M spec hα).P)
    (hrRestrM : ∀ m : ℕ, restrict r (apply β_seq (zfNat.{u} m)) = rSeq m)
    (hrSubM : ∀ m : ℕ, rSeq m ⊆ r)
    (hrIn : ∀ m : ℕ, rSeq m ∈ (csIterPoset M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2))).P)
    (hpN : ∀ m : ℕ, pSeq m ∈ N)
    (hpName : ∀ m : ℕ, IsName (csIterPoset M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2))).P (pSeq m))
    (hrGen : ∀ m : ℕ, IsNGenericIn M.carrier (csIterPoset M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2))) N (rSeq m))
    (hFM : ∀ m : ℕ, CSIterForcesMemP M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2)) hα (rSeq m) (pSeq m))
    (hFD : ∀ m : ℕ, CSIterForcesDenseLe M spec
      (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα
        (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2))
      (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα
        (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega (m + 1)))).2))
      hα (apply D_seq (zfNat.{u} m)) (rSeq (m + 1)) (pSeq m) (pSeq (m + 1)))
    (hStepCL : ∀ (k : ℕ) (γ : ZFSet.{u}) (hγβ1 : γ ∈ apply β_seq (zfNat.{u} (k + 1))),
      γ ∉ apply β_seq (zfNat.{u} k) →
      let hβkIn := ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα
        (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega k))).2)
      let hγκ := csIter_subset_kappa spec hα ((csIter_isOrdinal spec hα).isTransitive _
        (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega (k + 1)))).2 hγβ1)
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγκ)) K),
        restrict (rSeq (k + 1)) γ ∈ K →
        let Kk := { p | p ∈ (csIterPoset M spec hβkIn).P ∧ p ∈ K }
        γ ∈ dom (val Kk (pSeq k)) →
          γ ∈ dom (rSeq (k + 1)) ∧ ((csIterStageQ M spec hγκ).eval hK).Le
            (val K (apply (rSeq (k + 1)) γ)) (val K (apply (val Kk (pSeq k)) γ))) (m : ℕ) :
    CSIterCoordLe M spec (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα
      (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2)) hα r (pSeq m) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hαM := csIter_mem_M spec hα; have hαOrd := csIter_isOrdinal spec hα
  let Pα := csIterPoset M spec hα
  have hβIn : ∀ j : ℕ, apply β_seq (zfNat.{u} j) ∈ insert κ κ := fun j =>
    ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα
      (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega j))).2)
  have hβMono : ∀ {i j : ℕ}, i ≤ j → apply β_seq (zfNat.{u} i) ⊆ apply β_seq (zfNat.{u} j) := by
    intro i j hij; induction hij with
    | refl => exact fun _ hx => hx
    | @step t _ ih =>
      exact fun x hx => (hαOrd.mem (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega (t + 1)))).2).isTransitive _ (hβInc t) (ih hx)
  intro γ hγα hγβm; dsimp only; intro K hK hrγK hγd
  have hγκ := csIter_subset_kappa spec hα hγα
  have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγκ
  have hγOrd := spec.κ_ord.mem hγκ; have hγM : γ ∈ M.carrier := hTrans spec.κ_mem hγκ
  let Pγ := csIterPoset M spec hγIn; let Qγ := csIterStageQ M spec hγκ
  have hβmSubγ : apply β_seq (zfNat.{u} m) ⊆ γ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (csIter_isOrdinal spec (hβIn m)) hγOrd with h | rfl | h
    · exact hγOrd.isTransitive _ h
    · exact fun _ hx => hx
    · exact (hγβm h).elim
  let Km := { p | p ∈ (csIterPoset M spec (hβIn m)).P ∧ p ∈ K }
  have hKm : IsGeneric (csIterPoset M spec (hβIn m)) Km :=
    csIter_generic_restrict spec (hβIn m) hγIn hβmSubγ hK
  have hrmKm : rSeq m ∈ Km := by
    have hR : restrict (restrict r γ) (apply β_seq (zfNat.{u} m)) = rSeq m := by
      rw [restrict_restrict_of_subset hβmSubγ, hrRestrM m]
    exact ⟨hrIn m, hR ▸ hK.upward hrγK (csIterP_mono spec (csIter_mem_M spec (hβIn m)) hγM hβmSubγ
      (csIterP_restrict_mem spec (csIter_isOrdinal spec (hβIn m))
        (csIter_mem_M spec (hβIn m)) hγM (hK.subset hrγK)))
      (csIter_le_restrict_self spec (hβIn m) hγIn hβmSubγ (hK.subset hrγK))⟩
  have hdmP : val Km (pSeq m) ∈ Pα.P := (hFM m Km hKm hrmKm).1
  have hβmI := ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega m))
  obtain ⟨hPmN, hLemN, hPowmH⟩ := csIter_reflect_stage spec hθM hθReg hα hPowαH hEl hPαN hLeαN
    (hβIn m) (hαOrd.isTransitive _ hβmI.2) hβmI.1
  have hdmN : val Km (pSeq m) ∈ N := eval_mem_submodel_of_generic M _ hθM hθReg hWθ hPowmH hEl
    hPmN hLemN hPαN (hpN m) (hpName m) (hrGen m) hKm hrmKm hdmP
  have hDomN : dom (val Km (pSeq m)) ∈ N := by
    have hdmS := (mem_csIterP spec hα).mp hdmP
    have hDomH : dom (val Km (pSeq m)) ∈ heredCardLtIn M.carrier θ :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 (dom_mem hdmS.1)
        (sUnion_mem_heredCardLtIn hθM hθReg hWθ (sUnion_mem_heredCardLtIn hθM hθReg hWθ
          (hEl.2.2.1 hdmN))) fun x hx => by
          obtain ⟨v, hxv⟩ := mem_dom.mp hx
          exact ZFSet.mem_sUnion.mpr ⟨{x}, ZFSet.mem_sUnion.mpr ⟨ZFSet.pair x v, hxv,
            ZFSet.mem_pair.mpr (Or.inl rfl)⟩, ZFSet.mem_singleton.mpr rfl⟩
    obtain ⟨φD, _, hφD⟩ := (PureDelta0.ball 0 (PureDelta0.mem_dom 0 2)).and
      (PureDelta0.ball_dom 1 (PureDelta0.mem 0 1))
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φD) (ρ := fun _ => val Km (pSeq m))
      (fun _ => hdmN) hDomH fun X hXH => ?_
    rw [hφD { z | z ∈ heredCardLtIn M.carrier θ }
      (fun _ _ ha hb => heredCardLtIn_isTransitive hθM hθReg.1 _ ha hb) _
      (fun i => by cases i <;> [exact hXH; exact hEl.2.2.1 hdmN])]
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z => ⟨h1 z, h2 z⟩,
      fun h => h ▸ ⟨fun _ hz => hz, fun _ hz => hz⟩⟩
  have hγN : γ ∈ N := elemSubmodel_countable_subset hθM hθReg hWθ hEl.2.2 hDomN
    ((mem_csIterP spec hα).mp hdmP).2.2.2.1 hγd
  obtain ⟨n₀, hγn₀⟩ := hβCof γ hγN hγα
  have hExK : ∃ k : ℕ, m ≤ k ∧ γ ∉ apply β_seq (zfNat.{u} k) ∧
      γ ∈ apply β_seq (zfNat.{u} (k + 1)) := by
    have hFind : ∀ d : ℕ, γ ∈ apply β_seq (zfNat.{u} (m + d)) →
        ∃ k : ℕ, m ≤ k ∧ γ ∉ apply β_seq (zfNat.{u} k) ∧
          γ ∈ apply β_seq (zfNat.{u} (k + 1)) := by
      intro d; induction d with
      | zero => intro h; exact (hγβm h).elim
      | succ d' ih =>
        intro hIn
        by_cases hPrev : γ ∈ apply β_seq (zfNat.{u} (m + d'))
        · exact ih hPrev
        · exact ⟨m + d', Nat.le_add_right m d', hPrev, hIn⟩
    exact hFind (n₀ - m) (hβMono (by omega : n₀ ≤ m + (n₀ - m)) hγn₀)
  obtain ⟨k, hmk, hγβk, hγβk1⟩ := hExK
  have hβkSubγ : apply β_seq (zfNat.{u} k) ⊆ γ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (csIter_isOrdinal spec (hβIn k)) hγOrd with h | rfl | h
    · exact hγOrd.isTransitive _ h
    · exact fun _ hx => hx
    · exact (hγβk h).elim
  have hChain : ∀ j : ℕ, m ≤ j → j ≤ k →
      let Kj := { p | p ∈ (csIterPoset M spec (hβIn j)).P ∧ p ∈ K }
      Pα.Le (val Kj (pSeq j)) (val Km (pSeq m)) := by
    intro j hmj hjk; induction hmj with
    | refl => exact Pα.le_refl _ hdmP
    | @step i hmi ih =>
      have hiSubγ : apply β_seq (zfNat.{u} (i + 1)) ⊆ γ := fun x hx => hβkSubγ (hβMono hjk hx)
      let Ki1 := { p | p ∈ (csIterPoset M spec (hβIn (i + 1))).P ∧ p ∈ K }
      have hKi1 : IsGeneric (csIterPoset M spec (hβIn (i + 1))) Ki1 :=
        csIter_generic_restrict spec (hβIn (i + 1)) hγIn hiSubγ hK
      have hri1Ki1 : rSeq (i + 1) ∈ Ki1 := by
        have hR : restrict (restrict r γ) (apply β_seq (zfNat.{u} (i + 1))) = rSeq (i + 1) := by
          rw [restrict_restrict_of_subset hiSubγ, hrRestrM (i + 1)]
        exact ⟨hrIn (i + 1), hR ▸ hK.upward hrγK
          (csIterP_mono spec (csIter_mem_M spec (hβIn (i + 1))) hγM hiSubγ
            (csIterP_restrict_mem spec (csIter_isOrdinal spec (hβIn (i + 1)))
              (csIter_mem_M spec (hβIn (i + 1))) hγM (hK.subset hrγK)))
          (csIter_le_restrict_self spec (hβIn (i + 1)) hγIn hiSubγ (hK.subset hrγK))⟩
      have hStepLe := (hFD i Ki1 hKi1 hri1Ki1).2
      have hSame : { p | p ∈ (csIterPoset M spec (hβIn i)).P ∧ p ∈ Ki1 } =
          { p | p ∈ (csIterPoset M spec (hβIn i)).P ∧ p ∈ K } := by
        ext p; exact ⟨fun h => ⟨h.1, h.2.2⟩, fun h => ⟨h.1,
          csIterP_mono spec (csIter_mem_M spec (hβIn i)) (csIter_mem_M spec (hβIn (i + 1)))
            (hβMono (Nat.le_succ i)) h.1, h.2⟩⟩
      rw [hSame] at hStepLe
      exact hStepLe.trans (ih (Nat.le_of_succ_le hjk))
  let Kk := { p | p ∈ (csIterPoset M spec (hβIn k)).P ∧ p ∈ K }
  have hKk : IsGeneric (csIterPoset M spec (hβIn k)) Kk :=
    csIter_generic_restrict spec (hβIn k) hγIn hβkSubγ hK
  have hrkKk : rSeq k ∈ Kk := by
    have hR : restrict (restrict r γ) (apply β_seq (zfNat.{u} k)) = rSeq k := by
      rw [restrict_restrict_of_subset hβkSubγ, hrRestrM k]
    exact ⟨hrIn k, hR ▸ hK.upward hrγK (csIterP_mono spec (csIter_mem_M spec (hβIn k)) hγM hβkSubγ
      (csIterP_restrict_mem spec (csIter_isOrdinal spec (hβIn k))
        (csIter_mem_M spec (hβIn k)) hγM (hK.subset hrγK)))
      (csIter_le_restrict_self spec (hβIn k) hγIn hβkSubγ (hK.subset hrγK))⟩
  have hLeKM : Pα.Le (val Kk (pSeq k)) (val Km (pSeq m)) := hChain k hmk (le_refl k)
  have hγdk : γ ∈ dom (val Kk (pSeq k)) := ((csIterPoset_le_iff spec hα).mp hLeKM).2.2.1 hγd
  have hγSubβk1 : γ ⊆ apply β_seq (zfNat.{u} (k + 1)) := (hαOrd.mem (ZFSet.mem_inter.mp
    (apply_mem_codomain hβFunc (zfNat_mem_omega (k + 1)))).2).isTransitive γ hγβk1
  have hrk1γEq : restrict (rSeq (k + 1)) γ = restrict r γ := by
    rw [← hrRestrM (k + 1), restrict_restrict_of_subset hγSubβk1]
  obtain ⟨hγrk1, hLeRk⟩ := hStepCL k γ hγβk1 hγβk K hK (hrk1γEq.symm ▸ hrγK) hγdk
  have hdkP := (hFM k Kk hKk hrkKk).1
  have hdkγK : restrict (val Kk (pSeq k)) γ ∈ K :=
    csIter_limit_restrict_in_K spec hθM hθReg hWθ hα hPowαH hEl hPαN hLeαN hβFunc rSeq pSeq
      hrP hrRestrM hrSubM hrIn hpN hpName hFM hStepCL hγα hγN hγβk1 hβkSubγ hK hrγK
  have hLeKM_γ : (Qγ.eval hK).Le (val K (apply (val Kk (pSeq k)) γ))
      (val K (apply (val Km (pSeq m)) γ)) := by
    have h1 := ((csIterPoset_le_iff spec hα).mp hLeKM).2.2.2 γ hγα hγd
    dsimp only at h1
    have hdkB := (((mem_csIterP spec hα).mp hdkP).2.2.2.2 γ hγα hγdk).1
    have hdmB := (((mem_csIterP spec hα).mp hdmP).2.2.2.2 γ hγα hγd).1
    change ZFSet.pair _ _ ∈ (Qγ.eval hK).le
    rw [Qγ.eval_le hK, ← val_opairName hK.one_mem]
    exact (truth_mem hK (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hdkB) (hTrans Qγ.B_mem hdmB))
      Qγ.Q_le_mem (isName_opairName Pγ.one_mem_P (Qγ.B_names _ hdkB) (Qγ.B_names _ hdmB))
      Qγ.Q_le_name).mpr ⟨restrict (val Kk (pSeq k)) γ, hdkγK, h1⟩
  have hγr : γ ∈ dom r := by
    obtain ⟨v, hv⟩ := mem_dom.mp hγrk1; exact mem_dom.mpr ⟨v, hrSubM (k + 1) hv⟩
  have hAppEq : apply r γ = apply (rSeq (k + 1)) γ :=
    apply_eq_of_mem ((mem_csIterP spec hα).mp hrP).2.1
      (hrSubM (k + 1) (pair_apply_mem
        ((mem_csIterP spec (hβIn (k + 1))).mp (hrIn (k + 1))).2.1 hγrk1))
  exact ⟨hγr, hAppEq.symm ▸ hLeRk.trans hLeKM_γ⟩

/-- **Limit Step of Shelah's Fundamental Properness Preservation Theorem**:
if `α ∈ insert κ κ` is a limit ordinal and `CSIterShelahIH M spec δ` holds for all `δ ∈ α`,
then `CSIterShelahIH M spec α` holds! -/
theorem csIter_shelah_limit_step {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α : ZFSet.{u}} (hα : α ∈ insert κ κ) (hαLim : ∀ γ ∈ α, insert γ γ ∈ α)
    (hIH : ∀ δ (hδ : δ ∈ α), CSIterShelahIH M spec
      (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα hδ))) :
    CSIterShelahIH M spec hα := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hαM := csIter_mem_M spec hα; have hαOrd := csIter_isOrdinal spec hα
  let Pα := csIterPoset M spec hα
  intro θ N β q p_dot hθM hθReg h1θ hPowαH hEl hPαN hLeαN hβ hβα hβN hqP hqGen hpN hpName hFM
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  by_cases hβEq : β = α
  · subst β
    have hqRestr : restrict q α = q := by
      have hqS := (mem_csIterP spec hα).mp hqP
      ext z; rw [mem_restrict]
      exact ⟨fun h => h.1, fun hz => by
        obtain ⟨δ, v, rfl⟩ := hqS.2.1.1 z hz
        exact ⟨hz, δ, hqS.2.2.1 (mem_dom.mpr ⟨v, hz⟩), v, rfl⟩⟩
    exact ⟨q, hqP, hqRestr, hqGen, fun δ hδ hδNot => (hδNot hδ).elim⟩
  have hβαMem : β ∈ α := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (csIter_isOrdinal spec hβ) hαOrd with h | h | h
    · exact h
    · exact (hβEq h).elim
    · exact (ZFSet.mem_irrefl α (hβα h)).elim
  obtain ⟨β_seq, hβsM, hβFunc, hβ0, hβInc, hβCof⟩ :=
    csIter_limit_cofinal_seq hθM hθReg hWθ hEl hαM hαOrd hαLim hβαMem hβN
  let 𝒟 := ZFSet.sep (fun D => D ⊆ Pα.P ∧ Pα.IsDense D) N
  have h𝒟M : 𝒟 ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ x ∈ ρ 0, x ∈ ρ 1) ∧ ∀ x ∈ ρ 1, ∃ y ∈ ρ 0, ZFSet.pair y x ∈ ρ 2) :=
      (PureDelta0.ball 0 (PureDelta0.mem 0 2)).and
        (PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 4)))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [Pα.P, Pα.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> [exact Pα.P_mem; exact Pα.le_mem])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.IsDense, ForcingPoset.Le]; rfl) hEl.1
  have hPαIn𝒟 : Pα.P ∈ 𝒟 :=
    ZFSet.mem_sep.mpr ⟨hPαN, fun _ hx => hx, fun p hp => ⟨p, hp, Pα.le_refl p hp⟩⟩
  obtain ⟨D_seq, hDsM, hDSurj⟩ := hasSurjectionIn_of_hasInjectionIn h𝒟M hW hPαIn𝒟
    (isCountableIn_of_subset h𝒟M hEl.1 ZFSet.sep_subset hEl.2.1)
  have hβIn : ∀ m : ℕ, apply β_seq (zfNat.{u} m) ∈ insert κ κ := fun m =>
    ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα
      (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2)
  have hStep0 : ∃ z ∈ ZFSet.prod Pα.P N,
      CSIterLimitStep M spec α N β_seq D_seq (zfNat.{u} 0) (ZFSet.pair q p_dot) z := by
    have hqP0 : q ∈ (csIterPoset M spec (hβIn 0)).P := hβ0.symm ▸ hqP
    have hqGen0 : IsNGenericIn M.carrier (csIterPoset M spec (hβIn 0)) N q := hβ0.symm ▸ hqGen
    have hpName0 : IsName (csIterPoset M spec (hβIn 0)).P p_dot := hβ0.symm ▸ hpName
    have hFM0 : CSIterForcesMemP M spec (hβIn 0) hα q p_dot := by
      intro G hG hqG; rw [hβ0]; exact hFM G (hβ0 ▸ hG) hqG
    exact csIter_limit_step_exists spec hθM hθReg h1θ hα hPowαH hEl hPαN hLeαN hβFunc (hβInc 0)
      hDSurj.1 (hIH _ (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega 1))).2)
      hqP0 hqGen0 hpN hpName0 hFM0
  have hStepSucc : ∀ (j : ℕ) (st₀ st : ZFSet.{u}), st ∈ ZFSet.prod Pα.P N →
      CSIterLimitStep M spec α N β_seq D_seq (zfNat.{u} j) st₀ st →
      ∃ z ∈ ZFSet.prod Pα.P N, CSIterLimitStep M spec α N β_seq D_seq (zfNat.{u} (j + 1)) st z := by
    intro j st₀ st _ hSt
    obtain ⟨r0, p0, r1, p1, hE0, hE1, β0', _, hβ0'P, β1', _, hβ1'P, D', _, _,
      pr0, _, _, P0', le0', rfl, pr1, _, hGr1, P1', le1', rfl,
      hr1P, _, hp1N, hp1Name, hC1, hC2, _, _⟩ := hSt
    have hβ1Eq : β1' = apply β_seq (zfNat.{u} (j + 1)) :=
      (apply_eq_of_mem (isFunction_of_isFunc hβFunc) hβ1'P).symm
    subst hβ1Eq
    obtain ⟨_, rfl, rfl⟩ := (pair_mem_wfRecGraph_csIter spec).mp hGr1
    have hr1Gen : IsNGenericIn M.carrier (csIterPoset M spec (hβIn (j + 1))) N r1 :=
      ⟨hr1P, fun E hEN hESub hEDense w hwr => by
        obtain ⟨a, haE, haN, v, hvP, hvw, hva⟩ := hC1 E hEN ⟨hESub, hEDense⟩ w hwr.mem_left hwr
        exact ⟨a, ZFSet.mem_inter.mpr ⟨haE, haN⟩, v, hvP, hvw, hva⟩⟩
    have hFM1 : CSIterForcesMemP M spec (hβIn (j + 1)) hα r1 p1 :=
      (csIterForcesMemP_iff_uniform spec (hβIn (j + 1)) hα hr1P (hTrans hEl.1 hp1N) hp1Name).mpr hC2
    rw [hE1]
    exact csIter_limit_step_exists spec hθM hθReg h1θ hα hPowαH hEl hPαN hLeαN hβFunc
      (hβInc (j + 1)) hDSurj.1
      (hIH _ (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega (j + 2)))).2)
      hr1P hr1Gen hp1N hp1Name hFM1
  obtain ⟨seq, hSeqM, hSeqFunc, hSeq0, hSeqStep⟩ := csIter_limit_build_seq spec hαM hEl.1 hβsM hDsM
    (csIterP_mono spec (csIter_mem_M spec hβ) hαM hβα hqP) hpN hStep0 hStepSucc
  have hUnpack : ∀ m : ℕ, ∃ rm pm, apply seq (zfNat.{u} m) = ZFSet.pair rm pm ∧
      rm ∈ (csIterPoset M spec (hβIn m)).P ∧ pm ∈ N ∧
      IsName (csIterPoset M spec (hβIn m)).P pm ∧
      IsNGenericIn M.carrier (csIterPoset M spec (hβIn m)) N rm ∧
      CSIterForcesMemP M spec (hβIn m) hα rm pm := by
    intro m; induction m with
    | zero =>
      refine ⟨q, p_dot, hSeq0, hβ0.symm ▸ hqP, hpN, hβ0.symm ▸ hpName, hβ0.symm ▸ hqGen,
        fun G hG hqG => by rw [hβ0]; exact hFM G (hβ0 ▸ hG) hqG⟩
    | succ j ih =>
      obtain ⟨rj, pj, hjEq, _, hpjN, hpjName, _, hFMj⟩ := ih
      obtain ⟨r1, _, p1, _, hj1Eq⟩ :=
        ZFSet.mem_prod.mp (apply_mem_codomain hSeqFunc (zfNat_mem_omega (j + 1)))
      have hSt := hSeqStep j; rw [hjEq, hj1Eq] at hSt
      obtain ⟨hr1P', _, hp1N', hp1Name, hr1Gen, hFM1, _, _⟩ := csIter_limit_unpack_step spec hα
        hEl.1 hβFunc (hβInc j) hDSurj.1 (hTrans hEl.1 hpjN) hpjName hFMj hSt
      exact ⟨r1, p1, hj1Eq, hr1P', hp1N', hp1Name, hr1Gen, hFM1⟩
  let rSeq (m : ℕ) := (hUnpack m).choose
  let pSeq (m : ℕ) := (hUnpack m).choose_spec.choose
  have hRP (m : ℕ) := (hUnpack m).choose_spec.choose_spec
  have hStepUnpack (m : ℕ) := csIter_limit_unpack_step spec hα hEl.1 hβFunc (hβInc m) hDSurj.1
    (hTrans hEl.1 (hRP m).2.2.1) (hRP m).2.2.2.1 (hRP m).2.2.2.2.2
    (by have hSt := hSeqStep m; rw [(hRP m).1, (hRP (m + 1)).1] at hSt; exact hSt)
  obtain ⟨r, hrP, hrRestrM, hrSubM⟩ := csIter_limit_union_of_seq spec hα hEl.1 hSeqM hβFunc hβInc
    hSeqFunc rSeq pSeq (fun m => (hRP m).1) (fun m => (hRP m).2.1) (fun m => (hRP m).2.2.1)
    (fun m => (hStepUnpack m).2.1)
  have hrRestrβ : restrict r β = q := by
    have h0 := hrRestrM 0; rw [hβ0] at h0
    exact h0.trans (ZFSet.pair_inj.mp ((hRP 0).1.symm.trans hSeq0)).1
  have hrCLAll (m : ℕ) : CSIterCoordLe M spec (hβIn m) hα r (pSeq m) :=
    csIter_limit_coord_le spec hθM hθReg hWθ hα hPowαH hEl hPαN hLeαN hβFunc hβInc hβCof
      rSeq pSeq hrP hrRestrM hrSubM (fun j => (hRP j).2.1) (fun j => (hRP j).2.2.1)
      (fun j => (hRP j).2.2.2.1) (fun j => (hRP j).2.2.2.2.1) (fun j => (hRP j).2.2.2.2.2)
      (fun j => (hStepUnpack j).2.2.2.2.2.2.1) (fun k => (hStepUnpack k).2.2.2.2.2.2.2) m
  have hrGen : IsNGenericIn M.carrier Pα N r := by
    refine ⟨hrP, fun D hDN hDSub hDDense w hwr => ?_⟩
    obtain ⟨n, hnW, hnD⟩ := hDSurj.2 D (ZFSet.mem_sep.mpr ⟨hDN, hDSub, hDDense⟩)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
    have hDEq : apply D_seq (zfNat.{u} m) = D := apply_eq_of_mem (isFunction_of_isFunc hDSurj.1) hnD
    obtain ⟨G, hG, hwG⟩ := exists_generic M Pα hwr.mem_left
    have hrG : r ∈ G := hG.upward hwG hrP hwr
    have hβm1I := ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega (m + 1)))
    have hβm1Sub := hαOrd.isTransitive _ hβm1I.2
    let Gm1 := { p | p ∈ (csIterPoset M spec (hβIn (m + 1))).P ∧ p ∈ G }
    have hGm1 : IsGeneric (csIterPoset M spec (hβIn (m + 1))) Gm1 :=
      csIter_generic_restrict spec (hβIn (m + 1)) hα hβm1Sub hG
    have hrm1Gm1 : rSeq (m + 1) ∈ Gm1 :=
      ⟨(hRP (m + 1)).2.1, hrRestrM (m + 1) ▸ hG.upward hrG
        (csIterP_mono spec (csIter_mem_M spec (hβIn (m + 1))) hαM hβm1Sub
          (csIterP_restrict_mem spec (csIter_isOrdinal spec (hβIn (m + 1)))
            (csIter_mem_M spec (hβIn (m + 1))) hαM hrP))
        (csIter_le_restrict_self spec (hβIn (m + 1)) hα hβm1Sub hrP)⟩
    have hdD : val Gm1 (pSeq (m + 1)) ∈ D :=
      hDEq ▸ ((hStepUnpack m).2.2.2.2.2.2.1 Gm1 hGm1 hrm1Gm1).1
    obtain ⟨hPm1N, hLem1N, hPowm1H⟩ := csIter_reflect_stage spec hθM hθReg hα hPowαH hEl
      hPαN hLeαN (hβIn (m + 1)) hβm1Sub hβm1I.1
    have hdN : val Gm1 (pSeq (m + 1)) ∈ N := eval_mem_submodel_of_generic M _ hθM hθReg hWθ
      hPowm1H hEl hPm1N hLem1N hPαN (hRP (m + 1)).2.2.1 (hRP (m + 1)).2.2.2.1
      (hRP (m + 1)).2.2.2.2.1 hGm1 hrm1Gm1 (hDSub hdD)
    have hdG : val Gm1 (pSeq (m + 1)) ∈ G := csIter_forces_mem_G_of_coord_le spec (hβIn (m + 1))
      hα hβm1Sub hrP (hTrans hEl.1 (hRP (m + 1)).2.2.1) (hRP (m + 1)).2.2.2.1
      (hrRestrM (m + 1) ▸ (hRP (m + 1)).2.2.2.2.2) (hrCLAll (m + 1)) hG hrG
    obtain ⟨v, hvG, hvw, hvd⟩ := hG.directed hwG hdG
    exact ⟨val Gm1 (pSeq (m + 1)), ZFSet.mem_inter.mpr ⟨hdD, hdN⟩, v, hG.subset hvG, hvw, hvd⟩
  have hrCL0 : CSIterCoordLe M spec hβ hα r p_dot := by
    have h0 := hrCLAll 0
    have hp0Eq : pSeq 0 = p_dot := (ZFSet.pair_inj.mp ((hRP 0).1.symm.trans hSeq0)).2
    rw [hp0Eq] at h0
    intro δ hδα hδβ; dsimp only; intro K hK hrδK hδd
    have hSetEq : { p | p ∈ (csIterPoset M spec (hβIn 0)).P ∧ p ∈ K } =
        { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ K } := by
      ext p; simp only [Set.mem_ofPred_eq, csIterPoset, hβ0]
    have hRes := h0 δ hδα (hβ0.symm ▸ hδβ) K hK hrδK (hSetEq.symm ▸ hδd)
    rwa [hSetEq] at hRes
  exact ⟨r, hrP, hrRestrβ, hrGen, hrCL0⟩

/-- **Shelah's Fundamental Properness Preservation Theorem (Extension Lemma)**:
if every iterand `Q_γ` (`γ ∈ κ`) of a countable-support iteration is forced to be proper, then
`CSIterShelahIH M spec hα` holds for EVERY `α ∈ insert κ κ`! -/
theorem csIter_shelah_extension {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    (hAllProp : CSIterAllProper M spec) :
    ∀ {α : ZFSet.{u}} (hα : α ∈ insert κ κ), CSIterShelahIH M spec hα := by
  intro α
  induction hrk : α.rank using WellFoundedLT.induction generalizing α with
  | ind rk ih =>
    intro hα
    have hαOrd := csIter_isOrdinal spec hα
    rcases ZFSet.eq_empty_or_nonempty α with rfl | hαNe
    · intro θ N β q p_dot _ _ _ _ _ _ _ hβ hβα _ hqP hqGen _ _ _
      have hβ0 : β = ∅ := ZFSet.ext fun z =>
        ⟨fun hz => hβα hz, fun hz => (ZFSet.notMem_empty z hz).elim⟩
      subst hβ0
      have hqR : restrict q ∅ = q := by
        have hqS := (mem_csIterP spec hα).mp hqP
        ext z; rw [mem_restrict]
        exact ⟨fun h => h.1, fun hz => by
          obtain ⟨δ, v, rfl⟩ := hqS.2.1.1 z hz
          exact (ZFSet.notMem_empty δ (hqS.2.2.1 (mem_dom.mpr ⟨v, hz⟩))).elim⟩
      exact ⟨q, hqP, hqR, hqGen, fun δ hδ => (ZFSet.notMem_empty δ hδ).elim⟩
    · change CSIterShelahIH M spec hα
      by_cases hLim : ∀ γ ∈ α, insert γ γ ∈ α
      · refine csIter_shelah_limit_step spec hα hLim fun δ hδ => ?_
        exact ih δ.rank (hrk ▸ ZFSet.rank_lt_of_mem hδ) rfl
          (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα hδ))
      · push Not at hLim
        obtain ⟨γ, hγα, hγ1Not⟩ := hLim
        have hαEq : α = insert γ γ := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ (hαOrd.mem hγα)) hαOrd
            with h | h | h
          · exact (hγ1Not h).elim
          · exact h.symm
          · exfalso
            rcases ZFSet.mem_insert_iff.mp h with hEq | hαγ
            · exact ZFSet.mem_irrefl α (hEq ▸ hγα)
            · exact ZFSet.mem_irrefl α (hαOrd.isTransitive.mem_trans hαγ hγα)
        subst hαEq
        have hγκ : γ ∈ κ := csIter_subset_kappa spec hα (ZFSet.mem_insert γ γ)
        have hIHγ : CSIterShelahIH M spec (ZFSet.mem_insert_of_mem κ hγκ) :=
          ih γ.rank (hrk ▸ ZFSet.rank_lt_of_mem (ZFSet.mem_insert γ γ)) rfl
            (ZFSet.mem_insert_of_mem κ hγκ)
        exact csIter_shelah_succ_step spec hAllProp hγκ hα hIHγ

/-- **Shelah's Fundamental Properness Preservation Theorem (`csIter_isProper`)**:
any countable-support iteration of proper forcings is proper! -/
theorem csIter_isProper {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    (hAllProp : CSIterAllProper M spec) :
    IsProperIn M.carrier (csIterPoset M spec (ZFSet.mem_insert κ κ)) :=
  csIter_isProper_of_shelahIH spec (ZFSet.mem_insert κ κ)
    (csIter_shelah_extension spec hAllProp (ZFSet.mem_insert κ κ))

/-- Corollary: any countable-support iteration of proper forcings preserves `ω₁^M`! -/
theorem csIter_preserves_aleph1 {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    (hAllProp : CSIterAllProper M spec) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert κ κ)) G) :
    aleph1In (M.extend (csIterPoset M spec (ZFSet.mem_insert κ κ)) hG).carrier =
      aleph1In M.carrier :=
  proper_preserves_aleph1 M (csIterPoset M spec (ZFSet.mem_insert κ κ))
    (csIter_isProper spec hAllProp) hG

end ShelahPreservation

/-! ## Section 5: Chain Conditions for Countable-Support Iterations -/

section ChainConditions

/-- A forcing poset `poset` in `M` has the **`κ`-chain condition (`κ`-cc)** if every antichain
`A ∈ M` of `poset` has size `< κ` inside `M` (`∃ μ ∈ κ, HasInjectionIn M A μ`). -/
def HasKappaCC (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M)
    (κ : ZFSet.{u}) : Prop :=
  ∀ A ∈ M, poset.IsAntichain A → ∃ μ ∈ κ, HasInjectionIn M A μ

/-- For `κ = ℵ₂^M`, `HasKappaCC M poset (aleph2In M)` is equivalent to every antichain `A ∈ M`
having size `≤ ℵ₁^M` (`HasInjectionIn M A (aleph1In M)`). -/
theorem hasKappaCC_aleph2In_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) :
    HasKappaCC M poset (aleph2In M) ↔
      ∀ A ∈ M, poset.IsAntichain A → HasInjectionIn M A (aleph1In M) := by
  constructor
  · intro hcc A hAM hAnti
    obtain ⟨μ, hμ2, hAμ⟩ := hcc A hAM hAnti
    exact hasInjectionIn_trans hAM (TransitiveModel.trans aleph2In_mem hμ2) aleph1In_mem hAμ
      (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hμ2)
  · intro hcc A hAM hAnti
    exact ⟨aleph1In M, aleph1In_mem_aleph2In, hcc A hAM hAnti⟩

/-- Helper: `wfRecGraph step domSet` is a function with domain `domSet` and `apply = wfRec step`. -/
private theorem wfRecGraph_props (step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (domSet : ZFSet.{u}) :
    IsFunction (wfRecGraph step domSet) ∧ dom (wfRecGraph step domSet) = domSet ∧
      ∀ x ∈ domSet, apply (wfRecGraph step domSet) x = wfRec step x := by
  have hFn : IsFunction (wfRecGraph step domSet) := by
    refine ⟨fun p hp => ?_, fun x y₁ y₂ h1 h2 => ?_⟩
    · obtain ⟨a, _, rfl⟩ := mem_wfRecGraph.mp hp; exact ⟨a, wfRec step a, rfl⟩
    · obtain ⟨a₁, _, hE1⟩ := mem_wfRecGraph.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨a₂, _, hE2⟩ := mem_wfRecGraph.mp h2; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2; rfl
  have hDom : dom (wfRecGraph step domSet) = domSet := ZFSet.ext fun x => by
    rw [mem_dom]; constructor
    · rintro ⟨y, hy⟩; obtain ⟨a, ha, hE⟩ := mem_wfRecGraph.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE; exact ha
    · intro hx; exact ⟨wfRec step x, mem_wfRecGraph.mpr ⟨x, hx, rfl⟩⟩
  refine ⟨hFn, hDom, fun x hx => apply_eq_of_mem hFn (mem_wfRecGraph.mpr ⟨x, hx, rfl⟩)⟩

/-- If `κ ∈ M` is a cardinal, `A ∈ M`, and `¬ ∃ μ ∈ κ, HasInjectionIn M A μ`, then `κ` injects
into `A` inside `M`. -/
theorem hasInjectionIn_of_not_exists_lt_card {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ A : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ) (hAM : A ∈ M)
    (hNo : ¬ ∃ μ ∈ κ, HasInjectionIn M A μ) :
    HasInjectionIn M κ A := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  obtain ⟨δ, hδM, hδOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hAM
  -- Build a bijection between `A` and an ordinal `γ`, via the `e`-least preimage of each `a ∈ A`,
  -- OR even simpler: pick the `e`-least ordinal for each `a ∈ A` → injection `A ↪ δ`,
  -- then collapse the image to an ordinal `γ` (wait: use `cardIn M A`!).
  -- Directly: for each `x ∈ A`, map `x` to the least `ξ ∈ δ` with `(ξ, x) ∈ e`; wait, we want
  -- `κ ↪ A`! Well-order `A` by taking `S = { ξ ∈ δ | ∀ η ∈ ξ, e(η) ≠ e(ξ) }`; `e|_S` is a
  -- bijection `S ↔ A`, and `S ⊆ δ` has order type `γ ≥ κ`!
  -- Even faster: define `g : κ → A` by `wfRec` on `κ` picking the `e`-least `x ∈ A \ ran r`!
  let step (ξ r : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sUnion (ZFSet.sep (fun x =>
      ∃ η ∈ δ, ZFSet.pair η x ∈ e ∧ x ∉ ran r ∧
        ∀ η' ∈ η, ∀ x' ∈ A, ZFSet.pair η' x' ∈ e → x' ∈ ran r) A)
  have hStepDef : Definable3 M (fun ξ r y => y = step ξ r) := by
    have hHitRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=x, 1=r, 2=δ, 3=e, 4=A`
        ∃ η ∈ ρ 2, ZFSet.pair η (ρ 0) ∈ ρ 3 ∧ ¬ (ρ 0 ∈ ran (ρ 1)) ∧
          ∀ η' ∈ η, ∀ x' ∈ ρ 4, ZFSet.pair η' x' ∈ ρ 3 → x' ∈ ran (ρ 1)) :=
      PureDelta0.bex 2 ((PureDelta0.pair_mem 0 1 4).and
        ((PureDelta0.mem_ran 1 2).not.and
          (PureDelta0.ball 0 (PureDelta0.ball 6
            ((PureDelta0.pair_mem 1 0 6).imp (PureDelta0.mem_ran 0 4))))))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=ξ, 1=r, 2=y, 3=δ, 4=e, 5=A`
        (∀ z ∈ ρ 2, ∃ x ∈ ρ 5, (∃ η ∈ ρ 3, ZFSet.pair η x ∈ ρ 4 ∧ ¬ (x ∈ ran (ρ 1)) ∧
          ∀ η' ∈ η, ∀ x' ∈ ρ 5, ZFSet.pair η' x' ∈ ρ 4 → x' ∈ ran (ρ 1)) ∧ z ∈ x) ∧
        (∀ x ∈ ρ 5, (∃ η ∈ ρ 3, ZFSet.pair η x ∈ ρ 4 ∧ ¬ (x ∈ ran (ρ 1)) ∧
          ∀ η' ∈ η, ∀ x' ∈ ρ 5, ZFSet.pair η' x' ∈ ρ 4 → x' ∈ ran (ρ 1)) → x ⊆ ρ 2)) :=
      (PureDelta0.ball 2 (PureDelta0.bex 6
        ((hHitRaw.reindex (fun | 0 => 0 | 1 => 3 | 2 => 5 | 3 => 6 | _ => 7)).and
          (PureDelta0.mem 1 0)))).and
      (PureDelta0.ball 5
        ((hHitRaw.reindex (fun | 0 => 0 | 1 => 2 | 2 => 4 | 3 => 5 | _ => 6)).imp
          (PureDelta0.subset 0 3)))
    have hD3 := hRaw.toDefinable3 (M := M) [δ, e, A] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    refine hD3.of_iff fun ρ _ => ?_
    simp only [step, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ]
    constructor
    · rintro ⟨h1, h2⟩
      ext z; rw [ZFSet.mem_sUnion]; constructor
      · intro hz; obtain ⟨x, hxA, hHit, hzx⟩ := h1 z hz
        exact ⟨x, ZFSet.mem_sep.mpr ⟨hxA, hHit⟩, hzx⟩
      · rintro ⟨x, hxS, hzx⟩; obtain ⟨hxA, hHit⟩ := ZFSet.mem_sep.mp hxS
        exact h2 x hxA hHit hzx
    · intro hEq; rw [hEq]; constructor
      · intro z hz; obtain ⟨x, hxS, hzx⟩ := ZFSet.mem_sUnion.mp hz
        obtain ⟨hxA, hHit⟩ := ZFSet.mem_sep.mp hxS; exact ⟨x, hxA, hHit, hzx⟩
      · intro x hxA hHit z hzx
        exact ZFSet.mem_sUnion.mpr ⟨x, ZFSet.mem_sep.mpr ⟨hxA, hHit⟩, hzx⟩
  have hStepMem : ∀ ξ ∈ M, ∀ r ∈ M, step ξ r ∈ M := fun ξ _ r hrM => by
    have hHitRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ η ∈ ρ 1, ZFSet.pair η (ρ 0) ∈ ρ 2 ∧ ¬ (ρ 0 ∈ ran (ρ 3)) ∧
          ∀ η' ∈ η, ∀ x' ∈ ρ 4, ZFSet.pair η' x' ∈ ρ 2 → x' ∈ ran (ρ 3)) :=
      PureDelta0.bex 1 ((PureDelta0.pair_mem 0 1 3).and
        ((PureDelta0.mem_ran 1 4).not.and
          (PureDelta0.ball 0 (PureDelta0.ball 6
            ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.mem_ran 0 6))))))
    have hD1 := hHitRaw.toDefinable1 (M := M) [δ, e, r, A] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sUnion_mem (TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      hAM)
  let G := wfRecGraph step κ
  have hGM : G ∈ M := wfRecGraph_mem hStepMem hStepDef hκM
  obtain ⟨hGFn, hGDom, hGApp⟩ := wfRecGraph_props step κ
  have hGood : ∀ ξ ∈ κ, wfRec step ξ ∈ A ∧
      ∀ η ∈ ξ, wfRec step η ≠ wfRec step ξ := by
    intro ξ
    induction hrk : ξ.rank using WellFoundedLT.induction generalizing ξ with
    | ind rk ih =>
      intro hξκ
      have hξM := hTrans hκM hξκ
      let r := wfRecGraph step ξ
      have hrM : r ∈ M := wfRecGraph_mem hStepMem hStepDef hξM
      have hRanInj : HasInjectionIn M (ran r) ξ := by
        have hRanM := ran_mem hrM
        obtain ⟨hrFn, hrDom, _⟩ := wfRecGraph_props step ξ
        have hSurj : ZFSet.IsFunc ξ (ran r) r ∧ ∀ y ∈ ran r, ∃ a ∈ ξ, ZFSet.pair a y ∈ r := by
          refine ⟨⟨fun p hp => ?_, fun α hα => ?_⟩, fun y hy => ?_⟩
          · obtain ⟨α, y, rfl⟩ := hrFn.1 p hp
            exact ZFSet.pair_mem_prod.mpr ⟨hrDom ▸ mem_dom.mpr ⟨y, hp⟩, mem_ran.mpr ⟨α, hp⟩⟩
          · obtain ⟨y, hy⟩ := mem_dom.mp (hrDom.symm ▸ hα)
            exact ⟨y, hy, fun y' hy' => hrFn.2 α y' y hy' hy⟩
          · obtain ⟨α, hαy⟩ := mem_ran.mp hy
            exact ⟨α, hrDom ▸ mem_dom.mpr ⟨y, hαy⟩, hαy⟩
        exact hasInjectionIn_of_hasSurjectionIn hRanM hξM ⟨r, hrM, hSurj.1, hSurj.2⟩
      have hNotSub : ¬ A ⊆ ran r := fun hSub =>
        hNo ⟨ξ, hξκ, hasInjectionIn_trans hAM (ran_mem hrM) hξM
          (hasInjectionIn_of_subset hAM hSub) hRanInj⟩
      have hEx : ∃ x ∈ A, x ∉ ran r := by
        by_contra hAll; push Not at hAll; exact hNotSub hAll
      let S : Set Ordinal.{u} :=
        { α | ∃ η ∈ δ, α = η.rank ∧ ∃ x ∈ A, ZFSet.pair η x ∈ e ∧ x ∉ ran r }
      have hSne : S.Nonempty := by
        obtain ⟨x, hxA, hxnr⟩ := hEx
        obtain ⟨η, hηδ, hηx⟩ := heSurj x hxA
        exact ⟨η.rank, η, hηδ, rfl, x, hxA, hηx, hxnr⟩
      obtain ⟨η₀, hη₀δ, hη₀r, x₀, hx₀A, hη₀x₀, hx₀nr⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      have hMin : ∀ η' ∈ η₀, ∀ x' ∈ A, ZFSet.pair η' x' ∈ e → x' ∈ ran r := by
        intro η' hη' x' hx'A hη'x'
        by_contra hx'nr
        exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨η', hδOrd.isTransitive _ hη₀δ hη', rfl, x', hx'A, hη'x', hx'nr⟩
          (hη₀r ▸ ZFSet.rank_lt_of_mem hη')
      have hSepEq : ZFSet.sep (fun x =>
          ∃ η ∈ δ, ZFSet.pair η x ∈ e ∧ x ∉ ran r ∧
            ∀ η' ∈ η, ∀ x' ∈ A, ZFSet.pair η' x' ∈ e → x' ∈ ran r) A = {x₀} := by
        ext x; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
        constructor
        · rintro ⟨hxA, η, hηδ, hηx, hxnr, hMin'⟩
          have hηEq : η = η₀ := by
            rcases ZFSet.IsOrdinal.mem_trichotomous (hδOrd.mem hηδ) (hδOrd.mem hη₀δ) with h | h | h
            · exact (hxnr (hMin η h x hxA hηx)).elim
            · exact h
            · exact (hx₀nr (hMin' η₀ h x₀ hx₀A hη₀x₀)).elim
          exact (isFunction_of_isFunc heFunc).2 η₀ x x₀ (hηEq ▸ hηx) hη₀x₀
        · rintro rfl; exact ⟨hx₀A, η₀, hη₀δ, hη₀x₀, hx₀nr, hMin⟩
      have hVal : wfRec step ξ = x₀ := by
        rw [wfRec_eq]; dsimp only [step]; rw [hSepEq, ZFSet.sUnion_singleton]
      rw [hVal]
      refine ⟨hx₀A, fun η hηξ hEq => hx₀nr ?_⟩
      exact mem_ran.mpr ⟨η, mem_wfRecGraph.mpr ⟨η, hηξ, hEq ▸ rfl⟩⟩
  refine ⟨G, hGM, ⟨fun p hp => ?_, fun ξ hξ => ?_⟩, fun ξ₁ hξ₁ ξ₂ hξ₂ y _ h1 h2 => ?_⟩
  · obtain ⟨ξ, y, rfl⟩ := hGFn.1 p hp
    have hξκ : ξ ∈ κ := hGDom ▸ mem_dom.mpr ⟨y, hp⟩
    have hyEq : y = wfRec step ξ := (apply_eq_of_mem hGFn hp).symm.trans (hGApp ξ hξκ)
    exact ZFSet.pair_mem_prod.mpr ⟨hξκ, hyEq ▸ (hGood ξ hξκ).1⟩
  · exact ⟨wfRec step ξ, mem_wfRecGraph.mpr ⟨ξ, hξ, rfl⟩,
      fun y hy => hGFn.2 ξ y (wfRec step ξ) hy (mem_wfRecGraph.mpr ⟨ξ, hξ, rfl⟩)⟩
  · have hEq1 : y = wfRec step ξ₁ := (apply_eq_of_mem hGFn h1).symm.trans (hGApp ξ₁ hξ₁)
    have hEq2 : y = wfRec step ξ₂ := (apply_eq_of_mem hGFn h2).symm.trans (hGApp ξ₂ hξ₂)
    rcases ZFSet.IsOrdinal.mem_trichotomous (hκCard.1.mem hξ₁) (hκCard.1.mem hξ₂) with h | h | h
    · exact ((hGood ξ₂ hξ₂).2 ξ₁ h (hEq1.symm.trans hEq2)).elim
    · exact h
    · exact ((hGood ξ₁ hξ₁).2 ξ₂ h (hEq2.symm.trans hEq1)).elim

/-- Helper for `csIter_disjoint_merge`: proves `(csIterPoset M spec hβ).Le (restrict u β)
(restrict p β)` from the inductive hypothesis on coordinates `< β`. -/
private theorem csIter_disjoint_merge_le_side {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α β p r u : ZFSet.{u}} (hα : α ∈ insert κ κ) (hβ : β ∈ insert κ κ)
    (hp : p ∈ (csIterPoset M spec (ZFSet.mem_insert κ κ)).P)
    (hr : r ∈ (csIterPoset M spec hα).P)
    (hrp : (csIterPoset M spec hα).Le r (restrict p α))
    (huβP : restrict u β ∈ (csIterPoset M spec hβ).P)
    (huRestrα : restrict u α = r)
    (hrSubU : ∀ z ∈ r, z ∈ u)
    (htSub : ∀ γ v, ZFSet.pair γ v ∈ p → γ ∉ α → ZFSet.pair γ v ∈ u)
    (hIHLe : ∀ γ (hγβ : γ ∈ β),
      (csIterPoset M spec (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hβ hγβ))).Le
        (restrict u γ) (restrict p γ)) :
    (csIterPoset M spec hβ).Le (restrict u β) (restrict p β) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hαM := csIter_mem_M spec hα; have hαOrd := csIter_isOrdinal spec hα
  have hβM := csIter_mem_M spec hβ; have hβOrd := csIter_isOrdinal spec hβ
  have hpS := (mem_csIterP spec (ZFSet.mem_insert κ κ)).mp hp
  have hrS := (mem_csIterP spec hα).mp hr
  have huβFn := ((mem_csIterP spec hβ).mp huβP).2.1
  have hpβP := csIterP_restrict_mem spec hβOrd hβM spec.κ_mem hp
  refine (csIterPoset_le_iff spec hβ).mpr ⟨huβP, hpβP, fun γ hγd => ?_, fun γ hγβ hγd => ?_⟩
  · obtain ⟨v, hv⟩ := mem_dom.mp hγd
    obtain ⟨hvp, x, hxβ, y, hEq⟩ := mem_restrict.mp hv
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    by_cases hγα : γ ∈ α
    · have hγrp : γ ∈ dom (restrict p α) :=
        mem_dom.mpr ⟨v, mem_restrict.mpr ⟨hvp, γ, hγα, v, rfl⟩⟩
      obtain ⟨w, hw⟩ := mem_dom.mp (((csIterPoset_le_iff spec hα).mp hrp).2.2.1 hγrp)
      exact mem_dom.mpr ⟨w, mem_restrict.mpr ⟨hrSubU _ hw, γ, hxβ, w, rfl⟩⟩
    · exact mem_dom.mpr ⟨v, mem_restrict.mpr ⟨htSub γ v hvp hγα, γ, hxβ, v, rfl⟩⟩
  · have hγκ := csIter_subset_kappa spec hβ hγβ
    have hγSubβ : γ ⊆ β := hβOrd.isTransitive γ hγβ
    have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγκ
    rw [restrict_restrict_of_subset hγSubβ]
    obtain ⟨v, hv⟩ := mem_dom.mp hγd
    have hvp := (mem_restrict.mp hv).1
    by_cases hγα : γ ∈ α
    · have hγSubα : γ ⊆ α := hαOrd.isTransitive γ hγα
      have hγrp : γ ∈ dom (restrict p α) :=
        mem_dom.mpr ⟨v, mem_restrict.mpr ⟨hvp, γ, hγα, v, rfl⟩⟩
      have hRγ : restrict u γ = restrict r γ := by
        rw [← restrict_restrict_of_subset hγSubα, huRestrα]
      have hγr : γ ∈ dom r := ((csIterPoset_le_iff spec hα).mp hrp).2.2.1 hγrp
      have hAr : apply (restrict u β) γ = apply r γ :=
        apply_eq_of_mem huβFn (mem_restrict.mpr ⟨hrSubU _ (pair_apply_mem hrS.2.1 hγr),
          γ, hγβ, _, rfl⟩)
      have hAp : apply (restrict p β) γ = apply (restrict p α) γ := by
        have h1 := apply_eq_of_mem ((mem_csIterP spec hβ).mp hpβP).2.1 hv
        have h2 := apply_eq_of_mem ((mem_csIterP spec hα).mp
          (csIterP_restrict_mem spec hαOrd hαM spec.κ_mem hp)).2.1
          (mem_restrict.mpr ⟨hvp, γ, hγα, v, rfl⟩)
        rw [h1, h2]
      rw [hRγ, hAr, hAp]
      exact ((csIterPoset_le_iff spec hα).mp hrp).2.2.2 γ hγα hγrp
    · have hAp : apply (restrict p β) γ = v :=
        apply_eq_of_mem ((mem_csIterP spec hβ).mp hpβP).2.1 hv
      have hAu : apply (restrict u β) γ = v :=
        apply_eq_of_mem huβFn (mem_restrict.mpr ⟨htSub γ v hvp hγα, γ, hγβ, v, rfl⟩)
      rw [hAu, hAp]
      let Pγ := csIterPoset M spec hγIn; let Qγ := csIterStageQ M spec hγκ
      have hvB := (hpS.2.2.2.2 γ hγκ (mem_dom.mpr ⟨v, hvp⟩)).1
      have hvEq : apply p γ = v := apply_eq_of_mem hpS.2.1 hvp
      rw [hvEq] at hvB
      have huγLe := hIHLe γ hγβ
      have hForcesMem : ForcesMem Pγ (restrict u γ) v Qγ.qP := by
        have h1 := (hpS.2.2.2.2 γ hγκ (mem_dom.mpr ⟨v, hvp⟩)).2
        rw [hvEq] at h1; exact ForcesMem.mono h1 huγLe
      refine (forcesMem_iff_forall_generic M Pγ huγLe.mem_left
        (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hvB) (hTrans Qγ.B_mem hvB))
        Qγ.Q_le_mem (isName_opairName Pγ.one_mem_P (Qγ.B_names _ hvB) (Qγ.B_names _ hvB))
        Qγ.Q_le_name).mpr fun K hK huγK => ?_
      rw [val_opairName hK.one_mem, ← Qγ.eval_le hK]
      have hvQP : val K v ∈ (Qγ.eval hK).P := by
        rw [Qγ.eval_P hK]
        exact (truth_mem hK (hTrans Qγ.B_mem hvB) Qγ.Q_P_mem (Qγ.B_names _ hvB)
          Qγ.Q_P_name).mpr ⟨restrict u γ, huγK, hForcesMem⟩
      exact (Qγ.eval hK).le_refl _ hvQP

/-- **Disjoint-Tail Merge Lemma for Countable-Support Iterations**:
if `r ∈ P_α` extends both `p₁|_α` and `p₂|_α`, and `dom p₁` and `dom p₂` are disjoint above `α`,
then `u := r ∪ (p₁ \ p₁|_α) ∪ (p₂ \ p₂|_α) ∈ P_κ` is a common extension of `p₁` and `p₂`! -/
theorem csIter_disjoint_merge {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α p₁ p₂ r : ZFSet.{u}} (hα : α ∈ insert κ κ)
    (hp₁ : p₁ ∈ (csIterPoset M spec (ZFSet.mem_insert κ κ)).P)
    (hp₂ : p₂ ∈ (csIterPoset M spec (ZFSet.mem_insert κ κ)).P)
    (hr : r ∈ (csIterPoset M spec hα).P)
    (hr₁ : (csIterPoset M spec hα).Le r (restrict p₁ α))
    (hr₂ : (csIterPoset M spec hα).Le r (restrict p₂ α))
    (hDisj : ∀ γ ∈ dom p₁, γ ∈ dom p₂ → γ ∈ α) :
    ∃ u ∈ (csIterPoset M spec (ZFSet.mem_insert κ κ)).P,
      (csIterPoset M spec (ZFSet.mem_insert κ κ)).Le u p₁ ∧
      (csIterPoset M spec (ZFSet.mem_insert κ κ)).Le u p₂ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hκIn : κ ∈ insert κ κ := ZFSet.mem_insert κ κ
  have hαM := csIter_mem_M spec hα; have hαOrd := csIter_isOrdinal spec hα
  have hp₁S := (mem_csIterP spec hκIn).mp hp₁
  have hp₂S := (mem_csIterP spec hκIn).mp hp₂
  have hrS := (mem_csIterP spec hα).mp hr
  let t₁ := p₁ \ restrict p₁ α
  let t₂ := p₂ \ restrict p₂ α
  let u := (r ∪ t₁) ∪ t₂
  have ht₁M : t₁ ∈ M.carrier := TransitiveModel.sdiff_mem hp₁S.1 (restrict_mem hp₁S.1 hαM)
  have ht₂M : t₂ ∈ M.carrier := TransitiveModel.sdiff_mem hp₂S.1 (restrict_mem hp₂S.1 hαM)
  have huM : u ∈ M.carrier := TransitiveModel.union_mem (TransitiveModel.union_mem hrS.1 ht₁M) ht₂M
  have ht₁Mem : ∀ γ v, ZFSet.pair γ v ∈ t₁ ↔ ZFSet.pair γ v ∈ p₁ ∧ γ ∉ α := fun γ v => by
    simp only [t₁, ZFSet.mem_sdiff, mem_restrict]
    refine and_congr_right fun h => not_congr ⟨fun ⟨_, x, hxα, y, hEq⟩ => by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hxα, fun hγα => ⟨h, γ, hγα, v, rfl⟩⟩
  have ht₂Mem : ∀ γ v, ZFSet.pair γ v ∈ t₂ ↔ ZFSet.pair γ v ∈ p₂ ∧ γ ∉ α := fun γ v => by
    simp only [t₂, ZFSet.mem_sdiff, mem_restrict]
    refine and_congr_right fun h => not_congr ⟨fun ⟨_, x, hxα, y, hEq⟩ => by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hxα, fun hγα => ⟨h, γ, hγα, v, rfl⟩⟩
  have huFn : IsFunction u := by
    refine ⟨fun z hz => ?_, fun γ v₁ v₂ h1 h2 => ?_⟩
    · rcases ZFSet.mem_union.mp hz with hz1 | hz2
      · rcases ZFSet.mem_union.mp hz1 with hzr | hzt1
        · exact hrS.2.1.1 z hzr
        · exact hp₁S.2.1.1 z (ZFSet.mem_sdiff.mp hzt1).1
      · exact hp₂S.2.1.1 z (ZFSet.mem_sdiff.mp hz2).1
    · rcases ZFSet.mem_union.mp h1 with h1a | h1b <;>
        rcases ZFSet.mem_union.mp h2 with h2a | h2b
      · rcases ZFSet.mem_union.mp h1a with h1r | h1t <;>
          rcases ZFSet.mem_union.mp h2a with h2r | h2t
        · exact hrS.2.1.2 γ v₁ v₂ h1r h2r
        · exact ((ht₁Mem γ v₂).mp h2t).2 (hrS.2.2.1 (mem_dom.mpr ⟨v₁, h1r⟩)) |>.elim
        · exact ((ht₁Mem γ v₁).mp h1t).2 (hrS.2.2.1 (mem_dom.mpr ⟨v₂, h2r⟩)) |>.elim
        · exact hp₁S.2.1.2 γ v₁ v₂ ((ht₁Mem γ v₁).mp h1t).1 ((ht₁Mem γ v₂).mp h2t).1
      · rcases ZFSet.mem_union.mp h1a with h1r | h1t
        · exact ((ht₂Mem γ v₂).mp h2b).2 (hrS.2.2.1 (mem_dom.mpr ⟨v₁, h1r⟩)) |>.elim
        · have h1' := (ht₁Mem γ v₁).mp h1t; have h2' := (ht₂Mem γ v₂).mp h2b
          exact (h1'.2 (hDisj γ (mem_dom.mpr ⟨v₁, h1'.1⟩) (mem_dom.mpr ⟨v₂, h2'.1⟩))).elim
      · rcases ZFSet.mem_union.mp h2a with h2r | h2t
        · exact ((ht₂Mem γ v₁).mp h1b).2 (hrS.2.2.1 (mem_dom.mpr ⟨v₂, h2r⟩)) |>.elim
        · have h1' := (ht₂Mem γ v₁).mp h1b; have h2' := (ht₁Mem γ v₂).mp h2t
          exact (h2'.2 (hDisj γ (mem_dom.mpr ⟨v₂, h2'.1⟩) (mem_dom.mpr ⟨v₁, h1'.1⟩))).elim
      · exact hp₂S.2.1.2 γ v₁ v₂ ((ht₂Mem γ v₁).mp h1b).1 ((ht₂Mem γ v₂).mp h2b).1
  have huDomSub : dom u ⊆ κ := fun γ hγ => by
    obtain ⟨v, hv⟩ := mem_dom.mp hγ
    rcases ZFSet.mem_union.mp hv with h1 | h2
    · rcases ZFSet.mem_union.mp h1 with hr' | ht1
      · exact csIter_subset_kappa spec hα (hrS.2.2.1 (mem_dom.mpr ⟨v, hr'⟩))
      · exact hp₁S.2.2.1 (mem_dom.mpr ⟨v, ((ht₁Mem γ v).mp ht1).1⟩)
    · exact hp₂S.2.2.1 (mem_dom.mpr ⟨v, ((ht₂Mem γ v).mp h2).1⟩)
  have huDomCnt : IsCountableIn M.carrier (dom u) := by
    have hSub : dom u ⊆ (dom r ∪ dom p₁) ∪ dom p₂ := fun γ hγ => by
      obtain ⟨v, hv⟩ := mem_dom.mp hγ
      rcases ZFSet.mem_union.mp hv with h1 | h2
      · rcases ZFSet.mem_union.mp h1 with hr' | ht1
        · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl (mem_dom.mpr ⟨v, hr'⟩))))
        · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr
            (Or.inr (mem_dom.mpr ⟨v, ((ht₁Mem γ v).mp ht1).1⟩))))
      · exact ZFSet.mem_union.mpr (Or.inr (mem_dom.mpr ⟨v, ((ht₂Mem γ v).mp h2).1⟩))
    exact isCountableIn_of_subset (dom_mem huM)
      (TransitiveModel.union_mem (TransitiveModel.union_mem (dom_mem hrS.1) (dom_mem hp₁S.1))
        (dom_mem hp₂S.1)) hSub
      (isCountableIn_union (TransitiveModel.union_mem (dom_mem hrS.1) (dom_mem hp₁S.1))
        (dom_mem hp₂S.1) (isCountableIn_union (dom_mem hrS.1) (dom_mem hp₁S.1)
          hrS.2.2.2.1 hp₁S.2.2.2.1) hp₂S.2.2.2.1)
  have huRestrα : restrict u α = r := by
    ext z; rw [mem_restrict]; constructor
    · rintro ⟨hzu, γ, hγα, v, rfl⟩
      rcases ZFSet.mem_union.mp hzu with h1 | h2
      · rcases ZFSet.mem_union.mp h1 with hr' | ht1
        · exact hr'
        · exact (((ht₁Mem γ v).mp ht1).2 hγα).elim
      · exact (((ht₂Mem γ v).mp h2).2 hγα).elim
    · intro hzr
      obtain ⟨γ, v, rfl⟩ := hrS.2.1.1 z hzr
      exact ⟨ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hzr))),
        γ, hrS.2.2.1 (mem_dom.mpr ⟨v, hzr⟩), v, rfl⟩
  -- Simultaneous induction on `β ∈ insert κ κ`: `u|_β ∈ P_β`, `u|_β ≤_β p₁|_β`, `u|_β ≤_β p₂|_β`.
  have hMain : ∀ {β : ZFSet.{u}} (hβ : β ∈ insert κ κ),
      restrict u β ∈ (csIterPoset M spec hβ).P ∧
      (csIterPoset M spec hβ).Le (restrict u β) (restrict p₁ β) ∧
      (csIterPoset M spec hβ).Le (restrict u β) (restrict p₂ β) := by
    intro β
    induction hrk : β.rank using WellFoundedLT.induction generalizing β with
    | ind rk ih =>
      intro hβ
      have hβM := csIter_mem_M spec hβ; have hβOrd := csIter_isOrdinal spec hβ
      have huβM : restrict u β ∈ M.carrier := restrict_mem huM hβM
      have huβFn : IsFunction (restrict u β) := isFunction_restrict huFn
      have huβDomSub : dom (restrict u β) ⊆ β := fun γ hγ => by
        obtain ⟨v, hv⟩ := mem_dom.mp hγ
        obtain ⟨_, x, hxβ, y, hEq⟩ := mem_restrict.mp hv
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hxβ
      have huβDomCnt : IsCountableIn M.carrier (dom (restrict u β)) :=
        isCountableIn_of_subset (dom_mem huβM) (dom_mem huM) (fun γ hγ => by
          obtain ⟨v, hv⟩ := mem_dom.mp hγ; exact mem_dom.mpr ⟨v, (mem_restrict.mp hv).1⟩) huDomCnt
      have huβP : restrict u β ∈ (csIterPoset M spec hβ).P := by
        refine (mem_csIterP spec hβ).mpr ⟨huβM, huβFn, huβDomSub, huβDomCnt, fun γ hγβ hγd => ?_⟩
        have hγκ := csIter_subset_kappa spec hβ hγβ
        have hγSubβ : γ ⊆ β := hβOrd.isTransitive γ hγβ
        have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγκ
        have hPair := pair_apply_mem huβFn hγd
        have hPairU := (mem_restrict.mp hPair).1
        have hRestrEq : restrict (restrict u β) γ = restrict u γ :=
          restrict_restrict_of_subset hγSubβ
        rw [hRestrEq]
        rcases ZFSet.mem_union.mp hPairU with h1 | h2
        · rcases ZFSet.mem_union.mp h1 with hzr | hzt1
          · have hγα : γ ∈ α := hrS.2.2.1 (mem_dom.mpr ⟨_, hzr⟩)
            have hγSubα : γ ⊆ α := hαOrd.isTransitive γ hγα
            have hRγ : restrict u γ = restrict r γ := by
              rw [← restrict_restrict_of_subset hγSubα, huRestrα]
            have hAγ : apply (restrict u β) γ = apply r γ := (apply_eq_of_mem hrS.2.1 hzr).symm
            rw [hRγ, hAγ]; exact hrS.2.2.2.2 γ hγα (mem_dom.mpr ⟨_, hzr⟩)
          · have h1' := (ht₁Mem γ _).mp hzt1
            have hAγ : apply (restrict u β) γ = apply p₁ γ := (apply_eq_of_mem hp₁S.2.1 h1'.1).symm
            have hIH := ih γ.rank (hrk ▸ ZFSet.rank_lt_of_mem hγβ) rfl hγIn
            have hB := hp₁S.2.2.2.2 γ hγκ (mem_dom.mpr ⟨_, h1'.1⟩)
            rw [hAγ]; exact ⟨hB.1, ForcesMem.mono hB.2 hIH.2.1⟩
        · have h2' := (ht₂Mem γ _).mp h2
          have hAγ : apply (restrict u β) γ = apply p₂ γ := (apply_eq_of_mem hp₂S.2.1 h2'.1).symm
          have hIH := ih γ.rank (hrk ▸ ZFSet.rank_lt_of_mem hγβ) rfl hγIn
          have hB := hp₂S.2.2.2.2 γ hγκ (mem_dom.mpr ⟨_, h2'.1⟩)
          rw [hAγ]; exact ⟨hB.1, ForcesMem.mono hB.2 hIH.2.2⟩
      have hrSubU : ∀ z ∈ r, z ∈ u := fun _ hz =>
        ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hz)))
      exact ⟨huβP,
        csIter_disjoint_merge_le_side spec hα hβ hp₁ hr hr₁ huβP huRestrα hrSubU
          (fun γ v hvp hγα => ZFSet.mem_union.mpr
            (Or.inl (ZFSet.mem_union.mpr (Or.inr ((ht₁Mem γ v).mpr ⟨hvp, hγα⟩)))))
          (fun γ hγβ => (ih γ.rank (hrk ▸ ZFSet.rank_lt_of_mem hγβ) rfl
            (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hβ hγβ))).2.1),
        csIter_disjoint_merge_le_side spec hα hβ hp₂ hr hr₂ huβP huRestrα hrSubU
          (fun γ v hvp hγα => ZFSet.mem_union.mpr
            (Or.inr ((ht₂Mem γ v).mpr ⟨hvp, hγα⟩)))
          (fun γ hγβ => (ih γ.rank (hrk ▸ ZFSet.rank_lt_of_mem hγβ) rfl
            (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hβ hγβ))).2.2)⟩
  have hRes := hMain hκIn
  have huκ : restrict u κ = u := by
    ext z; rw [mem_restrict]; exact ⟨fun h => h.1, fun hz => by
      obtain ⟨γ, v, rfl⟩ := huFn.1 z hz; exact ⟨hz, γ, huDomSub (mem_dom.mpr ⟨v, hz⟩), v, rfl⟩⟩
  have hp₁κ : restrict p₁ κ = p₁ := by
    ext z; rw [mem_restrict]; exact ⟨fun h => h.1, fun hz => by
      obtain ⟨γ, v, rfl⟩ := hp₁S.2.1.1 z hz
      exact ⟨hz, γ, hp₁S.2.2.1 (mem_dom.mpr ⟨v, hz⟩), v, rfl⟩⟩
  have hp₂κ : restrict p₂ κ = p₂ := by
    ext z; rw [mem_restrict]; exact ⟨fun h => h.1, fun hz => by
      obtain ⟨γ, v, rfl⟩ := hp₂S.2.1.1 z hz
      exact ⟨hz, γ, hp₂S.2.2.1 (mem_dom.mpr ⟨v, hz⟩), v, rfl⟩⟩
  rw [huκ, hp₁κ, hp₂κ] at hRes
  exact ⟨u, hRes.1, hRes.2.1, hRes.2.2⟩

/-- One-step closure condition for `csIter_kappaCC_closing_chain`. -/
private def KappaCCStepCond (κ A e Pκ α β : ZFSet.{u}) : Prop :=
  α ∈ β ∧
  (∀ ξ ∈ α, ∀ p ∈ A, ZFSet.pair ξ p ∈ e → ∀ z ∈ p, ∃ x y, z = ZFSet.pair x y ∧ x ∈ β) ∧
  (∀ q ∈ Pκ, (∃ ξ ∈ κ, ∃ p ∈ A, ZFSet.pair ξ p ∈ e ∧
      (∀ z ∈ q, z ∈ p ∧ ∃ x y, z = ZFSet.pair x y ∧ x ∈ α) ∧
      (∀ z ∈ p, (∃ x y, z = ZFSet.pair x y ∧ x ∈ α) → z ∈ q)) →
    ∃ ξ' ∈ β, ∃ p' ∈ A, ZFSet.pair ξ' p' ∈ e ∧
      (∀ z ∈ q, z ∈ p' ∧ ∃ x y, z = ZFSet.pair x y ∧ x ∈ α) ∧
      (∀ z ∈ p', (∃ x y, z = ZFSet.pair x y ∧ x ∈ α) → z ∈ q))

private theorem pureDelta0_kappaCCStepCond :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      KappaCCStepCond (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 0) (ρ 1)) := by
  have hEqR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ 1, z ∈ ρ 0 ∧ ∃ x y, z = ZFSet.pair x y ∧ x ∈ ρ 2) ∧
      (∀ z ∈ ρ 0, (∃ x y, z = ZFSet.pair x y ∧ x ∈ ρ 2) → z ∈ ρ 1)) :=
    (PureDelta0.ball 1 ((PureDelta0.mem 0 1).and
      (PureDelta0.bex_pair 0 (PureDelta0.mem 1 5)))).and
    (PureDelta0.ball 0 ((PureDelta0.bex_pair 0 (PureDelta0.mem 1 5)).imp
      (PureDelta0.mem 0 2)))
  exact (PureDelta0.mem 0 1).and
    ((PureDelta0.ball 0 (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 6).imp
      (PureDelta0.ball 0 (PureDelta0.bex_pair 0 (PureDelta0.mem 1 6)))))).and
    (PureDelta0.ball 5
      ((PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 7).and
          (hEqR.reindex (fun | 0 => 0 | 1 => 2 | _ => 3))))).imp
       (PureDelta0.bex 2 (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 7).and
          (hEqR.reindex (fun | 0 => 0 | 1 => 2 | _ => 3))))))))

/-- Helper for `csIter_kappaCC_step_exists`: bounds `⋃_{ξ ∈ α} dom (apply e ξ)` below `κ`. -/
private theorem csIter_kappaCC_bound_doms {M : CTM.{u}} {κ A e : ZFSet.{u}}
    (spec : CSIterSpec M κ) (hκReg : IsRegularCardinalIn M.carrier κ)
    (hWκ : ZFSet.omega.{u} ∈ κ)
    (hAM : A ∈ M.carrier) (hASub : A ⊆ csIterP M spec κ)
    (heM : e ∈ M.carrier) (heInj : IsInjection κ A e) {α : ZFSet.{u}} (hακ : α ∈ κ) :
    ∃ β₁ ∈ κ, ∀ ξ ∈ α, ∀ p ∈ A, ZFSet.pair ξ p ∈ e →
      ∀ z ∈ p, ∃ x y, z = ZFSet.pair x y ∧ x ∈ β₁ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hαM := hTrans spec.κ_mem hακ
  let U₁ := ZFSet.sep (fun x => ∃ ξ ∈ α, ∃ p ∈ A, ZFSet.pair ξ p ∈ e ∧ x ∈ dom p) κ
  have hU₁M : U₁ ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ p ∈ ρ 2, ZFSet.pair ξ p ∈ ρ 3 ∧ ρ 0 ∈ dom p) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.mem_dom 2 0)))
    exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 [α, A, e] fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      spec.κ_mem
  have hU₁Small : ∃ μ ∈ κ, HasInjectionIn M.carrier U₁ μ := by
    let fam := ZFSet.sep (fun d => ∃ ξ ∈ α, ∃ p ∈ A, ZFSet.pair ξ p ∈ e ∧ d = dom p)
      (TransitiveModel.powersetIn M.carrier κ)
    have hFamM : fam ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ ξ ∈ ρ 1, ∃ p ∈ ρ 2, ZFSet.pair ξ p ∈ ρ 3 ∧
            (∀ x ∈ ρ 0, x ∈ dom p) ∧ (∀ x ∈ dom p, x ∈ ρ 0)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and
          ((PureDelta0.ball 2 (PureDelta0.mem_dom 0 1)).and
            (PureDelta0.ball_dom 0 (PureDelta0.mem 0 3)))))
      exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 [α, A, e] fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption).of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun ξ => and_congr_right fun _ => exists_congr fun p =>
          and_congr_right fun _ => and_congr_right fun _ =>
          ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun x => ⟨h1 x, h2 x⟩,
            fun h => h ▸ ⟨fun _ hx => hx, fun _ hx => hx⟩⟩)
        (TransitiveModel.powersetIn_mem spec.κ_mem)
    have hFamInj : HasInjectionIn M.carrier fam α := by
      let f := ZFSet.sep (fun pr => ∃ ξ ∈ α, ∃ d ∈ fam, pr = ZFSet.pair ξ d ∧
        ∃ p ∈ A, ZFSet.pair ξ p ∈ e ∧ d = dom p) (ZFSet.prod α fam)
      have hfM : f ∈ M.carrier := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ ξ ∈ ρ 1, ∃ d ∈ ρ 2, ρ 0 = ZFSet.pair ξ d ∧
              ∃ p ∈ ρ 3, ZFSet.pair ξ p ∈ ρ 4 ∧
                (∀ x ∈ d, x ∈ dom p) ∧ (∀ x ∈ dom p, x ∈ d)) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
              ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and
                (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)))))))
        exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 [α, fam, A, e]
          fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl <;> assumption).of_iff fun ρ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]
          refine exists_congr fun ξ => and_congr_right fun _ => exists_congr fun d =>
            and_congr_right fun _ => and_congr_right fun _ => exists_congr fun p =>
            and_congr_right fun _ => and_congr_right fun _ =>
            ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun x => ⟨h1 x, h2 x⟩,
              fun h => h ▸ ⟨fun _ hx => hx, fun _ hx => hx⟩⟩)
          (TransitiveModel.prod_mem hαM hFamM)
      refine hasInjectionIn_of_hasSurjectionIn hFamM hαM
        ⟨f, hfM, ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩, fun d hd => ?_⟩
      · have hpA := apply_mem_codomain heInj.1 (hκReg.1.1.isTransitive _ hακ hξ)
        have hPair := pair_apply_mem (isFunction_of_isFunc heInj.1)
          (dom_eq_of_isFunc heInj.1 ▸ hκReg.1.1.isTransitive _ hακ hξ)
        have hpS := (mem_csIterP spec (ZFSet.mem_insert κ κ)).mp (hASub hpA)
        have hdFam : dom (apply e ξ) ∈ fam := ZFSet.mem_sep.mpr
          ⟨(TransitiveModel.mem_powersetIn spec.κ_mem).mpr ⟨dom_mem hpS.1, hpS.2.2.1⟩,
            ξ, hξ, apply e ξ, hpA, hPair, rfl⟩
        refine ⟨dom (apply e ξ), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hdFam⟩,
          ξ, hξ, dom (apply e ξ), hdFam, rfl, apply e ξ, hpA, hPair, rfl⟩, fun d' hd' => ?_⟩
        obtain ⟨_, _, _, _, _, hEq, p', _, hξp', hd'Eq⟩ := ZFSet.mem_sep.mp hd'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rw [hd'Eq, (isFunction_of_isFunc heInj.1).2 ξ p' (apply e ξ) hξp' hPair]
      · obtain ⟨_, ξ, hξ, p, hpA, hξp, hdEq⟩ := ZFSet.mem_sep.mp hd
        exact ⟨ξ, hξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hd⟩,
          ξ, hξ, d, hd, rfl, p, hpA, hξp, hdEq⟩⟩
    obtain ⟨μ, hμκ, hUInj⟩ := hasInjectionIn_sUnion_lt_of_regular spec.κ_mem hκReg hWκ hFamM
      ⟨α, hακ, hFamInj⟩ fun d hd => by
        obtain ⟨_, _, _, p, hpA, _, rfl⟩ := ZFSet.mem_sep.mp hd
        exact ⟨ZFSet.omega, hWκ, ((mem_csIterP spec (ZFSet.mem_insert κ κ)).mp (hASub hpA)).2.2.2.1⟩
    have hU₁Sub : U₁ ⊆ ZFSet.sUnion fam := fun x hx => by
      obtain ⟨_, ξ, hξ, p, hpA, hξp, hxd⟩ := ZFSet.mem_sep.mp hx
      have hpS := (mem_csIterP spec (ZFSet.mem_insert κ κ)).mp (hASub hpA)
      exact ZFSet.mem_sUnion.mpr ⟨dom p, ZFSet.mem_sep.mpr
        ⟨(TransitiveModel.mem_powersetIn spec.κ_mem).mpr ⟨dom_mem hpS.1, hpS.2.2.1⟩,
          ξ, hξ, p, hpA, hξp, rfl⟩, hxd⟩
    exact ⟨μ, hμκ, hasInjectionIn_trans hU₁M (TransitiveModel.sUnion_mem hFamM)
      (hTrans spec.κ_mem hμκ) (hasInjectionIn_of_subset hU₁M hU₁Sub) hUInj⟩
  obtain ⟨β₁, hβ₁κ, hβ₁Bnd⟩ := exists_bound_lt_of_regular spec.κ_mem hκReg hWκ hU₁M
    (fun _ hx => (ZFSet.mem_sep.mp hx).1) hU₁Small
  refine ⟨β₁, hβ₁κ, fun ξ hξα p hpA hξp z hzp => ?_⟩
  have hpS := (mem_csIterP spec (ZFSet.mem_insert κ κ)).mp (hASub hpA)
  obtain ⟨x, y, rfl⟩ := hpS.2.1.1 z hzp
  exact ⟨x, y, rfl, hβ₁Bnd x (ZFSet.mem_sep.mpr ⟨hpS.2.2.1 (mem_dom.mpr ⟨y, hzp⟩),
    ξ, hξα, p, hpA, hξp, mem_dom.mpr ⟨y, hzp⟩⟩)⟩

/-- Helper for `csIter_kappaCC_closing_chain`: every `α ∈ κ` has a closure step `β ∈ κ`. -/
private theorem csIter_kappaCC_step_exists {M : CTM.{u}} {κ A e : ZFSet.{u}}
    (spec : CSIterSpec M κ) (hκReg : IsRegularCardinalIn M.carrier κ)
    (h1κ : aleph1In M.carrier ∈ κ)
    (hSmallStage : ∀ α ∈ κ, ∃ μ ∈ κ, HasInjectionIn M.carrier (csIterP M spec α) μ)
    (hAM : A ∈ M.carrier) (hASub : A ⊆ csIterP M spec κ)
    (heM : e ∈ M.carrier) (heInj : IsInjection κ A e) {α : ZFSet.{u}} (hακ : α ∈ κ) :
    ∃ β ∈ κ, KappaCCStepCond κ A e (csIterP M spec κ) α β := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hWκ : ZFSet.omega.{u} ∈ κ :=
    hκReg.1.1.isTransitive _ h1κ (mem_cardSuccIn_of_isOrdinal hW isOrdinal_omega)
  have hκLim : IsLimitOrdinal κ := isLimitOrdinal_of_isCardinalIn spec.κ_mem hκReg.1 hκReg.2.1
  have hαM := hTrans spec.κ_mem hακ
  obtain ⟨β₁, hβ₁κ, hβ₁Bnd⟩ :=
    csIter_kappaCC_bound_doms spec hκReg hWκ hAM hASub heM heInj hακ
  let Pα := csIterP M spec α
  have hPαM : Pα ∈ M.carrier := csIterP_mem spec hαM
  let W₂ := ZFSet.sep (fun ξ => ∃ q ∈ Pα,
    (∃ p ∈ A, ZFSet.pair ξ p ∈ e ∧ q = restrict p α) ∧
    ∀ η ∈ ξ, ∀ p' ∈ A, ZFSet.pair η p' ∈ e → q ≠ restrict p' α) κ
  have hW₂M : W₂ ∈ M.carrier := by
    have hEqR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ z ∈ ρ 1, z ∈ ρ 0 ∧ ∃ x y, z = ZFSet.pair x y ∧ x ∈ ρ 2) ∧
        (∀ z ∈ ρ 0, (∃ x y, z = ZFSet.pair x y ∧ x ∈ ρ 2) → z ∈ ρ 1)) :=
      (PureDelta0.ball 1 ((PureDelta0.mem 0 1).and
        (PureDelta0.bex_pair 0 (PureDelta0.mem 1 5)))).and
      (PureDelta0.ball 0 ((PureDelta0.bex_pair 0 (PureDelta0.mem 1 5)).imp
        (PureDelta0.mem 0 2)))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ q ∈ ρ 1, (∃ p ∈ ρ 2, ZFSet.pair (ρ 0) p ∈ ρ 3 ∧
            (∀ z ∈ q, z ∈ p ∧ ∃ x y, z = ZFSet.pair x y ∧ x ∈ ρ 4) ∧
            (∀ z ∈ p, (∃ x y, z = ZFSet.pair x y ∧ x ∈ ρ 4) → z ∈ q)) ∧
          ∀ η ∈ ρ 0, ∀ p' ∈ ρ 2, ZFSet.pair η p' ∈ ρ 3 →
            ¬ ((∀ z ∈ q, z ∈ p' ∧ ∃ x y, z = ZFSet.pair x y ∧ x ∈ ρ 4) ∧
               (∀ z ∈ p', (∃ x y, z = ZFSet.pair x y ∧ x ∈ ρ 4) → z ∈ q))) :=
      PureDelta0.bex 1 ((PureDelta0.bex 3 ((PureDelta0.pair_mem 2 0 5).and
        (hEqR.reindex (fun | 0 => 0 | 1 => 1 | _ => 6)))).and
        (PureDelta0.ball 1 (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 6).imp
          (hEqR.reindex (fun | 0 => 0 | 1 => 2 | _ => 7)).not))))
    exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 [Pα, A, e, α] fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption).of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      have hIff : ∀ q p, ((∀ z ∈ q, z ∈ p ∧ ∃ x y, z = ZFSet.pair x y ∧ x ∈ α) ∧
          (∀ z ∈ p, (∃ x y, z = ZFSet.pair x y ∧ x ∈ α) → z ∈ q)) ↔ q = restrict p α := by
        intro q p; constructor
        · rintro ⟨h1, h2⟩; ext z; rw [mem_restrict]
          exact ⟨fun hz => let ⟨hzp, x, y, hE, hx⟩ := h1 z hz; ⟨hzp, x, hx, y, hE⟩,
            fun ⟨hzp, x, hx, y, hE⟩ => h2 z hzp ⟨x, y, hE, hx⟩⟩
        · intro hEq; rw [hEq]; exact ⟨fun z hz => let ⟨hzp, x, hx, y, hE⟩ := mem_restrict.mp hz
            ⟨hzp, x, y, hE, hx⟩, fun z hzp ⟨x, y, hE, hx⟩ => mem_restrict.mpr ⟨hzp, x, hx, y, hE⟩⟩
      refine exists_congr fun q => and_congr_right fun _ => and_congr
        (exists_congr fun p => and_congr_right fun _ => and_congr_right fun _ => hIff q p)
        (forall_congr' fun η => imp_congr_right fun _ => forall_congr' fun p' =>
          imp_congr_right fun _ => imp_congr_right fun _ => not_congr (hIff q p'))) spec.κ_mem
  have hW₂Small : ∃ μ ∈ κ, HasInjectionIn M.carrier W₂ μ := by
    let g := ZFSet.sep (fun pr => ∃ ξ ∈ W₂, ∃ q ∈ Pα, pr = ZFSet.pair ξ q ∧
      (∃ p ∈ A, ZFSet.pair ξ p ∈ e ∧ q = restrict p α)) (ZFSet.prod W₂ Pα)
    have hgM : g ∈ M.carrier := by
      have hEqR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∀ z ∈ ρ 1, z ∈ ρ 0 ∧ ∃ x y, z = ZFSet.pair x y ∧ x ∈ ρ 2) ∧
          (∀ z ∈ ρ 0, (∃ x y, z = ZFSet.pair x y ∧ x ∈ ρ 2) → z ∈ ρ 1)) :=
        (PureDelta0.ball 1 ((PureDelta0.mem 0 1).and
          (PureDelta0.bex_pair 0 (PureDelta0.mem 1 5)))).and
        (PureDelta0.ball 0 ((PureDelta0.bex_pair 0 (PureDelta0.mem 1 5)).imp
          (PureDelta0.mem 0 2)))
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ ξ ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair ξ q ∧
            ∃ p ∈ ρ 3, ZFSet.pair ξ p ∈ ρ 4 ∧
              (∀ z ∈ q, z ∈ p ∧ ∃ x y, z = ZFSet.pair x y ∧ x ∈ ρ 5) ∧
              (∀ z ∈ p, (∃ x y, z = ZFSet.pair x y ∧ x ∈ ρ 5) → z ∈ q)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
            (hEqR.reindex (fun | 0 => 0 | 1 => 1 | _ => 8))))))
      exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 [W₂, Pα, A, e, α]
        fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption).of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun ξ => and_congr_right fun _ => exists_congr fun q =>
          and_congr_right fun _ => and_congr_right fun _ => exists_congr fun p =>
          and_congr_right fun _ => and_congr_right fun _ =>
          ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z => by
              rw [mem_restrict]
              exact ⟨fun hz => let ⟨hzp, x, y, hE, hx⟩ := h1 z hz; ⟨hzp, x, hx, y, hE⟩,
                fun ⟨hzp, x, hx, y, hE⟩ => h2 z hzp ⟨x, y, hE, hx⟩⟩,
            fun hEq => hEq ▸ ⟨fun z hz => let ⟨hzp, x, hx, y, hE⟩ := mem_restrict.mp hz
              ⟨hzp, x, y, hE, hx⟩, fun z hzp ⟨x, y, hE, hx⟩ =>
                mem_restrict.mpr ⟨hzp, x, hx, y, hE⟩⟩⟩)
        (TransitiveModel.prod_mem hW₂M hPαM)
    have hgInj : IsInjection W₂ Pα g := by
      refine ⟨⟨ZFSet.sep_subset, fun ξ hξW => ?_⟩, fun ξ₁ hξ₁ ξ₂ hξ₂ q _ h1 h2 => ?_⟩
      · obtain ⟨_, q, hqPα, ⟨p, hpA, hξp, hqEq⟩, _⟩ := ZFSet.mem_sep.mp hξW
        refine ⟨q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξW, hqPα⟩,
          ξ, hξW, q, hqPα, rfl, p, hpA, hξp, hqEq⟩, fun q' hq' => ?_⟩
        obtain ⟨_, _, _, _, _, hEq, p', _, hξp', hq'Eq⟩ := ZFSet.mem_sep.mp hq'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rw [hq'Eq, hqEq, (isFunction_of_isFunc heInj.1).2 ξ p' p hξp' hξp]
      · obtain ⟨_, _, _, _, _, hE1, p₁, hp₁A, hξ₁p₁, hq1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
        obtain ⟨_, _, _, _, _, hE2, p₂, hp₂A, hξ₂p₂, hq2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
        have hξ₁κ := (ZFSet.mem_sep.mp hξ₁).1; have hξ₂κ := (ZFSet.mem_sep.mp hξ₂).1
        rcases ZFSet.IsOrdinal.mem_trichotomous (hκReg.1.1.mem hξ₁κ) (hκReg.1.1.mem hξ₂κ) with
          hlt | heq | hgt
        · obtain ⟨_, q₂, _, ⟨p₂', _, hξ₂p₂', hq₂'⟩, hMin₂⟩ := ZFSet.mem_sep.mp hξ₂
          have hp₂Eq : p₂' = p₂ := (isFunction_of_isFunc heInj.1).2 ξ₂ p₂' p₂ hξ₂p₂' hξ₂p₂
          exact (hMin₂ ξ₁ hlt p₁ hp₁A hξ₁p₁ (hq₂'.trans (hp₂Eq ▸ hq2.symm.trans hq1))).elim
        · exact heq
        · obtain ⟨_, q₁, _, ⟨p₁', _, hξ₁p₁', hq₁'⟩, hMin₁⟩ := ZFSet.mem_sep.mp hξ₁
          have hp₁Eq : p₁' = p₁ := (isFunction_of_isFunc heInj.1).2 ξ₁ p₁' p₁ hξ₁p₁' hξ₁p₁
          exact (hMin₁ ξ₂ hgt p₂ hp₂A hξ₂p₂ (hq₁'.trans (hp₁Eq ▸ hq1.symm.trans hq2))).elim
    obtain ⟨μ, hμκ, hPαμ⟩ := hSmallStage α hακ
    exact ⟨μ, hμκ, hasInjectionIn_trans hW₂M hPαM (hTrans spec.κ_mem hμκ) ⟨g, hgM, hgInj⟩ hPαμ⟩
  obtain ⟨β₂, hβ₂κ, hβ₂Bnd⟩ := exists_bound_lt_of_regular spec.κ_mem hκReg hWκ hW₂M
    (fun _ hx => (ZFSet.mem_sep.mp hx).1) hW₂Small
  let β := insert α α ∪ β₁ ∪ β₂
  have hβκ : β ∈ κ := by
    have hMax : ∀ x ∈ κ, ∀ y ∈ κ, x ∪ y ∈ κ := fun x hx y hy => by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hκReg.1.1.mem hx) (hκReg.1.1.mem hy) with h | rfl | h
      · have : x ∪ y = y := ZFSet.ext fun z => ⟨fun hz => (ZFSet.mem_union.mp hz).elim
          (fun hzx => (hκReg.1.1.mem hy).isTransitive _ h hzx) id,
          fun hzy => ZFSet.mem_union.mpr (Or.inr hzy)⟩
        rwa [this]
      · have : x ∪ x = x := ZFSet.ext fun z => by simp only [ZFSet.mem_union, or_self]
        rwa [this]
      · have : x ∪ y = x := ZFSet.ext fun z => ⟨fun hz => (ZFSet.mem_union.mp hz).elim id
          (fun hzy => (hκReg.1.1.mem hx).isTransitive _ h hzy),
          fun hzx => ZFSet.mem_union.mpr (Or.inl hzx)⟩
        rwa [this]
    exact hMax _ (hMax _ (hκLim.2.2 α hακ) β₁ hβ₁κ) β₂ hβ₂κ
  refine ⟨β, hβκ,
    ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_insert α α)))),
    fun ξ hξα p hpA hξp z hzp => ?_, fun q hqPκ ⟨ξ, hξκ, p, hpA, hξp, hq1, hq2⟩ => ?_⟩
  · obtain ⟨x, y, hEq, hx⟩ := hβ₁Bnd ξ hξα p hpA hξp z hzp
    exact ⟨x, y, hEq, ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr hx)))⟩
  · have hqEq : q = restrict p α := ZFSet.ext fun z => by
      rw [mem_restrict]
      exact ⟨fun hz => let ⟨hzp, x, y, hE, hx⟩ := hq1 z hz; ⟨hzp, x, hx, y, hE⟩,
        fun ⟨hzp, x, hx, y, hE⟩ => hq2 z hzp ⟨x, y, hE, hx⟩⟩
    have hqPα : q ∈ Pα := hqEq ▸ csIterP_restrict_mem spec (hκReg.1.1.mem hακ) hαM spec.κ_mem
      (hASub hpA)
    let T : Set Ordinal.{u} :=
      { o | ∃ η ∈ κ, o = η.rank ∧ ∃ p' ∈ A, ZFSet.pair η p' ∈ e ∧ q = restrict p' α }
    obtain ⟨η₀, hη₀κ, hη₀r, p₀, hp₀A, hη₀p₀, hqEq₀⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) T
        ⟨ξ.rank, ξ, hξκ, rfl, p, hpA, hξp, hqEq⟩
    have hη₀W₂ : η₀ ∈ W₂ := ZFSet.mem_sep.mpr ⟨hη₀κ, q, hqPα, ⟨p₀, hp₀A, hη₀p₀, hqEq₀⟩,
      fun η' hη' p' hp'A hη'p' hq' => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) T
        ⟨η', hκReg.1.1.isTransitive _ hη₀κ hη', rfl, p', hp'A, hη'p', hq'⟩
        (hη₀r ▸ ZFSet.rank_lt_of_mem hη')⟩
    refine ⟨η₀, ZFSet.mem_union.mpr (Or.inr (hβ₂Bnd η₀ hη₀W₂)), p₀, hp₀A, hη₀p₀, ?_, ?_⟩
    · intro z hz; rw [hqEq₀] at hz; obtain ⟨hzp, x, hx, y, hE⟩ := mem_restrict.mp hz
      exact ⟨hzp, x, y, hE, hx⟩
    · intro z hzp ⟨x, y, hE, hx⟩; rw [hqEq₀]; exact mem_restrict.mpr ⟨hzp, x, hx, y, hE⟩

/-- Helper for `exists_closing_omega1_chain`: the `wfRec` step function is definable and in `M`. -/
private theorem closingChainStep_def_and_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hκM : κ ∈ M) {SC : ZFSet.{u} → ZFSet.{u} → Prop}
    (hSCDef : Definable2 M SC) :
    let step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun δ r =>
      haveI := Classical.propDecidable
      if δ = ∅ then ∅
      else if ∃ η ∈ δ, δ = insert η η then
        ZFSet.sUnion (ZFSet.sep (fun β =>
          ∃ η ∈ δ, δ = insert η η ∧ ∃ α ∈ κ, ZFSet.pair η α ∈ r ∧
            SC α β ∧ ∀ β' ∈ β, ¬ SC α β') κ)
      else ZFSet.sUnion (ran r)
    Definable3 M (fun δ r y => y = step δ r) ∧
      ∀ δ ∈ M, ∀ r ∈ M, step δ r ∈ M := by
  classical
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  intro step
  have hSuccDef : Definable3 M (fun β δ r =>
      ∃ η ∈ δ, δ = insert η η ∧ ∃ α ∈ κ, ZFSet.pair η α ∈ r ∧
        SC α β ∧ ∀ β' ∈ β, ¬ SC α β') :=
    (DefinablePred.bex hTrans 1 ((Delta0Pred.isSucc hTrans hNe 0 2).toDefinable.and
      (DefinablePred.bex_const hTrans hκM ((Delta0Pred.pair_mem hTrans hNe 1 0 4).toDefinable.and
        ((hSCDef.reindex (fun | 0 => 0 | 1 => 2 | n => n)).and
         (DefinablePred.ball hTrans 2
           (hSCDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).not)))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hEmpty0 : Delta0Pred M (fun ρ => ρ 0 = ∅) :=
    ((Delta0Pred.eq hNe 1 0).spec h0M).of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]
  have hEmpty2 : Delta0Pred M (fun ρ => ρ 2 = ∅) :=
    ((Delta0Pred.eq hNe 3 0).spec h0M).of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]
  refine ⟨?_, fun δ hδM r hrM => ?_⟩
  · have hD : Definable3 M (fun δ r y =>
        (δ = ∅ ∧ y = ∅) ∨
        ((δ ≠ ∅ ∧ ∃ η ∈ δ, δ = insert η η) ∧
          (∀ z ∈ y, ∃ β ∈ κ, (∃ η ∈ δ, δ = insert η η ∧ ∃ α ∈ κ, ZFSet.pair η α ∈ r ∧
            SC α β ∧ ∀ β' ∈ β, ¬ SC α β') ∧ z ∈ β) ∧
          (∀ β ∈ κ, (∃ η ∈ δ, δ = insert η η ∧ ∃ α ∈ κ, ZFSet.pair η α ∈ r ∧
            SC α β ∧ ∀ β' ∈ β, ¬ SC α β') → β ⊆ y)) ∨
        ((δ ≠ ∅ ∧ ¬ ∃ η ∈ δ, δ = insert η η) ∧
          (∀ z ∈ y, ∃ a ∈ ran r, z ∈ a) ∧ (∀ a ∈ ran r, a ⊆ y))) :=
      ((hEmpty0.and hEmpty2).toDefinable).or
      ((((hEmpty0.not.and
          (Delta0Pred.bex hTrans 0 (Delta0Pred.isSucc hTrans hNe 0 1))).toDefinable).and
        ((DefinablePred.ball hTrans 2 (DefinablePred.bex_const hTrans hκM
          ((hSuccDef.reindex (fun | 0 => 0 | 1 => 2 | 2 => 3 | n => n)).and
            (Delta0Pred.mem hNe 1 0).toDefinable))).and
         (DefinablePred.ball_const hTrans hκM
          ((hSuccDef.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)).imp
            (Delta0Pred.subset hTrans hNe 0 3).toDefinable)))).or
       (((hEmpty0.not.and
          (Delta0Pred.bex hTrans 0 (Delta0Pred.isSucc hTrans hNe 0 1)).not).toDefinable).and
        ((PureDelta0.ball 2 (PureDelta0.bex_ran 2 (PureDelta0.mem 1 0))).and
         (PureDelta0.ball_ran 1 (PureDelta0.subset 0 3))).toDefinablePred))
    refine hD.of_iff fun ρ _ => ?_
    simp only [step]
    by_cases h0 : ρ 0 = ∅
    · simp only [h0, true_and, ne_eq, not_true_eq_false, ZFSet.notMem_empty, false_and,
        exists_const, and_self, and_false, imp_false, IsEmpty.forall_iff, implies_true, and_true,
        not_false_eq_true, mem_ran, forall_exists_index, or_self, or_false, ↓reduceIte]
    · by_cases hS : ∃ η ∈ ρ 0, ρ 0 = insert η η
      · simp only [h0, hS, ↓reduceIte, false_and, false_or, ne_eq, not_false_eq_true, true_and,
          not_true_eq_false, or_false]
        constructor
        · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_sUnion]
          exact ⟨fun hz => let ⟨β, hβ, hP, hzb⟩ := h1 z hz; ⟨β, ZFSet.mem_sep.mpr ⟨hβ, hP⟩, hzb⟩,
            fun ⟨β, hβS, hzb⟩ => let ⟨hβ, hP⟩ := ZFSet.mem_sep.mp hβS; h2 β hβ hP hzb⟩
        · intro hEq; rw [hEq]
          exact ⟨fun z hz => let ⟨β, hβS, hzb⟩ := ZFSet.mem_sUnion.mp hz
              let ⟨hβ, hP⟩ := ZFSet.mem_sep.mp hβS; ⟨β, hβ, hP, hzb⟩,
            fun β hβ hP z hzb => ZFSet.mem_sUnion.mpr ⟨β, ZFSet.mem_sep.mpr ⟨hβ, hP⟩, hzb⟩⟩
      · simp only [h0, hS, ↓reduceIte, false_and, false_or, ne_eq, not_false_eq_true, true_and,
          not_false_eq_true]
        constructor
        · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_sUnion]
          exact ⟨h1 z, fun ⟨a, ha, hza⟩ => h2 a ha hza⟩
        · intro hEq; rw [hEq]; exact ⟨fun z hz => ZFSet.mem_sUnion.mp hz,
            fun a ha z hza => ZFSet.mem_sUnion.mpr ⟨a, ha, hza⟩⟩
  · dsimp only [step]; split_ifs
    · exact TransitiveModel.empty_mem M
    · have hD1 : Definable1 M (fun β => ∃ η ∈ δ, δ = insert η η ∧ ∃ α ∈ κ, ZFSet.pair η α ∈ r ∧
          SC α β ∧ ∀ β' ∈ β, ¬ SC α β') :=
        (((hSuccDef.reindex (fun | 0 => 2 | 1 => 0 | 2 => 1 | n => n)).spec hδM).spec hrM).of_iff
          fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sUnion_mem (TransitiveModel.sep_mem_of_definable hD1 hκM)
    · exact TransitiveModel.sUnion_mem (ran_mem hrM)

/-- **General Closing `ω₁`-Chain Construction**: given a regular cardinal `κ ∈ M` with `ω₁^M ∈ κ`
and a definable relation `StepCond` in `M` such that every `α ∈ κ` has some `β ∈ κ` with
`α ∈ β ∧ StepCond α β`, constructs a strictly increasing continuous sequence `γ : ω₁^M → κ` in `M`
satisfying `StepCond (apply γ δ) (apply γ (insert δ δ))` for every `δ ∈ ω₁^M`. -/
theorem exists_closing_omega1_chain {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκReg : IsRegularCardinalIn M κ)
    (h1κ : aleph1In M ∈ κ) {StepCond : ZFSet.{u} → ZFSet.{u} → Prop}
    (hStepDef2 : Definable2 M StepCond)
    (hStepEx : ∀ α ∈ κ, ∃ β ∈ κ, α ∈ β ∧ StepCond α β) :
    ∃ γ ∈ M, ZFSet.IsFunc (aleph1In M) κ γ ∧
      (∀ δ₁ ∈ aleph1In M, ∀ δ₂ ∈ aleph1In M, δ₁ ∈ δ₂ → apply γ δ₁ ∈ apply γ δ₂) ∧
      (∀ δ ∈ aleph1In M, StepCond (apply γ δ) (apply γ (insert δ δ))) := by
  classical
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hWκ : ZFSet.omega.{u} ∈ κ :=
    hκReg.1.1.isTransitive _ h1κ (mem_cardSuccIn_of_isOrdinal hW isOrdinal_omega)
  let SC (α β : ZFSet.{u}) : Prop := α ∈ β ∧ StepCond α β
  have hSCDef : Definable2 M SC :=
    ((Delta0Pred.mem hNe 0 1).toDefinable.and hStepDef2).of_iff fun _ _ => Iff.rfl
  let step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun δ r =>
    haveI := Classical.propDecidable
    if δ = ∅ then ∅
    else if ∃ η ∈ δ, δ = insert η η then
      ZFSet.sUnion (ZFSet.sep (fun β =>
        ∃ η ∈ δ, δ = insert η η ∧ ∃ α ∈ κ, ZFSet.pair η α ∈ r ∧
          SC α β ∧ ∀ β' ∈ β, ¬ SC α β') κ)
    else ZFSet.sUnion (ran r)
  obtain ⟨hStepDef, hStepMem⟩ := closingChainStep_def_and_mem hκM hSCDef
  let γ := wfRecGraph step (aleph1In M)
  have hγM : γ ∈ M := wfRecGraph_mem hStepMem hStepDef h1M
  obtain ⟨hγFn, _, hγApp⟩ := wfRecGraph_props step (aleph1In M)
  have hInv : ∀ δ ∈ aleph1In M, wfRec step δ ∈ κ ∧
      (∀ η ∈ δ, wfRec step η ∈ wfRec step δ) ∧
      (∀ η ∈ δ, δ = insert η η → SC (wfRec step η) (wfRec step δ)) := by
    intro δ
    induction hrk : δ.rank using WellFoundedLT.induction generalizing δ with
    | ind rk ih =>
      intro hδ1
      have hδOrd := isOrdinal_aleph1In.mem hδ1
      by_cases h0 : δ = ∅
      · subst h0
        have hEq : wfRec step ∅ = ∅ := by rw [wfRec_eq]; simp only [↓reduceIte, step]
        rw [hEq]; exact ⟨hκReg.1.1.isTransitive _ hWκ ZFSet.omega_zero,
          fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
      · by_cases hS : ∃ η ∈ δ, δ = insert η η
        · obtain ⟨η, hηδ, hδEq⟩ := hS
          have hη1 : η ∈ aleph1In M := isOrdinal_aleph1In.isTransitive _ hδ1 hηδ
          have hIHη := ih η.rank (hrk ▸ ZFSet.rank_lt_of_mem hηδ) η rfl hη1
          obtain ⟨β₀, hβ₀κ, hβ₀C⟩ := hStepEx (wfRec step η) hIHη.1
          let T : Set Ordinal.{u} := { o | ∃ β ∈ κ, o = β.rank ∧ SC (wfRec step η) β }
          obtain ⟨βMin, hβMinκ, hβMinr, hβMinC⟩ :=
            WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) T ⟨β₀.rank, β₀, hβ₀κ, rfl, hβ₀C⟩
          have hMinSpec : ∀ β' ∈ βMin, ¬ SC (wfRec step η) β' := fun β' hβ' hC' =>
            WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) T
              ⟨β', hκReg.1.1.isTransitive _ hβMinκ hβ', rfl, hC'⟩
              (hβMinr ▸ ZFSet.rank_lt_of_mem hβ')
          have hSepEq : ZFSet.sep (fun β =>
              ∃ η' ∈ δ, δ = insert η' η' ∧ ∃ α ∈ κ, ZFSet.pair η' α ∈ wfRecGraph step δ ∧
                SC α β ∧ ∀ β' ∈ β, ¬ SC α β') κ = {βMin} := by
            ext β; rw [ZFSet.mem_sep, ZFSet.mem_singleton]; constructor
            · rintro ⟨hβκ, η', hη'δ, hδEq', α, _, hη'α, hC, hMin'⟩
              have hη'Eq : η' = η := by
                rcases ZFSet.mem_insert_iff.mp (hδEq ▸ hη'δ) with rfl | hlt
                · rfl
                · rcases ZFSet.mem_insert_iff.mp (hδEq' ▸ hηδ) with rfl | hgt
                  · rfl
                  · exact (ZFSet.mem_irrefl η' ((hδOrd.mem hη'δ).isTransitive _ hgt hlt)).elim
              subst hη'Eq
              have hαEq : α = wfRec step η' := by
                obtain ⟨_, _, hP⟩ := mem_wfRecGraph.mp hη'α
                obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP; rfl
              subst hαEq
              rcases ZFSet.IsOrdinal.mem_trichotomous (hκReg.1.1.mem hβκ) (hκReg.1.1.mem hβMinκ)
                with hlt | heq | hgt
              · exact (hMinSpec β hlt hC).elim
              · exact heq
              · exact (hMin' βMin hgt hβMinC).elim
            · rintro rfl
              exact ⟨hβMinκ, η, hηδ, hδEq, wfRec step η, hIHη.1,
                mem_wfRecGraph.mpr ⟨η, hηδ, rfl⟩, hβMinC, hMinSpec⟩
          have hVal : wfRec step δ = βMin := by
            rw [wfRec_eq]
            change (if δ = ∅ then ∅ else if ∃ η ∈ δ, δ = insert η η then
              ZFSet.sUnion (ZFSet.sep (fun β =>
                ∃ η ∈ δ, δ = insert η η ∧ ∃ α ∈ κ, ZFSet.pair η α ∈ wfRecGraph step δ ∧
                  SC α β ∧ ∀ β' ∈ β, ¬ SC α β') κ)
              else ZFSet.sUnion (ran (wfRecGraph step δ))) = βMin
            have hS' : ∃ η ∈ δ, δ = insert η η := ⟨η, hηδ, hδEq⟩
            simp only [h0, hS', ↓reduceIte]; rw [hSepEq, ZFSet.sUnion_singleton]
          rw [hVal]
          refine ⟨hβMinκ, fun ζ hζδ => ?_, fun η' hη'δ hδEq' => ?_⟩
          · rw [hδEq] at hζδ
            rcases ZFSet.mem_insert_iff.mp hζδ with rfl | hζη
            · exact hβMinC.1
            · exact (hκReg.1.1.mem hβMinκ).isTransitive _ hβMinC.1 (hIHη.2.1 ζ hζη)
          · have hη'Eq : η' = η := by
              rcases ZFSet.mem_insert_iff.mp (hδEq ▸ hη'δ) with rfl | hlt
              · rfl
              · rcases ZFSet.mem_insert_iff.mp (hδEq' ▸ hηδ) with rfl | hgt
                · rfl
                · exact (ZFSet.mem_irrefl η' ((hδOrd.mem hη'δ).isTransitive _ hgt hlt)).elim
            exact hη'Eq ▸ hβMinC
        · have hVal : wfRec step δ = ZFSet.sUnion (ran (wfRecGraph step δ)) := by
            rw [wfRec_eq]
            change (if δ = ∅ then ∅ else if ∃ η ∈ δ, δ = insert η η then _
              else ZFSet.sUnion (ran (wfRecGraph step δ))) = _
            simp only [h0, hS, ↓reduceIte]
          rw [hVal]
          let r := wfRecGraph step δ
          have hrM : r ∈ M := wfRecGraph_mem hStepMem hStepDef (hTrans h1M hδ1)
          have hRanSub : ran r ⊆ κ := fun y hy => by
            obtain ⟨ζ, hζy⟩ := mem_ran.mp hy
            obtain ⟨_, hζδ, hP⟩ := mem_wfRecGraph.mp hζy
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
            exact (ih ζ.rank (hrk ▸ ZFSet.rank_lt_of_mem hζδ) ζ rfl
              (isOrdinal_aleph1In.isTransitive _ hδ1 hζδ)).1
          have hRanSmall : ∃ μ ∈ κ, HasInjectionIn M (ran r) μ := by
            obtain ⟨hrFn, hrDom, _⟩ := wfRecGraph_props step δ
            exact ⟨δ, hκReg.1.1.isTransitive _ h1κ hδ1,
              hasInjectionIn_of_hasSurjectionIn (ran_mem hrM) (hTrans h1M hδ1)
                ⟨r, hrM, ⟨fun p hp => by
                  obtain ⟨ζ, y, rfl⟩ := hrFn.1 p hp
                  exact ZFSet.pair_mem_prod.mpr ⟨hrDom ▸ mem_dom.mpr ⟨y, hp⟩, mem_ran.mpr ⟨ζ, hp⟩⟩,
                  fun ζ hζ => let ⟨y, hy⟩ := mem_dom.mp (hrDom.symm ▸ hζ)
                    ⟨y, hy, fun y' hy' => hrFn.2 ζ y' y hy' hy⟩⟩,
                fun y hy => let ⟨ζ, hζy⟩ := mem_ran.mp hy
                  ⟨ζ, hrDom ▸ mem_dom.mpr ⟨y, hζy⟩, hζy⟩⟩⟩
          obtain ⟨β, hβκ, hβBnd⟩ := exists_bound_lt_of_regular hκM hκReg hWκ (ran_mem hrM)
            hRanSub hRanSmall
          have hUOrd : ZFSet.IsOrdinal (ZFSet.sUnion (ran r)) := isOrdinal_sUnion fun y hy =>
            hκReg.1.1.mem (hRanSub hy)
          have hUSub : ZFSet.sUnion (ran r) ⊆ β := fun z hz => by
            obtain ⟨y, hy, hzy⟩ := ZFSet.mem_sUnion.mp hz
            exact (hκReg.1.1.mem hβκ).isTransitive _ (hβBnd y hy) hzy
          have hUκ : ZFSet.sUnion (ran r) ∈ κ := by
            rcases ZFSet.IsOrdinal.mem_trichotomous hUOrd (hκReg.1.1.mem hβκ) with hlt | rfl | hgt
            · exact hκReg.1.1.isTransitive _ hβκ hlt
            · exact hβκ
            · exact (ZFSet.mem_irrefl β (hUSub hgt)).elim
          refine ⟨hUκ, fun ζ hζδ => ?_, fun η hηδ hEq => (hS ⟨η, hηδ, hEq⟩).elim⟩
          have hζ1 : insert ζ ζ ∈ δ := by
            rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ (hδOrd.mem hζδ)) hδOrd
              with hlt | hEq | hgt
            · exact hlt
            · exact (hS ⟨ζ, hζδ, hEq.symm⟩).elim
            · rcases ZFSet.mem_insert_iff.mp hgt with rfl | hlt
              · exact (ZFSet.mem_irrefl _ hζδ).elim
              · exact (ZFSet.mem_irrefl _ (hδOrd.isTransitive.mem_trans hlt hζδ)).elim
          have hStepLt := (ih (insert ζ ζ).rank (hrk ▸ ZFSet.rank_lt_of_mem hζ1) (insert ζ ζ) rfl
            (isOrdinal_aleph1In.isTransitive _ hδ1 hζ1)).2.1 ζ (ZFSet.mem_insert ζ ζ)
          exact ZFSet.mem_sUnion.mpr ⟨wfRec step (insert ζ ζ),
            mem_ran.mpr ⟨insert ζ ζ, mem_wfRecGraph.mpr ⟨insert ζ ζ, hζ1, rfl⟩⟩, hStepLt⟩
  have hγFunc : ZFSet.IsFunc (aleph1In M) κ γ := by
    refine ⟨fun p hp => ?_, fun δ hδ => ?_⟩
    · obtain ⟨δ, y, rfl⟩ := hγFn.1 p hp
      obtain ⟨δ', hδ'1, hP⟩ := mem_wfRecGraph.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
      exact ZFSet.pair_mem_prod.mpr ⟨hδ'1, (hInv δ hδ'1).1⟩
    · exact ⟨wfRec step δ, mem_wfRecGraph.mpr ⟨δ, hδ, rfl⟩,
        fun y hy => hγFn.2 δ y (wfRec step δ) hy (mem_wfRecGraph.mpr ⟨δ, hδ, rfl⟩)⟩
  refine ⟨γ, hγM, hγFunc, fun δ₁ hδ₁ δ₂ hδ₂ h12 => ?_, fun δ hδ => ?_⟩
  · rw [hγApp δ₁ hδ₁, hγApp δ₂ hδ₂]; exact (hInv δ₂ hδ₂).2.1 δ₁ h12
  · have hδS : insert δ δ ∈ aleph1In M :=
      (isLimitOrdinal_of_isCardinalIn h1M isCardinalIn_aleph1In
        (omega_subset_alephNatIn 1)).2.2 δ hδ
    rw [hγApp δ hδ, hγApp (insert δ δ) hδS]
    exact ((hInv (insert δ δ) hδS).2.2 δ (ZFSet.mem_insert δ δ) rfl).2

/-- Helper for `csIter_hasKappaCC_of_inaccessible`: constructs a closing `ω₁`-chain `γ : ω₁ → κ`
under `IsRegularCardinalIn M κ`, `ω₁ ∈ κ`, and `∀ α ∈ κ, |P_α|^M < κ`. -/
private theorem csIter_kappaCC_closing_chain {M : CTM.{u}} {κ A e : ZFSet.{u}}
    (spec : CSIterSpec M κ) (hκReg : IsRegularCardinalIn M.carrier κ)
    (h1κ : aleph1In M.carrier ∈ κ)
    (hSmallStage : ∀ α ∈ κ, ∃ μ ∈ κ, HasInjectionIn M.carrier (csIterP M spec α) μ)
    (hAM : A ∈ M.carrier) (hASub : A ⊆ csIterP M spec κ)
    (heM : e ∈ M.carrier) (heInj : IsInjection κ A e) :
    ∃ γ ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) κ γ ∧
      (∀ δ₁ ∈ aleph1In M.carrier, ∀ δ₂ ∈ aleph1In M.carrier, δ₁ ∈ δ₂ →
        apply γ δ₁ ∈ apply γ δ₂) ∧
      (∀ δ ∈ aleph1In M.carrier, ∀ ξ ∈ apply γ δ,
        dom (apply e ξ) ⊆ apply γ (insert δ δ)) ∧
      (∀ δ ∈ aleph1In M.carrier, ∀ ξ ∈ κ,
        ∃ ξ' ∈ apply γ (insert δ δ),
          restrict (apply e ξ') (apply γ δ) = restrict (apply e ξ) (apply γ δ)) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  let Pκ := csIterP M spec κ
  have hPκM : Pκ ∈ M.carrier := csIterP_mem spec spec.κ_mem
  have hDef2 : Definable2 M.carrier (KappaCCStepCond κ A e Pκ) :=
    (pureDelta0_kappaCCStepCond.{u}.toDefinable2 [κ, A, e, Pκ] fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact spec.κ_mem
      · exact hAM
      · exact heM
      · exact hPκM).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  obtain ⟨γ, hγM, hγFunc, hγMono, hγStep⟩ := exists_closing_omega1_chain spec.κ_mem hκReg h1κ hDef2
    fun α hακ => let ⟨β, hβκ, hC⟩ :=
      csIter_kappaCC_step_exists spec hκReg h1κ hSmallStage hAM hASub heM heInj hακ
      ⟨β, hβκ, hC.1, hC⟩
  refine ⟨γ, hγM, hγFunc, hγMono, fun δ hδ ξ hξ => ?_, fun δ hδ ξ hξ => ?_⟩
  · have hC := hγStep δ hδ
    have hξκ : ξ ∈ κ := hκReg.1.1.isTransitive _ (apply_mem_codomain hγFunc hδ) hξ
    have hpA := apply_mem_codomain heInj.1 hξκ
    have hξp := pair_apply_mem (isFunction_of_isFunc heInj.1) (dom_eq_of_isFunc heInj.1 ▸ hξκ)
    intro x hx; obtain ⟨y, hxy⟩ := mem_dom.mp hx
    obtain ⟨x', y', hEq, hx'⟩ := hC.2.1 ξ hξ (apply e ξ) hpA hξp (ZFSet.pair x y) hxy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hx'
  · have hC := hγStep δ hδ
    have hδκ := apply_mem_codomain hγFunc hδ
    have hpA := apply_mem_codomain heInj.1 hξ
    have hξp := pair_apply_mem (isFunction_of_isFunc heInj.1) (dom_eq_of_isFunc heInj.1 ▸ hξ)
    have hqPκ : restrict (apply e ξ) (apply γ δ) ∈ Pκ :=
      csIterP_mono spec (hTrans spec.κ_mem hδκ) spec.κ_mem (hκReg.1.1.isTransitive _ hδκ)
        (csIterP_restrict_mem spec (hκReg.1.1.mem hδκ) (hTrans spec.κ_mem hδκ) spec.κ_mem
          (hASub hpA))
    obtain ⟨ξ', hξ'B, p', _, hξ'p', h1, h2⟩ := hC.2.2 _ hqPκ ⟨ξ, hξ, apply e ξ, hpA, hξp,
      fun z hz => let ⟨hzp, x, hx, y, hE⟩ := mem_restrict.mp hz; ⟨hzp, x, y, hE, hx⟩,
      fun z hzp ⟨x, y, hE, hx⟩ => mem_restrict.mpr ⟨hzp, x, hx, y, hE⟩⟩
    have hp'Eq : p' = apply e ξ' := (apply_eq_of_mem (isFunction_of_isFunc heInj.1) hξ'p').symm
    subst hp'Eq
    refine ⟨ξ', hξ'B, ZFSet.ext fun z => ?_⟩
    rw [mem_restrict]; constructor
    · rintro ⟨hzp', x, hx, y, rfl⟩; exact h2 _ hzp' ⟨x, y, rfl, hx⟩
    · intro hz; obtain ⟨hzp', x, y, hE, hx⟩ := h1 z hz; exact ⟨hzp', x, hx, y, hE⟩

/-- **Chain Condition for Countable-Support Iterations of Small Stages (`PFA` / Inaccessible)**:
if `κ ∈ M` is a regular cardinal with `ω₁^M ∈ κ` and every stage `P_α` (`α ∈ κ`) has size `< κ`
in `M`, then `csIterPoset M spec (mem_insert κ κ)` satisfies the **`κ`-chain condition**!
(In particular, this applies directly to Baumgartner's `PFA` iteration of strongly inaccessible /
supercompact length `κ`.) -/
theorem csIter_hasKappaCC_of_inaccessible {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    (hκReg : IsRegularCardinalIn M.carrier κ) (h1κ : aleph1In M.carrier ∈ κ)
    (hSmallStage : ∀ α ∈ κ, ∃ μ ∈ κ, HasInjectionIn M.carrier (csIterP M spec α) μ) :
    HasKappaCC M.carrier (csIterPoset M spec (ZFSet.mem_insert κ κ)) κ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hκIn : κ ∈ insert κ κ := ZFSet.mem_insert κ κ
  intro A hAM hAAnti
  by_contra hNo
  obtain ⟨e, heM, heInj⟩ := hasInjectionIn_of_not_exists_lt_card spec.κ_mem hκReg.1 hAM hNo
  obtain ⟨γ, hγM, hγFunc, hγMono, hγDom, hγRefl⟩ :=
    csIter_kappaCC_closing_chain spec hκReg h1κ hSmallStage hAM hAAnti.1 heM heInj
  -- `γStar := ⋃_{δ ∈ ω₁} γ(δ) ∈ κ`.
  let γStar := ZFSet.sUnion (ran γ)
  have hRanSub : ran γ ⊆ κ := fun y hy =>
    let ⟨_, hδy⟩ := mem_ran.mp hy; (ZFSet.pair_mem_prod.mp (hγFunc.1 hδy)).2
  have hRanSmall : ∃ μ ∈ κ, HasInjectionIn M.carrier (ran γ) μ :=
    ⟨aleph1In M.carrier, h1κ, hasInjectionIn_of_hasSurjectionIn (ran_mem hγM) h1M
      ⟨γ, hγM, ⟨fun p hp => by
          obtain ⟨δ, y, rfl⟩ := (isFunction_of_isFunc hγFunc).1 p hp
          exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp (hγFunc.1 hp)).1,
            mem_ran.mpr ⟨δ, hp⟩⟩, hγFunc.2⟩,
        fun y hy => let ⟨δ, hδy⟩ := mem_ran.mp hy
          ⟨δ, (ZFSet.pair_mem_prod.mp (hγFunc.1 hδy)).1, hδy⟩⟩⟩
  have hWκ : ZFSet.omega.{u} ∈ κ :=
    hκReg.1.1.isTransitive _ h1κ
      (mem_cardSuccIn_of_isOrdinal TransitiveModel.omega_mem isOrdinal_omega)
  obtain ⟨β, hβκ, hβBnd⟩ := exists_bound_lt_of_regular spec.κ_mem hκReg hWκ (ran_mem hγM)
    hRanSub hRanSmall
  have hγStarOrd : ZFSet.IsOrdinal γStar := isOrdinal_sUnion fun y hy => hκReg.1.1.mem (hRanSub hy)
  have hγStarSub : γStar ⊆ β := fun z hz => by
    obtain ⟨y, hy, hzy⟩ := ZFSet.mem_sUnion.mp hz
    exact (hκReg.1.1.mem hβκ).isTransitive _ (hβBnd y hy) hzy
  have hγStarκ : γStar ∈ κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hγStarOrd (hκReg.1.1.mem hβκ) with hlt | rfl | hgt
    · exact hκReg.1.1.isTransitive _ hβκ hlt
    · exact hβκ
    · exact (ZFSet.mem_irrefl β (hγStarSub hgt)).elim
  have hγMemStar : ∀ δ ∈ aleph1In M.carrier, apply γ δ ∈ γStar := fun δ hδ => by
    have hδS : insert δ δ ∈ aleph1In M.carrier :=
      (isLimitOrdinal_of_isCardinalIn h1M isCardinalIn_aleph1In
        (omega_subset_alephNatIn 1)).2.2 δ hδ
    exact ZFSet.mem_sUnion.mpr ⟨apply γ (insert δ δ),
      mem_ran.mpr ⟨insert δ δ, pair_apply_mem (isFunction_of_isFunc hγFunc)
        (dom_eq_of_isFunc hγFunc ▸ hδS)⟩, hγMono δ hδ (insert δ δ) hδS (ZFSet.mem_insert δ δ)⟩
  -- `D := dom (e γStar) ∩ γStar` is countable, hence bounded below `apply γ δ₀` for some `δ₀ ∈ ω₁`.
  let pStar := apply e γStar
  have hpStarA : pStar ∈ A := apply_mem_codomain heInj.1 hγStarκ
  have hpStarS := (mem_csIterP spec hκIn).mp (hAAnti.1 hpStarA)
  let D := dom pStar ∩ γStar
  have hDM : D ∈ M.carrier := TransitiveModel.inter_mem (dom_mem hpStarS.1)
    (TransitiveModel.sUnion_mem (ran_mem hγM))
  have hDCnt : IsCountableIn M.carrier D :=
    isCountableIn_of_subset hDM (dom_mem hpStarS.1) (fun _ hx => (ZFSet.mem_inter.mp hx).1)
      hpStarS.2.2.2.1
  let hits := ZFSet.sep (fun δ => ∃ u ∈ D, (∃ d ∈ ran γ, ZFSet.pair δ d ∈ γ ∧ u ∈ d) ∧
    ∀ η ∈ δ, ∀ d' ∈ ran γ, ZFSet.pair η d' ∈ γ → u ∉ d') (aleph1In M.carrier)
  have hHitsM : hits ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ u ∈ ρ 1, (∃ d ∈ ran (ρ 2), ZFSet.pair (ρ 0) d ∈ ρ 2 ∧ u ∈ d) ∧
          ∀ η ∈ ρ 0, ∀ d' ∈ ran (ρ 2), ZFSet.pair η d' ∈ ρ 2 → ¬ (u ∈ d')) :=
      PureDelta0.bex 1 ((PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 2 0 4).and
        (PureDelta0.mem 1 0))).and
        (PureDelta0.ball 1 (PureDelta0.ball_ran 4
          ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.mem 2 0).not))))
    exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 [D, γ] fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      h1M
  have hHitsCnt : IsCountableIn M.carrier hits := by
    let g := ZFSet.sep (fun pr => ∃ u ∈ D, ∃ δ ∈ hits, pr = ZFSet.pair u δ ∧
      (∃ d ∈ ran γ, ZFSet.pair δ d ∈ γ ∧ u ∈ d) ∧
      ∀ η ∈ δ, ∀ d' ∈ ran γ, ZFSet.pair η d' ∈ γ → u ∉ d') (ZFSet.prod D hits)
    have hgM : g ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ u ∈ ρ 1, ∃ δ ∈ ρ 2, ρ 0 = ZFSet.pair u δ ∧
            (∃ d ∈ ran (ρ 3), ZFSet.pair δ d ∈ ρ 3 ∧ u ∈ d) ∧
            ∀ η ∈ δ, ∀ d' ∈ ran (ρ 3), ZFSet.pair η d' ∈ ρ 3 → ¬ (u ∈ d')) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 1 0 6).and (PureDelta0.mem 2 0))).and
           (PureDelta0.ball 0 (PureDelta0.ball_ran 6
             ((PureDelta0.pair_mem 1 0 7).imp (PureDelta0.mem 3 0).not))))))
      exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 [D, hits, γ] fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hDM hHitsM)
    refine isCountableIn_of_hasSurjectionIn hHitsM hDM
      ⟨g, hgM, ⟨ZFSet.sep_subset, fun u huD => ?_⟩, fun δ hδ => ?_⟩ hDCnt
    · obtain ⟨d₁, hd₁R, hud₁⟩ := ZFSet.mem_sUnion.mp (ZFSet.mem_inter.mp huD).2
      obtain ⟨δ₁, hδ₁d₁⟩ := mem_ran.mp hd₁R
      have hδ₁1 := (ZFSet.pair_mem_prod.mp (hγFunc.1 hδ₁d₁)).1
      let S : Set Ordinal.{u} :=
        { o | ∃ δ ∈ aleph1In M.carrier, o = δ.rank ∧ ∃ d ∈ ran γ, ZFSet.pair δ d ∈ γ ∧ u ∈ d }
      obtain ⟨δ₀, hδ₀1, hδ₀r, d₀, hd₀R, hδ₀d₀, hud₀⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
          ⟨δ₁.rank, δ₁, hδ₁1, rfl, d₁, hd₁R, hδ₁d₁, hud₁⟩
      have hMin : ∀ η ∈ δ₀, ∀ d' ∈ ran γ, ZFSet.pair η d' ∈ γ → u ∉ d' :=
        fun η hη d' hd' hηd' hu' =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
            ⟨η, isOrdinal_aleph1In.isTransitive _ hδ₀1 hη, rfl, d', hd', hηd', hu'⟩
            (hδ₀r ▸ ZFSet.rank_lt_of_mem hη)
      have hδ₀H : δ₀ ∈ hits := ZFSet.mem_sep.mpr ⟨hδ₀1, u, huD, ⟨d₀, hd₀R, hδ₀d₀, hud₀⟩, hMin⟩
      refine ⟨δ₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨huD, hδ₀H⟩, u, huD, δ₀, hδ₀H, rfl,
        ⟨d₀, hd₀R, hδ₀d₀, hud₀⟩, hMin⟩, fun δ' hδ' => ?_⟩
      obtain ⟨_, _, _, _, hδ'H, hEq, hHit', hMin'⟩ := ZFSet.mem_sep.mp hδ'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem (ZFSet.mem_sep.mp hδ'H).1)
        (isOrdinal_aleph1In.mem hδ₀1) with hlt | heq | hgt
      · obtain ⟨d', hd'R, hδ'd', hud'⟩ := hHit'; exact (hMin δ' hlt d' hd'R hδ'd' hud').elim
      · exact heq
      · exact (hMin' δ₀ hgt d₀ hd₀R hδ₀d₀ hud₀).elim
    · obtain ⟨_, u, huD, hHit, hMin⟩ := ZFSet.mem_sep.mp hδ
      exact ⟨u, huD, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨huD, hδ⟩,
        u, huD, δ, hδ, rfl, hHit, hMin⟩⟩
  obtain ⟨δ₀, hδ₀1, hδ₀Bnd⟩ := exists_bound_lt_of_regular h1M isRegularCardinalIn_aleph1In
    (mem_cardSuccIn_of_isOrdinal TransitiveModel.omega_mem isOrdinal_omega) hHitsM
    (fun _ hx => (ZFSet.mem_sep.mp hx).1) ⟨ZFSet.omega,
      mem_cardSuccIn_of_isOrdinal TransitiveModel.omega_mem isOrdinal_omega, hHitsCnt⟩
  have hDSub : D ⊆ apply γ δ₀ := fun u huD => by
    obtain ⟨d₁, hd₁R, hud₁⟩ := ZFSet.mem_sUnion.mp (ZFSet.mem_inter.mp huD).2
    obtain ⟨δ₁, hδ₁d₁⟩ := mem_ran.mp hd₁R
    have hδ₁1 := (ZFSet.pair_mem_prod.mp (hγFunc.1 hδ₁d₁)).1
    let S : Set Ordinal.{u} :=
      { o | ∃ δ ∈ aleph1In M.carrier, o = δ.rank ∧ ∃ d ∈ ran γ, ZFSet.pair δ d ∈ γ ∧ u ∈ d }
    obtain ⟨δ', hδ'1, hδ'r, d', hd'R, hδ'd', hud'⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨δ₁.rank, δ₁, hδ₁1, rfl, d₁, hd₁R, hδ₁d₁, hud₁⟩
    have hδ'H : δ' ∈ hits := ZFSet.mem_sep.mpr ⟨hδ'1, u, huD, ⟨d', hd'R, hδ'd', hud'⟩,
      fun η hη d'' hd'' hηd'' hu'' => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨η, isOrdinal_aleph1In.isTransitive _ hδ'1 hη, rfl, d'', hd'', hηd'', hu''⟩
        (hδ'r ▸ ZFSet.rank_lt_of_mem hη)⟩
    have hd'Eq : d' = apply γ δ' := (apply_eq_of_mem (isFunction_of_isFunc hγFunc) hδ'd').symm
    exact (hκReg.1.1.mem (apply_mem_codomain hγFunc hδ₀1)).isTransitive _
      (hγMono δ' hδ'1 δ₀ hδ₀1 (hδ₀Bnd δ' hδ'H)) (hd'Eq ▸ hud')
  -- Apply reflection at `δ₀` to `γStar`: get `ξ' ∈ γ (δ₀ + 1)` agreeing on `γ δ₀`.
  obtain ⟨ξ', hξ'B, hRestrEq⟩ := hγRefl δ₀ hδ₀1 γStar hγStarκ
  have hδ₀S : insert δ₀ δ₀ ∈ aleph1In M.carrier :=
    (isLimitOrdinal_of_isCardinalIn h1M isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1)).2.2 δ₀ hδ₀1
  have hδ₀SS : insert (insert δ₀ δ₀) (insert δ₀ δ₀) ∈ aleph1In M.carrier :=
    (isLimitOrdinal_of_isCardinalIn h1M isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1)).2.2 _ hδ₀S
  have hξ'Star : ξ' ∈ γStar :=
    hγStarOrd.isTransitive _ (hγMemStar (insert δ₀ δ₀) hδ₀S) hξ'B
  have hξ'κ : ξ' ∈ κ := hκReg.1.1.isTransitive _ hγStarκ hξ'Star
  have hξ'Ne : ξ' ≠ γStar := fun h => ZFSet.mem_irrefl _ (h ▸ hξ'Star)
  have hp'A : apply e ξ' ∈ A := apply_mem_codomain heInj.1 hξ'κ
  have hpNe : apply e ξ' ≠ pStar := fun hEq => hξ'Ne (heInj.2 ξ' hξ'κ γStar hγStarκ pStar hpStarA
    (hEq ▸ pair_apply_mem (isFunction_of_isFunc heInj.1) (dom_eq_of_isFunc heInj.1 ▸ hξ'κ))
    (pair_apply_mem (isFunction_of_isFunc heInj.1) (dom_eq_of_isFunc heInj.1 ▸ hγStarκ)))
  -- Show `dom (e ξ')` and `dom (e γStar)` are disjoint above `apply γ δ₀`!
  have hDomSubStar : dom (apply e ξ') ⊆ γStar := fun x hx =>
    hγStarOrd.isTransitive _ (hγMemStar _ hδ₀SS) (hγDom (insert δ₀ δ₀) hδ₀S ξ' hξ'B hx)
  have hDisj : ∀ x ∈ dom (apply e ξ'), x ∈ dom pStar → x ∈ apply γ δ₀ := fun x hx1 hx2 =>
    hDSub (ZFSet.mem_inter.mpr ⟨hx2, hDomSubStar hx1⟩)
  let α₀ := apply γ δ₀
  have hα₀κ : α₀ ∈ κ := apply_mem_codomain hγFunc hδ₀1
  have hα₀In : α₀ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hα₀κ
  have hqP : restrict pStar α₀ ∈ (csIterPoset M spec hα₀In).P :=
    csIterP_restrict_mem spec (hκReg.1.1.mem hα₀κ) (hTrans spec.κ_mem hα₀κ) spec.κ_mem
      (hAAnti.1 hpStarA)
  obtain ⟨u, huP, hu1, hu2⟩ := csIter_disjoint_merge spec hα₀In (hAAnti.1 hp'A) (hAAnti.1 hpStarA)
    hqP (hRestrEq.symm ▸ (csIterPoset M spec hα₀In).le_refl _ hqP)
    ((csIterPoset M spec hα₀In).le_refl _ hqP) hDisj
  exact hAAnti.2 (apply e ξ') hp'A pStar hpStarA hpNe ⟨u, huP, hu1, hu2⟩

/-! ### `ℵ₂`-Chain Condition Under `CH` via `ℵ₂`-p.i.c. (`csIter_hasAleph2CC_of_ch`) -/

/-- **Stage Isomorphism Fixity** (the `ℵ₂`-p.i.c. transfer condition on each iterand `Q_γ`):
whenever `h : N₁ ≅ N₂` is an `∈`-isomorphism between countable elementary submodels of `H(θ)^M`
fixing `N₁ ∩ N₂` pointwise and fixing `P_γ, le_γ`, and `K` is `P_γ`-generic containing a condition
both `(N₁, P_γ)`- and `(N₂, P_γ)`-generic with `u ∈ K ↔ h(u) ∈ K` on `N₁ ∩ P_γ`, every `P_γ`-name
`τ ∈ N₁` whose valuation lies in `(Q_γ.eval hK).P` is fixed by the lifted isomorphism:
`val K (apply h τ) = val K τ`.
(For `laverPoset`, this holds in ~20 lines because every Laver tree is a subset of `finSeqs ω`,
and every element of `finSeqs ω` lies in `N₁ ∩ N₂` and is fixed by `h`!) -/
def CSIterStageIsoFixed (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ) : Prop :=
  ∀ (γ : ZFSet.{u}) (hγκ : γ ∈ κ) (K : Set ZFSet.{u})
    (hK : IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγκ)) K)
    (θ N₁ N₂ h : ZFSet.{u}),
    θ ∈ M.carrier → IsRegularCardinalIn M.carrier θ → ZFSet.omega.{u} ∈ θ →
    TransitiveModel.powersetIn M.carrier (csIterP M spec γ) ∈ heredCardLtIn M.carrier θ →
    IsCountableElemSubmodel M.carrier N₁ (heredCardLtIn M.carrier θ) →
    IsCountableElemSubmodel M.carrier N₂ (heredCardLtIn M.carrier θ) →
    IsMemIso N₁ N₂ h →
    (∀ x ∈ N₁, x ∈ N₂ → apply h x = x) →
    csIterP M spec γ ∈ N₁ → csIterLe M spec γ ∈ N₁ →
    apply h (csIterP M spec γ) = csIterP M spec γ →
    apply h (csIterLe M spec γ) = csIterLe M spec γ →
    (∃ r ∈ K,
      IsNGenericIn M.carrier (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγκ)) N₁ r ∧
      IsNGenericIn M.carrier (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγκ)) N₂ r) →
    (∀ u ∈ (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγκ)).P, u ∈ N₁ →
      (u ∈ K ↔ apply h u ∈ K)) →
    ∀ τ ∈ N₁, IsName (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγκ)).P τ →
      val K τ ∈ ((csIterStageQ M spec hγκ).eval hK).P →
      val K (apply h τ) = val K τ

/-- Under `CH`, `|funsIn M ω ω₁| ≤ ℵ₁` inside `M` (since `ω₁` is regular, every `f : ω → ω₁`
is bounded below some `β ∈ ω₁`, and `|funsIn M ω β| ≤ |𝒫(ω × β)| ≤ 2^{ℵ₀} = ℵ₁`). -/
theorem hasInjectionIn_funsIn_omega_aleph1_of_ch {M : Set ZFSet.{u}} [TransitiveModel M]
    (hCH : CHIn M) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)) (aleph1In M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW1 : ZFSet.omega.{u} ∈ aleph1In M := mem_cardSuccIn_of_isOrdinal hW isOrdinal_omega
  let F1 := TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)
  have hF1M : F1 ∈ M := TransitiveModel.funsIn_mem hW h1M
  have hPW : TransitiveModel.powersetIn M ZFSet.omega.{u} ∈ M := TransitiveModel.powersetIn_mem hW
  let SAt (β : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun f => ∀ z ∈ f, ∃ n ∈ ZFSet.omega.{u}, ∃ y ∈ β, z = ZFSet.pair n y) F1
  have hSAtMem : ∀ β ∈ aleph1In M, SAt β ∈ M := fun β hβ => by
    have hβM := hTrans h1M hβ
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ z ∈ ρ 0, ∃ n ∈ ρ 1, ∃ y ∈ ρ 2, z = ZFSet.pair n y) :=
      PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.bex 4 (PureDelta0.isPair 1 0 2)))
    exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 [ZFSet.omega.{u}, β]
      fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      hF1M
  have hFDef : Definable2 M (fun β S => S = SAt β) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ f ∈ ρ 1, f ∈ ρ 2 ∧ ∀ z ∈ f, ∃ n ∈ ρ 3, ∃ y ∈ ρ 0, z = ZFSet.pair n y) ∧
        (∀ f ∈ ρ 2, (∀ z ∈ f, ∃ n ∈ ρ 3, ∃ y ∈ ρ 0, z = ZFSet.pair n y) → f ∈ ρ 1)) :=
      (PureDelta0.ball 1 ((PureDelta0.mem 0 3).and
        (PureDelta0.ball 0 (PureDelta0.bex 5 (PureDelta0.bex 3 (PureDelta0.isPair 1 0 2)))))).and
      (PureDelta0.ball 2
        ((PureDelta0.ball 0 (PureDelta0.bex 5 (PureDelta0.bex 3 (PureDelta0.isPair 1 0 2)))).imp
          (PureDelta0.mem 0 2)))
    refine (hRaw.toDefinable2 [F1, ZFSet.omega.{u}] fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption).of_iff fun ρ _ => ?_
    simp only [SAt, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun f => by
        rw [ZFSet.mem_sep]; exact ⟨h1 f, fun ⟨hf, h⟩ => h2 f hf h⟩,
      fun hEq => hEq ▸ ⟨fun f hf => ZFSet.mem_sep.mp hf,
        fun f hf h => ZFSet.mem_sep.mpr ⟨hf, h⟩⟩⟩
  obtain ⟨G, hGM, hGFn, hGDom, hGApp⟩ := mkFuncIn_mem h1M hSAtMem hFDef
  have hSubU : F1 ⊆ ZFSet.sUnion (ran G) := fun f hf => by
    obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hW h1M).mp hf
    have hRanSub : ran f ⊆ aleph1In M := fun y hy =>
      let ⟨_, hny⟩ := mem_ran.mp hy; (ZFSet.pair_mem_prod.mp (hfFunc.1 hny)).2
    have hRanCnt : IsCountableIn M (ran f) :=
      hasInjectionIn_of_hasSurjectionIn (ran_mem hfM) hW ⟨f, hfM, ⟨fun p hp => by
        obtain ⟨n, y, rfl⟩ := (isFunction_of_isFunc hfFunc).1 p hp
        exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp (hfFunc.1 hp)).1,
          mem_ran.mpr ⟨n, hp⟩⟩, hfFunc.2⟩,
        fun y hy => let ⟨n, hny⟩ := mem_ran.mp hy
          ⟨n, (ZFSet.pair_mem_prod.mp (hfFunc.1 hny)).1, hny⟩⟩
    obtain ⟨β, hβ1, hβBnd⟩ := exists_bound_lt_of_regular h1M isRegularCardinalIn_aleph1In hW1
      (ran_mem hfM) hRanSub ⟨ZFSet.omega, hW1, hRanCnt⟩
    refine ZFSet.mem_sUnion.mpr ⟨apply G β, mem_ran.mpr ⟨β, pair_apply_mem hGFn (hGDom ▸ hβ1)⟩, ?_⟩
    rw [hGApp β hβ1]
    refine ZFSet.mem_sep.mpr ⟨hf, fun z hz => ?_⟩
    obtain ⟨n, hn, y, _, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hz)
    exact ⟨n, hn, y, hβBnd y (mem_ran.mpr ⟨n, hz⟩), rfl⟩
  have hUInj : HasInjectionIn M (ZFSet.sUnion (ran G)) (aleph1In M) := by
    refine hasInjectionIn_sUnion_of_indexed_card h1M isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1) h1M (hasInjectionIn_refl h1M) hGM hGFn hGDom fun β hβ1 => ?_
    rw [hGApp β hβ1]
    have hβM := hTrans h1M hβ1
    have hWβM := TransitiveModel.prod_mem hW hβM
    have hSubP : SAt β ⊆ TransitiveModel.powersetIn M (ZFSet.prod ZFSet.omega.{u} β) :=
      fun f hf => by
        obtain ⟨hfF1, hfz⟩ := ZFSet.mem_sep.mp hf
        exact (TransitiveModel.mem_powersetIn hWβM).mpr
          ⟨((TransitiveModel.mem_funsIn hW h1M).mp hfF1).1,
            fun z hz => ZFSet.mem_prod.mpr (hfz z hz)⟩
    have hWβCnt : HasInjectionIn M (ZFSet.prod ZFSet.omega.{u} β) ZFSet.omega.{u} :=
      hasInjectionIn_trans hWβM (TransitiveModel.prod_mem hW hW) hW
        (hasInjectionIn_prod_map hW hβM hW hW (hasInjectionIn_refl hW)
          (hasInjectionIn_of_mem_cardSuccIn hW hβ1))
        hasInjectionIn_omega_prod_omega
    exact hasInjectionIn_trans (hSAtMem β hβ1) (TransitiveModel.powersetIn_mem hWβM) h1M
      (hasInjectionIn_of_subset (hSAtMem β hβ1) hSubP)
      (hasInjectionIn_trans (TransitiveModel.powersetIn_mem hWβM) hPW h1M
        (hasInjectionIn_powersetIn_of_hasInjectionIn hWβM hW hWβCnt) hCH)
  exact hasInjectionIn_trans hF1M (TransitiveModel.sUnion_mem (ran_mem hGM)) h1M
    (hasInjectionIn_of_subset hF1M hSubU) hUInj

/-- Under `CH`, if `|U|^M ≤ ℵ₁^M` then `|funsIn M ω U|^M ≤ ℵ₁^M`. -/
theorem hasInjectionIn_funsIn_omega_of_inj_aleph1 {M : Set ZFSet.{u}} [TransitiveModel M]
    (hCH : CHIn M) {U : ZFSet.{u}} (hUM : U ∈ M) (hUInj : HasInjectionIn M U (aleph1In M)) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} U) (aleph1In M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨ι, hιM, hιInj⟩ := hUInj
  let FU := TransitiveModel.funsIn M ZFSet.omega.{u} U
  let F1 := TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)
  have hFUM : FU ∈ M := TransitiveModel.funsIn_mem hW hUM
  have hF1M : F1 ∈ M := TransitiveModel.funsIn_mem hW h1M
  let push := ZFSet.sep (fun pr => ∃ f ∈ FU, ∃ g ∈ F1, pr = ZFSet.pair f g ∧
    ∀ n ∈ ZFSet.omega.{u}, ∀ u ∈ U, ∀ y ∈ aleph1In M,
      ZFSet.pair n u ∈ f → ZFSet.pair u y ∈ ι → ZFSet.pair n y ∈ g) (ZFSet.prod FU F1)
  have hPushM : push ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ f ∈ ρ 1, ∃ g ∈ ρ 2, ρ 0 = ZFSet.pair f g ∧
          ∀ n ∈ ρ 3, ∀ u ∈ ρ 4, ∀ y ∈ ρ 5,
            ZFSet.pair n u ∈ f → ZFSet.pair u y ∈ ρ 6 → ZFSet.pair n y ∈ g) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 5 (PureDelta0.ball 7 (PureDelta0.ball 9
          ((PureDelta0.pair_mem 2 1 4).imp
            ((PureDelta0.pair_mem 1 0 11).imp (PureDelta0.pair_mem 2 0 3))))))))
    exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1
      [FU, F1, ZFSet.omega.{u}, U, aleph1In M, ι] fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hFUM hF1M)
  have hPushInj : IsInjection FU F1 push := by
    refine ⟨⟨ZFSet.sep_subset, fun f hf => ?_⟩, fun f₁ hf₁ f₂ hf₂ g _ h1 h2 => ?_⟩
    · obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hW hUM).mp hf
      let g := ZFSet.sep (fun z => ∃ n ∈ ZFSet.omega.{u}, ∃ u ∈ U, ∃ y ∈ aleph1In M,
        ZFSet.pair n u ∈ f ∧ ZFSet.pair u y ∈ ι ∧ z = ZFSet.pair n y)
        (ZFSet.prod ZFSet.omega.{u} (aleph1In M))
      have hgM : g ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ n ∈ ρ 1, ∃ u ∈ ρ 2, ∃ y ∈ ρ 3,
              ZFSet.pair n u ∈ ρ 4 ∧ ZFSet.pair u y ∈ ρ 5 ∧ ρ 0 = ZFSet.pair n y) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
            ((PureDelta0.pair_mem 2 1 7).and
              ((PureDelta0.pair_mem 1 0 8).and (PureDelta0.isPair 2 0 3)))))
        exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1
          [ZFSet.omega.{u}, U, aleph1In M, f, ι] fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) (TransitiveModel.prod_mem hW h1M)
      have hgFunc : ZFSet.IsFunc ZFSet.omega.{u} (aleph1In M) g := by
        refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
        obtain ⟨u, hnu, huUniq⟩ := hfFunc.2 n hn
        have huU := (ZFSet.pair_mem_prod.mp (hfFunc.1 hnu)).2
        obtain ⟨y, huy, hyUniq⟩ := hιInj.1.2 u huU
        have hy1 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 huy)).2
        refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hy1⟩,
          n, hn, u, huU, y, hy1, hnu, huy, rfl⟩, fun y' hy' => ?_⟩
        obtain ⟨_, _, _, u', _, _, _, hnu', hu'y', hEq⟩ := ZFSet.mem_sep.mp hy'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rw [huUniq u' hnu'] at hu'y'; exact hyUniq y' hu'y'
      have hgF1 : g ∈ F1 := (TransitiveModel.mem_funsIn hW h1M).mpr ⟨hgM, hgFunc⟩
      refine ⟨g, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hgF1⟩, f, hf, g, hgF1, rfl,
        fun n hn u hu y hy hnu huy => ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩, n, hn, u, hu, y, hy, hnu, huy, rfl⟩⟩, fun g' hg' => ?_⟩
      obtain ⟨_, _, _, _, hg'F1, hEq, hStep⟩ := ZFSet.mem_sep.mp hg'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hg'Func := ((TransitiveModel.mem_funsIn hW h1M).mp hg'F1).2
      ext z; constructor
      · intro hz
        obtain ⟨n, hn, y', hy', rfl⟩ := ZFSet.mem_prod.mp (hg'Func.1 hz)
        obtain ⟨u, hnu, _⟩ := hfFunc.2 n hn
        have huU := (ZFSet.pair_mem_prod.mp (hfFunc.1 hnu)).2
        obtain ⟨y, huy, _⟩ := hιInj.1.2 u huU
        have hy1 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 huy)).2
        have hnyg' := hStep n hn u huU y hy1 hnu huy
        rw [(isFunction_of_isFunc hg'Func).2 n y' y hz hnyg']
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hy1⟩,
          n, hn, u, huU, y, hy1, hnu, huy, rfl⟩
      · intro hz
        obtain ⟨_, n, hn, u, hu, y, hy, hnu, huy, rfl⟩ := ZFSet.mem_sep.mp hz
        exact hStep n hn u hu y hy hnu huy
    · obtain ⟨_, _, _, _, _, hE1, hS1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨_, _, _, _, hgF1, hE2, hS2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
      have hf₁F := ((TransitiveModel.mem_funsIn hW hUM).mp hf₁).2
      have hf₂F := ((TransitiveModel.mem_funsIn hW hUM).mp hf₂).2
      have hgFn := isFunction_of_isFunc ((TransitiveModel.mem_funsIn hW h1M).mp hgF1).2
      have hSub : ∀ a b, ZFSet.IsFunc ZFSet.omega.{u} U a → ZFSet.IsFunc ZFSet.omega.{u} U b →
          (∀ n ∈ ZFSet.omega.{u}, ∀ u ∈ U, ∀ y ∈ aleph1In M,
            ZFSet.pair n u ∈ a → ZFSet.pair u y ∈ ι → ZFSet.pair n y ∈ g) →
          (∀ n ∈ ZFSet.omega.{u}, ∀ u ∈ U, ∀ y ∈ aleph1In M,
            ZFSet.pair n u ∈ b → ZFSet.pair u y ∈ ι → ZFSet.pair n y ∈ g) → a ⊆ b := by
        intro a b ha hb hSa hSb z hz
        obtain ⟨n, hn, u₁, hu₁, rfl⟩ := ZFSet.mem_prod.mp (ha.1 hz)
        obtain ⟨u₂, hnu₂, _⟩ := hb.2 n hn
        have hu₂ := (ZFSet.pair_mem_prod.mp (hb.1 hnu₂)).2
        obtain ⟨y₁, hu₁y₁, _⟩ := hιInj.1.2 u₁ hu₁
        have hy₁ := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hu₁y₁)).2
        obtain ⟨y₂, hu₂y₂, _⟩ := hιInj.1.2 u₂ hu₂
        have hy₂ := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hu₂y₂)).2
        have hyEq : y₁ = y₂ := hgFn.2 n y₁ y₂ (hSa n hn u₁ hu₁ y₁ hy₁ hz hu₁y₁)
          (hSb n hn u₂ hu₂ y₂ hy₂ hnu₂ hu₂y₂)
        have huEq : u₁ = u₂ := hιInj.2 u₁ hu₁ u₂ hu₂ y₂ hy₂ (hyEq ▸ hu₁y₁) hu₂y₂
        exact huEq ▸ hnu₂
      exact ZFSet.ext fun z => ⟨fun h => hSub f₁ f₂ hf₁F hf₂F hS1 hS2 h,
        fun h => hSub f₂ f₁ hf₂F hf₁F hS2 hS1 h⟩
  exact hasInjectionIn_trans hFUM hF1M h1M ⟨push, hPushM, hPushInj⟩
    (hasInjectionIn_funsIn_omega_aleph1_of_ch hCH)

/-- Helper for `exists_skolemHull_map`: characterizes `N = skolemHull H R (insert ξ S₀)` via a
witnessing function `Gr : ω → 𝒫^M(H)`. -/
private def SkolemHullChar (M : Set ZFSet.{u}) [TransitiveModel M]
    (H R S₀ ξ N : ZFSet.{u}) : Prop :=
  ∃ Gr ∈ TransitiveModel.funsIn M ZFSet.omega.{u} (TransitiveModel.powersetIn M H),
    (∀ x ∈ H, (∃ Y ∈ TransitiveModel.powersetIn M H, ZFSet.pair ∅ Y ∈ Gr ∧ x ∈ Y) ↔
      (x = ξ ∨ x ∈ S₀)) ∧
    (∀ m ∈ ZFSet.omega.{u}, ∀ Y ∈ TransitiveModel.powersetIn M H, ZFSet.pair m Y ∈ Gr →
      ∀ Y' ∈ TransitiveModel.powersetIn M H, ZFSet.pair (insert m m) Y' ∈ Gr →
        ∀ x ∈ H, x ∈ Y' ↔ (x ∈ Y ∨
          (∃ c ∈ codedFormulas.{u}, ∃ s ∈ finSeqs H,
            (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ Y) ∧
            (∃ s' ∈ finSeqs H, IsConsFinSeq ZFSet.omega.{u} H x s s' ∧
              ZFSet.pair c s' ∈ satRel H) ∧
            (∀ x' ∈ H, ZFSet.pair x' x ∈ R →
              ∀ s' ∈ finSeqs H, IsConsFinSeq ZFSet.omega.{u} H x' s s' →
                ZFSet.pair c s' ∉ satRel H)))) ∧
    (∀ x ∈ N, ∃ Y ∈ ran Gr, x ∈ Y) ∧ (∀ Y ∈ ran Gr, Y ⊆ N)

private theorem skolemHullChar_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {H R S₀ ξ N : ZFSet.{u}} (hHM : H ∈ M) (hRM : R ∈ M) (hS₀M : S₀ ∈ M) (hξM : ξ ∈ M)
    (hS₀H : S₀ ⊆ H) (hξH : ξ ∈ H) :
    SkolemHullChar M H R S₀ ξ N ↔ N = skolemHull H R (insert ξ S₀) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hC : codedFormulas.{u} ∈ M := codedFormulas_mem
  have hFM : finSeqs H ∈ M := finSeqs_mem_of_mem hHM
  have hSM : satRel H ∈ M := satRel_mem hHM
  have hPHM : TransitiveModel.powersetIn M H ∈ M := TransitiveModel.powersetIn_mem hHM
  have hXSub : insert ξ S₀ ⊆ H := fun x hx =>
    (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hξH) (fun h => hS₀H h)
  have hXM : insert ξ S₀ ∈ M := TransitiveModel.insert_mem hξM hS₀M
  let f := skolemRecStep H R (finSeqs H) (satRel H) (insert ξ S₀)
  constructor
  · rintro ⟨Gr, hGrF, hBase, hStep, hN1, hN2⟩
    obtain ⟨_, hGrFunc⟩ := (TransitiveModel.mem_funsIn hW hPHM).mp hGrF
    have hGrEq : ∀ n : ℕ, apply Gr (zfNat.{u} n) = wfRec f (zfNat.{u} n) := by
      intro n; induction n with
      | zero =>
        rw [skolemRecStep_wfRec_zero hXSub]
        have hY0 := apply_mem_codomain hGrFunc (zfNat_mem_omega 0)
        have hP0 := pair_apply_mem (isFunction_of_isFunc hGrFunc)
          (dom_eq_of_isFunc hGrFunc ▸ zfNat_mem_omega 0)
        ext x; rw [ZFSet.mem_insert_iff]; constructor
        · intro hx
          have hxH := ((TransitiveModel.mem_powersetIn hHM).mp hY0).2 hx
          exact (hBase x hxH).mp ⟨apply Gr ∅, hY0, hP0, hx⟩
        · intro hx
          obtain ⟨Y, _, h0Y, hxY⟩ := (hBase x (hXSub (ZFSet.mem_insert_iff.mpr hx))).mpr hx
          rwa [(isFunction_of_isFunc hGrFunc).2 ∅ Y (apply Gr ∅) h0Y hP0] at hxY
      | succ k ih =>
        rw [skolemRecStep_wfRec_succ k, ← ih]
        have hYk := apply_mem_codomain hGrFunc (zfNat_mem_omega k)
        have hYk1 := apply_mem_codomain hGrFunc (zfNat_mem_omega (k + 1))
        have hPk := pair_apply_mem (isFunction_of_isFunc hGrFunc)
          (dom_eq_of_isFunc hGrFunc ▸ zfNat_mem_omega k)
        have hPk1 := pair_apply_mem (isFunction_of_isFunc hGrFunc)
          (dom_eq_of_isFunc hGrFunc ▸ zfNat_mem_omega (k + 1))
        ext x; simp only [skolemStep, ZFSet.mem_union, ZFSet.mem_sep]; constructor
        · intro hx
          have hxH := ((TransitiveModel.mem_powersetIn hHM).mp hYk1).2 hx
          rcases (hStep (zfNat k) (zfNat_mem_omega k) _ hYk hPk _ hYk1 hPk1 x hxH).mp hx
            with h1 | h2
          · exact Or.inl h1
          · exact Or.inr ⟨hxH, h2⟩
        · rintro (h1 | ⟨hxH, h2⟩)
          · have hxH := ((TransitiveModel.mem_powersetIn hHM).mp hYk).2 h1
            exact (hStep (zfNat k) (zfNat_mem_omega k) _ hYk hPk _ hYk1 hPk1 x hxH).mpr (Or.inl h1)
          · exact (hStep (zfNat k) (zfNat_mem_omega k) _ hYk hPk _ hYk1 hPk1 x hxH).mpr (Or.inr h2)
    ext x; rw [skolemHull, ZFSet.mem_sUnion]; constructor
    · intro hxN
      obtain ⟨Y, hYR, hxY⟩ := hN1 x hxN
      obtain ⟨m, hmY⟩ := mem_ran.mp hYR
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hGrFunc.1 hmY)).1
      have hYEq : Y = wfRec f (zfNat n) :=
        (apply_eq_of_mem (isFunction_of_isFunc hGrFunc) hmY).symm.trans (hGrEq n)
      exact ⟨wfRec f (zfNat n), mem_ran.mpr ⟨zfNat n, mem_wfRecGraph.mpr
        ⟨zfNat n, zfNat_mem_omega n, rfl⟩⟩, hYEq ▸ hxY⟩
    · rintro ⟨Y, hYR, hxY⟩
      obtain ⟨m, hmY⟩ := mem_ran.mp hYR
      obtain ⟨m', hm'W, hP⟩ := mem_wfRecGraph.mp hmY
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm'W
      exact hN2 (apply Gr (zfNat n)) (mem_ran.mpr ⟨zfNat n, pair_apply_mem
        (isFunction_of_isFunc hGrFunc) (dom_eq_of_isFunc hGrFunc ▸ zfNat_mem_omega n)⟩)
        ((hGrEq n).symm ▸ hxY)
  · rintro rfl
    let Gr := wfRecGraph f ZFSet.omega.{u}
    have hGrM : Gr ∈ M := by
      have hWitRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ c ∈ ρ 6, ∃ s ∈ ρ 3, (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ ρ 5) ∧
            (∃ s' ∈ ρ 3, IsConsFinSeq (ρ 7) (ρ 1) (ρ 0) s s' ∧ ZFSet.pair c s' ∈ ρ 4) ∧
            (∀ x' ∈ ρ 1, ZFSet.pair x' (ρ 0) ∈ ρ 2 →
              ∀ s' ∈ ρ 3, IsConsFinSeq (ρ 7) (ρ 1) x' s s' → ZFSet.pair c s' ∉ ρ 4)) :=
        PureDelta0.bex 6 (PureDelta0.bex 4
          ((PureDelta0.ball 0 (PureDelta0.bex_pair 0 (PureDelta0.mem 0 10))).and
            ((PureDelta0.bex 5
                ((pureDelta0_isConsFinSeq 10 4 3 1 0).and (PureDelta0.pair_mem 2 0 7))).and
             (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 3 5).imp
              (PureDelta0.ball 6 ((pureDelta0_isConsFinSeq 11 5 1 2 0).imp
                (PureDelta0.pair_mem 3 0 8).not)))))))
      let shift : ℕ → ℕ
        | 0 => 2 | 1 => 5 | 2 => 6 | 3 => 7 | 4 => 8 | 5 => 0 | 6 => 10 | _ => 11
      have hStepRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (ρ 1 = ∅ ∧ ρ 0 ∈ ρ 7) ∨
          (∃ m ∈ ρ 1, ρ 1 = insert m m ∧ ∃ Y ∈ ran (ρ 2), ZFSet.pair m Y ∈ ρ 2 ∧
            (ρ 0 ∈ Y ∨
             (∃ c ∈ ρ 8, ∃ s ∈ ρ 5, (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ Y) ∧
               (∃ s' ∈ ρ 5, IsConsFinSeq (ρ 9) (ρ 3) (ρ 0) s s' ∧ ZFSet.pair c s' ∈ ρ 6) ∧
               (∀ x' ∈ ρ 3, ZFSet.pair x' (ρ 0) ∈ ρ 4 →
                 ∀ s' ∈ ρ 5, IsConsFinSeq (ρ 9) (ρ 3) x' s s' → ZFSet.pair c s' ∉ ρ 6))))) :=
        ((PureDelta0.isEmpty 1).and (PureDelta0.mem 0 7)).or
          (PureDelta0.bex 1 ((PureDelta0.isSucc 0 2).and
            (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
              ((PureDelta0.mem 2 0).or (hWitRaw.reindex shift))))))
      obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def hStepRaw hHM
        [H, R, finSeqs H, satRel H, insert ξ S₀, codedFormulas.{u}, ZFSet.omega.{u}]
        fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
      exact wfRecGraph_mem hGM hGDef hW
    obtain ⟨hGrFn, _, _⟩ := wfRecGraph_props f ZFSet.omega.{u}
    have hGrF : Gr ∈ TransitiveModel.funsIn M ZFSet.omega.{u}
        (TransitiveModel.powersetIn M H) := by
      refine (TransitiveModel.mem_funsIn hW hPHM).mpr ⟨hGrM, ⟨fun p hp => ?_, fun m hm => ?_⟩⟩
      · obtain ⟨m, hmW, rfl⟩ := mem_wfRecGraph.mp hp
        have hSub : wfRec f m ⊆ H := by rw [wfRec_eq]; exact fun _ hx => (ZFSet.mem_sep.mp hx).1
        have hMem : wfRec f m ∈ M := hTrans (ran_mem hGrM) (mem_ran.mpr ⟨m, hp⟩)
        exact ZFSet.pair_mem_prod.mpr ⟨hmW, (TransitiveModel.mem_powersetIn hHM).mpr ⟨hMem, hSub⟩⟩
      · exact ⟨wfRec f m, mem_wfRecGraph.mpr ⟨m, hm, rfl⟩,
          fun Y hY => hGrFn.2 m Y (wfRec f m) hY (mem_wfRecGraph.mpr ⟨m, hm, rfl⟩)⟩
    refine ⟨Gr, hGrF, fun x hxH => ?_, fun m hmW Y _ hmY Y' _ hm1Y' x hxH => ?_,
      fun x hx => ZFSet.mem_sUnion.mp hx, fun Y hY x hx => ZFSet.mem_sUnion.mpr ⟨Y, hY, hx⟩⟩
    · have hY0 : wfRec f ∅ = insert ξ S₀ := skolemRecStep_wfRec_zero hXSub
      constructor
      · rintro ⟨Y, _, h0Y, hxY⟩
        obtain ⟨a, _, hP⟩ := mem_wfRecGraph.mp h0Y; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
        exact ZFSet.mem_insert_iff.mp (hY0 ▸ hxY)
      · intro hx
        refine ⟨insert ξ S₀, (TransitiveModel.mem_powersetIn hHM).mpr ⟨hXM, hXSub⟩,
          hY0 ▸ mem_wfRecGraph.mpr ⟨∅, ZFSet.omega_zero, rfl⟩, ZFSet.mem_insert_iff.mpr hx⟩
    · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hmW
      obtain ⟨a, _, hP1⟩ := mem_wfRecGraph.mp hmY; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP1
      obtain ⟨b, _, hP2⟩ := mem_wfRecGraph.mp hm1Y'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP2
      change x ∈ wfRec f (zfNat (k + 1)) ↔ _
      rw [skolemRecStep_wfRec_succ k]
      simp only [skolemStep, ZFSet.mem_union, ZFSet.mem_sep, hxH, true_and]; rfl

/-- **Definable Skolem-Hull Family**: given `H, R, S₀, κ ∈ M` with `R` a strict well-order on `H`,
`S₀ ⊆ H`, and `κ ⊆ H`, builds `Nmap ∈ M` with `ZFSet.IsFunc κ (𝒫^M(H)) Nmap` such that
`apply Nmap ξ = skolemHull H R (insert ξ S₀)` for every `ξ ∈ κ`. -/
theorem exists_skolemHull_map {M : Set ZFSet.{u}} [TransitiveModel M]
    {H R S₀ κ : ZFSet.{u}} (hHM : H ∈ M) (hRM : R ∈ M) (hS₀M : S₀ ∈ M) (hκM : κ ∈ M)
    (hS₀H : S₀ ⊆ H) (hκH : κ ⊆ H) :
    ∃ Nmap ∈ M, ZFSet.IsFunc κ (TransitiveModel.powersetIn M H) Nmap ∧
      ∀ ξ ∈ κ, apply Nmap ξ = skolemHull H R (insert ξ S₀) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hC : codedFormulas.{u} ∈ M := codedFormulas_mem
  have hFM : finSeqs H ∈ M := finSeqs_mem_of_mem hHM
  have hSM : satRel H ∈ M := satRel_mem hHM
  have hPHM : TransitiveModel.powersetIn M H ∈ M := TransitiveModel.powersetIn_mem hHM
  have hGrSpaceM : TransitiveModel.funsIn M ZFSet.omega.{u} (TransitiveModel.powersetIn M H) ∈ M :=
    TransitiveModel.funsIn_mem hW hPHM
  have hWitRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ c ∈ ρ 6, ∃ s ∈ ρ 3, (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ ρ 5) ∧
        (∃ s' ∈ ρ 3, IsConsFinSeq (ρ 7) (ρ 1) (ρ 0) s s' ∧ ZFSet.pair c s' ∈ ρ 4) ∧
        (∀ x' ∈ ρ 1, ZFSet.pair x' (ρ 0) ∈ ρ 2 →
          ∀ s' ∈ ρ 3, IsConsFinSeq (ρ 7) (ρ 1) x' s s' → ZFSet.pair c s' ∉ ρ 4)) :=
    PureDelta0.bex 6 (PureDelta0.bex 4
      ((PureDelta0.ball 0 (PureDelta0.bex_pair 0 (PureDelta0.mem 0 10))).and
        ((PureDelta0.bex 5
            ((pureDelta0_isConsFinSeq 10 4 3 1 0).and (PureDelta0.pair_mem 2 0 7))).and
         (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 3 5).imp
          (PureDelta0.ball 6 ((pureDelta0_isConsFinSeq 11 5 1 2 0).imp
            (PureDelta0.pair_mem 3 0 8).not)))))))
  have hDef : Definable2 M (SkolemHullChar M H R S₀) := by
    let shift : ℕ → ℕ
      | 0 => 0 | 1 => 10 | 2 => 11 | 3 => 12 | 4 => 13 | 5 => 2 | 6 => 14 | _ => 8
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ Gr ∈ ρ 2,
          (∀ x ∈ ρ 5, (∃ Y ∈ ρ 4, (∃ e ∈ ρ 3, e = ∅ ∧ ZFSet.pair e Y ∈ Gr) ∧ x ∈ Y) ↔
            (x = ρ 0 ∨ x ∈ ρ 10)) ∧
          (∀ m ∈ ρ 3, ∀ Y ∈ ρ 4, ZFSet.pair m Y ∈ Gr →
            ∀ Y' ∈ ρ 4, (∃ m' ∈ ρ 3, m' = insert m m ∧ ZFSet.pair m' Y' ∈ Gr) →
              ∀ x ∈ ρ 5, x ∈ Y' ↔ (x ∈ Y ∨
                (∃ c ∈ ρ 9, ∃ s ∈ ρ 7, (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ Y) ∧
                  (∃ s' ∈ ρ 7, IsConsFinSeq (ρ 3) (ρ 5) x s s' ∧ ZFSet.pair c s' ∈ ρ 8) ∧
                  (∀ x' ∈ ρ 5, ZFSet.pair x' x ∈ ρ 6 →
                    ∀ s' ∈ ρ 7, IsConsFinSeq (ρ 3) (ρ 5) x' s s' → ZFSet.pair c s' ∉ ρ 8)))) ∧
          (∀ x ∈ ρ 1, ∃ Y ∈ ran Gr, x ∈ Y) ∧ (∀ Y ∈ ran Gr, Y ⊆ ρ 1)) :=
      PureDelta0.bex 2
        ((PureDelta0.ball 6
          ((PureDelta0.bex 6 ((PureDelta0.bex 6 ((PureDelta0.isEmpty 0).and
            (PureDelta0.pair_mem 0 1 3))).and (PureDelta0.mem 1 0))).iff
            ((PureDelta0.eq 0 2).or (PureDelta0.mem 0 12)))).and
        ((PureDelta0.ball 4 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 2).imp
          (PureDelta0.ball 7 ((PureDelta0.bex 7 ((PureDelta0.isSucc 3 0).and
            (PureDelta0.pair_mem 0 1 4))).imp
            (PureDelta0.ball 9 ((PureDelta0.mem 0 1).iff
              ((PureDelta0.mem 0 2).or (hWitRaw.reindex shift))))))))).and
        ((PureDelta0.ball 2 (PureDelta0.bex_ran 1 (PureDelta0.mem 1 0))).and
          (PureDelta0.ball_ran 0 (PureDelta0.subset 0 3)))))
    refine (hRaw.toDefinable2
      [TransitiveModel.funsIn M ZFSet.omega.{u} (TransitiveModel.powersetIn M H), ZFSet.omega.{u},
        TransitiveModel.powersetIn M H, H, R, finSeqs H, satRel H, codedFormulas.{u}, S₀]
      fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption).of_iff
      fun ρ _ => ?_
    simp only [SkolemHullChar, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ]
    refine exists_congr fun Gr => and_congr_right fun _ => and_congr ?_ (and_congr ?_ Iff.rfl)
    · refine forall_congr' fun x => imp_congr_right fun _ => iff_congr ?_ Iff.rfl
      refine exists_congr fun Y => and_congr_right fun _ => and_congr_left fun _ =>
        ⟨fun ⟨e, _, h0, hp⟩ => h0 ▸ hp, fun hp => ⟨∅, ZFSet.omega_zero, rfl, hp⟩⟩
    · refine forall_congr' fun m => imp_congr_right fun hm => forall_congr' fun Y =>
        imp_congr_right fun _ => imp_congr_right fun _ => forall_congr' fun Y' =>
        imp_congr_right fun _ => imp_congr ?_ Iff.rfl
      exact ⟨fun ⟨m', _, hEq, hp⟩ => hEq ▸ hp,
        fun hp => ⟨insert m m, ZFSet.omega_succ hm, rfl, hp⟩⟩
  let Nmap := ZFSet.sep (fun pr => ∃ ξ ∈ κ, ∃ N ∈ TransitiveModel.powersetIn M H,
    pr = ZFSet.pair ξ N ∧ N = skolemHull H R (insert ξ S₀))
    (ZFSet.prod κ (TransitiveModel.powersetIn M H))
  have hNmapM : Nmap ∈ M := by
    have hD1 : Definable1 M (fun pr => ∃ ξ ∈ κ, ∃ N ∈ TransitiveModel.powersetIn M H,
        pr = ZFSet.pair ξ N ∧ SkolemHullChar M H R S₀ ξ N) :=
      (DefinablePred.bex_const hTrans hκM (DefinablePred.bex_const hTrans hPHM
        ((Delta0Pred.isPair hTrans (TransitiveModel.nonempty (M := M)) 1 0 2).toDefinable.and
          (hDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hκM hPHM)
    exact exists_congr fun ξ => and_congr_right fun hξ => exists_congr fun N =>
      and_congr_right fun _ => and_congr_right fun _ =>
      skolemHullChar_iff hHM hRM hS₀M (hTrans hκM hξ) hS₀H (hκH hξ)
  have hNmapFunc : ZFSet.IsFunc κ (TransitiveModel.powersetIn M H) Nmap := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    have hXM : insert ξ S₀ ∈ M := TransitiveModel.insert_mem (hTrans hκM hξ) hS₀M
    have hNPH : skolemHull H R (insert ξ S₀) ∈ TransitiveModel.powersetIn M H :=
      (TransitiveModel.mem_powersetIn hHM).mpr
        ⟨skolemHull_mem_general hHM hRM hXM, skolemHull_subset_ambient⟩
    refine ⟨skolemHull H R (insert ξ S₀), ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hNPH⟩, ξ, hξ, _, hNPH, rfl, rfl⟩, fun N hN => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, rfl⟩ := ZFSet.mem_sep.mp hN
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; rfl
  refine ⟨Nmap, hNmapM, hNmapFunc, fun ξ hξ => ?_⟩
  have hPair := pair_apply_mem (isFunction_of_isFunc hNmapFunc)
    (dom_eq_of_isFunc hNmapFunc ▸ hξ)
  obtain ⟨_, _, _, _, _, hEq, hN⟩ := ZFSet.mem_sep.mp hPair
  obtain ⟨rfl, hE2⟩ := ZFSet.pair_inj.mp hEq
  exact hE2.trans hN

/-- Helper predicate for `exists_isomorphic_submodels_of_ch`: `(ξ, b)` realizes the diagram
`(e_C, D, E)` above `α`, where `b : W3 ↠ Nmap(ξ)` places `ξ` at `(0, 0)` and `e_C(n)` at `(2, n)`,
and every ordinal in `Nmap(ξ) ∩ ξ` appears in `ran e_C`. -/
private def IsoWitness (Nmap H PH W3 eC D E α ξ b : ZFSet.{u}) : Prop :=
  α ⊆ ξ ∧
  ∃ N ∈ PH, ZFSet.pair ξ N ∈ Nmap ∧
    (∀ x ∈ N, ∃ p ∈ W3, ZFSet.pair p x ∈ b) ∧
    (∀ p ∈ W3, ∀ x ∈ H, ZFSet.pair p x ∈ b → x ∈ N) ∧
    ZFSet.pair (ZFSet.pair (zfNat.{u} 0) ∅) ξ ∈ b ∧
    (∀ n ∈ ZFSet.omega.{u}, ∀ x ∈ H, ZFSet.pair n x ∈ eC →
      ZFSet.pair (ZFSet.pair (zfNat.{u} 2) n) x ∈ b) ∧
    (∀ x ∈ N, x ∈ ξ → ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n x ∈ eC) ∧
    (∀ p ∈ W3, ∀ q ∈ W3, ∀ x ∈ H, ∀ y ∈ H, ZFSet.pair p x ∈ b → ZFSet.pair q y ∈ b →
      (ZFSet.pair p q ∈ D ↔ x ∈ y) ∧ (ZFSet.pair p q ∈ E ↔ x = y))

private theorem pureDelta0_isoWitness :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=ξ, 1=b, 2=eC, 3=D, 4=E, 5=α, 6=Nmap, 7=H, 8=PH, 9=W3, 10=ω, 11=(0,0), 12=2`
      (∀ x ∈ ρ 5, x ∈ ρ 0) ∧
      ∃ N ∈ ρ 8, ZFSet.pair (ρ 0) N ∈ ρ 6 ∧
        (∀ x ∈ N, ∃ p ∈ ρ 9, ZFSet.pair p x ∈ ρ 1) ∧
        (∀ p ∈ ρ 9, ∀ x ∈ ρ 7, ZFSet.pair p x ∈ ρ 1 → x ∈ N) ∧
        ZFSet.pair (ρ 11) (ρ 0) ∈ ρ 1 ∧
        (∀ n ∈ ρ 10, ∀ x ∈ ρ 7, ZFSet.pair n x ∈ ρ 2 →
          ∃ p ∈ ρ 9, p = ZFSet.pair (ρ 12) n ∧ ZFSet.pair p x ∈ ρ 1) ∧
        (∀ x ∈ N, x ∈ ρ 0 → ∃ n ∈ ρ 10, ZFSet.pair n x ∈ ρ 2) ∧
        (∀ p ∈ ρ 9, ∀ q ∈ ρ 9, ∀ x ∈ ρ 7, ∀ y ∈ ρ 7,
          ZFSet.pair p x ∈ ρ 1 → ZFSet.pair q y ∈ ρ 1 →
          (ZFSet.pair p q ∈ ρ 3 ↔ x ∈ y) ∧ (ZFSet.pair p q ∈ ρ 4 ↔ x = y))) :=
  (PureDelta0.subset 5 0).and
  (PureDelta0.bex 8 ((PureDelta0.pair_mem 1 0 7).and
    ((PureDelta0.ball 0 (PureDelta0.bex 11 (PureDelta0.pair_mem 0 1 4))).and
    ((PureDelta0.ball 10 (PureDelta0.ball 9 ((PureDelta0.pair_mem 1 0 4).imp
      (PureDelta0.mem 0 2)))).and
    ((PureDelta0.pair_mem 12 1 2).and
    ((PureDelta0.ball 11 (PureDelta0.ball 9 ((PureDelta0.pair_mem 1 0 5).imp
      (PureDelta0.bex 12 ((PureDelta0.isPair 16 2 0).and (PureDelta0.pair_mem 0 1 5)))))).and
    ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).imp
      (PureDelta0.bex 12 (PureDelta0.pair_mem 0 1 5)))).and
    (PureDelta0.ball 10 (PureDelta0.ball 11 (PureDelta0.ball 10 (PureDelta0.ball 11
      ((PureDelta0.pair_mem 3 1 6).imp ((PureDelta0.pair_mem 2 0 6).imp
        (((PureDelta0.pair_mem 3 2 8).iff (PureDelta0.mem 1 0)).and
         ((PureDelta0.pair_mem 3 2 9).iff (PureDelta0.eq 1 0))))))))))))))))

/-- One-step closure condition for `exists_isomorphic_submodels_of_ch`. -/
private def IsoStepCond (w2 Nmap H PH W3 PW3Sq BSp ESp α β : ZFSet.{u}) : Prop :=
  α ∈ β ∧
  (∀ ξ ∈ α, ∀ N ∈ PH, ZFSet.pair ξ N ∈ Nmap → ∀ x ∈ N, x ∈ w2 → x ∈ β) ∧
  (∀ eC ∈ ESp,
    (∀ n ∈ ZFSet.omega.{u}, ∀ x ∈ H, ZFSet.pair n x ∈ eC →
      x ∈ α ∨ ∃ ξ ∈ α, ∃ N ∈ PH, ZFSet.pair ξ N ∈ Nmap ∧ x ∈ N) →
    ∀ D ∈ PW3Sq, ∀ E ∈ PW3Sq,
      (∃ ξ ∈ w2, ∃ b ∈ BSp, IsoWitness Nmap H PH W3 eC D E α ξ b) →
      ∃ ξ' ∈ β, ∃ b' ∈ BSp, IsoWitness Nmap H PH W3 eC D E α ξ' b')

private theorem definable2_isoStepCond {M : Set ZFSet.{u}} [TransitiveModel M]
    {Nmap H PH W3 PW3Sq BSp ESp : ZFSet.{u}}
    (hNmapM : Nmap ∈ M) (hHM : H ∈ M) (hPHM : PH ∈ M) (hW3M : W3 ∈ M)
    (hPW3SqM : PW3Sq ∈ M) (hBSpM : BSp ∈ M) (hESpM : ESp ∈ M)
    (hW3Pairs : ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair (zfNat.{u} 2) n ∈ W3) :
    Definable2 M (IsoStepCond (aleph2In M) Nmap H PH W3 PW3Sq BSp ESp) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have h00M : ZFSet.pair (zfNat.{u} 0) ∅ ∈ M :=
    TransitiveModel.pair_mem (TransitiveModel.empty_mem M) (TransitiveModel.empty_mem M)
  have hTwoM : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have hWRaw := pureDelta0_isoWitness.{u}
  -- `0=α, 1=β, 2=ω₂, 3=Nmap, 4=H, 5=PH, 6=W3, 7=PW3Sq, 8=BSp, 9=ESp, 10=ω, 11=(0,0), 12=2`
  let shiftW : ℕ → ℕ
    | 0 => 1 | 1 => 0 | 2 => 4 | 3 => 3 | 4 => 2 | 5 => 5 | 6 => 8 | 7 => 9
    | 8 => 10 | 9 => 11 | 10 => 15 | 11 => 16 | _ => 17
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 ∈ ρ 1 ∧
      (∀ ξ ∈ ρ 0, ∀ N ∈ ρ 5, ZFSet.pair ξ N ∈ ρ 3 → ∀ x ∈ N, x ∈ ρ 2 → x ∈ ρ 1) ∧
      (∀ eC ∈ ρ 9,
        (∀ n ∈ ρ 10, ∀ x ∈ ρ 4, ZFSet.pair n x ∈ eC →
          x ∈ ρ 0 ∨ ∃ ξ ∈ ρ 0, ∃ N ∈ ρ 5, ZFSet.pair ξ N ∈ ρ 3 ∧ x ∈ N) →
        ∀ D ∈ ρ 7, ∀ E ∈ ρ 7,
          (∃ ξ ∈ ρ 2, ∃ b ∈ ρ 8,
            (∀ x ∈ ρ 0, x ∈ ξ) ∧
            ∃ N ∈ ρ 5, ZFSet.pair ξ N ∈ ρ 3 ∧
              (∀ x ∈ N, ∃ p ∈ ρ 6, ZFSet.pair p x ∈ b) ∧
              (∀ p ∈ ρ 6, ∀ x ∈ ρ 4, ZFSet.pair p x ∈ b → x ∈ N) ∧
              ZFSet.pair (ρ 11) ξ ∈ b ∧
              (∀ n ∈ ρ 10, ∀ x ∈ ρ 4, ZFSet.pair n x ∈ eC →
                ∃ p ∈ ρ 6, p = ZFSet.pair (ρ 12) n ∧ ZFSet.pair p x ∈ b) ∧
              (∀ x ∈ N, x ∈ ξ → ∃ n ∈ ρ 10, ZFSet.pair n x ∈ eC) ∧
              (∀ p ∈ ρ 6, ∀ q ∈ ρ 6, ∀ x ∈ ρ 4, ∀ y ∈ ρ 4,
                ZFSet.pair p x ∈ b → ZFSet.pair q y ∈ b →
                (ZFSet.pair p q ∈ D ↔ x ∈ y) ∧ (ZFSet.pair p q ∈ E ↔ x = y))) →
          ∃ ξ' ∈ ρ 1, ∃ b' ∈ ρ 8,
            (∀ x ∈ ρ 0, x ∈ ξ') ∧
            ∃ N ∈ ρ 5, ZFSet.pair ξ' N ∈ ρ 3 ∧
              (∀ x ∈ N, ∃ p ∈ ρ 6, ZFSet.pair p x ∈ b') ∧
              (∀ p ∈ ρ 6, ∀ x ∈ ρ 4, ZFSet.pair p x ∈ b' → x ∈ N) ∧
              ZFSet.pair (ρ 11) ξ' ∈ b' ∧
              (∀ n ∈ ρ 10, ∀ x ∈ ρ 4, ZFSet.pair n x ∈ eC →
                ∃ p ∈ ρ 6, p = ZFSet.pair (ρ 12) n ∧ ZFSet.pair p x ∈ b') ∧
              (∀ x ∈ N, x ∈ ξ' → ∃ n ∈ ρ 10, ZFSet.pair n x ∈ eC) ∧
              (∀ p ∈ ρ 6, ∀ q ∈ ρ 6, ∀ x ∈ ρ 4, ∀ y ∈ ρ 4,
                ZFSet.pair p x ∈ b' → ZFSet.pair q y ∈ b' →
                (ZFSet.pair p q ∈ D ↔ x ∈ y) ∧ (ZFSet.pair p q ∈ E ↔ x = y)))) :=
    (PureDelta0.mem 0 1).and
    ((PureDelta0.ball 0 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 5).imp
      (PureDelta0.ball 0 ((PureDelta0.mem 0 5).imp (PureDelta0.mem 0 4)))))).and
    (PureDelta0.ball 9
      ((PureDelta0.ball 11 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 2).imp
        ((PureDelta0.mem 0 3).or
          (PureDelta0.bex 3 (PureDelta0.bex 9 ((PureDelta0.pair_mem 1 0 8).and
            (PureDelta0.mem 2 0)))))))).imp
      (PureDelta0.ball 8 (PureDelta0.ball 9
        ((PureDelta0.bex 5 (PureDelta0.bex 12 (hWRaw.reindex shiftW))).imp
         (PureDelta0.bex 4 (PureDelta0.bex 12 (hWRaw.reindex shiftW)))))))))
  refine (hRaw.toDefinable2
    [aleph2In M, Nmap, H, PH, W3, PW3Sq, BSp, ESp, ZFSet.omega.{u},
      ZFSet.pair (zfNat.{u} 0) ∅, zfNat.{u} 2] fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
        assumption).of_iff fun ρ _ => ?_
  simp only [IsoStepCond, IsoWitness, envCons_zero, envCons_succ, envOfList,
    List.getD_cons_zero, List.getD_cons_succ]
  have hWitIff : ∀ eC D E ξ b : ZFSet.{u},
      ((∀ x ∈ ρ 0, x ∈ ξ) ∧
        ∃ N ∈ PH, ZFSet.pair ξ N ∈ Nmap ∧
          (∀ x ∈ N, ∃ p ∈ W3, ZFSet.pair p x ∈ b) ∧
          (∀ p ∈ W3, ∀ x ∈ H, ZFSet.pair p x ∈ b → x ∈ N) ∧
          ZFSet.pair (ZFSet.pair (zfNat.{u} 0) ∅) ξ ∈ b ∧
          (∀ n ∈ ZFSet.omega.{u}, ∀ x ∈ H, ZFSet.pair n x ∈ eC →
            ∃ p ∈ W3, p = ZFSet.pair (zfNat.{u} 2) n ∧ ZFSet.pair p x ∈ b) ∧
          (∀ x ∈ N, x ∈ ξ → ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n x ∈ eC) ∧
          (∀ p ∈ W3, ∀ q ∈ W3, ∀ x ∈ H, ∀ y ∈ H, ZFSet.pair p x ∈ b → ZFSet.pair q y ∈ b →
            (ZFSet.pair p q ∈ D ↔ x ∈ y) ∧ (ZFSet.pair p q ∈ E ↔ x = y))) ↔
      ((ρ 0 ⊆ ξ) ∧
        ∃ N ∈ PH, ZFSet.pair ξ N ∈ Nmap ∧
          (∀ x ∈ N, ∃ p ∈ W3, ZFSet.pair p x ∈ b) ∧
          (∀ p ∈ W3, ∀ x ∈ H, ZFSet.pair p x ∈ b → x ∈ N) ∧
          ZFSet.pair (ZFSet.pair (zfNat.{u} 0) ∅) ξ ∈ b ∧
          (∀ n ∈ ZFSet.omega.{u}, ∀ x ∈ H, ZFSet.pair n x ∈ eC →
            ZFSet.pair (ZFSet.pair (zfNat.{u} 2) n) x ∈ b) ∧
          (∀ x ∈ N, x ∈ ξ → ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n x ∈ eC) ∧
          (∀ p ∈ W3, ∀ q ∈ W3, ∀ x ∈ H, ∀ y ∈ H, ZFSet.pair p x ∈ b → ZFSet.pair q y ∈ b →
            (ZFSet.pair p q ∈ D ↔ x ∈ y) ∧ (ZFSet.pair p q ∈ E ↔ x = y))) := by
    intro eC D E ξ b
    refine and_congr Iff.rfl (exists_congr fun N => and_congr_right fun _ =>
      and_congr_right fun _ => and_congr_right fun _ => and_congr_right fun _ =>
      and_congr_right fun _ => and_congr ?_ Iff.rfl)
    refine forall_congr' fun n => imp_congr_right fun hn => forall_congr' fun x =>
      imp_congr_right fun _ => imp_congr_right fun _ =>
      ⟨fun ⟨p, _, hp, hpx⟩ => hp ▸ hpx,
        fun hpx => ⟨ZFSet.pair (zfNat 2) n, hW3Pairs n hn, rfl, hpx⟩⟩
  refine and_congr_right fun _ => and_congr_right fun _ => forall_congr' fun eC =>
    imp_congr_right fun _ => imp_congr_right fun _ => forall_congr' fun D =>
    imp_congr_right fun _ => forall_congr' fun E => imp_congr_right fun _ =>
    imp_congr (exists_congr fun ξ => and_congr_right fun _ => exists_congr fun b =>
      and_congr_right fun _ => hWitIff eC D E ξ b)
      (exists_congr fun ξ' => and_congr_right fun _ => exists_congr fun b' =>
      and_congr_right fun _ => hWitIff eC D E ξ' b')

/-- Helper for `isoStep_exists`: definability of `∃ b ∈ BSp, IsoWitness ... α ξ b` in
`(ξ, eC, D, E)`. -/
private theorem isoStep_witness_def {M : Set ZFSet.{u}} [TransitiveModel M]
    {Nmap H PH W3 BSp α : ZFSet.{u}} (hNmapM : Nmap ∈ M) (hHM : H ∈ M) (hPHM : PH ∈ M)
    (hW3M : W3 ∈ M) (hBSpM : BSp ∈ M) (hαM : α ∈ M)
    (hW3Pairs : ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair (zfNat.{u} 2) n ∈ W3) :
    DefinablePred M (fun ρ =>
      ∃ b ∈ BSp, IsoWitness Nmap H PH W3 (ρ 1) (ρ 2) (ρ 3) α (ρ 0) b) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h00M : ZFSet.pair (zfNat.{u} 0) ∅ ∈ M :=
    TransitiveModel.pair_mem (TransitiveModel.empty_mem M) (TransitiveModel.empty_mem M)
  have hTwoM : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  let sh : ℕ → ℕ
    | 0 => 1 | 1 => 0 | 2 => 2 | 3 => 3 | 4 => 4 | 5 => 6 | 6 => 7
    | 7 => 8 | 8 => 9 | 9 => 10 | 10 => 11 | 11 => 12 | _ => 13
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ b ∈ ρ 4,
        (∀ x ∈ ρ 5, x ∈ ρ 0) ∧
        ∃ N ∈ ρ 8, ZFSet.pair (ρ 0) N ∈ ρ 6 ∧
          (∀ x ∈ N, ∃ p ∈ ρ 9, ZFSet.pair p x ∈ b) ∧
          (∀ p ∈ ρ 9, ∀ x ∈ ρ 7, ZFSet.pair p x ∈ b → x ∈ N) ∧
          ZFSet.pair (ρ 11) (ρ 0) ∈ b ∧
          (∀ n ∈ ρ 10, ∀ x ∈ ρ 7, ZFSet.pair n x ∈ ρ 1 →
            ∃ p ∈ ρ 9, p = ZFSet.pair (ρ 12) n ∧ ZFSet.pair p x ∈ b) ∧
          (∀ x ∈ N, x ∈ ρ 0 → ∃ n ∈ ρ 10, ZFSet.pair n x ∈ ρ 1) ∧
          (∀ p ∈ ρ 9, ∀ q ∈ ρ 9, ∀ x ∈ ρ 7, ∀ y ∈ ρ 7,
            ZFSet.pair p x ∈ b → ZFSet.pair q y ∈ b →
            (ZFSet.pair p q ∈ ρ 2 ↔ x ∈ y) ∧ (ZFSet.pair p q ∈ ρ 3 ↔ x = y))) :=
    PureDelta0.bex 4 (pureDelta0_isoWitness.{u}.reindex sh)
  let rot : ℕ → ℕ
    | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 0 | n => n
  have hP4 : DefinablePred M (fun ρ =>
      ∃ b ∈ BSp,
        (∀ x ∈ α, x ∈ ρ 0) ∧
        ∃ N ∈ PH, ZFSet.pair (ρ 0) N ∈ Nmap ∧
          (∀ x ∈ N, ∃ p ∈ W3, ZFSet.pair p x ∈ b) ∧
          (∀ p ∈ W3, ∀ x ∈ H, ZFSet.pair p x ∈ b → x ∈ N) ∧
          ZFSet.pair (ZFSet.pair (zfNat.{u} 0) ∅) (ρ 0) ∈ b ∧
          (∀ n ∈ ZFSet.omega.{u}, ∀ x ∈ H, ZFSet.pair n x ∈ ρ 1 →
            ∃ p ∈ W3, p = ZFSet.pair (zfNat.{u} 2) n ∧ ZFSet.pair p x ∈ b) ∧
          (∀ x ∈ N, x ∈ ρ 0 → ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n x ∈ ρ 1) ∧
          (∀ p ∈ W3, ∀ q ∈ W3, ∀ x ∈ H, ∀ y ∈ H, ZFSet.pair p x ∈ b → ZFSet.pair q y ∈ b →
            (ZFSet.pair p q ∈ ρ 2 ↔ x ∈ y) ∧ (ZFSet.pair p q ∈ ρ 3 ↔ x = y))) := by
    have h0 := hRaw.toDefinablePred (M := M)
    have h1 := (h0.reindex rot).spec hBSpM
    have h2 := (h1.reindex rot).spec hαM
    have h3 := (h2.reindex rot).spec hNmapM
    have h4 := (h3.reindex rot).spec hHM
    have h5 := (h4.reindex rot).spec hPHM
    have h6 := (h5.reindex rot).spec hW3M
    have h7 := (h6.reindex rot).spec hW
    have h8 := (h7.reindex rot).spec h00M
    have h9 := (h8.reindex rot).spec hTwoM
    exact h9.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, rot]
  refine hP4.of_iff fun ρ _ => ?_
  refine exists_congr fun b => and_congr_right fun _ => and_congr Iff.rfl
    (exists_congr fun N => and_congr_right fun _ => and_congr_right fun _ =>
    and_congr_right fun _ => and_congr_right fun _ => and_congr_right fun _ =>
    and_congr ?_ Iff.rfl)
  refine forall_congr' fun n => imp_congr_right fun hn => forall_congr' fun x =>
    imp_congr_right fun _ => imp_congr_right fun _ =>
    ⟨fun ⟨p, _, hp, hpx⟩ => hp ▸ hpx,
      fun hpx => ⟨ZFSet.pair (zfNat 2) n, hW3Pairs n hn, rfl, hpx⟩⟩

/-- Helper for `isoStep_exists`: `Uα := α ∪ ⋃_{ξ ∈ α} apply Nmap ξ` has size `≤ ℵ₁`. -/
private theorem isoStep_Uα_inj {M : Set ZFSet.{u}} [TransitiveModel M]
    {H Nmap α : ZFSet.{u}} (hHM : H ∈ M) (hNmapM : Nmap ∈ M)
    (hNmapFunc : ZFSet.IsFunc (aleph2In M) (TransitiveModel.powersetIn M H) Nmap)
    (hNCnt : ∀ ξ ∈ aleph2In M, IsCountableIn M (apply Nmap ξ)) (hα2 : α ∈ aleph2In M) :
    HasInjectionIn M (α ∪ ZFSet.sUnion (ran (restrict Nmap α))) (aleph1In M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hαM : α ∈ M := hTrans h2M hα2
  have hPHM : TransitiveModel.powersetIn M H ∈ M := TransitiveModel.powersetIn_mem hHM
  let Nrestr := restrict Nmap α
  have hNrM : Nrestr ∈ M := restrict_mem hNmapM hαM
  let S := ZFSet.sUnion (ran Nrestr)
  have hSM : S ∈ M := TransitiveModel.sUnion_mem (ran_mem hNrM)
  have hUαM : α ∪ S ∈ M := TransitiveModel.union_mem hαM hSM
  have hαInj1 : HasInjectionIn M α (aleph1In M) := hasInjectionIn_of_mem_cardSuccIn h1M hα2
  have hNrFn : IsFunction Nrestr := isFunction_restrict (isFunction_of_isFunc hNmapFunc)
  have hNrDom : dom Nrestr = α := ZFSet.ext fun ξ => by
    rw [dom_restrict, dom_eq_of_isFunc hNmapFunc, ZFSet.mem_inter]
    exact ⟨fun h => h.2, fun h => ⟨isOrdinal_aleph2In.isTransitive _ hα2 h, h⟩⟩
  have hSunInj1 : HasInjectionIn M S (aleph1In M) := by
    refine hasInjectionIn_sUnion_of_indexed_card h1M isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1) hαM hαInj1 hNrM hNrFn hNrDom fun ξ hξα => ?_
    have hApp : apply Nrestr ξ = apply Nmap ξ := apply_eq_of_mem hNrFn
      (pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hNmapFunc)
        (dom_eq_of_isFunc hNmapFunc ▸ isOrdinal_aleph2In.isTransitive _ hα2 hξα), hξα⟩)
    rw [hApp]
    exact hasInjectionIn_trans (hTrans hPHM (apply_mem_codomain hNmapFunc
      (isOrdinal_aleph2In.isTransitive _ hα2 hξα))) hW h1M
      (hNCnt ξ (isOrdinal_aleph2In.isTransitive _ hα2 hξα))
      (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1))
  let U2 : ZFSet.{u} := {α, S}
  have hU2M : U2 ∈ M := TransitiveModel.upair_mem hαM hSM
  have hU2Sub : α ∪ S ⊆ ZFSet.sUnion U2 := fun x hx =>
    (ZFSet.mem_union.mp hx).elim
      (fun h => ZFSet.mem_sUnion.mpr ⟨α, ZFSet.mem_pair.mpr (Or.inl rfl), h⟩)
      (fun h => ZFSet.mem_sUnion.mpr ⟨S, ZFSet.mem_pair.mpr (Or.inr rfl), h⟩)
  let idU2 := ZFSet.sep (fun p => ∃ x ∈ U2, p = ZFSet.pair x x) (ZFSet.prod U2 U2)
  have hId : ZFSet.IsFunc U2 U2 idU2 := by
    refine ⟨ZFSet.sep_subset, fun x hx => ⟨x, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hx⟩, x, hx, rfl⟩, fun y hy => ?_⟩⟩
    obtain ⟨_, z, _, hEq⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; rfl
  have hIdM : idU2 ∈ M :=
    TransitiveModel.sep_mem_of_definable
      (((PureDelta0.bex 1 (PureDelta0.isPair 0 0 1)).toDefinable1 [U2] fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hU2M).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.prod_mem hU2M hU2M)
  have hSUnionInj : HasInjectionIn M (ZFSet.sUnion U2) (aleph1In M) := by
    have hRanEq : ran idU2 = U2 := by
      ext x; rw [mem_ran]; constructor
      · rintro ⟨a, ha⟩; exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset ha)).2
      · intro hx; exact ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hx⟩, x, hx, rfl⟩⟩
    rw [← hRanEq]
    refine hasInjectionIn_sUnion_of_indexed_card h1M isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1) hU2M (hasInjectionIn_trans hU2M hW h1M
        (isCountableIn_upair hαM hSM) (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1)))
      hIdM (isFunction_of_isFunc hId) (dom_eq_of_isFunc hId) fun x hx => ?_
    have hApp : apply idU2 x = x := apply_eq_of_mem (isFunction_of_isFunc hId)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hx⟩, x, hx, rfl⟩)
    rw [hApp]
    rcases ZFSet.mem_pair.mp hx with rfl | rfl
    · exact hαInj1
    · exact hSunInj1
  exact hasInjectionIn_trans hUαM (TransitiveModel.sUnion_mem hU2M) h1M
    (hasInjectionIn_of_subset hUαM hU2Sub) hSUnionInj

/-- Helper for `exists_isomorphic_submodels_of_ch`: under `CH`, every `α ∈ ω₂^M` has a closure
step `β ∈ ω₂^M` satisfying `IsoStepCond`. -/
private theorem isoStep_exists {M : Set ZFSet.{u}} [TransitiveModel M] (hCH : CHIn M)
    {H Nmap : ZFSet.{u}} (hHM : H ∈ M) (hNmapM : Nmap ∈ M)
    (hNmapFunc : ZFSet.IsFunc (aleph2In M) (TransitiveModel.powersetIn M H) Nmap)
    (hNCnt : ∀ ξ ∈ aleph2In M, IsCountableIn M (apply Nmap ξ))
    {α : ZFSet.{u}} (hα2 : α ∈ aleph2In M) :
    let PH := TransitiveModel.powersetIn M H
    let W3 := ZFSet.prod (zfNat.{u} 3) ZFSet.omega.{u}
    let PW3Sq := TransitiveModel.powersetIn M (ZFSet.prod W3 W3)
    let BSp := TransitiveModel.funsIn M W3 H
    let ESp := TransitiveModel.funsIn M ZFSet.omega.{u} H
    ∃ β ∈ aleph2In M, α ∈ β ∧ IsoStepCond (aleph2In M) Nmap H PH W3 PW3Sq BSp ESp α β := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW2 : ZFSet.omega.{u} ∈ aleph2In M :=
    isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
      (mem_cardSuccIn_of_isOrdinal hW isOrdinal_omega)
  have h2Reg : IsRegularCardinalIn M (aleph2In M) :=
    (isRegularCardinalIn_cardSuccIn h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)).1
  have h2Lim : IsLimitOrdinal (aleph2In M) := isLimitOrdinal_aleph2In
  have hαM : α ∈ M := hTrans h2M hα2
  let PH := TransitiveModel.powersetIn M H; have hPHM : PH ∈ M := TransitiveModel.powersetIn_mem hHM
  let W3 := ZFSet.prod (zfNat.{u} 3) ZFSet.omega.{u}
  have h3M : zfNat.{u} 3 ∈ M := hTrans hW (zfNat_mem_omega 3)
  have hW3M : W3 ∈ M := TransitiveModel.prod_mem h3M hW
  let W3Sq := ZFSet.prod W3 W3; have hW3SqM : W3Sq ∈ M := TransitiveModel.prod_mem hW3M hW3M
  let PW3Sq := TransitiveModel.powersetIn M W3Sq
  have hPW3SqM : PW3Sq ∈ M := TransitiveModel.powersetIn_mem hW3SqM
  let BSp := TransitiveModel.funsIn M W3 H
  have hBSpM : BSp ∈ M := TransitiveModel.funsIn_mem hW3M hHM
  let ESp := TransitiveModel.funsIn M ZFSet.omega.{u} H
  have hESpM : ESp ∈ M := TransitiveModel.funsIn_mem hW hHM
  let Nrestr := restrict Nmap α
  have hNrM : Nrestr ∈ M := restrict_mem hNmapM hαM
  let Uα := α ∪ ZFSet.sUnion (ran Nrestr)
  have hUαM : Uα ∈ M := TransitiveModel.union_mem hαM (TransitiveModel.sUnion_mem (ran_mem hNrM))
  have hUαInj1 : HasInjectionIn M Uα (aleph1In M) :=
    isoStep_Uα_inj hHM hNmapM hNmapFunc hNCnt hα2
  -- Bound 1: `Uα ∩ ω₂` bounded below `β₁ ∈ ω₂`.
  have hU2M : Uα ∩ aleph2In M ∈ M := TransitiveModel.inter_mem hUαM h2M
  obtain ⟨β₁, hβ₁2, hβ₁Bnd⟩ := exists_bound_lt_of_regular h2M h2Reg hW2 hU2M
    (fun _ hx => (ZFSet.mem_inter.mp hx).2) ⟨aleph1In M, aleph1In_mem_aleph2In,
      hasInjectionIn_trans hU2M hUαM h1M
        (hasInjectionIn_of_subset hU2M fun _ hx => (ZFSet.mem_inter.mp hx).1) hUαInj1⟩
  -- Bound 2: `Fα := funsIn M ω Uα`, `PW3Sq`, and least witnesses `W₂ ⊆ ω₂` have size `≤ ℵ₁`.
  let Fα := TransitiveModel.funsIn M ZFSet.omega.{u} Uα
  have hFαM : Fα ∈ M := TransitiveModel.funsIn_mem hW hUαM
  have hFαInj1 : HasInjectionIn M Fα (aleph1In M) :=
    hasInjectionIn_funsIn_omega_of_inj_aleph1 hCH hUαM hUαInj1
  have hW3Cnt : HasInjectionIn M W3 ZFSet.omega.{u} :=
    hasInjectionIn_trans hW3M (TransitiveModel.prod_mem hW hW) hW
      (hasInjectionIn_prod_map h3M hW hW hW
        (hasInjectionIn_of_subset h3M fun z hz =>
          isOrdinal_omega.isTransitive _ (zfNat_mem_omega 3) hz) (hasInjectionIn_refl hW))
      hasInjectionIn_omega_prod_omega
  have hW3SqCnt : HasInjectionIn M W3Sq ZFSet.omega.{u} :=
    hasInjectionIn_trans hW3SqM (TransitiveModel.prod_mem hW hW) hW
      (hasInjectionIn_prod_map hW3M hW3M hW hW hW3Cnt hW3Cnt) hasInjectionIn_omega_prod_omega
  have hPW3SqInj1 : HasInjectionIn M PW3Sq (aleph1In M) :=
    hasInjectionIn_trans hPW3SqM (TransitiveModel.powersetIn_mem hW) h1M
      (hasInjectionIn_powersetIn_of_hasInjectionIn hW3SqM hW hW3SqCnt) hCH
  let Triples := ZFSet.prod Fα (ZFSet.prod PW3Sq PW3Sq)
  have hTriplesM : Triples ∈ M :=
    TransitiveModel.prod_mem hFαM (TransitiveModel.prod_mem hPW3SqM hPW3SqM)
  have h1Prod1 : HasInjectionIn M (ZFSet.prod (aleph1In M) (aleph1In M)) (aleph1In M) :=
    hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
  have hTriplesInj1 : HasInjectionIn M Triples (aleph1In M) :=
    hasInjectionIn_trans hTriplesM (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map hFαM (TransitiveModel.prod_mem hPW3SqM hPW3SqM) h1M h1M hFαInj1
        (hasInjectionIn_trans (TransitiveModel.prod_mem hPW3SqM hPW3SqM)
          (TransitiveModel.prod_mem h1M h1M) h1M
          (hasInjectionIn_prod_map hPW3SqM hPW3SqM h1M h1M hPW3SqInj1 hPW3SqInj1) h1Prod1))
      h1Prod1
  have hWitDef4 : DefinablePred M (fun ρ =>
      ∃ b ∈ BSp, IsoWitness Nmap H PH W3 (ρ 1) (ρ 2) (ρ 3) α (ρ 0) b) :=
    isoStep_witness_def hNmapM hHM hPHM hW3M hBSpM hαM fun n hn =>
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hn⟩
  -- `W₂`: least `ξ ∈ ω₂` realizing some `(eC, D, E) ∈ Triples`.
  let W₂ := ZFSet.sep (fun ξ => ∃ eC ∈ Fα, ∃ D ∈ PW3Sq, ∃ E ∈ PW3Sq,
    (∃ b ∈ BSp, IsoWitness Nmap H PH W3 eC D E α ξ b) ∧
    ∀ η ∈ ξ, ¬ ∃ b ∈ BSp, IsoWitness Nmap H PH W3 eC D E α η b) (aleph2In M)
  have hW₂M : W₂ ∈ M := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hFαM (DefinablePred.bex_const hTrans hPW3SqM
      (DefinablePred.bex_const hTrans hPW3SqM
        ((hWitDef4.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
         (DefinablePred.ball hTrans 3
          (hWitDef4.reindex (fun | 0 => 0 | 1 => 3 | 2 => 2 | 3 => 1 | n => n)).not))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]) h2M
  have hW₂Inj1 : HasInjectionIn M W₂ (aleph1In M) := by
    let g := ZFSet.sep (fun pr => ∃ t ∈ Triples, ∃ ξ ∈ W₂, pr = ZFSet.pair t ξ ∧
      ∃ eC ∈ Fα, ∃ D ∈ PW3Sq, ∃ E ∈ PW3Sq, t = ZFSet.pair eC (ZFSet.pair D E) ∧
        (∃ b ∈ BSp, IsoWitness Nmap H PH W3 eC D E α ξ b) ∧
        ∀ η ∈ ξ, ¬ ∃ b ∈ BSp, IsoWitness Nmap H PH W3 eC D E α η b) (ZFSet.prod Triples W₂)
    have hNe := TransitiveModel.nonempty (M := M)
    have hgM : g ∈ M := by
      have hD : Definable1 M (fun pr => ∃ t ∈ Triples, ∃ ξ ∈ W₂, pr = ZFSet.pair t ξ ∧
          ∃ eC ∈ Fα, ∃ D ∈ PW3Sq, ∃ E ∈ PW3Sq,
            (∃ u ∈ ZFSet.prod PW3Sq PW3Sq, t = ZFSet.pair eC u ∧ u = ZFSet.pair D E) ∧
            (∃ b ∈ BSp, IsoWitness Nmap H PH W3 eC D E α ξ b) ∧
            ∀ η ∈ ξ, ¬ ∃ b ∈ BSp, IsoWitness Nmap H PH W3 eC D E α η b) :=
        (DefinablePred.bex_const hTrans hTriplesM (DefinablePred.bex_const hTrans hW₂M
          ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
            (DefinablePred.bex_const hTrans hFαM (DefinablePred.bex_const hTrans hPW3SqM
              (DefinablePred.bex_const hTrans hPW3SqM
                ((DefinablePred.bex_const hTrans (TransitiveModel.prod_mem hPW3SqM hPW3SqM)
                  ((Delta0Pred.isPair hTrans hNe 3 0 5).and
                    (Delta0Pred.isPair hTrans hNe 2 1 0)).toDefinable).and
                 ((hWitDef4.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
                  (DefinablePred.ball hTrans 3
                    (hWitDef4.reindex
                      (fun | 0 => 0 | 1 => 3 | 2 => 2 | 3 => 1 | n => n)).not))))))))).of_iff
          fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
      refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun ρ _ => ?_)
        (TransitiveModel.prod_mem hTriplesM hW₂M)
      refine exists_congr fun t => and_congr_right fun _ => exists_congr fun ξ =>
        and_congr_right fun _ => and_congr_right fun _ => exists_congr fun eC =>
        and_congr_right fun _ => exists_congr fun D => and_congr_right fun hD =>
        exists_congr fun E => and_congr_right fun hE => and_congr
        ⟨fun ⟨u, _, h1, h2⟩ => h2 ▸ h1,
          fun h => ⟨ZFSet.pair D E, ZFSet.pair_mem_prod.mpr ⟨hD, hE⟩, h, rfl⟩⟩ Iff.rfl
    -- `g` is a partial function from `Triples` surjecting onto `W₂`, so `W₂ ↪ Triples ↪ ω₁`!
    let domG := dom g
    have hDomGM : domG ∈ M := dom_mem hgM
    have hgFn : IsFunction g := by
      refine ⟨fun p hp => by
          obtain ⟨_, t, _, ξ, _, rfl, _⟩ := ZFSet.mem_sep.mp hp; exact ⟨t, ξ, rfl⟩,
        fun t ξ₁ ξ₂ h1 h2 => ?_⟩
      obtain ⟨_, _, _, _, hξ₁W, hE1, eC₁, _, D₁, _, E₁, _, ht1, hW1, hMin1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨_, _, _, _, hξ₂W, hE2, eC₂, _, D₂, _, E₂, _, ht2, hW2, hMin2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
      obtain ⟨rfl, hDE⟩ := ZFSet.pair_inj.mp (ht1.symm.trans ht2)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hDE
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem (ZFSet.mem_sep.mp hξ₁W).1)
        (isOrdinal_aleph2In.mem (ZFSet.mem_sep.mp hξ₂W).1) with hlt | heq | hgt
      · exact (hMin2 ξ₁ hlt hW1).elim
      · exact heq
      · exact (hMin1 ξ₂ hgt hW2).elim
    have hW₂Dom : HasInjectionIn M W₂ domG :=
      hasInjectionIn_of_hasSurjectionIn hW₂M hDomGM ⟨g, hgM,
        ⟨fun p hp => by
            obtain ⟨t, ξ, rfl⟩ := hgFn.1 p hp
            exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨ξ, hp⟩,
              (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hp)).2⟩,
          fun t ht => let ⟨ξ, hξ⟩ := mem_dom.mp ht
            ⟨ξ, hξ, fun ξ' hξ' => hgFn.2 t ξ' ξ hξ' hξ⟩⟩,
        fun ξ hξW => by
          obtain ⟨_, eC, heC, D, hD, E, hE, hW, hMin⟩ := ZFSet.mem_sep.mp hξW
          let t := ZFSet.pair eC (ZFSet.pair D E)
          have htT : t ∈ Triples := ZFSet.pair_mem_prod.mpr ⟨heC, ZFSet.pair_mem_prod.mpr ⟨hD, hE⟩⟩
          have htξ : ZFSet.pair t ξ ∈ g := ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨htT, hξW⟩, t, htT, ξ, hξW, rfl, eC, heC, D, hD, E, hE,
              rfl, hW, hMin⟩
          exact ⟨t, mem_dom.mpr ⟨ξ, htξ⟩, htξ⟩⟩
    exact hasInjectionIn_trans hW₂M hDomGM h1M hW₂Dom
      (hasInjectionIn_trans hDomGM hTriplesM h1M
        (hasInjectionIn_of_subset hDomGM fun t ht =>
          let ⟨ξ, hξ⟩ := mem_dom.mp ht; (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hξ)).1)
        hTriplesInj1)
  obtain ⟨β₂, hβ₂2, hβ₂Bnd⟩ := exists_bound_lt_of_regular h2M h2Reg hW2 hW₂M
    (fun _ hx => (ZFSet.mem_sep.mp hx).1) ⟨aleph1In M, aleph1In_mem_aleph2In, hW₂Inj1⟩
  -- Take `β := max(insert α α, β₁, β₂) ∈ ω₂`.
  have hMax : ∀ x ∈ aleph2In M, ∀ y ∈ aleph2In M, x ∪ y ∈ aleph2In M := fun x hx y hy => by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem hx)
      (isOrdinal_aleph2In.mem hy) with h | rfl | h
    · have : x ∪ y = y := ZFSet.ext fun z => ⟨fun hz => (ZFSet.mem_union.mp hz).elim
        (fun hzx => (isOrdinal_aleph2In.mem hy).isTransitive _ h hzx) id,
        fun hzy => ZFSet.mem_union.mpr (Or.inr hzy)⟩
      rwa [this]
    · have : x ∪ x = x := ZFSet.ext fun z => by simp only [ZFSet.mem_union, or_self]
      rwa [this]
    · have : x ∪ y = x := ZFSet.ext fun z => ⟨fun hz => (ZFSet.mem_union.mp hz).elim id
        (fun hzy => (isOrdinal_aleph2In.mem hx).isTransitive _ h hzy),
        fun hzx => ZFSet.mem_union.mpr (Or.inl hzx)⟩
      rwa [this]
  let β := insert α α ∪ β₁ ∪ β₂
  have hβ2 : β ∈ aleph2In M := hMax _ (hMax _ (h2Lim.2.2 α hα2) β₁ hβ₁2) β₂ hβ₂2
  have hαβ : α ∈ β :=
    ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_insert α α))))
  refine ⟨β, hβ2, hαβ, hαβ, fun ξ hξα N _ hξN x hxN hx2 => ?_,
    fun eC heCE heCRan D hD E hE ⟨ξ, hξ2, b, hbB, hWit⟩ => ?_⟩
  · have hxU : x ∈ Uα := ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sUnion.mpr
      ⟨N, mem_ran.mpr ⟨ξ, pair_mem_restrict.mpr ⟨hξN, hξα⟩⟩, hxN⟩))
    exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr
      (Or.inr (hβ₁Bnd x (ZFSet.mem_inter.mpr ⟨hxU, hx2⟩)))))
  · have heCFα : eC ∈ Fα := by
      obtain ⟨heCM, heCFunc⟩ := (TransitiveModel.mem_funsIn hW hHM).mp heCE
      refine (TransitiveModel.mem_funsIn hW hUαM).mpr ⟨heCM, fun p hp => ?_, heCFunc.2⟩
      obtain ⟨n, hnW, x, hxH, rfl⟩ := ZFSet.mem_prod.mp (heCFunc.1 hp)
      refine ZFSet.pair_mem_prod.mpr ⟨hnW, ?_⟩
      rcases heCRan n hnW x hxH hp with hxα | ⟨ζ, hζα, N, _, hζN, hxN⟩
      · exact ZFSet.mem_union.mpr (Or.inl hxα)
      · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sUnion.mpr
          ⟨N, mem_ran.mpr ⟨ζ, pair_mem_restrict.mpr ⟨hζN, hζα⟩⟩, hxN⟩))
    let T : Set Ordinal.{u} :=
      { o | ∃ η ∈ aleph2In M, o = η.rank ∧ ∃ b' ∈ BSp, IsoWitness Nmap H PH W3 eC D E α η b' }
    obtain ⟨η₀, hη₀2, hη₀r, b₀, hb₀B, hWit₀⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) T
        ⟨ξ.rank, ξ, hξ2, rfl, b, hbB, hWit⟩
    have hη₀W₂ : η₀ ∈ W₂ := ZFSet.mem_sep.mpr ⟨hη₀2, eC, heCFα, D, hD, E, hE, ⟨b₀, hb₀B, hWit₀⟩,
      fun η' hη' ⟨b', hb'B, hWit'⟩ => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) T
        ⟨η', isOrdinal_aleph2In.isTransitive _ hη₀2 hη', rfl, b', hb'B, hWit'⟩
        (hη₀r ▸ ZFSet.rank_lt_of_mem hη')⟩
    exact ⟨η₀, ZFSet.mem_union.mpr (Or.inr (hβ₂Bnd η₀ hη₀W₂)), b₀, hb₀B, hWit₀⟩

/-- Helper for `exists_isomorphic_submodels_of_ch`: builds `b : W3 ↠ N` and its `∈`/`=` diagrams
`D, E ⊆ W3 × W3` from surjections `s : ω ↠ N` and `eC : ω → N` with `ξ ∈ N`. -/
private theorem isoSubmodels_build_b_and_diagrams {M : Set ZFSet.{u}} [TransitiveModel M]
    {H N ξ s eC : ZFSet.{u}} (hHM : H ∈ M) (hNM : N ∈ M) (hNH : N ⊆ H)
    (hξN : ξ ∈ N) (hsM : s ∈ M) (hsFunc : ZFSet.IsFunc ZFSet.omega.{u} N s)
    (hsSurj : ∀ x ∈ N, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n x ∈ s)
    (heCM : eC ∈ M) (heCFunc : ZFSet.IsFunc ZFSet.omega.{u} N eC) :
    let W3 := ZFSet.prod (zfNat.{u} 3) ZFSet.omega.{u}
    ∃ b ∈ TransitiveModel.funsIn M W3 H,
      ∃ D ∈ TransitiveModel.powersetIn M (ZFSet.prod W3 W3),
      ∃ E ∈ TransitiveModel.powersetIn M (ZFSet.prod W3 W3),
        (∀ x ∈ N, ∃ p ∈ W3, ZFSet.pair p x ∈ b) ∧
        (∀ p ∈ W3, ∀ x ∈ H, ZFSet.pair p x ∈ b → x ∈ N) ∧
        ZFSet.pair (ZFSet.pair (zfNat.{u} 0) ∅) ξ ∈ b ∧
        (∀ n ∈ ZFSet.omega.{u}, ∀ x ∈ H, ZFSet.pair n x ∈ eC →
          ZFSet.pair (ZFSet.pair (zfNat.{u} 2) n) x ∈ b) ∧
        (∀ p ∈ W3, ∀ q ∈ W3, ∀ x ∈ H, ∀ y ∈ H, ZFSet.pair p x ∈ b → ZFSet.pair q y ∈ b →
          (ZFSet.pair p q ∈ D ↔ x ∈ y) ∧ (ZFSet.pair p q ∈ E ↔ x = y)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h0M : zfNat.{u} 0 ∈ M := hTrans hW (zfNat_mem_omega 0)
  have h1M : zfNat.{u} 1 ∈ M := hTrans hW (zfNat_mem_omega 1)
  have h2M : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have h3M : zfNat.{u} 3 ∈ M := hTrans hW (zfNat_mem_omega 3)
  have hξM : ξ ∈ M := hTrans hNM hξN
  let W3 := ZFSet.prod (zfNat.{u} 3) ZFSet.omega.{u}
  have hW3M : W3 ∈ M := TransitiveModel.prod_mem h3M hW
  have h01 : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h => by have := zfNat_injective h; omega
  have h02 : zfNat.{u} 0 ≠ zfNat.{u} 2 := fun h => by have := zfNat_injective h; omega
  have h12 : zfNat.{u} 1 ≠ zfNat.{u} 2 := fun h => by have := zfNat_injective h; omega
  let b := ZFSet.sep (fun z => ∃ n ∈ ZFSet.omega.{u}, ∃ x ∈ N,
    (z = ZFSet.pair (ZFSet.pair (zfNat.{u} 0) n) x ∧ x = ξ) ∨
    (z = ZFSet.pair (ZFSet.pair (zfNat.{u} 1) n) x ∧ ZFSet.pair n x ∈ s) ∨
    (z = ZFSet.pair (ZFSet.pair (zfNat.{u} 2) n) x ∧ ZFSet.pair n x ∈ eC)) (ZFSet.prod W3 H)
  have hbM : b ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=z, 1=ω, 2=N, 3=W3, 4=0, 5=1, 6=2, 7=ξ, 8=s, 9=eC`
        ∃ n ∈ ρ 1, ∃ x ∈ ρ 2,
          (∃ p ∈ ρ 3, p = ZFSet.pair (ρ 4) n ∧ ρ 0 = ZFSet.pair p x ∧ x = ρ 7) ∨
          (∃ p ∈ ρ 3, p = ZFSet.pair (ρ 5) n ∧ ρ 0 = ZFSet.pair p x ∧ ZFSet.pair n x ∈ ρ 8) ∨
          (∃ p ∈ ρ 3, p = ZFSet.pair (ρ 6) n ∧ ρ 0 = ZFSet.pair p x ∧ ZFSet.pair n x ∈ ρ 9)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.bex 5 ((PureDelta0.isPair 7 2 0).and
            ((PureDelta0.isPair 0 1 3).and (PureDelta0.eq 1 10)))).or
        ((PureDelta0.bex 5 ((PureDelta0.isPair 8 2 0).and
            ((PureDelta0.isPair 0 1 3).and (PureDelta0.pair_mem 2 1 11)))).or
         (PureDelta0.bex 5 ((PureDelta0.isPair 9 2 0).and
            ((PureDelta0.isPair 0 1 3).and (PureDelta0.pair_mem 2 1 12)))))))
    refine TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1
      [ZFSet.omega.{u}, N, W3, zfNat.{u} 0, zfNat.{u} 1, zfNat.{u} 2, ξ, s, eC] fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption).of_iff
      fun ρ _ => ?_) (TransitiveModel.prod_mem hW3M hHM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun n => and_congr_right fun hn => exists_congr fun x =>
      and_congr_right fun _ => or_congr ?_ (or_congr ?_ ?_)
    · exact ⟨fun ⟨p, _, hp, h1, h2⟩ => ⟨hp ▸ h1, h2⟩, fun ⟨h1, h2⟩ =>
        ⟨ZFSet.pair (zfNat 0) n, ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)), hn⟩, rfl, h1, h2⟩⟩
    · exact ⟨fun ⟨p, _, hp, h1, h2⟩ => ⟨hp ▸ h1, h2⟩, fun ⟨h1, h2⟩ =>
        ⟨ZFSet.pair (zfNat 1) n, ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _
          (ZFSet.mem_insert _ _), hn⟩, rfl, h1, h2⟩⟩
    · exact ⟨fun ⟨p, _, hp, h1, h2⟩ => ⟨hp ▸ h1, h2⟩, fun ⟨h1, h2⟩ =>
        ⟨ZFSet.pair (zfNat 2) n, ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hn⟩, rfl, h1, h2⟩⟩
  have hbMem : ∀ i n x, ZFSet.pair (ZFSet.pair i n) x ∈ b ↔
      n ∈ ZFSet.omega.{u} ∧ x ∈ N ∧
      ((i = zfNat.{u} 0 ∧ x = ξ) ∨
       (i = zfNat.{u} 1 ∧ ZFSet.pair n x ∈ s) ∨
       (i = zfNat.{u} 2 ∧ ZFSet.pair n x ∈ eC)) := by
    intro i n x; simp only [b, ZFSet.mem_sep, ZFSet.pair_mem_prod]; constructor
    · rintro ⟨_, n', hn', x', hx', hOr⟩
      rcases hOr with ⟨hE, h1⟩ | ⟨hE, h1⟩ | ⟨hE, h1⟩
      · obtain ⟨hP, rfl⟩ := ZFSet.pair_inj.mp hE; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
        exact ⟨hn', hx', Or.inl ⟨rfl, h1⟩⟩
      · obtain ⟨hP, rfl⟩ := ZFSet.pair_inj.mp hE; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
        exact ⟨hn', hx', Or.inr (Or.inl ⟨rfl, h1⟩)⟩
      · obtain ⟨hP, rfl⟩ := ZFSet.pair_inj.mp hE; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
        exact ⟨hn', hx', Or.inr (Or.inr ⟨rfl, h1⟩)⟩
    · rintro ⟨hn, hx, ⟨rfl, h1⟩ | ⟨rfl, h1⟩ | ⟨rfl, h1⟩⟩
      · exact ⟨⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)), hn⟩, hNH hx⟩,
          n, hn, x, hx, Or.inl ⟨rfl, h1⟩⟩
      · exact ⟨⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _), hn⟩,
          hNH hx⟩, n, hn, x, hx, Or.inr (Or.inl ⟨rfl, h1⟩)⟩
      · exact ⟨⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hn⟩, hNH hx⟩,
          n, hn, x, hx, Or.inr (Or.inr ⟨rfl, h1⟩)⟩
  have hbFunc : ZFSet.IsFunc W3 H b := by
    refine ⟨ZFSet.sep_subset, fun p hp => ?_⟩
    obtain ⟨i, hi3, n, hnW, rfl⟩ := ZFSet.mem_prod.mp hp
    rcases ZFSet.mem_insert_iff.mp hi3 with rfl | hi2
    · obtain ⟨x, hnx, hxU⟩ := heCFunc.2 n hnW
      have hxN := (ZFSet.pair_mem_prod.mp (heCFunc.1 hnx)).2
      refine ⟨x, (hbMem _ _ _).mpr ⟨hnW, hxN, Or.inr (Or.inr ⟨rfl, hnx⟩)⟩, fun y hy => ?_⟩
      obtain ⟨_, _, ⟨h, _⟩ | ⟨h, _⟩ | ⟨_, hny⟩⟩ := (hbMem _ _ _).mp hy
      · exact (h02 h.symm).elim
      · exact (h12 h.symm).elim
      · exact hxU y hny
    · rcases ZFSet.mem_insert_iff.mp hi2 with rfl | hi1
      · obtain ⟨x, hnx, hxU⟩ := hsFunc.2 n hnW
        have hxN := (ZFSet.pair_mem_prod.mp (hsFunc.1 hnx)).2
        refine ⟨x, (hbMem _ _ _).mpr ⟨hnW, hxN, Or.inr (Or.inl ⟨rfl, hnx⟩)⟩, fun y hy => ?_⟩
        obtain ⟨_, _, ⟨h, _⟩ | ⟨_, hny⟩ | ⟨h, _⟩⟩ := (hbMem _ _ _).mp hy
        · exact (h01 h.symm).elim
        · exact hxU y hny
        · exact (h12 h).elim
      · rcases ZFSet.mem_insert_iff.mp hi1 with rfl | hi0
        · refine ⟨ξ, (hbMem _ _ _).mpr ⟨hnW, hξN, Or.inl ⟨rfl, rfl⟩⟩, fun y hy => ?_⟩
          obtain ⟨_, _, ⟨_, hEq⟩ | ⟨h, _⟩ | ⟨h, _⟩⟩ := (hbMem _ _ _).mp hy
          · exact hEq
          · exact (h01 h).elim
          · exact (h02 h).elim
        · exact (ZFSet.notMem_empty _ hi0).elim
  let D := ZFSet.sep (fun z => ∃ p ∈ W3, ∃ q ∈ W3, z = ZFSet.pair p q ∧
    ∃ x ∈ H, ∃ y ∈ H, ZFSet.pair p x ∈ b ∧ ZFSet.pair q y ∈ b ∧ x ∈ y) (ZFSet.prod W3 W3)
  let E := ZFSet.sep (fun z => ∃ p ∈ W3, ∃ q ∈ W3, z = ZFSet.pair p q ∧
    ∃ x ∈ H, ∃ y ∈ H, ZFSet.pair p x ∈ b ∧ ZFSet.pair q y ∈ b ∧ x = y) (ZFSet.prod W3 W3)
  have hDM : D ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ q ∈ ρ 1, ρ 0 = ZFSet.pair p q ∧
          ∃ x ∈ ρ 2, ∃ y ∈ ρ 2, ZFSet.pair p x ∈ ρ 3 ∧ ZFSet.pair q y ∈ ρ 3 ∧ x ∈ y) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 (PureDelta0.bex 5 ((PureDelta0.pair_mem 3 1 7).and
          ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.mem 1 0)))))))
    exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 [W3, H, b] fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hW3M hW3M)
  have hEM : E ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ q ∈ ρ 1, ρ 0 = ZFSet.pair p q ∧
          ∃ x ∈ ρ 2, ∃ y ∈ ρ 2, ZFSet.pair p x ∈ ρ 3 ∧ ZFSet.pair q y ∈ ρ 3 ∧ x = y) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 (PureDelta0.bex 5 ((PureDelta0.pair_mem 3 1 7).and
          ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.eq 1 0)))))))
    exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 [W3, H, b] fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hW3M hW3M)
  refine ⟨b, (TransitiveModel.mem_funsIn hW3M hHM).mpr ⟨hbM, hbFunc⟩,
    D, (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hW3M hW3M)).mpr
      ⟨hDM, ZFSet.sep_subset⟩,
    E, (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hW3M hW3M)).mpr
      ⟨hEM, ZFSet.sep_subset⟩,
    fun x hxN => ?_, fun p hp x _ hpx => ?_,
    (hbMem _ _ _).mpr ⟨ZFSet.omega_zero, hξN, Or.inl ⟨rfl, rfl⟩⟩,
    fun n hnW x _ hnx => (hbMem _ _ _).mpr ⟨hnW, (ZFSet.pair_mem_prod.mp (heCFunc.1 hnx)).2,
      Or.inr (Or.inr ⟨rfl, hnx⟩)⟩,
    fun p hp q hq x hxH y hyH hpx hqy => ?_⟩
  · obtain ⟨n, hnW, hnx⟩ := hsSurj x hxN
    exact ⟨ZFSet.pair (zfNat 1) n,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _), hnW⟩,
      (hbMem _ _ _).mpr ⟨hnW, hxN, Or.inr (Or.inl ⟨rfl, hnx⟩)⟩⟩
  · obtain ⟨i, _, n, _, rfl⟩ := ZFSet.mem_prod.mp hp; exact ((hbMem _ _ _).mp hpx).2.1
  · constructor
    · simp only [D, ZFSet.mem_sep, ZFSet.pair_mem_prod]; constructor
      · rintro ⟨_, p', _, q', _, hEq, x', _, y', _, hp'x', hq'y', hxy⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rw [(isFunction_of_isFunc hbFunc).2 p x x' hpx hp'x',
          (isFunction_of_isFunc hbFunc).2 q y y' hqy hq'y']; exact hxy
      · intro hxy; exact ⟨⟨hp, hq⟩, p, hp, q, hq, rfl, x, hxH, y, hyH, hpx, hqy, hxy⟩
    · simp only [E, ZFSet.mem_sep, ZFSet.pair_mem_prod]; constructor
      · rintro ⟨_, p', _, q', _, hEq, x', _, y', _, hp'x', hq'y', hxy⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rw [(isFunction_of_isFunc hbFunc).2 p x x' hpx hp'x',
          (isFunction_of_isFunc hbFunc).2 q y y' hqy hq'y']; exact hxy
      · intro hxy; exact ⟨⟨hp, hq⟩, p, hp, q, hq, rfl, x, hxH, y, hyH, hpx, hqy, hxy⟩

/-- Helper for `exists_isomorphic_submodels_of_ch`: given a countable subset `C` of
`γStar ∪ ⋃_{ξ ∈ γStar} N_ξ` (where `γStar = ⋃_{δ ∈ ω₁} γ δ`), finds `δ₀ ∈ ω₁` such that every
`x ∈ C` already lies in `γ δ₀ ∪ ⋃_{ξ ∈ γ δ₀} N_ξ`. -/
private theorem isoSubmodels_find_delta0 {M : Set ZFSet.{u}} [TransitiveModel M]
    {H Nmap γ C : ZFSet.{u}} (hHM : H ∈ M) (hNmapM : Nmap ∈ M)
    (hNmapFunc : ZFSet.IsFunc (aleph2In M) (TransitiveModel.powersetIn M H) Nmap)
    (hγM : γ ∈ M) (hγFunc : ZFSet.IsFunc (aleph1In M) (aleph2In M) γ)
    (hγMono : ∀ δ₁ ∈ aleph1In M, ∀ δ₂ ∈ aleph1In M, δ₁ ∈ δ₂ → apply γ δ₁ ∈ apply γ δ₂)
    (hCM : C ∈ M) (hCCnt : IsCountableIn M C)
    (hCSub : C ⊆ ZFSet.sUnion (ran γ) ∪ ZFSet.sUnion (ran (restrict Nmap (ZFSet.sUnion (ran γ))))) :
    ∃ δ₀ ∈ aleph1In M, ∀ x ∈ C, x ∈ apply γ δ₀ ∨
      ∃ ξ ∈ apply γ δ₀, ∃ N ∈ TransitiveModel.powersetIn M H, ZFSet.pair ξ N ∈ Nmap ∧ x ∈ N := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW1 : ZFSet.omega.{u} ∈ aleph1In M :=
    mem_cardSuccIn_of_isOrdinal TransitiveModel.omega_mem isOrdinal_omega
  let PH := TransitiveModel.powersetIn M H
  have hPHM : PH ∈ M := TransitiveModel.powersetIn_mem hHM
  let Atδ (δ x : ZFSet.{u}) : Prop :=
    ∃ α ∈ aleph2In M, ZFSet.pair δ α ∈ γ ∧
      (x ∈ α ∨ ∃ ξ ∈ α, ∃ N ∈ PH, ZFSet.pair ξ N ∈ Nmap ∧ x ∈ N)
  have hAtδRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ α ∈ ρ 2, ZFSet.pair (ρ 0) α ∈ ρ 3 ∧
        (ρ 1 ∈ α ∨ ∃ ξ ∈ α, ∃ N ∈ ρ 4, ZFSet.pair ξ N ∈ ρ 5 ∧ ρ 1 ∈ N)) :=
    PureDelta0.bex 2 ((PureDelta0.pair_mem 1 0 4).and
      ((PureDelta0.mem 2 0).or (PureDelta0.bex 0 (PureDelta0.bex 6
        ((PureDelta0.pair_mem 1 0 8).and (PureDelta0.mem 4 0))))))
  have hCAtSome : ∀ x ∈ C, ∃ δ ∈ aleph1In M, Atδ δ x := fun x hxC => by
    rcases ZFSet.mem_union.mp (hCSub hxC) with hxStar | hxU
    · obtain ⟨α, hαR, hxα⟩ := ZFSet.mem_sUnion.mp hxStar
      obtain ⟨δ, hδα⟩ := mem_ran.mp hαR
      obtain ⟨hδ1, hα2⟩ := ZFSet.pair_mem_prod.mp (hγFunc.1 hδα)
      exact ⟨δ, hδ1, α, hα2, hδα, Or.inl hxα⟩
    · obtain ⟨N, hNR, hxN⟩ := ZFSet.mem_sUnion.mp hxU
      obtain ⟨ξ, hξN⟩ := mem_ran.mp hNR
      obtain ⟨hξN', x', hx'S, y', hEq⟩ := mem_restrict.mp hξN
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨α, hαR, hξα⟩ := ZFSet.mem_sUnion.mp hx'S
      obtain ⟨δ, hδα⟩ := mem_ran.mp hαR
      obtain ⟨hδ1, hα2⟩ := ZFSet.pair_mem_prod.mp (hγFunc.1 hδα)
      exact ⟨δ, hδ1, α, hα2, hδα, Or.inr ⟨ξ, hξα, N,
        (ZFSet.pair_mem_prod.mp (hNmapFunc.1 hξN')).2, hξN', hxN⟩⟩
  let hits := ZFSet.sep (fun δ => ∃ x ∈ C, Atδ δ x ∧ ∀ η ∈ δ, ¬ Atδ η x) (aleph1In M)
  have hHitsM : hits ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, (∃ α ∈ ρ 2, ZFSet.pair (ρ 0) α ∈ ρ 3 ∧
            (x ∈ α ∨ ∃ ξ ∈ α, ∃ N ∈ ρ 4, ZFSet.pair ξ N ∈ ρ 5 ∧ x ∈ N)) ∧
          ∀ η ∈ ρ 0, ¬ ∃ α ∈ ρ 2, ZFSet.pair η α ∈ ρ 3 ∧
            (x ∈ α ∨ ∃ ξ ∈ α, ∃ N ∈ ρ 4, ZFSet.pair ξ N ∈ ρ 5 ∧ x ∈ N)) :=
      PureDelta0.bex 1
        ((hAtδRaw.reindex (fun | 0 => 1 | 1 => 0 | 2 => 3 | 3 => 4 | 4 => 5 | _ => 6)).and
         (PureDelta0.ball 1
          (hAtδRaw.reindex (fun | 0 => 0 | 1 => 1 | 2 => 4 | 3 => 5 | 4 => 6 | _ => 7)).not))
    exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 [C, aleph2In M, γ, PH, Nmap]
      fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption).of_iff fun _ _ => by
      simp only [Atδ, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) h1M
  have hHitsCnt : IsCountableIn M hits := by
    let g := ZFSet.sep (fun pr => ∃ x ∈ C, ∃ δ ∈ hits, pr = ZFSet.pair x δ ∧
      Atδ δ x ∧ ∀ η ∈ δ, ¬ Atδ η x) (ZFSet.prod C hits)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ x ∈ ρ 1, ∃ δ ∈ ρ 2, ρ 0 = ZFSet.pair x δ ∧
            (∃ α ∈ ρ 3, ZFSet.pair δ α ∈ ρ 4 ∧
              (x ∈ α ∨ ∃ ξ ∈ α, ∃ N ∈ ρ 5, ZFSet.pair ξ N ∈ ρ 6 ∧ x ∈ N)) ∧
            ∀ η ∈ δ, ¬ ∃ α ∈ ρ 3, ZFSet.pair η α ∈ ρ 4 ∧
              (x ∈ α ∨ ∃ ξ ∈ α, ∃ N ∈ ρ 5, ZFSet.pair ξ N ∈ ρ 6 ∧ x ∈ N)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((hAtδRaw.reindex (fun | 0 => 0 | 1 => 1 | 2 => 5 | 3 => 6 | 4 => 7 | _ => 8)).and
           (PureDelta0.ball 0
            (hAtδRaw.reindex (fun | 0 => 0 | 1 => 2 | 2 => 6 | 3 => 7 | 4 => 8 | _ => 9)).not))))
      exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1
        [C, hits, aleph2In M, γ, PH, Nmap] fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption).of_iff fun _ _ => by
        simp only [Atδ, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (TransitiveModel.prod_mem hCM hHitsM)
    refine isCountableIn_of_hasSurjectionIn hHitsM hCM
      ⟨g, hgM, ⟨ZFSet.sep_subset, fun x hxC => ?_⟩, fun δ hδ => ?_⟩ hCCnt
    · obtain ⟨δ₁, hδ₁1, hAt₁⟩ := hCAtSome x hxC
      let T : Set Ordinal.{u} := { o | ∃ δ ∈ aleph1In M, o = δ.rank ∧ Atδ δ x }
      obtain ⟨δ₀, hδ₀1, hδ₀r, hAt₀⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) T ⟨δ₁.rank, δ₁, hδ₁1, rfl, hAt₁⟩
      have hMin : ∀ η ∈ δ₀, ¬ Atδ η x := fun η hη hAt =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) T
          ⟨η, isOrdinal_aleph1In.isTransitive _ hδ₀1 hη, rfl, hAt⟩
          (hδ₀r ▸ ZFSet.rank_lt_of_mem hη)
      have hδ₀H : δ₀ ∈ hits := ZFSet.mem_sep.mpr ⟨hδ₀1, x, hxC, hAt₀, hMin⟩
      refine ⟨δ₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxC, hδ₀H⟩, x, hxC, δ₀, hδ₀H, rfl,
        hAt₀, hMin⟩, fun δ' hδ' => ?_⟩
      obtain ⟨_, _, _, _, hδ'H, hEq, hAt', hMin'⟩ := ZFSet.mem_sep.mp hδ'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem (ZFSet.mem_sep.mp hδ'H).1)
        (isOrdinal_aleph1In.mem hδ₀1) with hlt | heq | hgt
      · exact (hMin δ' hlt hAt').elim
      · exact heq
      · exact (hMin' δ₀ hgt hAt₀).elim
    · obtain ⟨_, x, hxC, hAt, hMin⟩ := ZFSet.mem_sep.mp hδ
      exact ⟨x, hxC, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxC, hδ⟩,
        x, hxC, δ, hδ, rfl, hAt, hMin⟩⟩
  obtain ⟨δ₀, hδ₀1, hδ₀Bnd⟩ := exists_bound_lt_of_regular h1M isRegularCardinalIn_aleph1In hW1
    hHitsM (fun _ hx => (ZFSet.mem_sep.mp hx).1) ⟨ZFSet.omega, hW1, hHitsCnt⟩
  refine ⟨δ₀, hδ₀1, fun x hxC => ?_⟩
  obtain ⟨δ₁, hδ₁1, hAt₁⟩ := hCAtSome x hxC
  let T : Set Ordinal.{u} := { o | ∃ δ ∈ aleph1In M, o = δ.rank ∧ Atδ δ x }
  obtain ⟨δ', hδ'1, hδ'r, α', hα'2, hδ'α', hOr⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) T ⟨δ₁.rank, δ₁, hδ₁1, rfl, hAt₁⟩
  have hδ'H : δ' ∈ hits := ZFSet.mem_sep.mpr ⟨hδ'1, x, hxC, ⟨α', hα'2, hδ'α', hOr⟩,
    fun η hη hAt => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) T
      ⟨η, isOrdinal_aleph1In.isTransitive _ hδ'1 hη, rfl, hAt⟩
      (hδ'r ▸ ZFSet.rank_lt_of_mem hη)⟩
  have hα'Eq : α' = apply γ δ' := (apply_eq_of_mem (isFunction_of_isFunc hγFunc) hδ'α').symm
  have hSub : α' ⊆ apply γ δ₀ :=
    (isOrdinal_aleph2In.mem (apply_mem_codomain hγFunc hδ₀1)).isTransitive _
      (hα'Eq ▸ hγMono δ' hδ'1 δ₀ hδ₀1 (hδ₀Bnd δ' hδ'H))
  exact hOr.elim (fun h => Or.inl (hSub h)) (fun ⟨ξ, hξ, rest⟩ => Or.inr ⟨ξ, hSub hξ, rest⟩)

/-- Helper for `exists_isomorphic_submodels_of_ch`: builds the `∈`-isomorphism `h : N₁ ≅ N₂`
in `M` from two surjections `b₁ : W3 ↠ N₁` and `b : W3 ↠ N₂` sharing diagrams `D, E`. -/
private theorem isoSubmodels_build_iso {M : Set ZFSet.{u}} [TransitiveModel M]
    {H W3 D E N₁ N₂ b₁ b : ZFSet.{u}} (hW3M : W3 ∈ M) (hN₁M : N₁ ∈ M) (hN₂M : N₂ ∈ M)
    (hN₁H : N₁ ⊆ H) (hN₂H : N₂ ⊆ H)
    (hb₁M : b₁ ∈ M) (hb₁Func : ZFSet.IsFunc W3 H b₁)
    (hb₁Surj : ∀ x ∈ N₁, ∃ p ∈ W3, ZFSet.pair p x ∈ b₁)
    (hb₁Ran : ∀ p ∈ W3, ∀ x ∈ H, ZFSet.pair p x ∈ b₁ → x ∈ N₁)
    (hb₁DE : ∀ p ∈ W3, ∀ q ∈ W3, ∀ x ∈ H, ∀ y ∈ H, ZFSet.pair p x ∈ b₁ → ZFSet.pair q y ∈ b₁ →
      (ZFSet.pair p q ∈ D ↔ x ∈ y) ∧ (ZFSet.pair p q ∈ E ↔ x = y))
    (hbM : b ∈ M) (hbFunc : ZFSet.IsFunc W3 H b)
    (hbSurj : ∀ x ∈ N₂, ∃ p ∈ W3, ZFSet.pair p x ∈ b)
    (hbRan : ∀ p ∈ W3, ∀ x ∈ H, ZFSet.pair p x ∈ b → x ∈ N₂)
    (hbDE : ∀ p ∈ W3, ∀ q ∈ W3, ∀ x ∈ H, ∀ y ∈ H, ZFSet.pair p x ∈ b → ZFSet.pair q y ∈ b →
      (ZFSet.pair p q ∈ D ↔ x ∈ y) ∧ (ZFSet.pair p q ∈ E ↔ x = y)) :
    ∃ h ∈ M, IsMemIso N₁ N₂ h ∧
      ∀ x y, ZFSet.pair x y ∈ h ↔
        x ∈ N₁ ∧ y ∈ N₂ ∧ ∃ p ∈ W3, ZFSet.pair p x ∈ b₁ ∧ ZFSet.pair p y ∈ b := by
  let h := ZFSet.sep (fun z => ∃ x ∈ N₁, ∃ y ∈ N₂, z = ZFSet.pair x y ∧
    ∃ p ∈ W3, ZFSet.pair p x ∈ b₁ ∧ ZFSet.pair p y ∈ b) (ZFSet.prod N₁ N₂)
  have hhM : h ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair x y ∧
          ∃ p ∈ ρ 3, ZFSet.pair p x ∈ ρ 4 ∧ ZFSet.pair p y ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 2 7).and (PureDelta0.pair_mem 0 1 8)))))
    exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 [N₁, N₂, W3, b₁, b]
      fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hN₁M hN₂M)
  have hhMem : ∀ x y, ZFSet.pair x y ∈ h ↔
      x ∈ N₁ ∧ y ∈ N₂ ∧ ∃ p ∈ W3, ZFSet.pair p x ∈ b₁ ∧ ZFSet.pair p y ∈ b := fun x y => by
    simp only [h, ZFSet.mem_sep, ZFSet.pair_mem_prod]; constructor
    · rintro ⟨⟨hx, hy⟩, x', _, y', _, hEq, hEx⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact ⟨hx, hy, hEx⟩
    · rintro ⟨hx, hy, hEx⟩; exact ⟨⟨hx, hy⟩, x, hx, y, hy, rfl, hEx⟩
  have hhFunc : ZFSet.IsFunc N₁ N₂ h := by
    refine ⟨ZFSet.sep_subset, fun x hxN₁ => ?_⟩
    obtain ⟨p, hpW3, hpx⟩ := hb₁Surj x hxN₁
    obtain ⟨y, hpy, _⟩ := hbFunc.2 p hpW3
    have hyH := (ZFSet.pair_mem_prod.mp (hbFunc.1 hpy)).2
    have hyN₂ : y ∈ N₂ := hbRan p hpW3 y hyH hpy
    refine ⟨y, (hhMem x y).mpr ⟨hxN₁, hyN₂, p, hpW3, hpx, hpy⟩, fun y' hy' => ?_⟩
    obtain ⟨_, hy'N₂, q, hqW3, hqx, hqy'⟩ := (hhMem x y').mp hy'
    have hEqE : ZFSet.pair q p ∈ E :=
      (hb₁DE q hqW3 p hpW3 x (hN₁H hxN₁) x (hN₁H hxN₁) hqx hpx).2.mpr rfl
    exact (hbDE q hqW3 p hpW3 y' (hN₂H hy'N₂) y hyH hqy' hpy).2.mp hEqE
  have hhInj : IsInjection N₁ N₂ h := by
    refine ⟨hhFunc, fun x₁ hx₁ x₂ hx₂ y hy h1 h2 => ?_⟩
    obtain ⟨_, _, p, hpW3, hpx₁, hpy⟩ := (hhMem x₁ y).mp h1
    obtain ⟨_, _, q, hqW3, hqx₂, hqy⟩ := (hhMem x₂ y).mp h2
    have hEqE : ZFSet.pair p q ∈ E :=
      (hbDE p hpW3 q hqW3 y (hN₂H hy) y (hN₂H hy) hpy hqy).2.mpr rfl
    exact (hb₁DE p hpW3 q hqW3 x₁ (hN₁H hx₁) x₂ (hN₁H hx₂) hpx₁ hqx₂).2.mp hEqE
  have hhSurj : IsSurjection N₁ N₂ h := ⟨hhFunc, fun y hyN₂ => by
    obtain ⟨p, hpW3, hpy⟩ := hbSurj y hyN₂
    obtain ⟨x, hpx, _⟩ := hb₁Func.2 p hpW3
    have hxN₁ : x ∈ N₁ := hb₁Ran p hpW3 x (ZFSet.pair_mem_prod.mp (hb₁Func.1 hpx)).2 hpx
    exact ⟨x, hxN₁, (hhMem x y).mpr ⟨hxN₁, hyN₂, p, hpW3, hpx, hpy⟩⟩⟩
  refine ⟨h, hhM, ⟨⟨hhInj, hhSurj⟩, fun x hxN₁ y hyN₁ => ?_⟩, hhMem⟩
  have hpx := pair_apply_mem (isFunction_of_isFunc hhFunc) (dom_eq_of_isFunc hhFunc ▸ hxN₁)
  have hpy := pair_apply_mem (isFunction_of_isFunc hhFunc) (dom_eq_of_isFunc hhFunc ▸ hyN₁)
  obtain ⟨_, haxN₂, p, hpW3, hpx₁, hpx₂⟩ := (hhMem _ _).mp hpx
  obtain ⟨_, hayN₂, q, hqW3, hqy₁, hqy₂⟩ := (hhMem _ _).mp hpy
  exact ((hb₁DE p hpW3 q hqW3 x (hN₁H hxN₁) y (hN₁H hyN₁) hpx₁ hqy₁).1.symm.trans
    (hbDE p hpW3 q hqW3 _ (hN₂H haxN₂) _ (hN₂H hayN₂) hpx₂ hqy₂).1)

/-- **Isomorphic Countable Elementary Submodels Under `CH` (Shelah's `ℵ₂`-p.i.c. Setup)**:
under `CH`, given `θ ∈ M`, `S₀ ⊆ H(θ)^M` countable and nonempty, and
`ω₂^M ⊆ H(θ)^M`, there exist `i ∈ j ∈ ω₂^M`, countable `N₁, N₂ ≺ H(θ)^M` containing `S₀` with
`i ∈ N₁`, `j ∈ N₂`, and an `∈`-isomorphism `h : N₁ ≅ N₂` in `M` such that:
1. `apply h i = j`,
2. `h` fixes `N₁ ∩ N₂` pointwise,
3. `N₁ ∩ i = N₂ ∩ j`, and
4. `N₁ ∩ ω₂^M ⊆ j`. -/
theorem exists_isomorphic_submodels_of_ch {M : Set ZFSet.{u}} [TransitiveModel M]
    (hCH : CHIn M) {θ S₀ : ZFSet.{u}} (hθM : θ ∈ M)
    (hS₀M : S₀ ∈ M) (hS₀H : S₀ ⊆ heredCardLtIn M θ)
    (hS₀Cnt : IsCountableIn M S₀) (hS₀Ne : ∃ x, x ∈ S₀)
    (h2SubH : aleph2In M ⊆ heredCardLtIn M θ) :
    ∃ i ∈ aleph2In M, ∃ j ∈ aleph2In M, i ∈ j ∧
      ∃ N₁ ∈ M, ∃ N₂ ∈ M, ∃ h ∈ M,
        IsCountableElemSubmodel M N₁ (heredCardLtIn M θ) ∧
        IsCountableElemSubmodel M N₂ (heredCardLtIn M θ) ∧
        S₀ ⊆ N₁ ∧ S₀ ⊆ N₂ ∧ i ∈ N₁ ∧ j ∈ N₂ ∧
        IsMemIso N₁ N₂ h ∧ apply h i = j ∧
        (∀ x ∈ N₁, x ∈ N₂ → apply h x = x) ∧
        (∀ x, (x ∈ N₁ ∧ x ∈ i) ↔ (x ∈ N₂ ∧ x ∈ j)) ∧
        (∀ x ∈ N₁, x ∈ aleph2In M → x ∈ j) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW1 : ZFSet.omega.{u} ∈ aleph1In M := mem_cardSuccIn_of_isOrdinal hW isOrdinal_omega
  have hW2 : ZFSet.omega.{u} ∈ aleph2In M :=
    isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hW1
  have h2Reg : IsRegularCardinalIn M (aleph2In M) :=
    (isRegularCardinalIn_cardSuccIn h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)).1
  let H := heredCardLtIn M θ
  have hHM : H ∈ M := heredCardLtIn_mem hθM
  obtain ⟨R, hRM, hWO⟩ := exists_strictWellOrder_mem (M := M) hHM
  obtain ⟨Nmap, hNmapM, hNmapFunc, hNmapApp⟩ :=
    exists_skolemHull_map hHM hRM hS₀M h2M hS₀H h2SubH
  have hNCnt : ∀ ξ ∈ aleph2In M, IsCountableIn M (apply Nmap ξ) := fun ξ hξ => by
    rw [hNmapApp ξ hξ]
    have hXSub : insert ξ S₀ ⊆ H := fun x hx =>
      (ZFSet.mem_insert_iff.mp hx).elim (· ▸ h2SubH hξ) (fun h => hS₀H h)
    have hXCnt : IsCountableIn M (insert ξ S₀) :=
      isCountableIn_insert (hTrans h2M hξ) hS₀M hS₀Cnt
    exact isCountableIn_skolemHull hHM hRM (TransitiveModel.insert_mem (hTrans h2M hξ) hS₀M)
      hXSub hWO hXCnt
  let PH := TransitiveModel.powersetIn M H; have hPHM : PH ∈ M := TransitiveModel.powersetIn_mem hHM
  let W3 := ZFSet.prod (zfNat.{u} 3) ZFSet.omega.{u}
  have hW3M : W3 ∈ M := TransitiveModel.prod_mem (hTrans hW (zfNat_mem_omega 3)) hW
  let PW3Sq := TransitiveModel.powersetIn M (ZFSet.prod W3 W3)
  have hPW3SqM : PW3Sq ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hW3M hW3M)
  let BSp := TransitiveModel.funsIn M W3 H
  have hBSpM : BSp ∈ M := TransitiveModel.funsIn_mem hW3M hHM
  let ESp := TransitiveModel.funsIn M ZFSet.omega.{u} H
  have hESpM : ESp ∈ M := TransitiveModel.funsIn_mem hW hHM
  have hW3Pairs : ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair (zfNat.{u} 2) n ∈ W3 := fun n hn =>
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hn⟩
  obtain ⟨γ, hγM, hγFunc, hγMono, hγStep⟩ := exists_closing_omega1_chain h2M h2Reg
    aleph1In_mem_aleph2In
    (definable2_isoStepCond hNmapM hHM hPHM hW3M hPW3SqM hBSpM hESpM hW3Pairs)
    fun α hα2 => isoStep_exists hCH hHM hNmapM hNmapFunc hNCnt hα2
  let γStar := ZFSet.sUnion (ran γ)
  have hRanSub : ran γ ⊆ aleph2In M := fun y hy =>
    let ⟨_, hδy⟩ := mem_ran.mp hy; (ZFSet.pair_mem_prod.mp (hγFunc.1 hδy)).2
  obtain ⟨βB, hβB2, hβBBnd⟩ := exists_bound_lt_of_regular h2M h2Reg hW2 (ran_mem hγM) hRanSub
    ⟨aleph1In M, aleph1In_mem_aleph2In, hasInjectionIn_of_hasSurjectionIn (ran_mem hγM) h1M
      ⟨γ, hγM, ⟨fun p hp => by
          obtain ⟨δ, y, rfl⟩ := (isFunction_of_isFunc hγFunc).1 p hp
          exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp (hγFunc.1 hp)).1,
            mem_ran.mpr ⟨δ, hp⟩⟩, hγFunc.2⟩,
        fun y hy => let ⟨δ, hδy⟩ := mem_ran.mp hy
          ⟨δ, (ZFSet.pair_mem_prod.mp (hγFunc.1 hδy)).1, hδy⟩⟩⟩
  have hγStarOrd : ZFSet.IsOrdinal γStar :=
    isOrdinal_sUnion fun y hy => isOrdinal_aleph2In.mem (hRanSub hy)
  have hγStar2 : γStar ∈ aleph2In M := by
    have hSub : γStar ⊆ βB := fun z hz => let ⟨y, hy, hzy⟩ := ZFSet.mem_sUnion.mp hz
      (isOrdinal_aleph2In.mem hβB2).isTransitive _ (hβBBnd y hy) hzy
    rcases ZFSet.IsOrdinal.mem_trichotomous hγStarOrd (isOrdinal_aleph2In.mem hβB2) with h | rfl | h
    · exact isOrdinal_aleph2In.isTransitive _ hβB2 h
    · exact hβB2
    · exact (ZFSet.mem_irrefl βB (hSub h)).elim
  have h1Lim := (isLimitOrdinal_of_isCardinalIn h1M isCardinalIn_aleph1In
    (omega_subset_alephNatIn 1)).2.2
  have hγMemStar : ∀ δ ∈ aleph1In M, apply γ δ ∈ γStar := fun δ hδ =>
    ZFSet.mem_sUnion.mpr ⟨apply γ (insert δ δ),
      mem_ran.mpr ⟨insert δ δ, pair_apply_mem (isFunction_of_isFunc hγFunc)
        (dom_eq_of_isFunc hγFunc ▸ h1Lim δ hδ)⟩,
      hγMono δ hδ (insert δ δ) (h1Lim δ hδ) (ZFSet.mem_insert δ δ)⟩
  let NStar := apply Nmap γStar
  have hNStarPH : NStar ∈ PH := apply_mem_codomain hNmapFunc hγStar2
  have hNStarM : NStar ∈ M := ((TransitiveModel.mem_powersetIn hHM).mp hNStarPH).1
  have hNStarH : NStar ⊆ H := ((TransitiveModel.mem_powersetIn hHM).mp hNStarPH).2
  have hγStarM : γStar ∈ M := hTrans h2M hγStar2
  let UStar := γStar ∪ ZFSet.sUnion (ran (restrict Nmap γStar))
  have hUStarM : UStar ∈ M := TransitiveModel.union_mem hγStarM
    (TransitiveModel.sUnion_mem (ran_mem (restrict_mem hNmapM hγStarM)))
  let C := NStar ∩ UStar
  have hCM : C ∈ M := TransitiveModel.inter_mem hNStarM hUStarM
  have hCCnt : IsCountableIn M C := isCountableIn_of_subset hCM hNStarM
    (fun _ hx => (ZFSet.mem_inter.mp hx).1) (hNCnt γStar hγStar2)
  have hBaseSub : ∀ ξ ∈ aleph2In M, insert ξ S₀ ⊆ H := fun ξ hξ y hy =>
    (ZFSet.mem_insert_iff.mp hy).elim (· ▸ h2SubH hξ) (fun h => hS₀H h)
  have hCNe : ∃ x, x ∈ C := by
    obtain ⟨x₀, hx₀S₀⟩ := hS₀Ne
    have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M :=
      isOrdinal_aleph1In.isTransitive _ hW1 ZFSet.omega_zero
    have h11 : insert (∅ : ZFSet.{u}) ∅ ∈ aleph1In M := h1Lim ∅ h01
    have hLt := hγMono ∅ h01 (insert ∅ ∅) h11 (ZFSet.mem_insert ∅ ∅)
    have h0Star : (∅ : ZFSet.{u}) ∈ γStar := hγStarOrd.isTransitive _ (hγMemStar _ h11)
      (match ZFSet.eq_empty_or_nonempty (apply γ ∅) with
      | Or.inl hEq => by rw [hEq] at hLt; exact hLt
      | Or.inr ⟨z, hz⟩ =>
        (isOrdinal_aleph2In.mem (apply_mem_codomain hγFunc h11)).isTransitive _ hLt
          (match ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty
              (isOrdinal_aleph2In.mem (apply_mem_codomain hγFunc h01)) with
          | Or.inl h => h
          | Or.inr (Or.inl h) => (ZFSet.notMem_empty z (h ▸ hz)).elim
          | Or.inr (Or.inr h) => (ZFSet.notMem_empty _ h).elim))
    have h02 : (∅ : ZFSet.{u}) ∈ aleph2In M := isOrdinal_aleph2In.isTransitive _ hγStar2 h0Star
    exact ⟨x₀, ZFSet.mem_inter.mpr ⟨by
        change x₀ ∈ apply Nmap γStar; rw [hNmapApp γStar hγStar2]
        exact skolemHull_subset_base (hBaseSub γStar hγStar2) (ZFSet.mem_insert_of_mem _ hx₀S₀),
      ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sUnion.mpr ⟨apply Nmap ∅,
        mem_ran.mpr ⟨∅, pair_mem_restrict.mpr
          ⟨pair_apply_mem (isFunction_of_isFunc hNmapFunc) (dom_eq_of_isFunc hNmapFunc ▸ h02),
            h0Star⟩⟩, by
        rw [hNmapApp ∅ h02]
        exact skolemHull_subset_base (hBaseSub ∅ h02) (ZFSet.mem_insert_of_mem _ hx₀S₀)⟩))⟩⟩
  obtain ⟨δ₀, hδ₀1, hCInα₀⟩ := isoSubmodels_find_delta0 hHM hNmapM hNmapFunc hγM hγFunc hγMono
    hCM hCCnt fun _ hx => (ZFSet.mem_inter.mp hx).2
  let α₀ := apply γ δ₀
  obtain ⟨c₀, hc₀⟩ := hCNe
  obtain ⟨eC, heCM, heCFunc, heCSurj⟩ := hasSurjectionIn_of_hasInjectionIn hCM hW hc₀ hCCnt
  have hγStarNS : γStar ∈ NStar := by
    change γStar ∈ apply Nmap γStar; rw [hNmapApp γStar hγStar2]
    exact skolemHull_subset_base (hBaseSub γStar hγStar2) (ZFSet.mem_insert _ _)
  obtain ⟨s, hsM, hsFunc, hsSurj⟩ :=
    hasSurjectionIn_of_hasInjectionIn hNStarM hW hγStarNS (hNCnt γStar hγStar2)
  have heCFuncN : ZFSet.IsFunc ZFSet.omega.{u} NStar eC :=
    ⟨fun p hp => let ⟨n, hn, x, hxC, hE⟩ := ZFSet.mem_prod.mp (heCFunc.1 hp)
      hE ▸ ZFSet.pair_mem_prod.mpr ⟨hn, (ZFSet.mem_inter.mp hxC).1⟩, heCFunc.2⟩
  obtain ⟨b, hbB, D, hDP, E, hEP, hbSurj, hbRan, hb0, hb2, hbDE⟩ :=
    isoSubmodels_build_b_and_diagrams hHM hNStarM hNStarH hγStarNS hsM hsFunc hsSurj heCM heCFuncN
  have heCESp : eC ∈ ESp := (TransitiveModel.mem_funsIn hW hHM).mpr ⟨heCM,
    fun p hp => let ⟨n, hn, x, hxN, hE⟩ := ZFSet.mem_prod.mp (heCFuncN.1 hp)
      hE ▸ ZFSet.pair_mem_prod.mpr ⟨hn, hNStarH hxN⟩, heCFunc.2⟩
  have hWitStar : IsoWitness Nmap H PH W3 eC D E α₀ γStar b :=
    ⟨hγStarOrd.isTransitive _ (hγMemStar δ₀ hδ₀1),
      NStar, hNStarPH, pair_apply_mem (isFunction_of_isFunc hNmapFunc)
        (dom_eq_of_isFunc hNmapFunc ▸ hγStar2), hbSurj, hbRan, hb0, hb2,
      fun x hxNS hxStar =>
        heCSurj x (ZFSet.mem_inter.mpr ⟨hxNS, ZFSet.mem_union.mpr (Or.inl hxStar)⟩),
      hbDE⟩
  obtain ⟨i, hiB, b₁, hb₁B, _, N₁, hN₁PH, hiN₁, hb₁Surj, hb₁Ran, hb₁0, hb₁2, hb₁Init, hb₁DE⟩ :=
    (hγStep δ₀ hδ₀1).2.2 eC heCESp (fun n _ x _ hnx =>
      hCInα₀ x (ZFSet.pair_mem_prod.mp (heCFunc.1 hnx)).2) D hDP E hEP
      ⟨γStar, hγStar2, b, hbB, hWitStar⟩
  have hδ₀S : insert δ₀ δ₀ ∈ aleph1In M := h1Lim δ₀ hδ₀1
  have hδ₀SS : insert (insert δ₀ δ₀) (insert δ₀ δ₀) ∈ aleph1In M := h1Lim _ hδ₀S
  have hiStar : i ∈ γStar := hγStarOrd.isTransitive _ (hγMemStar _ hδ₀S) hiB
  have hi2 : i ∈ aleph2In M := isOrdinal_aleph2In.isTransitive _ hγStar2 hiStar
  have hN₁Eq : N₁ = apply Nmap i := (apply_eq_of_mem (isFunction_of_isFunc hNmapFunc) hiN₁).symm
  have hN₁M : N₁ ∈ M := ((TransitiveModel.mem_powersetIn hHM).mp hN₁PH).1
  have hN₁H : N₁ ⊆ H := ((TransitiveModel.mem_powersetIn hHM).mp hN₁PH).2
  obtain ⟨hbM, hbFunc⟩ := (TransitiveModel.mem_funsIn hW3M hHM).mp hbB
  obtain ⟨hb₁M, hb₁Func⟩ := (TransitiveModel.mem_funsIn hW3M hHM).mp hb₁B
  obtain ⟨h, hhM, hhIso, hhMem⟩ := isoSubmodels_build_iso hW3M hN₁M hNStarM hN₁H hNStarH
    hb₁M hb₁Func hb₁Surj hb₁Ran hb₁DE hbM hbFunc hbSurj hbRan hbDE
  have hiN₁Mem : i ∈ N₁ := by
    rw [hN₁Eq, hNmapApp i hi2]; exact skolemHull_subset_base (hBaseSub i hi2) (ZFSet.mem_insert _ _)
  have hhi : apply h i = γStar := apply_eq_of_mem (isFunction_of_isFunc hhIso.1.1.1)
    ((hhMem i γStar).mpr ⟨hiN₁Mem, hγStarNS, ZFSet.pair (zfNat 0) ∅,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_insert _ _)), ZFSet.omega_zero⟩, hb₁0, hb0⟩)
  have hFix : ∀ x ∈ N₁, x ∈ NStar → apply h x = x := fun x hxN₁ hxNS => by
    obtain ⟨n, hnW, hnx⟩ := heCSurj x (ZFSet.mem_inter.mpr ⟨hxNS, ZFSet.mem_union.mpr (Or.inr
      (ZFSet.mem_sUnion.mpr ⟨N₁, mem_ran.mpr ⟨i, pair_mem_restrict.mpr ⟨hiN₁, hiStar⟩⟩, hxN₁⟩))⟩)
    exact apply_eq_of_mem (isFunction_of_isFunc hhIso.1.1.1)
      ((hhMem x x).mpr ⟨hxN₁, hxNS, ZFSet.pair (zfNat 2) n, hW3Pairs n hnW,
        hb₁2 n hnW x (hN₁H hxN₁) hnx, hb2 n hnW x (hNStarH hxNS) hnx⟩)
  have hInitEq : ∀ x, (x ∈ N₁ ∧ x ∈ i) ↔ (x ∈ NStar ∧ x ∈ γStar) := fun x =>
    ⟨fun ⟨hxN₁, hxi⟩ => by
        obtain ⟨n, hnW, hnx⟩ := hb₁Init x hxN₁ hxi
        have hxNS : x ∈ NStar := (ZFSet.pair_mem_prod.mp (heCFuncN.1 hnx)).2
        exact ⟨hxNS, hhi ▸ hFix x hxN₁ hxNS ▸ (hhIso.2 x hxN₁ i hiN₁Mem).mp hxi⟩,
      fun ⟨hxNS, hxStar⟩ => by
        obtain ⟨n, hnW, hnx⟩ :=
          heCSurj x (ZFSet.mem_inter.mpr ⟨hxNS, ZFSet.mem_union.mpr (Or.inl hxStar)⟩)
        have hxN₁ : x ∈ N₁ := hb₁Ran _ (hW3Pairs n hnW) x (hNStarH hxNS)
          (hb₁2 n hnW x (hNStarH hxNS) hnx)
        exact ⟨hxN₁, (hhIso.2 x hxN₁ i hiN₁Mem).mpr (by rw [hFix x hxN₁ hxNS, hhi]; exact hxStar)⟩⟩
  have hN₁Sub : ∀ x ∈ N₁, x ∈ aleph2In M → x ∈ γStar := fun x hxN₁ hx2 =>
    hγStarOrd.isTransitive _ (hγMemStar _ hδ₀SS)
      ((hγStep _ hδ₀S).2.1 i hiB N₁ hN₁PH hiN₁ x hxN₁ hx2)
  have hElOf : ∀ ξ (hξ : ξ ∈ aleph2In M), IsCountableElemSubmodel M (apply Nmap ξ) H ∧
      S₀ ⊆ apply Nmap ξ := fun ξ hξ => by
    rw [hNmapApp ξ hξ]
    exact ⟨⟨skolemHull_mem_general hHM hRM (TransitiveModel.insert_mem (hTrans h2M hξ) hS₀M),
        hNmapApp ξ hξ ▸ hNCnt ξ hξ, skolemHull_subset_ambient,
        fun φ ρ hρ => skolemHull_realize_iff hWO φ ρ hρ⟩,
      fun x hx => skolemHull_subset_base (hBaseSub ξ hξ) (ZFSet.mem_insert_of_mem _ hx)⟩
  exact ⟨i, hi2, γStar, hγStar2, hiStar, N₁, hN₁M, NStar, hNStarM, h, hhM,
    hN₁Eq ▸ (hElOf i hi2).1, (hElOf γStar hγStar2).1, hN₁Eq ▸ (hElOf i hi2).2,
    (hElOf γStar hγStar2).2, hiN₁Mem, hγStarNS, hhIso, hhi, hFix, hInitEq, hN₁Sub⟩

/-- Helper: an `∈`-isomorphism `h : N₁ ≅ N₂` between elementary submodels of `H(θ)^M` preserves
function application `apply f x` and domain/restriction on elements of `N₁`. -/
private theorem isMemIso_apply_and_restrict {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N₁ N₂ h : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hEl₁ : IsCountableElemSubmodel M N₁ (heredCardLtIn M θ))
    (hEl₂ : IsCountableElemSubmodel M N₂ (heredCardLtIn M θ))
    (hIso : IsMemIso N₁ N₂ h) :
    (∀ f ∈ N₁, ∀ x ∈ N₁, ∀ y ∈ N₁,
      ZFSet.pair x y ∈ f ↔ ZFSet.pair (apply h x) (apply h y) ∈ apply h f) ∧
    (∀ p ∈ N₁, ∀ γ ∈ N₁,
      restrict p γ ∈ N₁ → restrict (apply h p) (apply h γ) ∈ N₂ →
      apply h (restrict p γ) = restrict (apply h p) (apply h γ)) := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hHTransC : IsTransitiveClass { z | z ∈ heredCardLtIn M θ } :=
    fun _ _ ha hb => hHTrans _ ha hb
  have hAppMem : ∀ x ∈ N₁, apply h x ∈ N₂ := fun x hx => apply_mem_codomain hIso.1.1.1 hx
  have hPair : ∀ f ∈ N₁, ∀ x ∈ N₁, ∀ y ∈ N₁,
      ZFSet.pair x y ∈ f ↔ ZFSet.pair (apply h x) (apply h y) ∈ apply h f := by
    intro f hf x hx y hy
    obtain ⟨φP, _, hφP⟩ := PureDelta0.pair_mem 0 1 2
    let ρ : ℕ → ZFSet.{u} := fun | 0 => x | 1 => y | _ => f
    have hρ₁ : ∀ i, ρ i ∈ N₁ := fun | 0 => hx | 1 => hy | _ + 2 => hf
    have h1 := hEl₁.2.2.2 φP ρ hρ₁
    have h2 := hIso.realize_iff φP ρ hρ₁
    have h3 := hEl₂.2.2.2 φP (fun i => apply h (ρ i)) fun i => hAppMem _ (hρ₁ i)
    have hH1 := hφP { z | z ∈ heredCardLtIn M θ } hHTransC ρ fun i => hEl₁.2.2.1 (hρ₁ i)
    have hH2 := hφP { z | z ∈ heredCardLtIn M θ } hHTransC (fun i => apply h (ρ i))
      fun i => hEl₂.2.2.1 (hAppMem _ (hρ₁ i))
    exact hH1.symm.trans (h1.symm.trans (h2.trans (h3.trans hH2)))
  refine ⟨hPair, fun p hp γ hγ hR₁ hR₂ => ?_⟩
  obtain ⟨φR, _, hφR⟩ := (PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
    (PureDelta0.bex_pair 0 (PureDelta0.mem 1 5)))).and
    (PureDelta0.ball 1 ((PureDelta0.bex_pair 0 (PureDelta0.mem 1 5)).imp (PureDelta0.mem 0 1)))
  let ρ : ℕ → ZFSet.{u} := fun | 0 => restrict p γ | 1 => p | _ => γ
  have hρ₁ : ∀ i, ρ i ∈ N₁ := fun | 0 => hR₁ | 1 => hp | _ + 2 => hγ
  have hH1 : Realize { z | z ∈ heredCardLtIn M θ } φR ρ := by
    rw [hφR { z | z ∈ heredCardLtIn M θ } hHTransC ρ fun i => hEl₁.2.2.1 (hρ₁ i)]
    exact ⟨fun z hz => let ⟨hzp, a, ha, b, hE⟩ := mem_restrict.mp hz; ⟨hzp, a, b, hE, ha⟩,
      fun z hzp ⟨a, b, hE, ha⟩ => mem_restrict.mpr ⟨hzp, a, ha, b, hE⟩⟩
  have hH2 : Realize { z | z ∈ heredCardLtIn M θ } φR (fun i => apply h (ρ i)) :=
    (hEl₂.2.2.2 φR _ fun i => hAppMem _ (hρ₁ i)).mp
      ((hIso.realize_iff φR ρ hρ₁).mp ((hEl₁.2.2.2 φR ρ hρ₁).mpr hH1))
  rw [hφR { z | z ∈ heredCardLtIn M θ } hHTransC _ fun i => hEl₂.2.2.1 (hAppMem _ (hρ₁ i))] at hH2
  ext z; rw [mem_restrict]
  exact ⟨fun hz => let ⟨hzp, a, b, hE, ha⟩ := hH2.1 z hz; ⟨hzp, a, ha, b, hE⟩,
    fun ⟨hzp, a, ha, b, hE⟩ => hH2.2 z hzp ⟨a, b, hE, ha⟩⟩

/-- Helper: if `x ∈ N ≺ H(θ)` (`x ∈ M`) has countable domain in `M`, then `dom x ⊆ N`. -/
private theorem elemSubmodel_dom_subset {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N x : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hEl : IsCountableElemSubmodel M N (heredCardLtIn M θ))
    (hxN : x ∈ N) (hxM : x ∈ M) (hDomCnt : IsCountableIn M (dom x)) :
    dom x ⊆ N := by
  have hHTransC : IsTransitiveClass { z | z ∈ heredCardLtIn M θ } :=
    fun _ _ ha hb => heredCardLtIn_isTransitive hθM hθReg.1 _ ha hb
  have hDomH : dom x ∈ heredCardLtIn M θ := subset_mem_heredCardLtIn_of_mem hθM hθReg.1
    (dom_mem hxM) (sUnion_mem_heredCardLtIn hθM hθReg hWθ
      (sUnion_mem_heredCardLtIn hθM hθReg hWθ (hEl.2.2.1 hxN))) fun d hd => by
      obtain ⟨v, hdv⟩ := mem_dom.mp hd
      exact ZFSet.mem_sUnion.mpr ⟨{d}, ZFSet.mem_sUnion.mpr ⟨ZFSet.pair d v, hdv,
        ZFSet.mem_pair.mpr (Or.inl rfl)⟩, ZFSet.mem_singleton.mpr rfl⟩
  obtain ⟨φD, _, hφD⟩ := (PureDelta0.ball 0 (PureDelta0.mem_dom 0 2)).and
    (PureDelta0.ball_dom 1 (PureDelta0.mem 0 1))
  have hDomN : dom x ∈ N := elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φD) (ρ := fun _ => x)
    (fun _ => hxN) hDomH fun X hXH => by
    rw [hφD { z | z ∈ heredCardLtIn M θ } hHTransC _
      fun k => by cases k <;> [exact hXH; exact hEl.2.2.1 hxN]]
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z => ⟨h1 z, h2 z⟩,
      fun hEq => hEq ▸ ⟨fun _ hz => hz, fun _ hz => hz⟩⟩
  exact fun _ hδ => elemSubmodel_countable_subset hθM hθReg hWθ hEl.2.2 hDomN hDomCnt hδ

/-- Helper: if `x, δ ∈ N ≺ H(θ)`, then `restrict x δ ∈ N`. -/
private theorem elemSubmodel_restrict_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N x δ : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hEl : IsCountableElemSubmodel M N (heredCardLtIn M θ))
    (hxN : x ∈ N) (hδN : δ ∈ N) (hxM : x ∈ M) (hδM : δ ∈ M) :
    restrict x δ ∈ N := by
  have hHTransC : IsTransitiveClass { z | z ∈ heredCardLtIn M θ } :=
    fun _ _ ha hb => heredCardLtIn_isTransitive hθM hθReg.1 _ ha hb
  have hRH : restrict x δ ∈ heredCardLtIn M θ := subset_mem_heredCardLtIn_of_mem
    hθM hθReg.1 (restrict_mem hxM hδM) (hEl.2.2.1 hxN) fun _ hz => (mem_restrict.mp hz).1
  obtain ⟨φR, _, hφR⟩ := (PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
    (PureDelta0.bex_pair 0 (PureDelta0.mem 1 5)))).and
    (PureDelta0.ball 1 ((PureDelta0.bex_pair 0 (PureDelta0.mem 1 5)).imp (PureDelta0.mem 0 1)))
  refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φR) (ρ := fun | 0 => x | _ => δ)
    (fun k => by cases k <;> [exact hxN; exact hδN]) hRH fun X hXH => ?_
  rw [hφR { z | z ∈ heredCardLtIn M θ } hHTransC _ fun k => by
    cases k with
    | zero => exact hXH
    | succ m => cases m <;> [exact hEl.2.2.1 hxN; exact hEl.2.2.1 hδN]]
  simp only [envCons_zero, envCons_succ]
  exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z => by
      rw [mem_restrict]
      exact ⟨fun hz => let ⟨hzp, a', b', hE, ha'⟩ := h1 z hz; ⟨hzp, a', ha', b', hE⟩,
        fun ⟨hzp, a', ha', b', hE⟩ => h2 z hzp ⟨a', b', hE, ha'⟩⟩,
    fun hEq => hEq ▸ ⟨fun z hz => let ⟨hzp, a', ha', b', hE⟩ := mem_restrict.mp hz
      ⟨hzp, a', b', hE, ha'⟩, fun z hzp ⟨a', b', hE, ha'⟩ =>
        mem_restrict.mpr ⟨hzp, a', ha', b', hE⟩⟩⟩

/-- Helper for `csIter_pic_iso_step`: for `a ∈ N₁ ∩ P_γ` (`γ ∈ N₁ ∩ i`), `apply h a ∈ P_γ` has
the same domain as `a` and commutes with coordinate application and restriction. -/
private theorem csIter_pic_dom_and_app {M : CTM.{u}} (spec : CSIterSpec M (aleph2In M.carrier))
    {θ N₁ N₂ h i j γ a : ZFSet.{u}} (hθM : θ ∈ M.carrier)
    (hθReg : IsRegularCardinalIn M.carrier θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hPow2H : TransitiveModel.powersetIn M.carrier (csIterP M spec (aleph2In M.carrier)) ∈
      heredCardLtIn M.carrier θ)
    (hEl₁ : IsCountableElemSubmodel M.carrier N₁ (heredCardLtIn M.carrier θ))
    (hEl₂ : IsCountableElemSubmodel M.carrier N₂ (heredCardLtIn M.carrier θ))
    (hIso : IsMemIso N₁ N₂ h) (hFix : ∀ x ∈ N₁, x ∈ N₂ → apply h x = x)
    (hInitEq : ∀ x, (x ∈ N₁ ∧ x ∈ i) ↔ (x ∈ N₂ ∧ x ∈ j))
    (hP2N₁ : csIterP M spec (aleph2In M.carrier) ∈ N₁)
    (hLe2N₁ : csIterLe M spec (aleph2In M.carrier) ∈ N₁)
    (hP2N₂ : csIterP M spec (aleph2In M.carrier) ∈ N₂)
    (hLe2N₂ : csIterLe M spec (aleph2In M.carrier) ∈ N₂)
    (hi2 : i ∈ aleph2In M.carrier) (hj2 : j ∈ aleph2In M.carrier) (hij : i ∈ j)
    (hγN₁ : γ ∈ N₁) (hγi : γ ∈ i) (haN₁ : a ∈ N₁)
    (haP : a ∈ (csIterPoset M spec (ZFSet.mem_insert_of_mem _
      (isOrdinal_aleph2In.isTransitive _ hi2 hγi))).P) :
    let hγ2 := isOrdinal_aleph2In.isTransitive _ hi2 hγi
    let Pγ := csIterPoset M spec (ZFSet.mem_insert_of_mem _ hγ2)
    apply h a ∈ Pγ.P ∧ dom (apply h a) = dom a ∧
    (∀ δ ∈ dom a, δ ∈ N₁ ∧ δ ∈ γ ∧ apply a δ ∈ N₁ ∧
      apply (apply h a) δ = apply h (apply a δ) ∧
      restrict a δ ∈ N₁ ∧ apply h (restrict a δ) = restrict (apply h a) δ) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have h2In : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  have hAppMem : ∀ x ∈ N₁, apply h x ∈ N₂ := fun x hx => apply_mem_codomain hIso.1.1.1 hx
  obtain ⟨hIsoPair, hIsoRestr⟩ := isMemIso_apply_and_restrict hθM hθReg hEl₁ hEl₂ hIso
  have hγ2 := isOrdinal_aleph2In.isTransitive _ hi2 hγi
  have hγIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hγ2
  have hγN₂ : γ ∈ N₂ := ((hInitEq γ).mp ⟨hγN₁, hγi⟩).1
  obtain ⟨hPγN₁, _, _⟩ := csIter_reflect_stage spec hθM hθReg h2In hPow2H hEl₁ hP2N₁ hLe2N₁
    hγIn (isOrdinal_aleph2In.isTransitive _ hγ2) hγN₁
  obtain ⟨hPγN₂, _, _⟩ := csIter_reflect_stage spec hθM hθReg h2In hPow2H hEl₂ hP2N₂ hLe2N₂
    hγIn (isOrdinal_aleph2In.isTransitive _ hγ2) hγN₂
  have hPγFix : apply h (csIterP M spec γ) = csIterP M spec γ := hFix _ hPγN₁ hPγN₂
  have hhaP : apply h a ∈ (csIterPoset M spec hγIn).P := by
    change apply h a ∈ csIterP M spec γ; rw [← hPγFix]; exact (hIso.2 a haN₁ _ hPγN₁).mp haP
  have haS := (mem_csIterP spec hγIn).mp haP
  have hhaS := (mem_csIterP spec hγIn).mp hhaP
  have hDomEq : dom (apply h a) = dom a := by
    ext δ; constructor
    · intro hδ
      have hδN₂ : δ ∈ N₂ :=
        elemSubmodel_dom_subset hθM hθReg hWθ hEl₂ (hAppMem a haN₁) hhaS.1 hhaS.2.2.2.1 hδ
      have hδγ : δ ∈ γ := hhaS.2.2.1 hδ
      have hδj : δ ∈ j := (isOrdinal_aleph2In.mem hj2).isTransitive _ hij
        ((isOrdinal_aleph2In.mem hi2).isTransitive _ hγi hδγ)
      have hδN₁ : δ ∈ N₁ := ((hInitEq δ).mpr ⟨hδN₂, hδj⟩).1
      have hδFix : apply h δ = δ := hFix δ hδN₁ hδN₂
      have hvN₂ : apply (apply h a) δ ∈ N₂ :=
        elemSubmodel_apply_mem hθM hθReg hEl₂.2.2 (hAppMem a haN₁) hδN₂ hhaS.2.1 hδ
      obtain ⟨v, hvN₁, hvEq⟩ := hIso.1.2.2 _ hvN₂
      have hhv : apply h v = apply (apply h a) δ :=
        apply_eq_of_mem (isFunction_of_isFunc hIso.1.1.1) hvEq
      have hIn : ZFSet.pair δ v ∈ a := (hIsoPair a haN₁ δ hδN₁ v hvN₁).mpr
        (by rw [hδFix, hhv]; exact pair_apply_mem hhaS.2.1 hδ)
      exact mem_dom.mpr ⟨v, hIn⟩
    · intro hδ
      have hδN₁ : δ ∈ N₁ :=
        elemSubmodel_dom_subset hθM hθReg hWθ hEl₁ haN₁ haS.1 haS.2.2.2.1 hδ
      have hδγ : δ ∈ γ := haS.2.2.1 hδ
      have hδN₂ : δ ∈ N₂ :=
        ((hInitEq δ).mp ⟨hδN₁, (isOrdinal_aleph2In.mem hi2).isTransitive _ hγi hδγ⟩).1
      have hvN₁ : apply a δ ∈ N₁ := elemSubmodel_apply_mem hθM hθReg hEl₁.2.2 haN₁ hδN₁ haS.2.1 hδ
      have hIn : ZFSet.pair (apply h δ) (apply h (apply a δ)) ∈ apply h a :=
        (hIsoPair a haN₁ δ hδN₁ _ hvN₁).mp (pair_apply_mem haS.2.1 hδ)
      rw [hFix δ hδN₁ hδN₂] at hIn
      exact mem_dom.mpr ⟨apply h (apply a δ), hIn⟩
  refine ⟨hhaP, hDomEq, fun δ hδ => ?_⟩
  have hδN₁ : δ ∈ N₁ := elemSubmodel_dom_subset hθM hθReg hWθ hEl₁ haN₁ haS.1 haS.2.2.2.1 hδ
  have hδγ : δ ∈ γ := haS.2.2.1 hδ
  have hδi : δ ∈ i := (isOrdinal_aleph2In.mem hi2).isTransitive _ hγi hδγ
  have hδM : δ ∈ M.carrier := hTrans h2M (isOrdinal_aleph2In.isTransitive _ hi2 hδi)
  have hδN₂ : δ ∈ N₂ := ((hInitEq δ).mp ⟨hδN₁, hδi⟩).1
  have hvN₁ : apply a δ ∈ N₁ := elemSubmodel_apply_mem hθM hθReg hEl₁.2.2 haN₁ hδN₁ haS.2.1 hδ
  have hIn : ZFSet.pair δ (apply h (apply a δ)) ∈ apply h a := by
    have := (hIsoPair a haN₁ δ hδN₁ _ hvN₁).mp (pair_apply_mem haS.2.1 hδ)
    rwa [hFix δ hδN₁ hδN₂] at this
  have hAppEq : apply (apply h a) δ = apply h (apply a δ) := apply_eq_of_mem hhaS.2.1 hIn
  have hR₁ : restrict a δ ∈ N₁ := elemSubmodel_restrict_mem hθM hθReg hEl₁ haN₁ hδN₁ haS.1 hδM
  have hR₂ : restrict (apply h a) δ ∈ N₂ :=
    elemSubmodel_restrict_mem hθM hθReg hEl₂ (hAppMem a haN₁) hδN₂ hhaS.1 hδM
  have hREq : apply h (restrict a δ) = restrict (apply h a) δ := by
    have := hIsoRestr a haN₁ δ hδN₁ hR₁ (by rw [hFix δ hδN₁ hδN₂]; exact hR₂)
    rwa [hFix δ hδN₁ hδN₂] at this
  exact ⟨hδN₁, hδγ, hvN₁, hAppEq, hR₁, hREq⟩

/-- **Inductive `ℵ₂`-p.i.c. Transfer Lemma (`csIter_pic_iso_step`)**:
along `γ ∈ N₁ ∩ i` (where `N₁ ∩ i = N₂ ∩ j` and `h : N₁ ≅ N₂` fixes `N₁ ∩ N₂` pointwise), if
`r ∈ P_i` is `(N₁, P_i)`-generic, then for every `γ ∈ N₁ ∩ i` and every `P_γ`-generic `K ∋ r|_γ`:
1. `a ∈ K ↔ apply h a ∈ K` for every `a ∈ N₁ ∩ P_γ`,
2. `r|_γ` is `(N₂, P_γ)`-generic, and
3. `val K (apply h τ) = val K τ` for every `P_γ`-name `τ ∈ N₁` with `val K τ ∈ (Q_γ.eval hK).P`. -/
private theorem csIter_pic_iso_step {M : CTM.{u}} (spec : CSIterSpec M (aleph2In M.carrier))
    (hIsoFixed : CSIterStageIsoFixed M spec)
    {θ N₁ N₂ h i j r : ZFSet.{u}} (hθM : θ ∈ M.carrier)
    (hθReg : IsRegularCardinalIn M.carrier θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hPow2H : TransitiveModel.powersetIn M.carrier (csIterP M spec (aleph2In M.carrier)) ∈
      heredCardLtIn M.carrier θ)
    (hEl₁ : IsCountableElemSubmodel M.carrier N₁ (heredCardLtIn M.carrier θ))
    (hEl₂ : IsCountableElemSubmodel M.carrier N₂ (heredCardLtIn M.carrier θ))
    (hIso : IsMemIso N₁ N₂ h) (hFix : ∀ x ∈ N₁, x ∈ N₂ → apply h x = x)
    (hInitEq : ∀ x, (x ∈ N₁ ∧ x ∈ i) ↔ (x ∈ N₂ ∧ x ∈ j))
    (hP2N₁ : csIterP M spec (aleph2In M.carrier) ∈ N₁)
    (hLe2N₁ : csIterLe M spec (aleph2In M.carrier) ∈ N₁)
    (hP2N₂ : csIterP M spec (aleph2In M.carrier) ∈ N₂)
    (hLe2N₂ : csIterLe M spec (aleph2In M.carrier) ∈ N₂)
    (hi2 : i ∈ aleph2In M.carrier) (hj2 : j ∈ aleph2In M.carrier) (hij : i ∈ j) (hiN₁ : i ∈ N₁)
    (hrGen : IsNGenericIn M.carrier (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hi2)) N₁ r) :
    ∀ {γ : ZFSet.{u}}, γ ∈ N₁ → (hγi : γ ∈ i) →
      let hγ2 := isOrdinal_aleph2In.isTransitive _ hi2 hγi
      let hγIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hγ2
      let Pγ := csIterPoset M spec hγIn
      IsNGenericIn M.carrier Pγ N₂ (restrict r γ) ∧
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric Pγ K), restrict r γ ∈ K →
        (∀ a ∈ N₁, a ∈ Pγ.P → (a ∈ K ↔ apply h a ∈ K)) ∧
        (∀ τ ∈ N₁, IsName Pγ.P τ → val K τ ∈ ((csIterStageQ M spec hγ2).eval hK).P →
          val K (apply h τ) = val K τ) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have h2In : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  have hiIn : i ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hi2
  have hHTransC : IsTransitiveClass { z | z ∈ heredCardLtIn M.carrier θ } :=
    fun _ _ ha hb => heredCardLtIn_isTransitive hθM hθReg.1 _ ha hb
  have hAppMem : ∀ x ∈ N₁, apply h x ∈ N₂ := fun x hx => apply_mem_codomain hIso.1.1.1 hx
  obtain ⟨hPiN₁, _, _⟩ := csIter_reflect_stage spec hθM hθReg h2In hPow2H hEl₁ hP2N₁ hLe2N₁
    hiIn (isOrdinal_aleph2In.isTransitive _ hi2) hiN₁
  intro γ
  induction hrk : γ.rank using WellFoundedLT.induction generalizing γ with
  | ind rk ih =>
    intro hγN₁ hγi
    have hγ2 := isOrdinal_aleph2In.isTransitive _ hi2 hγi
    have hγIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hγ2
    have hγSubi : γ ⊆ i := (isOrdinal_aleph2In.mem hi2).isTransitive γ hγi
    have hγN₂ : γ ∈ N₂ := ((hInitEq γ).mp ⟨hγN₁, hγi⟩).1
    obtain ⟨hPγN₁, hLeγN₁, hPowγH⟩ := csIter_reflect_stage spec hθM hθReg h2In hPow2H hEl₁ hP2N₁
      hLe2N₁ hγIn (isOrdinal_aleph2In.isTransitive _ hγ2) hγN₁
    obtain ⟨hPγN₂, hLeγN₂, _⟩ := csIter_reflect_stage spec hθM hθReg h2In hPow2H hEl₂ hP2N₂
      hLe2N₂ hγIn (isOrdinal_aleph2In.isTransitive _ hγ2) hγN₂
    have hPγFix : apply h (csIterP M spec γ) = csIterP M spec γ := hFix _ hPγN₁ hPγN₂
    have hLeγFix : apply h (csIterLe M spec γ) = csIterLe M spec γ := hFix _ hLeγN₁ hLeγN₂
    have hrγGen₁ : IsNGenericIn M.carrier (csIterPoset M spec hγIn) N₁ (restrict r γ) :=
      csIter_restrict_isNGeneric spec hθM hθReg hEl₁ hiIn hγIn hγSubi hPiN₁ hγN₁ hrGen.1 hrGen
    have hAgree : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (csIterPoset M spec hγIn) K),
        restrict r γ ∈ K → ∀ a ∈ N₁, a ∈ (csIterPoset M spec hγIn).P →
          (a ∈ K ↔ apply h a ∈ K) := by
      intro K hK hrγK a haN₁ haP
      obtain ⟨hhaP, hDomEq, hCoord⟩ := csIter_pic_dom_and_app spec hθM hθReg hWθ hPow2H hEl₁ hEl₂
        hIso hFix hInitEq hP2N₁ hLe2N₁ hP2N₂ hLe2N₂ hi2 hj2 hij hγN₁ hγi haN₁ haP
      constructor
      · intro haK
        obtain ⟨w, hwK, hwr, hwa⟩ := hK.directed hrγK haK
        have hwLeHa : (csIterPoset M spec hγIn).Le w (apply h a) := by
          refine (csIterPoset_le_iff spec hγIn).mpr ⟨hK.subset hwK, hhaP,
            hDomEq ▸ ((csIterPoset_le_iff spec hγIn).mp hwa).2.2.1, fun δ hδγ hδd => ?_⟩
          have hδda : δ ∈ dom a := hDomEq ▸ hδd
          obtain ⟨hδN₁, _, hvN₁, hAppEq, _, _⟩ := hCoord δ hδda
          have hδi : δ ∈ i := (isOrdinal_aleph2In.mem hi2).isTransitive _ hγi hδγ
          have hδ2 := isOrdinal_aleph2In.isTransitive _ hi2 hδi
          have hδIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hδ2
          let Pδ := csIterPoset M spec hδIn; let Qδ := csIterStageQ M spec hδ2
          have hδSubγ : δ ⊆ γ := (isOrdinal_aleph2In.mem hγ2).isTransitive δ hδγ
          have hwB := (((mem_csIterP spec hγIn).mp (hK.subset hwK)).2.2.2.2 δ hδγ
            (((csIterPoset_le_iff spec hγIn).mp hwa).2.2.1 hδda)).1
          have hhaB := (((mem_csIterP spec hγIn).mp hhaP).2.2.2.2 δ hδγ hδd).1
          have haB := (((mem_csIterP spec hγIn).mp haP).2.2.2.2 δ hδγ hδda).1
          refine (forcesMem_iff_forall_generic M Pδ
            (csIterP_restrict_mem spec (isOrdinal_aleph2In.mem hδ2) (hTrans aleph2In_mem hδ2)
              (hTrans aleph2In_mem hγ2) (hK.subset hwK))
            (opairName_mem Pδ.one_mem (hTrans Qδ.B_mem hwB) (hTrans Qδ.B_mem hhaB)) Qδ.Q_le_mem
            (isName_opairName Pδ.one_mem_P (Qδ.B_names _ hwB) (Qδ.B_names _ hhaB))
            Qδ.Q_le_name).mpr fun K' hK' hwδK' => ?_
          rw [val_opairName hK'.one_mem, ← Qδ.eval_le hK', hAppEq]
          have hrδK' : restrict r δ ∈ K' := by
            have hR : restrict (restrict r γ) δ = restrict r δ := restrict_restrict_of_subset hδSubγ
            exact hR ▸ hK'.upward hwδK' (csIterP_restrict_mem spec (isOrdinal_aleph2In.mem hδ2)
              (hTrans aleph2In_mem hδ2) (hTrans aleph2In_mem hγ2) hwr.mem_right)
              (csIter_le_restrict spec hδIn hγIn hwr)
          have haδK' : restrict a δ ∈ K' := hK'.upward hwδK'
            (csIterP_restrict_mem spec (isOrdinal_aleph2In.mem hδ2) (hTrans aleph2In_mem hδ2)
              (hTrans aleph2In_mem hγ2) haP) (csIter_le_restrict spec hδIn hγIn hwa)
          have haδQP : val K' (apply a δ) ∈ (Qδ.eval hK').P := by
            rw [Qδ.eval_P hK']
            exact (truth_mem hK' (hTrans Qδ.B_mem haB) Qδ.Q_P_mem (Qδ.B_names _ haB)
              Qδ.Q_P_name).mpr ⟨restrict a δ, haδK',
                (((mem_csIterP spec hγIn).mp haP).2.2.2.2 δ hδγ hδda).2⟩
          have hIHδ := (ih δ.rank (hrk ▸ ZFSet.rank_lt_of_mem hδγ) rfl hδN₁ hδi).2 K' hK' hrδK'
          rw [hIHδ.2 (apply a δ) hvN₁ (Qδ.B_names _ haB) haδQP]
          have hLeWa := ((csIterPoset_le_iff spec hγIn).mp hwa).2.2.2 δ hδγ hδda
          change ZFSet.pair _ _ ∈ (Qδ.eval hK').le
          rw [Qδ.eval_le hK', ← val_opairName hK'.one_mem]
          exact (truth_mem hK' (opairName_mem Pδ.one_mem (hTrans Qδ.B_mem hwB)
            (hTrans Qδ.B_mem haB)) Qδ.Q_le_mem (isName_opairName Pδ.one_mem_P (Qδ.B_names _ hwB)
            (Qδ.B_names _ haB)) Qδ.Q_le_name).mpr ⟨restrict w δ, hwδK', hLeWa⟩
        exact hK.upward hwK hhaP hwLeHa
      · intro hhaK
        obtain ⟨w, hwK, hwr, hwha⟩ := hK.directed hrγK hhaK
        have hwLeA : (csIterPoset M spec hγIn).Le w a := by
          refine (csIterPoset_le_iff spec hγIn).mpr ⟨hK.subset hwK, haP,
            hDomEq ▸ ((csIterPoset_le_iff spec hγIn).mp hwha).2.2.1, fun δ hδγ hδda => ?_⟩
          have hδd : δ ∈ dom (apply h a) := hDomEq.symm ▸ hδda
          obtain ⟨hδN₁, _, hvN₁, hAppEq, hR₁, hREq⟩ := hCoord δ hδda
          have hδi : δ ∈ i := (isOrdinal_aleph2In.mem hi2).isTransitive _ hγi hδγ
          have hδ2 := isOrdinal_aleph2In.isTransitive _ hi2 hδi
          have hδIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hδ2
          let Pδ := csIterPoset M spec hδIn; let Qδ := csIterStageQ M spec hδ2
          have hδSubγ : δ ⊆ γ := (isOrdinal_aleph2In.mem hγ2).isTransitive δ hδγ
          have hwB := (((mem_csIterP spec hγIn).mp (hK.subset hwK)).2.2.2.2 δ hδγ
            (((csIterPoset_le_iff spec hγIn).mp hwha).2.2.1 hδd)).1
          have haB := (((mem_csIterP spec hγIn).mp haP).2.2.2.2 δ hδγ hδda).1
          have hhaB := (((mem_csIterP spec hγIn).mp hhaP).2.2.2.2 δ hδγ hδd).1
          refine (forcesMem_iff_forall_generic M Pδ
            (csIterP_restrict_mem spec (isOrdinal_aleph2In.mem hδ2) (hTrans aleph2In_mem hδ2)
              (hTrans aleph2In_mem hγ2) (hK.subset hwK))
            (opairName_mem Pδ.one_mem (hTrans Qδ.B_mem hwB) (hTrans Qδ.B_mem haB)) Qδ.Q_le_mem
            (isName_opairName Pδ.one_mem_P (Qδ.B_names _ hwB) (Qδ.B_names _ haB))
            Qδ.Q_le_name).mpr fun K' hK' hwδK' => ?_
          rw [val_opairName hK'.one_mem, ← Qδ.eval_le hK']
          have hrδK' : restrict r δ ∈ K' := by
            have hR : restrict (restrict r γ) δ = restrict r δ := restrict_restrict_of_subset hδSubγ
            exact hR ▸ hK'.upward hwδK' (csIterP_restrict_mem spec (isOrdinal_aleph2In.mem hδ2)
              (hTrans aleph2In_mem hδ2) (hTrans aleph2In_mem hγ2) hwr.mem_right)
              (csIter_le_restrict spec hδIn hγIn hwr)
          have hhaδK' : restrict (apply h a) δ ∈ K' := hK'.upward hwδK'
            (csIterP_restrict_mem spec (isOrdinal_aleph2In.mem hδ2) (hTrans aleph2In_mem hδ2)
              (hTrans aleph2In_mem hγ2) hhaP) (csIter_le_restrict spec hδIn hγIn hwha)
          have hIHδ := (ih δ.rank (hrk ▸ ZFSet.rank_lt_of_mem hδγ) rfl hδN₁ hδi).2 K' hK' hrδK'
          have haδK' : restrict a δ ∈ K' := (hIHδ.1 (restrict a δ) hR₁
            (csIterP_restrict_mem spec (isOrdinal_aleph2In.mem hδ2) (hTrans aleph2In_mem hδ2)
              (hTrans aleph2In_mem hγ2) haP)).mpr (hREq.symm ▸ hhaδK')
          have haδQP : val K' (apply a δ) ∈ (Qδ.eval hK').P := by
            rw [Qδ.eval_P hK']
            exact (truth_mem hK' (hTrans Qδ.B_mem haB) Qδ.Q_P_mem (Qδ.B_names _ haB)
              Qδ.Q_P_name).mpr ⟨restrict a δ, haδK',
                (((mem_csIterP spec hγIn).mp haP).2.2.2.2 δ hδγ hδda).2⟩
          rw [← hIHδ.2 (apply a δ) hvN₁ (Qδ.B_names _ haB) haδQP, ← hAppEq]
          have hLeWha := ((csIterPoset_le_iff spec hγIn).mp hwha).2.2.2 δ hδγ hδd
          change ZFSet.pair _ _ ∈ (Qδ.eval hK').le
          rw [Qδ.eval_le hK', ← val_opairName hK'.one_mem]
          exact (truth_mem hK' (opairName_mem Pδ.one_mem (hTrans Qδ.B_mem hwB)
            (hTrans Qδ.B_mem hhaB)) Qδ.Q_le_mem (isName_opairName Pδ.one_mem_P (Qδ.B_names _ hwB)
            (Qδ.B_names _ hhaB)) Qδ.Q_le_name).mpr ⟨restrict w δ, hwδK', hLeWha⟩
        exact hK.upward hwK haP hwLeA
    -- Step 2: `restrict r γ` is `(N₂, P_γ)`-generic!
    have hrγGen₂ : IsNGenericIn M.carrier (csIterPoset M spec hγIn) N₂ (restrict r γ) := by
      refine ⟨hrγGen₁.1, fun D hDN₂ hDSub hDDense w hwr => ?_⟩
      obtain ⟨D', hD'N₁, hD'Eq⟩ := hIso.1.2.2 D hDN₂
      have hhD' : apply h D' = D := apply_eq_of_mem (isFunction_of_isFunc hIso.1.1.1) hD'Eq
      have hD'Dense : (csIterPoset M spec hγIn).IsDense D' ∧ D' ⊆ (csIterPoset M spec hγIn).P := by
        obtain ⟨φDn, _, hφDn⟩ := (PureDelta0.subset 0 1).and
          (PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 4)))
        let ρ : ℕ → ZFSet.{u} := fun | 0 => D' | 1 => csIterP M spec γ | _ => csIterLe M spec γ
        have hρ₁ : ∀ k, ρ k ∈ N₁ := fun | 0 => hD'N₁ | 1 => hPγN₁ | _ + 2 => hLeγN₁
        have hH2 : Realize { z | z ∈ heredCardLtIn M.carrier θ } φDn (fun k => apply h (ρ k)) := by
          rw [hφDn { z | z ∈ heredCardLtIn M.carrier θ } hHTransC _ fun k =>
            hEl₂.2.2.1 (hAppMem _ (hρ₁ k))]
          simp only [ρ, envCons_zero, envCons_succ, hhD', hPγFix, hLeγFix]
          exact ⟨hDSub, fun p hp => let ⟨d, hd, hdp⟩ := hDDense p hp; ⟨d, hd, hdp⟩⟩
        have hH1 : Realize { z | z ∈ heredCardLtIn M.carrier θ } φDn ρ :=
          (hEl₁.2.2.2 φDn ρ hρ₁).mp ((hIso.realize_iff φDn ρ hρ₁).mpr
            ((hEl₂.2.2.2 φDn _ fun k => hAppMem _ (hρ₁ k)).mpr hH2))
        rw [hφDn { z | z ∈ heredCardLtIn M.carrier θ } hHTransC ρ fun k => hEl₁.2.2.1 (hρ₁ k)]
          at hH1
        exact ⟨fun p hp => let ⟨d, hd, hdp⟩ := hH1.2 p hp; ⟨d, hd, hdp⟩, hH1.1⟩
      obtain ⟨a, haD'N₁, v₀, hv₀P, hv₀w, hv₀a⟩ := hrγGen₁.2 D' hD'N₁ hD'Dense.2 hD'Dense.1 w hwr
      obtain ⟨haD', haN₁⟩ := ZFSet.mem_inter.mp haD'N₁
      obtain ⟨K, hK, hv₀K⟩ := exists_generic M (csIterPoset M spec hγIn) hv₀P
      have hwK : w ∈ K := hK.upward hv₀K hwr.mem_left hv₀w
      have hrγK : restrict r γ ∈ K := hK.upward hwK hrγGen₁.1 hwr
      have haK : a ∈ K := hK.upward hv₀K (hD'Dense.2 haD') hv₀a
      have hhaK : apply h a ∈ K := (hAgree K hK hrγK a haN₁ (hD'Dense.2 haD')).mp haK
      have hhaD : apply h a ∈ D := hhD' ▸ (hIso.2 a haN₁ D' hD'N₁).mp haD'
      obtain ⟨v, hvK, hvw, hvha⟩ := hK.directed hwK hhaK
      exact ⟨apply h a, ZFSet.mem_inter.mpr ⟨hhaD, hAppMem a haN₁⟩, v, hK.subset hvK, hvw, hvha⟩
    -- Step 3: `CSIterStageIsoFixed` gives `val K (apply h τ) = val K τ`!
    refine ⟨hrγGen₂, fun K hK hrγK => ⟨hAgree K hK hrγK, fun τ hτN₁ hτName hτQP =>
      hIsoFixed γ hγ2 K hK θ N₁ N₂ h hθM hθReg hWθ hPowγH hEl₁ hEl₂ hIso hFix hPγN₁ hLeγN₁
        hPγFix hLeγFix ⟨restrict r γ, hrγK, hrγGen₁, hrγGen₂⟩
        (fun u huP huN₁ => hAgree K hK hrγK u huN₁ huP) τ hτN₁ hτName hτQP⟩⟩

/-- **Shelah's `ℵ₂`-Chain Condition Theorem for Countable-Support Iterations Under `CH`**:
if `CHIn M.carrier`, every iterand of `spec : CSIterSpec M (aleph2In M.carrier)` is forced to be
proper (`CSIterAllProper`), and satisfies `CSIterStageIsoFixed` (e.g. `laverPoset`, whose
conditions are subsets of `finSeqs ω`), then `csIterPoset M spec (mem_insert _ _)` satisfies the
**`ℵ₂`-chain condition** (`HasKappaCC M.carrier _ (aleph2In M.carrier)`)! -/
theorem csIter_hasAleph2CC_of_ch {M : CTM.{u}} (spec : CSIterSpec M (aleph2In M.carrier))
    (hCH : CHIn M.carrier) (hAllProp : CSIterAllProper M spec)
    (hIsoFixed : CSIterStageIsoFixed M spec) :
    HasKappaCC M.carrier (csIterPoset M spec (ZFSet.mem_insert _ _)) (aleph2In M.carrier) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have h2In : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P2 := csIterPoset M spec h2In
  intro A hAM hAAnti
  by_contra hNo
  obtain ⟨e, heM, heInj⟩ := hasInjectionIn_of_not_exists_lt_card h2M isCardinalIn_aleph2In hAM hNo
  -- Pick regular `θ ∈ M` with `ω ∈ θ` and `{P2.P, P2.le, 𝒫(P2.P), e, ω₂} ⊆ H(θ)^M`.
  let PowP2 := TransitiveModel.powersetIn M.carrier P2.P
  let Sbig : ZFSet.{u} := {P2.P, P2.le, PowP2, e, aleph2In M.carrier}
  have hSbigM : Sbig ∈ M.carrier := TransitiveModel.insert_mem P2.P_mem
    (TransitiveModel.insert_mem P2.le_mem (TransitiveModel.insert_mem
      (TransitiveModel.powersetIn_mem P2.P_mem) (TransitiveModel.upair_mem heM h2M)))
  obtain ⟨θ, hθM, hθReg, h1θ, hSbigH⟩ := exists_regular_uncountable_cardinal_with hSbigM
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive _ h1θ (mem_cardSuccIn_of_isOrdinal hW isOrdinal_omega)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hP2H : P2.P ∈ heredCardLtIn M.carrier θ := hHTrans _ hSbigH (ZFSet.mem_insert _ _)
  have hLe2H : P2.le ∈ heredCardLtIn M.carrier θ :=
    hHTrans _ hSbigH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  have hPow2H : PowP2 ∈ heredCardLtIn M.carrier θ :=
    hHTrans _ hSbigH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))
  have heH : e ∈ heredCardLtIn M.carrier θ := hHTrans _ hSbigH (ZFSet.mem_insert_of_mem _
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_pair.mpr (Or.inl rfl)))))
  have h2H : aleph2In M.carrier ∈ heredCardLtIn M.carrier θ := hHTrans _ hSbigH
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_pair.mpr (Or.inr rfl)))))
  let S₀ : ZFSet.{u} := {P2.P, P2.le, e, aleph2In M.carrier}
  have hS₀M : S₀ ∈ M.carrier := TransitiveModel.insert_mem P2.P_mem
    (TransitiveModel.insert_mem P2.le_mem (TransitiveModel.upair_mem heM h2M))
  have hS₀H : S₀ ⊆ heredCardLtIn M.carrier θ := fun x hx => by
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx1
    · exact hP2H
    · rcases ZFSet.mem_insert_iff.mp hx1 with rfl | hx2
      · exact hLe2H
      · rcases ZFSet.mem_pair.mp hx2 with rfl | rfl
        · exact heH
        · exact h2H
  have hS₀Cnt : IsCountableIn M.carrier S₀ := isCountableIn_insert P2.P_mem
    (TransitiveModel.insert_mem P2.le_mem (TransitiveModel.upair_mem heM h2M))
    (isCountableIn_insert P2.le_mem (TransitiveModel.upair_mem heM h2M)
      (isCountableIn_upair heM h2M))
  obtain ⟨i, hi2, j, hj2, hij, N₁, _, N₂, _, h, _, hEl₁, hEl₂, hS₀N₁, hS₀N₂, hiN₁, hjN₂,
    hIso, hhi, hFix, hInitEq, hN₁Sub⟩ := exists_isomorphic_submodels_of_ch hCH hθM
    hS₀M hS₀H hS₀Cnt ⟨P2.P, ZFSet.mem_insert _ _⟩ (fun _ hx => hHTrans _ h2H hx)
  have hP2N₁ : P2.P ∈ N₁ := hS₀N₁ (ZFSet.mem_insert _ _)
  have hLe2N₁ : P2.le ∈ N₁ := hS₀N₁ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  have heN₁ : e ∈ N₁ := hS₀N₁ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
    (ZFSet.mem_pair.mpr (Or.inl rfl))))
  have hP2N₂ : P2.P ∈ N₂ := hS₀N₂ (ZFSet.mem_insert _ _)
  have hLe2N₂ : P2.le ∈ N₂ := hS₀N₂ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  have heN₂ : e ∈ N₂ := hS₀N₂ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
    (ZFSet.mem_pair.mpr (Or.inl rfl))))
  -- `p₁ := apply e i ∈ N₁`, `p₂ := apply e j ∈ N₂`, `apply h p₁ = p₂`!
  let p₁ := apply e i; let p₂ := apply e j
  have hp₁A : p₁ ∈ A := apply_mem_codomain heInj.1 hi2
  have hp₂A : p₂ ∈ A := apply_mem_codomain heInj.1 hj2
  have hp₁P : p₁ ∈ P2.P := hAAnti.1 hp₁A; have hp₂P : p₂ ∈ P2.P := hAAnti.1 hp₂A
  have hp₁N₁ : p₁ ∈ N₁ := elemSubmodel_apply_mem hθM hθReg hEl₁.2.2 heN₁ hiN₁
    (isFunction_of_isFunc heInj.1) (dom_eq_of_isFunc heInj.1 ▸ hi2)
  have hp₂N₂ : p₂ ∈ N₂ := elemSubmodel_apply_mem hθM hθReg hEl₂.2.2 heN₂ hjN₂
    (isFunction_of_isFunc heInj.1) (dom_eq_of_isFunc heInj.1 ▸ hj2)
  obtain ⟨hIsoPair, _⟩ := isMemIso_apply_and_restrict hθM hθReg hEl₁ hEl₂ hIso
  have hhp₁ : apply h p₁ = p₂ := by
    have hIn : ZFSet.pair j (apply h p₁) ∈ e := by
      have := (hIsoPair e heN₁ i hiN₁ p₁ hp₁N₁).mp
        (pair_apply_mem (isFunction_of_isFunc heInj.1) (dom_eq_of_isFunc heInj.1 ▸ hi2))
      rwa [hhi, hFix e heN₁ heN₂] at this
    exact (isFunction_of_isFunc heInj.1).2 j (apply h p₁) p₂ hIn
      (pair_apply_mem (isFunction_of_isFunc heInj.1) (dom_eq_of_isFunc heInj.1 ▸ hj2))
  -- Pick `(N₁, P_i)`-generic `r ≤_i restrict p₁ i` using `csIter_isProper_of_shelahIH`!
  have hiIn : i ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hi2
  let Pi := csIterPoset M spec hiIn
  obtain ⟨hPiN₁, hLeiN₁, hPowiH⟩ := csIter_reflect_stage spec hθM hθReg h2In hPow2H hEl₁ hP2N₁
    hLe2N₁ hiIn (isOrdinal_aleph2In.isTransitive _ hi2) hiN₁
  have hPiProp : IsProperIn M.carrier Pi :=
    csIter_isProper_of_shelahIH spec hiIn (csIter_shelah_extension spec hAllProp hiIn)
  have hp₁iP : restrict p₁ i ∈ Pi.P := csIterP_restrict_mem spec (isOrdinal_aleph2In.mem hi2)
    (hTrans h2M hi2) h2M hp₁P
  have hp₁iN₁ : restrict p₁ i ∈ N₁ := elemSubmodel_restrict_mem hθM hθReg hEl₁ hp₁N₁ hiN₁
    ((mem_csIterP spec h2In).mp hp₁P).1 (hTrans h2M hi2)
  obtain ⟨r, _, hrLe₁, hrGen⟩ := hPiProp θ hθM hθReg h1θ hPowiH N₁ hEl₁ hPiN₁ hLeiN₁ _ hp₁iP hp₁iN₁
  have hPic := fun {γ : ZFSet.{u}} (hγN₁ : γ ∈ N₁) (hγi : γ ∈ i) =>
    csIter_pic_iso_step spec hIsoFixed hθM hθReg hWθ hPow2H hEl₁ hEl₂ hIso hFix hInitEq
      hP2N₁ hLe2N₁ hP2N₂ hLe2N₂ hi2 hj2 hij hiN₁ hrGen hγN₁ hγi
  -- Show `r ≤_i restrict p₂ i`!
  have hp₂iP : restrict p₂ i ∈ Pi.P := csIterP_restrict_mem spec (isOrdinal_aleph2In.mem hi2)
    (hTrans h2M hi2) h2M hp₂P
  have hDom2Sub1 : dom (restrict p₂ i) ⊆ dom (restrict p₁ i) := fun γ hγ => by
    obtain ⟨v, hv⟩ := mem_dom.mp hγ
    obtain ⟨hvp₂, x, hxi, y, hEq⟩ := mem_restrict.mp hv
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hp₂S := (mem_csIterP spec h2In).mp hp₂P
    have hγN₂ : γ ∈ N₂ :=
      elemSubmodel_dom_subset hθM hθReg hWθ hEl₂ hp₂N₂ hp₂S.1 hp₂S.2.2.2.1 (mem_dom.mpr ⟨v, hvp₂⟩)
    have hγN₁ : γ ∈ N₁ :=
      ((hInitEq γ).mpr ⟨hγN₂, (isOrdinal_aleph2In.mem hj2).isTransitive _ hij hxi⟩).1
    have hvN₂ : v ∈ N₂ := by
      have hvEq : v = apply p₂ γ := (apply_eq_of_mem hp₂S.2.1 hvp₂).symm
      rw [hvEq]
      exact elemSubmodel_apply_mem hθM hθReg hEl₂.2.2 hp₂N₂ hγN₂ hp₂S.2.1 (mem_dom.mpr ⟨v, hvp₂⟩)
    obtain ⟨u, huN₁, huEq⟩ := hIso.1.2.2 v hvN₂
    have hhu : apply h u = v := apply_eq_of_mem (isFunction_of_isFunc hIso.1.1.1) huEq
    have hIn : ZFSet.pair γ u ∈ p₁ := (hIsoPair p₁ hp₁N₁ γ hγN₁ u huN₁).mpr
      (by rw [hFix γ hγN₁ hγN₂, hhu, hhp₁]; exact hvp₂)
    exact mem_dom.mpr ⟨u, mem_restrict.mpr ⟨hIn, γ, hxi, u, rfl⟩⟩
  have hrLe₂ : Pi.Le r (restrict p₂ i) := by
    refine (csIterPoset_le_iff spec hiIn).mpr ⟨hrLe₁.mem_left, hp₂iP,
      fun γ hγ => ((csIterPoset_le_iff spec hiIn).mp hrLe₁).2.2.1 (hDom2Sub1 hγ),
      fun γ hγi hγd₂ => ?_⟩
    have hγd₁ : γ ∈ dom (restrict p₁ i) := hDom2Sub1 hγd₂
    have hγ2 := isOrdinal_aleph2In.isTransitive _ hi2 hγi
    have hγIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hγ2
    have hγSubi : γ ⊆ i := (isOrdinal_aleph2In.mem hi2).isTransitive γ hγi
    let Pγ := csIterPoset M spec hγIn; let Qγ := csIterStageQ M spec hγ2
    have hp₁S := (mem_csIterP spec h2In).mp hp₁P
    have hγN₁ : γ ∈ N₁ := elemSubmodel_dom_subset hθM hθReg hWθ hEl₁ hp₁N₁ hp₁S.1 hp₁S.2.2.2.1 (by
      obtain ⟨u, hu⟩ := mem_dom.mp hγd₁; exact mem_dom.mpr ⟨u, (mem_restrict.mp hu).1⟩)
    have hγN₂ : γ ∈ N₂ := ((hInitEq γ).mp ⟨hγN₁, hγi⟩).1
    have hrB := (((mem_csIterP spec hiIn).mp hrLe₁.mem_left).2.2.2.2 γ hγi
      (((csIterPoset_le_iff spec hiIn).mp hrLe₁).2.2.1 hγd₁)).1
    have hp₁B := (((mem_csIterP spec hiIn).mp hp₁iP).2.2.2.2 γ hγi hγd₁).1
    have hp₂B := (((mem_csIterP spec hiIn).mp hp₂iP).2.2.2.2 γ hγi hγd₂).1
    have hAppEq : apply (restrict p₂ i) γ = apply h (apply (restrict p₁ i) γ) := by
      have hp₁Pair :=
        (mem_restrict.mp (pair_apply_mem ((mem_csIterP spec hiIn).mp hp₁iP).2.1 hγd₁)).1
      have hvN₁ : apply (restrict p₁ i) γ ∈ N₁ := by
        have hEq : apply p₁ γ = apply (restrict p₁ i) γ :=
          apply_eq_of_mem ((mem_csIterP spec h2In).mp hp₁P).2.1 hp₁Pair
        rw [← hEq]
        exact elemSubmodel_apply_mem hθM hθReg hEl₁.2.2 hp₁N₁ hγN₁
          ((mem_csIterP spec h2In).mp hp₁P).2.1 (mem_dom.mpr ⟨_, hp₁Pair⟩)
      have hIn2 : ZFSet.pair γ (apply h (apply (restrict p₁ i) γ)) ∈ p₂ := by
        have := (hIsoPair p₁ hp₁N₁ γ hγN₁ _ hvN₁).mp hp₁Pair
        rwa [hFix γ hγN₁ hγN₂, hhp₁] at this
      exact apply_eq_of_mem ((mem_csIterP spec hiIn).mp hp₂iP).2.1
        (mem_restrict.mpr ⟨hIn2, γ, hγi, _, rfl⟩)
    have hv₁N₁ : apply (restrict p₁ i) γ ∈ N₁ := by
      have hp₁Pair :=
        (mem_restrict.mp (pair_apply_mem ((mem_csIterP spec hiIn).mp hp₁iP).2.1 hγd₁)).1
      have hEq : apply p₁ γ = apply (restrict p₁ i) γ :=
        apply_eq_of_mem ((mem_csIterP spec h2In).mp hp₁P).2.1 hp₁Pair
      rw [← hEq]
      exact elemSubmodel_apply_mem hθM hθReg hEl₁.2.2 hp₁N₁ hγN₁
        ((mem_csIterP spec h2In).mp hp₁P).2.1 (mem_dom.mpr ⟨_, hp₁Pair⟩)
    refine (forcesMem_iff_forall_generic M Pγ
      (csIterP_restrict_mem spec (isOrdinal_aleph2In.mem hγ2) (hTrans h2M hγ2) (hTrans h2M hi2)
        hrLe₁.mem_left)
      (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hrB) (hTrans Qγ.B_mem hp₂B)) Qγ.Q_le_mem
      (isName_opairName Pγ.one_mem_P (Qγ.B_names _ hrB) (Qγ.B_names _ hp₂B))
      Qγ.Q_le_name).mpr fun K hK hrγK => ?_
    rw [val_opairName hK.one_mem, ← Qγ.eval_le hK, hAppEq]
    have hp₁γK : restrict (restrict p₁ i) γ ∈ K := hK.upward hrγK
      (csIterP_restrict_mem spec (isOrdinal_aleph2In.mem hγ2) (hTrans h2M hγ2) (hTrans h2M hi2)
        hp₁iP) (csIter_le_restrict spec hγIn hiIn hrLe₁)
    have hp₁QP : val K (apply (restrict p₁ i) γ) ∈ (Qγ.eval hK).P := by
      rw [Qγ.eval_P hK]
      exact (truth_mem hK (hTrans Qγ.B_mem hp₁B) Qγ.Q_P_mem (Qγ.B_names _ hp₁B) Qγ.Q_P_name).mpr
        ⟨restrict (restrict p₁ i) γ, hp₁γK,
          (((mem_csIterP spec hiIn).mp hp₁iP).2.2.2.2 γ hγi hγd₁).2⟩
    rw [(hPic hγN₁ hγi).2 K hK hrγK |>.2 _ hv₁N₁ (Qγ.B_names _ hp₁B) hp₁QP]
    have hLe1 := ((csIterPoset_le_iff spec hiIn).mp hrLe₁).2.2.2 γ hγi hγd₁
    change ZFSet.pair _ _ ∈ (Qγ.eval hK).le
    rw [Qγ.eval_le hK, ← val_opairName hK.one_mem]
    exact (truth_mem hK (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hrB) (hTrans Qγ.B_mem hp₁B))
      Qγ.Q_le_mem (isName_opairName Pγ.one_mem_P (Qγ.B_names _ hrB) (Qγ.B_names _ hp₁B))
      Qγ.Q_le_name).mpr ⟨restrict r γ, hrγK, hLe1⟩
  -- `dom p₁` and `dom p₂` are disjoint above `i`!
  have hDisj : ∀ γ ∈ dom p₁, γ ∈ dom p₂ → γ ∈ i := fun γ hγ1 hγ2 => by
    have hp₁S := (mem_csIterP spec h2In).mp hp₁P
    have hp₂S := (mem_csIterP spec h2In).mp hp₂P
    have hγN₁ : γ ∈ N₁ := elemSubmodel_dom_subset hθM hθReg hWθ hEl₁ hp₁N₁ hp₁S.1 hp₁S.2.2.2.1 hγ1
    have hγN₂ : γ ∈ N₂ := elemSubmodel_dom_subset hθM hθReg hWθ hEl₂ hp₂N₂ hp₂S.1 hp₂S.2.2.2.1 hγ2
    have hγj : γ ∈ j := hN₁Sub γ hγN₁ (hp₁S.2.2.1 hγ1)
    exact ((hInitEq γ).mpr ⟨hγN₂, hγj⟩).2
  obtain ⟨u, huP, hu1, hu2⟩ :=
    csIter_disjoint_merge spec hiIn hp₁P hp₂P hrLe₁.mem_left hrLe₁ hrLe₂ hDisj
  have hpNe : p₁ ≠ p₂ := fun hEq => ZFSet.mem_irrefl j
    (by
      have hiEq : i = j := heInj.2 i hi2 j hj2 p₂ hp₂A
        (hEq ▸ pair_apply_mem (isFunction_of_isFunc heInj.1) (dom_eq_of_isFunc heInj.1 ▸ hi2))
        (pair_apply_mem (isFunction_of_isFunc heInj.1) (dom_eq_of_isFunc heInj.1 ▸ hj2))
      exact hiEq ▸ hij)
  exact hAAnti.2 p₁ hp₁A p₂ hp₂A hpNe ⟨u, huP, hu1, hu2⟩

end ChainConditions

end TopologyByExample.Forcing

