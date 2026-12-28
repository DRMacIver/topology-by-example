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
public import TopologyByExample.Forcing.Proper.HThetaExtension

/-!
# The truth lemma for `H(θ)`

We define forcing for formulas over `H(θ)` of the extension by recursion on the formula. Let `θ` be
a regular uncountable cardinal such that the power set of the poset lies in `H(θ)`. Then this
relation is expressed by a formula over `H(θ)` of the ground model, and the truth lemma holds for
it.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section GenericHTheta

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
  -- `∃ S ∈ H(θ), σ ∈ S ∧ IsNameSet P S` where `IsNameSet P S` is `PureDelta0`.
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
    -- Restrict `S₀` to `S := S₀ ∩ insert σ (tc σ) ∈ H(θ)^M`.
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

/-- For every formula `φ : ZFFormula`, `ForcesInHTheta poset θ φ p ρ` is expressed by a
parameter-free formula over `H(θ)^M` (with `0 = poset.P, 1 = poset.le, 2 = p, i + 3 = ρ i`). -/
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

/-- `H(θ)^{M[G]} ⊨ φ(val G ∘ ρ)` iff `ForcesInHTheta poset θ φ p ρ` holds for some `p ∈ G`. -/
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

end GenericHTheta

end TopologyByExample.Forcing
