/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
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
# Stages of an iteration in a submodel

Let the poset of a stage `α` and its order belong to a countable elementary submodel. Then `α`
belongs to the submodel, and so do the posets of the stages `β ≤ α` with index in the submodel and
their two-step iterations with the next iterand. This file also defines iterations of proper posets.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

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

/-- `insert γ γ ∈ insert κ κ` and `insert γ γ ∈ N` for `γ ∈ N ∩ κ`. -/
theorem csIter_reflect_succ_ord {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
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

/-- `twoStepP M P_γ Q_γ ∈ N` and `𝒫^M(twoStepP M P_γ Q_γ) ∈ H(θ)^M` for `γ ∈ N ∩ α`, where
`P_α, le_α ∈ N`. -/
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

/-- `twoStepP M P_γ Q_γ` and `twoStepLe M P_γ Q_γ` belong to `N` and
`𝒫^M(twoStepP M P_γ Q_γ) ∈ H(θ)^M` for every `γ ∈ N ∩ α`, where `P_α, le_α ∈ N`. -/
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

end ShelahPreservation

end TopologyByExample.Forcing
