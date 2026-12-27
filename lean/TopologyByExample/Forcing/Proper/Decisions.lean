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
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Submodels.Elementary

/-!
# Deciding values inside a submodel

Let `N` be an elementary submodel of `H(θ)` which contains the poset and a name, where `θ > ω₁` is
regular and the power set of the poset lies in `H(θ)`. The set of conditions which decide a value of
the name lies in `N`, and values decided by conditions in `N` are witnessed in `N`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

section ForcingAbsolutenessHTheta

/-- If `N ≺ H(θ)^M` (`θ` regular, `ω₁^M ∈ θ`, `𝒫^M(poset.P) ∈ H(θ)^M`) contains `poset.P,
poset.le, poset.one, τ`, then `D_τ = {r ∈ poset.P | ∃ α ∈ ω₁^M, r ⊩* τ = check α}` belongs to `N`.
-/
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

/-- If `N ≺ H(θ)^M` contains `poset.P, poset.le, poset.one, p, τ` and `n ∈ ω`, then the set `D_n =
{r ∈ poset.P | (∃ β ∈ ω₁^M, r ⊩* (ň, β̌) ∈ τ) ∨ poset.Incompat r p}` belongs to `N`. -/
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
    have hFPM := definable3_forcesPairMem poset hτM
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

/-- If `a ∈ N` forces `(ň, β̌) ∈ τ` for some `β ∈ ω₁^M`, then there exists `β ∈ N ∩ ω₁^M` such
that `a` forces `(ň, β̌) ∈ τ`. -/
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

end TopologyByExample.Forcing
