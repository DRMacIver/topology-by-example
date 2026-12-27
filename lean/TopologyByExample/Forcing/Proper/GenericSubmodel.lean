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
public import TopologyByExample.Forcing.Proper.HThetaTruth

/-!
# The extension of an elementary submodel

Let `θ` be a regular uncountable cardinal such that the power set of the poset lies in `H(θ)`. The
values of the names in a countable elementary submodel `N` of `H(θ)` form the set `N[G]`. If `G`
contains an `N`-generic condition, then `N[G]` is an elementary submodel of `H(θ)` of the extension.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section GenericHTheta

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

/-- Binary definability of `fun r σ => ForcesInHTheta poset θ φ r (envCons σ τs)`. -/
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

/-- If `q ∈ G` is `(N, poset)`-generic and `D ∈ N` (`D ⊆ poset.P`) is dense, then `G` meets `D ∩
N`. -/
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

/-- If `N ≺ H(θ)^M` is a countable elementary submodel with `poset.P, poset.le ∈ N`, `𝒫^M(poset.P)
∈ H(θ)^M`, and `q ∈ G` is `(N, poset)`-generic, then `N[G]` is a countable elementary submodel of
`H(θ)^{M[G]}`. -/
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

/-- If `q ∈ G` is `(N, poset)`-generic, `τ ∈ N` is a `poset`-name, and `A ∈ N` is a ground-model
set with `val G τ ∈ A`, then `val G τ ∈ N`. -/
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

end GenericHTheta

end TopologyByExample.Forcing
