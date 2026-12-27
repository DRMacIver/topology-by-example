/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Poset.CompleteEmbedding
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition

/-!
# Small sets in a generic extension

Let `θ` be a regular uncountable cardinal such that the set of conditions lies in `H(θ)`. Then `θ`
stays regular in the extension, and the sets of the extension which are hereditarily smaller than
`θ` are the values of names in `H(θ)` of the ground model.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section GenericHTheta

/-- If `θ` is a cardinal of `M` and `x ∈ H(θ)^M`, then `|x|^M < θ`. -/
theorem exists_mem_hasInjectionIn_of_mem_heredCardLtIn {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ x : ZFSet.{u}} (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ) (hx : x ∈ heredCardLtIn M θ) :
    ∃ κ ∈ θ, HasInjectionIn M x κ := by
  obtain ⟨hxM, κ, hκθ, htcInj⟩ := (mem_heredCardLtIn hθM hθCard).mp hx
  exact ⟨κ, hκθ, hasInjectionIn_trans hxM (tc_mem hxM) (TransitiveModel.trans hθM hκθ)
    (hasInjectionIn_of_subset hxM (subset_tc x)) htcInj⟩

/-- For any `f : a → b` in `M[G]` (forced by `p₀`), the set of possible values `{y ∈ b | ∃ p ≤ p₀,
p ⊩ (x̌, y̌) ∈ ḟ}` injects into `poset.P` in `M`. -/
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
  have hFPM := definable3_forcesPairMem poset hτM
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
  -- Pick the `e`-least `q ∈ P` witnessing `y ∈ S`; this injects `S ↪ poset.P`.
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

/-- If `poset.P ∈ H(θ)^M` (`θ` regular uncountable in `M`), `a ∈ M` has size `< θ`, `b ∈ M`, and
`f : a → b` in `M[G]`, then `ran f ⊆ T` for some `T ∈ M` with `T ⊆ b` and `|T|^M < θ`. -/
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
  have hFPM := definable3_forcesPairMem poset hτM
  -- Define `S(x) = { y ∈ b | ∃ q ≤ p₀, q ⊩ (x̌, y̌) ∈ τ }` and collect `ℱ = { S(x) | x ∈ a } ∈ M`.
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
  -- `|ℱ| ≤ |a| < θ`, and every `S(x) ∈ ℱ` has `|S(x)| ≤ |poset.P| < θ`.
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

/-- If `θ ∈ M` is a regular uncountable cardinal and `poset.P ∈ H(θ)^M`, then `θ` remains a
regular cardinal in `M[G]`. -/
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

/-- Every element of `tc (val G σ)` is `val G τ` for some `poset`-name `τ ∈ tc σ`. -/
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

/-- If `θ` is regular uncountable and `poset.P ∈ H(θ)^M`, then every `poset`-name `σ ∈ H(θ)^M`
evaluates to an element of `H(θ)^{M[G]}`. -/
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
  -- Build a surjection from `dom(val G E) ∩ {τ | val G τ ∈ tc(val G σ)}` onto `tc(val G σ)`.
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

/-- Every `x ∈ H(θ)^{M[G]}` has a `poset`-name `σ ∈ H(θ)^M` with `val G σ = x` (whenever `θ` is
regular uncountable and `poset.P ∈ H(θ)^M`). -/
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
    · -- Every `y ∈ x` has a `poset`-name in `H(θ)^M` by IH; pick the `e`-least one in `M[G]`.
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
      -- Compose `f := compFunc κ x H(θ)^M g pick : κ → H(θ)^M` in `M[G]`.
      let f := compFunc κ x (heredCardLtIn M.carrier θ) g pick
      have hfMG : f ∈ MG := compFunc_mem hκMG hxMG' hHMG hgMG hPickMG
      have hfFunc : ZFSet.IsFunc κ (heredCardLtIn M.carrier θ) f := isFunc_compFunc hgFunc hPickFunc
      -- Cover `ran f` by `T ∈ M` with `T ⊆ H(θ)^M` and `|T|^M < θ`.
      obtain ⟨T, hTM, hTSub, hTLt, hTcov⟩ := exists_covering_lt_of_mem_heredCardLtIn M poset
        hθM hθReg hWθ hPH hG hκM ⟨κ, hκθ, hasInjectionIn_refl hκM⟩ hHM hfMG hfFunc
      have hTH : T ∈ heredCardLtIn M.carrier θ :=
        mem_heredCardLtIn_of_subset hθM hθReg hWθ hTM hTSub hTLt
      -- Build `σ_x = { (σ, p) ∈ T × poset.P | IsName P σ ∧ ForcesMem poset p σ τ₀ } ∈ H(θ)^M`.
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

end GenericHTheta

end TopologyByExample.Forcing
