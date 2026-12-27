/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.RegularPowers
public import TopologyByExample.Forcing.Cardinals.SplittingTower
public import TopologyByExample.Forcing.Cardinals.UnderCH
public import TopologyByExample.Forcing.Cohen.SplittingNumber
public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.MartinAxiom.Definitions
public import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
public import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
public import TopologyByExample.Forcing.NSVTower.Amalgamation
public import TopologyByExample.Forcing.NSVTower.ChainCondition
public import TopologyByExample.Forcing.NSVTower.CohenTower
public import TopologyByExample.Forcing.NSVTower.Conditions
public import TopologyByExample.Forcing.NSVTower.Model
public import TopologyByExample.Forcing.NSVTower.Product
public import TopologyByExample.Forcing.NSVTower.Stabilise
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Preservation.CCCClubs
public import TopologyByExample.Forcing.Preservation.PowerSetNames

/-!
# A sequence of guesses from a generic set

For the poset of countable partial functions we define a sequence of guesses from the generic set,
and we decide a name on a bounded set of countable ordinals.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- In `Add(ω₁, κ)`, any condition `q₀` can be extended to decide `check β ∈ σ` for every `β ∈ α`
(for a given countable ordinal `α ∈ ω₁`). -/
theorem addOmega1_decide_below (M : CTM.{u}) {κ σ q₀ α : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hσM : σ ∈ M.carrier)
    (hq₀P : q₀ ∈ (addOmega1Poset M.carrier κ hκM).P) (hα1 : α ∈ aleph1In M.carrier) :
    let poset := addOmega1Poset M.carrier κ hκM
    ∃ q ∈ poset.P, poset.Le q q₀ ∧ ∀ β ∈ α,
      ForcesMem poset q (check poset.one β) σ ∨
      ∀ r ∈ poset.P, poset.Le r q → ¬ ForcesMem poset r (check poset.one β) σ := by
  let poset := addOmega1Poset M.carrier κ hκM
  have : TransitiveModel M.carrier := M.model
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hαM : α ∈ M.carrier := TransitiveModel.trans h1M hα1
  by_cases hαEmpty : α = ∅
  · subst hαEmpty
    exact ⟨q₀, hq₀P, poset.le_refl q₀ hq₀P, fun β hβ => (ZFSet.notMem_empty β hβ).elim⟩
  have hαCnt : IsCountableIn M.carrier α := hasInjectionIn_of_mem_cardSuccIn hW hα1
  have h0α : (∅ : ZFSet.{u}) ∈ α := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem ZFSet.omega_zero)
      (isOrdinal_aleph1In.mem hα1) with hlt | heq | hgt
    · exact hlt
    · exact (hαEmpty heq.symm).elim
    · exact (ZFSet.notMem_empty _ hgt).elim
  obtain ⟨e, heFuns, heRan⟩ :=
    exists_funsIn_ran_eq_of_isCountableIn hαM hαM (fun _ h => h) hαCnt h0α
  obtain ⟨heM, heFunc⟩ := (TransitiveModel.mem_funsIn hW hαM).mp heFuns
  have heSurj : ∀ β ∈ α, ∃ n ∈ ZFSet.omega, ZFSet.pair n β ∈ e := fun β hβ => by
    obtain ⟨n, hnβ⟩ := mem_ran.mp (heRan.symm ▸ hβ)
    exact ⟨n, (ZFSet.pair_mem_prod.mp (heFunc.1 hnβ)).1, hnβ⟩
  let Dec := ZFSet.sep (fun z => ∃ n ∈ ZFSet.omega, ∃ q ∈ poset.P, z = ZFSet.pair n q ∧
      (ForcesMem poset q (check poset.one (apply e n)) σ ∨
       ∀ r ∈ poset.P, poset.Le r q → ¬ ForcesMem poset r (check poset.one (apply e n)) σ))
    (ZFSet.prod ZFSet.omega poset.P)
  have hDecM : Dec ∈ M.carrier := by
    have hTrans := TransitiveModel.trans (M := M.carrier)
    have hNe := TransitiveModel.nonempty (M := M.carrier)
    have hFMDef := definable3_forcesMem poset
    have hChkDef := definable2_check poset.one_mem
    have hAppDef : Definable3 M.carrier (fun f x y => y = apply f x) := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∀ z ∈ ρ 2, ∃ y ∈ ran (ρ 0), ZFSet.pair (ρ 1) y ∈ ρ 0 ∧ z ∈ y) ∧
          (∀ y ∈ ran (ρ 0), ZFSet.pair (ρ 1) y ∈ ρ 0 → ∀ z ∈ y, z ∈ ρ 2)) :=
        (PureDelta0.ball 2 (PureDelta0.bex_ran 1
          ((PureDelta0.pair_mem 3 0 2).and (PureDelta0.mem 1 0)))).and
        (PureDelta0.ball_ran 0 ((PureDelta0.pair_mem 2 0 1).imp
          (PureDelta0.ball 0 (PureDelta0.mem 0 4))))
      exact (hRaw.toDefinable3 (M := M.carrier) [] (fun _ h => nomatch h)).of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ]; constructor
        · rintro ⟨h1, h2⟩; ext z; rw [apply, ZFSet.mem_sUnion]; constructor
          · intro hz; obtain ⟨y, hyr, hxy, hzy⟩ := h1 z hz
            exact ⟨y, ZFSet.mem_sep.mpr ⟨hyr, hxy⟩, hzy⟩
          · rintro ⟨y, hys, hzy⟩
            exact h2 y (ZFSet.mem_sep.mp hys).1 (ZFSet.mem_sep.mp hys).2 z hzy
        · intro heq; rw [heq]; refine ⟨fun z hz => ?_, fun y hyr hxy z hzy => ?_⟩
          · obtain ⟨y, hys, hzy⟩ := ZFSet.mem_sUnion.mp hz
            exact ⟨y, (ZFSet.mem_sep.mp hys).1, (ZFSet.mem_sep.mp hys).2, hzy⟩
          · exact ZFSet.mem_sUnion.mpr ⟨y, ZFSet.mem_sep.mpr ⟨hyr, hxy⟩, hzy⟩
    -- `∃ b ∈ α, b = apply e n ∧ ∃ c ∈ M, c = check 1 b ∧ (FM q c σ ∨ ∀ r ∈ P, r ≤ q → ¬ FM r c σ)`
    have hNeg : DefinablePred M.carrier (fun ρ =>
        ∀ r ∈ poset.P, poset.Le r (ρ 2) → ¬ ForcesMem poset r (ρ 0) σ) :=
      DefinablePred.ball_const hTrans poset.P_mem
        ((poset.delta0_le 0 3).toDefinable.imp
          ((hFMDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hσM).not)
    have hPos : DefinablePred M.carrier (fun ρ => ForcesMem poset (ρ 2) (ρ 0) σ) :=
      (hFMDef.reindex (fun | 0 => 3 | 1 => 1 | 2 => 0 | n => n)).spec hσM
    have hC : DefinablePred M.carrier (fun ρ =>
        ∃ c ∈ M.carrier, c = check poset.one (ρ 0) ∧
          (ForcesMem poset (ρ 1) c σ ∨ ∀ r ∈ poset.P, poset.Le r (ρ 1) →
            ¬ ForcesMem poset r c σ)) :=
      DefinablePred.ex ((hChkDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and (hPos.or hNeg))
    have hB : DefinablePred M.carrier (fun ρ =>
        ∃ b ∈ α, b = apply e (ρ 1) ∧
          ∃ c ∈ M.carrier, c = check poset.one b ∧
            (ForcesMem poset (ρ 0) c σ ∨ ∀ r ∈ poset.P, poset.Le r (ρ 0) →
              ¬ ForcesMem poset r c σ)) :=
      DefinablePred.bex_const hTrans hαM
        (((hAppDef.reindex (fun | 0 => 0 | 1 => 3 | 2 => 1 | n => n)).spec heM).and hC)
    have hD1 : Definable1 M.carrier (fun z =>
        ∃ n ∈ ZFSet.omega, ∃ q ∈ poset.P, z = ZFSet.pair n q ∧
          ∃ b ∈ α, b = apply e n ∧ ∃ c ∈ M.carrier, c = check poset.one b ∧
            (ForcesMem poset q c σ ∨ ∀ r ∈ poset.P, poset.Le r q → ¬ ForcesMem poset r c σ)) :=
      DefinablePred.bex_const hTrans hW
        (DefinablePred.bex_const hTrans poset.P_mem
          ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and hB))
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      refine exists_congr fun n => and_congr_right fun hn =>
        exists_congr fun q => and_congr_right fun _ => and_congr_right fun _ => ?_
      have hbα : apply e n ∈ α := apply_mem_codomain heFunc hn
      have hbM : apply e n ∈ M.carrier := hTrans hαM hbα
      constructor
      · rintro ⟨_, _, rfl, _, _, rfl, h⟩; exact h
      · intro h; exact ⟨apply e n, hbα, rfl, check poset.one (apply e n),
          check_mem poset.one_mem hbM, rfl, h⟩) (TransitiveModel.prod_mem hW poset.P_mem)
  -- Run `exists_omega_chain_of_step` on `poset.P` directly with `Step n q q' := q' ≤ q ∧ (n, q') ∈
  -- Dec`!
  have hStepDef : Definable3 M.carrier (fun n q q' => poset.Le q' q ∧ ZFSet.pair n q' ∈ Dec) :=
    ((poset.delta0_le 2 1).toDefinable.and
      (Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty hDecM 0
        2).toDefinable)
  have hStepEx : ∀ n ∈ ZFSet.omega, ∀ q ∈ poset.P,
      ∃ q' ∈ poset.P, poset.Le q' q ∧ ZFSet.pair n q' ∈ Dec := by
    intro n hnW q hqP
    by_cases hHit : ∃ r ∈ poset.P, poset.Le r q ∧ ForcesMem poset r (check poset.one (apply e n)) σ
    · obtain ⟨r, hrP, hrq, hrF⟩ := hHit
      exact ⟨r, hrP, hrq, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hrP⟩,
        n, hnW, r, hrP, rfl, Or.inl hrF⟩⟩
    · push Not at hHit
      exact ⟨q, hqP, poset.le_refl q hqP, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hqP⟩,
        n, hnW, q, hqP, rfl, Or.inr hHit⟩⟩
  obtain ⟨s, hsFuns, hs0, hsStepNat⟩ :=
    exists_omega_chain_of_step poset.P_mem hq₀P hStepDef hStepEx
  obtain ⟨hsM, hsFunc⟩ := (TransitiveModel.mem_funsIn hW poset.P_mem).mp hsFuns
  have hsStep : ∀ n ∈ ZFSet.omega,
      poset.Le (apply s (insert n n)) (apply s n) ∧ ZFSet.pair n (apply s (insert n n)) ∈ Dec := by
    intro n hn; obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn; exact hsStepNat k
  have hClosed := (isCountablyClosedIn_iff_isSigmaClosed poset).mp
    (addOmega1Poset_isCountablyClosed hκM)
  obtain ⟨q, hqP, hqLe⟩ := hClosed s hsM hsFunc (fun n => (hsStepNat n).1)
  refine ⟨q, hqP, hs0 ▸ hqLe 0, fun β hβ => ?_⟩
  obtain ⟨n, hnW, hnβ⟩ := heSurj β hβ
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
  have hβEq : apply e (zfNat k) = β := apply_eq_of_mem (isFunction_of_isFunc heFunc) hnβ
  have hDec := (hsStepNat k).2
  obtain ⟨_, _, _, _, _, hp, hOr⟩ := ZFSet.mem_sep.mp hDec
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  have hqS := hqLe (k + 1)
  rw [hβEq] at hOr
  rcases hOr with hPos | hNeg
  · exact Or.inl (hPos.mono hqS)
  · exact Or.inr fun r hrP hrq => hNeg r hrP (poset.le_trans hrq hqS)

/-- The sequence of guesses `D` belongs to `M[G]`. For `β ∈ α` we have `β ∈ D(α)` iff the union of
the generic filter has the value `1` at `(0, ψ(α, β))`. -/
theorem addOmega1_diamond_seq (M : CTM.{u}) {κ ψ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (h0κ : (∅ : ZFSet.{u}) ∈ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega1Poset M.carrier κ hκM) G)
    (hψM : ψ ∈ M.carrier)
    (hψInj : IsInjection (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
      (aleph1In M.carrier) ψ) :
    ∃ D ∈ (M.extend (addOmega1Poset M.carrier κ hκM) hG).carrier,
      ZFSet.IsFunc (@aleph1In (M.extend (addOmega1Poset M.carrier κ hκM) hG).carrier
        (M.extend (addOmega1Poset M.carrier κ hκM) hG).model)
      (@TransitiveModel.powersetIn (M.extend (addOmega1Poset M.carrier κ hκM) hG).carrier
        (M.extend (addOmega1Poset M.carrier κ hκM) hG).model
        (@aleph1In (M.extend (addOmega1Poset M.carrier κ hκM) hG).carrier
          (M.extend (addOmega1Poset M.carrier κ hκM) hG).model)) D ∧
      ∀ α ∈ aleph1In M.carrier, ∀ β,
        β ∈ apply D α ↔ β ∈ α ∧
          ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) (apply ψ (ZFSet.pair α β))) (zfNat.{u} 1) ∈
            ZFSet.sUnion (genericSet (addOmega1Poset M.carrier κ hκM) G) := by
  let poset := addOmega1Poset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hClosed : IsCountablyClosedIn M.carrier poset := addOmega1Poset_isCountablyClosed hκM
  have h1Eq : aleph1In MG = aleph1In M.carrier := countablyClosed_aleph1In_eq M poset hClosed hG
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have h1NatM : zfNat.{u} 1 ∈ M.carrier := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have hGSetM : genericSet poset G ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  let GUnion := ZFSet.sUnion (genericSet poset G)
  have hGUM : GUnion ∈ MG := TransitiveModel.sUnion_mem hGSetM
  let D := ZFSet.sep (fun z => ∃ α ∈ aleph1In MG,
      ∃ S ∈ TransitiveModel.powersetIn MG (aleph1In MG), z = ZFSet.pair α S ∧
        (∀ β ∈ S, β ∈ α ∧ ∃ ξ ∈ aleph1In MG, ZFSet.pair (ZFSet.pair α β) ξ ∈ ψ ∧
          ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) ξ) (zfNat.{u} 1) ∈ GUnion) ∧
        (∀ β ∈ α, (∃ ξ ∈ aleph1In MG, ZFSet.pair (ZFSet.pair α β) ξ ∈ ψ ∧
          ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) ξ) (zfNat.{u} 1) ∈ GUnion) → β ∈ S))
    (ZFSet.prod (aleph1In MG) (TransitiveModel.powersetIn MG (aleph1In MG)))
  have hDMG : D ∈ MG := by
    have h1MG : aleph1In MG ∈ MG := aleph1In_mem
    have hPow1MG : TransitiveModel.powersetIn MG (aleph1In MG) ∈ MG :=
      TransitiveModel.powersetIn_mem h1MG
    have hP11MG : ZFSet.prod (aleph1In MG) (aleph1In MG) ∈ MG := TransitiveModel.prod_mem h1MG h1MG
    have h0W1MG : ZFSet.prod κ (aleph1In MG) ∈ MG := TransitiveModel.prod_mem (hSub hκM) h1MG
    have hHit (αI βI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ ab ∈ ρ 3, ab = ZFSet.pair (ρ αI) (ρ βI) ∧ ZFSet.pair ab ξ ∈ ρ 4 ∧
          ∃ zξ ∈ ρ 5, zξ = ZFSet.pair (ρ 6) ξ ∧ ZFSet.pair zξ (ρ 7) ∈ ρ 8) :=
      PureDelta0.bex 1 (PureDelta0.bex 4 ((PureDelta0.isPair (αI + 2) (βI + 2) 0).and
        ((PureDelta0.pair_mem 0 1 6).and (PureDelta0.bex 7 ((PureDelta0.isPair 9 2 0).and
          (PureDelta0.pair_mem 0 10 11))))))
    -- Actually build with clean parameter list `[ω₁, 𝒫(ω₁), ω₁×ω₁, ψ, κ×ω₁, ∅, zfNat 1, GUnion]`.
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair α S ∧
          (∀ β ∈ S, β ∈ α ∧ ∃ ξ ∈ ρ 1, ∃ ab ∈ ρ 3, ab = ZFSet.pair α β ∧ ZFSet.pair ab ξ ∈ ρ 4 ∧
            ∃ zξ ∈ ρ 5, zξ = ZFSet.pair (ρ 6) ξ ∧ ZFSet.pair zξ (ρ 7) ∈ ρ 8) ∧
          (∀ β ∈ α, (∃ ξ ∈ ρ 1, ∃ ab ∈ ρ 3, ab = ZFSet.pair α β ∧ ZFSet.pair ab ξ ∈ ρ 4 ∧
            ∃ zξ ∈ ρ 5, zξ = ZFSet.pair (ρ 6) ξ ∧ ZFSet.pair zξ (ρ 7) ∈ ρ 8) → β ∈ S)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
          (PureDelta0.bex 4 (PureDelta0.bex 7 ((PureDelta0.isPair 4 2 0).and
            ((PureDelta0.pair_mem 0 1 9).and (PureDelta0.bex 10
              ((PureDelta0.isPair 12 2 0).and (PureDelta0.pair_mem 0 13 14))))))))).and
         (PureDelta0.ball 1 ((PureDelta0.bex 4 (PureDelta0.bex 7 ((PureDelta0.isPair 4 2 0).and
            ((PureDelta0.pair_mem 0 1 9).and (PureDelta0.bex 10
              ((PureDelta0.isPair 12 2 0).and (PureDelta0.pair_mem 0 13 14))))))).imp
          (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [aleph1In MG, TransitiveModel.powersetIn MG (aleph1In MG),
       ZFSet.prod (aleph1In MG) (aleph1In MG), ψ, ZFSet.prod κ (aleph1In MG),
       ∅, zfNat.{u} 1, GUnion] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact h1MG
        · exact hPow1MG
        · exact hP11MG
        · exact hSub hψM
        · exact h0W1MG
        · exact hSub h0M
        · exact hSub h1NatM
        · exact hGUM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun α => and_congr_right fun hα =>
        exists_congr fun S => and_congr_right fun _ => and_congr_right fun _ =>
        and_congr (forall_congr' fun β => imp_congr_right fun _ => and_congr_right fun hβα =>
          exists_congr fun ξ => and_congr_right fun hξ => ?_)
          (forall_congr' fun β => imp_congr_right fun hβα => imp_congr (exists_congr fun ξ =>
            and_congr_right fun hξ => ?_) Iff.rfl)
      · have hβ1 : β ∈ aleph1In MG := isOrdinal_aleph1In.isTransitive _ hα hβα
        exact ⟨fun ⟨_, _, hE, h1, _, _, hE2, h2⟩ => ⟨hE ▸ h1, hE2 ▸ h2⟩,
          fun ⟨h1, h2⟩ => ⟨ZFSet.pair α β, ZFSet.pair_mem_prod.mpr ⟨hα, hβ1⟩, rfl, h1,
            ZFSet.pair ∅ ξ, ZFSet.pair_mem_prod.mpr ⟨h0κ, hξ⟩, rfl, h2⟩⟩
      · have hβ1 : β ∈ aleph1In MG := isOrdinal_aleph1In.isTransitive _ hα hβα
        exact ⟨fun ⟨_, _, hE, h1, _, _, hE2, h2⟩ => ⟨hE ▸ h1, hE2 ▸ h2⟩,
          fun ⟨h1, h2⟩ => ⟨ZFSet.pair α β, ZFSet.pair_mem_prod.mpr ⟨hα, hβ1⟩, rfl, h1,
            ZFSet.pair ∅ ξ, ZFSet.pair_mem_prod.mpr ⟨h0κ, hξ⟩, rfl, h2⟩⟩)
      (TransitiveModel.prod_mem h1MG hPow1MG)
  have hDFunc : ZFSet.IsFunc (aleph1In MG) (TransitiveModel.powersetIn MG (aleph1In MG)) D := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    have hαM : α ∈ MG := TransitiveModel.trans (aleph1In_mem (M := MG)) hα
    let S := ZFSet.sep (fun β => ∃ ξ ∈ aleph1In MG, ZFSet.pair (ZFSet.pair α β) ξ ∈ ψ ∧
        ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) ξ) (zfNat.{u} 1) ∈ GUnion) α
    have hSMG : S ∈ MG := by
      have h1MG : aleph1In MG ∈ MG := aleph1In_mem
      have hP11MG := TransitiveModel.prod_mem h1MG h1MG
      have h0W1MG := TransitiveModel.prod_mem (hSub hκM) h1MG
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ ξ ∈ ρ 1, ∃ ab ∈ ρ 2, ab = ZFSet.pair (ρ 3) (ρ 0) ∧ ZFSet.pair ab ξ ∈ ρ 4 ∧
            ∃ zξ ∈ ρ 5, zξ = ZFSet.pair (ρ 6) ξ ∧ ZFSet.pair zξ (ρ 7) ∈ ρ 8) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 5 2 0).and
          ((PureDelta0.pair_mem 0 1 6).and (PureDelta0.bex 7 ((PureDelta0.isPair 9 2 0).and
            (PureDelta0.pair_mem 0 10 11))))))
      have hD1 := hRaw.toDefinable1 (M := MG)
        [aleph1In MG, ZFSet.prod (aleph1In MG) (aleph1In MG), α, ψ, ZFSet.prod κ (aleph1In MG),
         ∅, zfNat.{u} 1, GUnion] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
          · exact h1MG
          · exact hP11MG
          · exact hαM
          · exact hSub hψM
          · exact h0W1MG
          · exact hSub h0M
          · exact hSub h1NatM
          · exact hGUM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun ξ => and_congr_right fun hξ => ⟨fun ⟨_, _, hE, h1, _, _, hE2, h2⟩ =>
          ⟨hE ▸ h1, hE2 ▸ h2⟩, fun ⟨h1, h2⟩ => ?_⟩
        have hβ1 : ρ 0 ∈ aleph1In MG := by
          have := (ZFSet.pair_mem_prod.mp (hψInj.1.1 h1)).1
          exact h1Eq.symm ▸ (ZFSet.pair_mem_prod.mp this).2
        exact ⟨ZFSet.pair α (ρ 0), ZFSet.pair_mem_prod.mpr ⟨hα, hβ1⟩, rfl, h1,
          ZFSet.pair ∅ ξ, ZFSet.pair_mem_prod.mpr ⟨h0κ, hξ⟩, rfl, h2⟩) hαM
    have hSIn : S ∈ TransitiveModel.powersetIn MG (aleph1In MG) :=
      (TransitiveModel.mem_powersetIn (aleph1In_mem (M := MG))).mpr
        ⟨hSMG, fun β hβ => isOrdinal_aleph1In.isTransitive _ hα (ZFSet.mem_sep.mp hβ).1⟩
    refine ⟨S, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hSIn⟩, α, hα, S, hSIn, rfl,
      fun β hβ => ZFSet.mem_sep.mp hβ, fun β hβα hex => ZFSet.mem_sep.mpr ⟨hβα, hex⟩⟩,
      fun S' hS' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hS'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    ext β; rw [ZFSet.mem_sep]; exact ⟨h1 β, fun ⟨hβα, hex⟩ => h2 β hβα hex⟩
  have hDMem : ∀ α ∈ aleph1In M.carrier, ∀ β,
      β ∈ apply D α ↔ β ∈ α ∧
        ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) (apply ψ (ZFSet.pair α β)))
          (zfNat.{u} 1) ∈ GUnion := by
    intro α hα β
    have hPair := pair_apply_mem (isFunction_of_isFunc hDFunc)
      ((dom_eq_of_isFunc hDFunc).symm ▸ (h1Eq.symm ▸ hα))
    obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hPair
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    constructor
    · intro hβ
      obtain ⟨hβα, ξ, _, hψp, hGU⟩ := h1 β hβ
      have hξEq : ξ = apply ψ (ZFSet.pair α β) :=
        (apply_eq_of_mem (isFunction_of_isFunc hψInj.1) hψp).symm
      exact ⟨hβα, hξEq ▸ hGU⟩
    · rintro ⟨hβα, hGU⟩
      have hβ1 : β ∈ aleph1In M.carrier := isOrdinal_aleph1In.isTransitive _ hα hβα
      have hψp := pair_apply_mem (isFunction_of_isFunc hψInj.1)
        ((dom_eq_of_isFunc hψInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hα, hβ1⟩)
      have hξ1 : apply ψ (ZFSet.pair α β) ∈ aleph1In MG :=
        h1Eq.symm ▸ (ZFSet.pair_mem_prod.mp (hψInj.1.1 hψp)).2
      exact h2 β hβα ⟨apply ψ (ZFSet.pair α β), hξ1, hψp, hGU⟩
  exact ⟨D, hDMG, hDFunc, hDMem⟩

/-- A formula, with names as parameters, which holds in the extension iff the value of `τ` is a
closed unbounded subset of `ω₁`. -/
theorem addOmega1_diamond_club_formula (M : CTM.{u}) {κ τ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hτM : τ ∈ M.carrier)
    (hτName : IsName (addOmega1Poset M.carrier κ hκM).P τ) :
    let poset := addOmega1Poset M.carrier κ hκM
    ∃ φClub : ZFFormula, ∃ ρC : ℕ → ZFSet.{u},
      (∀ i, ρC i ∈ M.carrier) ∧ (∀ i, IsName poset.P (ρC i)) ∧
      ∀ H : Set ZFSet.{u}, IsGeneric poset H →
        (Realize (genericExtension M.carrier poset.P H) φClub (val H ∘ ρC) ↔
          val H τ ⊆ aleph1In M.carrier ∧
          (∀ α ∈ aleph1In M.carrier, ∃ β ∈ val H τ, α ∈ β) ∧
          (∀ α ∈ aleph1In M.carrier, α ≠ ∅ →
            (∀ β ∈ α, ∃ γ ∈ val H τ, β ∈ γ ∧ γ ∈ α) → α ∈ val H τ)) := by
  let poset := addOmega1Poset M.carrier κ hκM
  have : TransitiveModel M.carrier := M.model
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  let φClub : ZFFormula :=
    (ZFFormula.subset 1 0).and
    ((ZFFormula.ball 0 (ZFFormula.bex 2 (ZFFormula.mem 1 0))).and
     (ZFFormula.ball 0 ((ZFFormula.isEmpty 0).not.imp
       ((ZFFormula.ball 0 (ZFFormula.bex 3 ((ZFFormula.mem 1 0).and (ZFFormula.mem 0 2)))).imp
         (ZFFormula.mem 0 2)))))
  let ρC : ℕ → ZFSet.{u} := envCons (check poset.one (aleph1In M.carrier)) (envCons τ (fun _ => ∅))
  have hρCM : ∀ i, ρC i ∈ M.carrier := fun
    | 0 => check_mem poset.one_mem h1M | 1 => hτM | _ + 2 => h0M
  have hρCN : ∀ i, IsName poset.P (ρC i) := fun
    | 0 => isName_check poset.one_mem_P _ | 1 => hτName | _ + 2 => isName_empty poset.P
  have hRealC : ∀ H : Set ZFSet.{u}, IsGeneric poset H →
      (Realize (genericExtension M.carrier poset.P H) φClub (val H ∘ ρC) ↔
        val H τ ⊆ aleph1In M.carrier ∧
        (∀ α ∈ aleph1In M.carrier, ∃ β ∈ val H τ, α ∈ β) ∧
        (∀ α ∈ aleph1In M.carrier, α ≠ ∅ →
          (∀ β ∈ α, ∃ γ ∈ val H τ, β ∈ γ ∧ γ ∈ α) → α ∈ val H τ)) := by
    intro H hH
    have hTransH := isTransitiveClass_genericExtension M.model.trans poset.P H
    have hSubH : M.carrier ⊆ genericExtension M.carrier poset.P H :=
      subset_genericExtension poset hH.one_mem
    have hτH : val H τ ∈ genericExtension M.carrier poset.P H := ⟨τ, hτM, hτName, rfl⟩
    dsimp only [φClub]
    rw [realize_and, realize_and,
      ZFFormula.realize_subset hTransH (by simpa [ρC] using hτH),
      realize_ball_of_transitive hTransH (by simpa [ρC, val_check hH.one_mem] using hSubH h1M),
      realize_ball_of_transitive hTransH (by simpa [ρC, val_check hH.one_mem] using hSubH h1M)]
    simp only [Function.comp_apply, ρC, envCons_zero, envCons_succ, val_check hH.one_mem]
    refine and_congr Iff.rfl (and_congr (forall_congr' fun α => imp_congr_right fun _ => ?_)
      (forall_congr' fun α => imp_congr_right fun hα => ?_))
    · rw [realize_bex_of_transitive hTransH (by simpa using hτH)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, realize_mem]
    · rw [realize_imp, realize_not, realize_isEmpty hTransH (hTransH (hSubH h1M) hα),
        realize_imp, realize_mem, realize_ball_of_transitive hTransH (hTransH (hSubH h1M) hα)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply]
      refine imp_congr_right fun _ => imp_congr (forall_congr' fun β => imp_congr_right fun _ =>
        ?_) Iff.rfl
      rw [realize_bex_of_transitive hTransH (by simpa using hτH)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, realize_and, realize_mem]
  exact ⟨φClub, ρC, hρCM, hρCN, hRealC⟩

/-- The following set of conditions belongs to `M`: those `r` for which there is `α ∈ ω₁` such that
`r` forces `α` into the set named by `τ` and makes the guess at `α` equal to the part below `α` of
the set named by `σ`. -/
theorem addOmega1_diamond_dhit_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ ψ σ τ : ZFSet.{u}} (hκM : κ ∈ M) (h0κ : (∅ : ZFSet.{u}) ∈ κ) (hψM : ψ ∈ M) (hσM : σ ∈ M)
      (hτM : τ ∈ M)
    (hψInj : IsInjection (ZFSet.prod (aleph1In M) (aleph1In M)) (aleph1In M) ψ) :
    let poset := addOmega1Poset M κ hκM
    ZFSet.sep (fun r => ∃ α ∈ aleph1In M,
      ForcesMem poset r (check poset.one α) τ ∧
      ∀ β ∈ α,
        (ForcesMem poset r (check poset.one β) σ ∧
          ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) (apply ψ (ZFSet.pair α β))) (zfNat.{u} 1) ∈ r) ∨
        ((∀ u ∈ poset.P, poset.Le u r → ¬ ForcesMem poset u (check poset.one β) σ) ∧
          ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) (apply ψ (ZFSet.pair α β))) (∅ : ZFSet.{u}) ∈ r))
      poset.P ∈ M := by
  let poset := addOmega1Poset M κ hκM
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have h1NatM : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hFMDef := definable3_forcesMem poset
  have hChkDef := definable2_check poset.one_mem
  have hPairHit (v : ZFSet.{u}) (hvM : v ∈ M) :
      DefinablePred M (fun ρ =>
        -- 0=β, 1=α, 2=r
        ∃ ξ ∈ aleph1In M, ZFSet.pair (ZFSet.pair (ρ 1) (ρ 0)) ξ ∈ ψ ∧
          ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) ξ) v ∈ ρ 2) := by
    have hP11 := TransitiveModel.prod_mem h1M h1M
    have h0W1 := TransitiveModel.prod_mem hκM h1M
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 3, ∃ ab ∈ ρ 4, ab = ZFSet.pair (ρ 1) (ρ 0) ∧ ZFSet.pair ab ξ ∈ ρ 5 ∧
          ∃ zξ ∈ ρ 6, zξ = ZFSet.pair (ρ 7) ξ ∧ ZFSet.pair zξ (ρ 8) ∈ ρ 2) :=
      PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.isPair 3 2 0).and
        ((PureDelta0.pair_mem 0 1 7).and (PureDelta0.bex 8 ((PureDelta0.isPair 10 2 0).and
          (PureDelta0.pair_mem 0 11 5))))))
    have hD := hRaw.toDefinable3 (M := M)
      [aleph1In M, ZFSet.prod (aleph1In M) (aleph1In M),
       ψ, ZFSet.prod κ (aleph1In M), ∅, v] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact hP11
        · exact hψM
        · exact h0W1
        · exact h0M
        · exact hvM)
    exact hD.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun ξ => and_congr_right fun hξ => ⟨fun ⟨_, _, hE, h1, _, _, hE2, h2⟩ =>
        ⟨hE ▸ h1, hE2 ▸ h2⟩, fun ⟨h1, h2⟩ => ?_⟩
      have hab := (ZFSet.pair_mem_prod.mp (hψInj.1.1 h1)).1
      exact ⟨ZFSet.pair (ρ 1) (ρ 0), hab, rfl, h1, ZFSet.pair ∅ ξ,
        ZFSet.pair_mem_prod.mpr ⟨h0κ, hξ⟩, rfl, h2⟩
  have hBPos : DefinablePred M (fun ρ =>
      (∃ c ∈ M, c = check poset.one (ρ 0) ∧ ForcesMem poset (ρ 2) c σ) ∧
      ∃ ξ ∈ aleph1In M, ZFSet.pair (ZFSet.pair (ρ 1) (ρ 0)) ξ ∈ ψ ∧
        ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) ξ) (zfNat.{u} 1) ∈ ρ 2) :=
    (DefinablePred.ex ((hChkDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
      ((hFMDef.reindex (fun | 0 => 4 | 1 => 1 | 2 => 0 | n => n)).spec hσM))).and
      (hPairHit (zfNat 1) h1NatM)
  have hBNeg : DefinablePred M (fun ρ =>
      (∃ c ∈ M, c = check poset.one (ρ 0) ∧
        ∀ u ∈ poset.P, poset.Le u (ρ 2) → ¬ ForcesMem poset u c σ) ∧
      ∃ ξ ∈ aleph1In M, ZFSet.pair (ZFSet.pair (ρ 1) (ρ 0)) ξ ∈ ψ ∧
        ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) ξ) (∅ : ZFSet.{u}) ∈ ρ 2) :=
    (DefinablePred.ex ((hChkDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
      (DefinablePred.ball_const hTrans poset.P_mem
        ((poset.delta0_le 0 4).toDefinable.imp
          ((hFMDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hσM).not)))).and
      (hPairHit ∅ h0M)
  have hTau : DefinablePred M (fun ρ =>
      ∃ c ∈ M, c = check poset.one (ρ 0) ∧ ForcesMem poset (ρ 1) c τ) :=
    DefinablePred.ex ((hChkDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
      ((hFMDef.reindex (fun | 0 => 3 | 1 => 1 | 2 => 0 | n => n)).spec hτM))
  have hD1 : Definable1 M (fun r =>
      ∃ α ∈ aleph1In M,
        (∃ c ∈ M, c = check poset.one α ∧ ForcesMem poset r c τ) ∧
        ∀ β ∈ α,
          ((∃ c ∈ M, c = check poset.one β ∧ ForcesMem poset r c σ) ∧
            ∃ ξ ∈ aleph1In M, ZFSet.pair (ZFSet.pair α β) ξ ∈ ψ ∧
              ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) ξ) (zfNat.{u} 1) ∈ r) ∨
          ((∃ c ∈ M, c = check poset.one β ∧
            ∀ u ∈ poset.P, poset.Le u r → ¬ ForcesMem poset u c σ) ∧
            ∃ ξ ∈ aleph1In M, ZFSet.pair (ZFSet.pair α β) ξ ∈ ψ ∧
              ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) ξ) (∅ : ZFSet.{u}) ∈ r)) :=
    DefinablePred.bex_const hTrans h1M (hTau.and (DefinablePred.ball hTrans 0 (hBPos.or hBNeg)))
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    refine exists_congr fun α => and_congr_right fun hα => and_congr
      ⟨fun ⟨_, _, hE, hF⟩ => hE ▸ hF, fun hF =>
        ⟨check poset.one α, check_mem poset.one_mem (hTrans h1M hα), rfl, hF⟩⟩
      (forall_congr' fun β => imp_congr_right fun hβα => ?_)
    have hβ1 : β ∈ aleph1In M := isOrdinal_aleph1In.isTransitive _ hα hβα
    have hβM : β ∈ M := hTrans h1M hβ1
    have hψp := pair_apply_mem (isFunction_of_isFunc hψInj.1)
      ((dom_eq_of_isFunc hψInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hα, hβ1⟩)
    have hξ1 := (ZFSet.pair_mem_prod.mp (hψInj.1.1 hψp)).2
    refine or_congr (and_congr
      ⟨fun ⟨_, _, hE, hF⟩ => hE ▸ hF, fun hF => ⟨check poset.one β, check_mem poset.one_mem hβM,
        rfl, hF⟩⟩
      ⟨fun ⟨ξ, _, h1, h2⟩ => (apply_eq_of_mem (isFunction_of_isFunc hψInj.1) h1) ▸ h2,
       fun h2 => ⟨apply ψ (ZFSet.pair α β), hξ1, hψp, h2⟩⟩)
      (and_congr
        ⟨fun ⟨_, _, hE, hF⟩ => hE ▸ hF, fun hF => ⟨check poset.one β, check_mem poset.one_mem hβM,
          rfl, hF⟩⟩
        ⟨fun ⟨ξ, _, h1, h2⟩ => (apply_eq_of_mem (isFunction_of_isFunc hψInj.1) h1) ▸ h2,
         fun h2 => ⟨apply ψ (ZFSet.pair α β), hξ1, hψp, h2⟩⟩)) poset.P_mem

/-- For every condition `q` there is a countable ordinal above all `α''` such that
`(0, ψ(α'', β''))` is in the domain of `q` for some `β''`. -/
theorem addOmega1_diamond_dom_bound {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ ψ q : ZFSet.{u}} (hκM : κ ∈ M) (h0κ : (∅ : ZFSet.{u}) ∈ κ)
    (hψM : ψ ∈ M) (hψInj : IsInjection (ZFSet.prod (aleph1In M) (aleph1In M)) (aleph1In M) ψ)
    (hqP : q ∈ (addOmega1Poset M κ hκM).P) :
    ∃ μ ∈ aleph1In M, ∀ α'' ∈ aleph1In M, ∀ β'' ∈ aleph1In M,
      ZFSet.pair (∅ : ZFSet.{u}) (apply ψ (ZFSet.pair α'' β'')) ∈ dom q → α'' ∈ μ := by
  let poset := addOmega1Poset M κ hκM
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hqM : q ∈ M := TransitiveModel.trans poset.P_mem hqP
  have hqCnt : IsCountableIn M (dom q) := ((mem_addOmega1Poset_P hκM).mp hqP).2.2.2
  let U := ZFSet.sep (fun α'' => ∃ β'' ∈ aleph1In M,
      ∃ ξ ∈ aleph1In M, ZFSet.pair (ZFSet.pair α'' β'') ξ ∈ ψ ∧
        ZFSet.pair (∅ : ZFSet.{u}) ξ ∈ dom q) (aleph1In M)
  have hUM : U ∈ M := by
    have hP11 := TransitiveModel.prod_mem h1M h1M
    have h0W1 := TransitiveModel.prod_mem hκM h1M
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ β'' ∈ ρ 1, ∃ ξ ∈ ρ 1, ∃ ab ∈ ρ 2, ab = ZFSet.pair (ρ 0) β'' ∧
          ZFSet.pair ab ξ ∈ ρ 3 ∧ ∃ zξ ∈ ρ 4, zξ = ZFSet.pair (ρ 5) ξ ∧ zξ ∈ ρ 6) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 4
        ((PureDelta0.isPair 3 2 0).and ((PureDelta0.pair_mem 0 1 6).and
          (PureDelta0.bex 7 ((PureDelta0.isPair 9 2 0).and (PureDelta0.mem 0 10)))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, ZFSet.prod (aleph1In M) (aleph1In M),
       ψ, ZFSet.prod κ (aleph1In M), ∅, dom q] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact hP11
        · exact hψM
        · exact h0W1
        · exact h0M
        · exact dom_mem hqM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun β'' => and_congr_right fun hβ'' =>
        exists_congr fun ξ => and_congr_right fun hξ => ⟨fun ⟨_, _, hE, h1, _, _, hE2, h2⟩ =>
          ⟨hE ▸ h1, hE2 ▸ h2⟩, fun ⟨h1, h2⟩ => ?_⟩
      have hab := (ZFSet.pair_mem_prod.mp (hψInj.1.1 h1)).1
      exact ⟨ZFSet.pair (ρ 0) β'', hab, rfl, h1, ZFSet.pair ∅ ξ,
        ZFSet.pair_mem_prod.mpr ⟨h0κ, hξ⟩, rfl, h2⟩) h1M
  -- `U` injects into `dom q`? Wait: `dom q` surjects onto `U` (each `(0, ξ) ∈ dom q` has at most
  -- one `(α'', β'')` by injectivity of `ψ`!)!
  have hUCnt : IsCountableIn M U := by
    let g := ZFSet.sep (fun z => ∃ α'' ∈ U, ∃ x ∈ dom q, z = ZFSet.pair α'' x ∧
        ∃ β'' ∈ aleph1In M, ∃ ξ ∈ aleph1In M,
          ZFSet.pair (ZFSet.pair α'' β'') ξ ∈ ψ ∧ x = ZFSet.pair (∅ : ZFSet.{u}) ξ ∧
          ∀ β₀ ∈ β'', ∀ ξ₀ ∈ aleph1In M,
            ZFSet.pair (ZFSet.pair α'' β₀) ξ₀ ∈ ψ → ZFSet.pair (∅ : ZFSet.{u}) ξ₀ ∉ dom q)
      (ZFSet.prod U (dom q))
    have hgM : g ∈ M := by
      have hP11 := TransitiveModel.prod_mem h1M h1M
      have h0W1 := TransitiveModel.prod_mem hκM h1M
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ α'' ∈ ρ 1, ∃ x ∈ ρ 2, ρ 0 = ZFSet.pair α'' x ∧
            ∃ β'' ∈ ρ 3, ∃ ξ ∈ ρ 3, ∃ ab ∈ ρ 4, ab = ZFSet.pair α'' β'' ∧
              ZFSet.pair ab ξ ∈ ρ 5 ∧ x = ZFSet.pair (ρ 6) ξ ∧
              ∀ β₀ ∈ β'', ∀ ξ₀ ∈ ρ 3, ∀ ab₀ ∈ ρ 4, ab₀ = ZFSet.pair α'' β₀ →
                ZFSet.pair ab₀ ξ₀ ∈ ρ 5 → ∀ z₀ ∈ ρ 7, z₀ = ZFSet.pair (ρ 6) ξ₀ → z₀ ∉ ρ 2) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 (PureDelta0.bex 6 (PureDelta0.bex 8
            ((PureDelta0.isPair 4 2 0).and ((PureDelta0.pair_mem 0 1 10).and
              ((PureDelta0.isPair 11 1 3).and (PureDelta0.ball 2 (PureDelta0.ball 9
                (PureDelta0.ball 11 ((PureDelta0.isPair 7 2 0).imp
                  ((PureDelta0.pair_mem 0 1 13).imp
                    (PureDelta0.ball 15 ((PureDelta0.isPair 15 2 0).imp
                      (PureDelta0.mem 0 11).not)))))))))))))))
      have hD1 := hRaw.toDefinable1 (M := M)
        [U, dom q, aleph1In M, ZFSet.prod (aleph1In M) (aleph1In M),
         ψ, ∅, ZFSet.prod κ (aleph1In M)] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
          · exact hUM
          · exact dom_mem hqM
          · exact h1M
          · exact hP11
          · exact hψM
          · exact h0M
          · exact h0W1)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun α'' => and_congr_right fun hα'' =>
          exists_congr fun x => and_congr_right fun _ => and_congr_right fun _ =>
          exists_congr fun β'' => and_congr_right fun hβ'' =>
          exists_congr fun ξ => and_congr_right fun hξ => ⟨?_, ?_⟩
        · rintro ⟨_, _, rfl, h1, h2, hMin⟩
          refine ⟨h1, h2, fun β₀ hβ₀ ξ₀ hξ₀ hψ₀ => ?_⟩
          have hα''1 := (ZFSet.mem_sep.mp hα'').1
          have hβ₀1 := isOrdinal_aleph1In.isTransitive _ hβ'' hβ₀
          exact hMin β₀ hβ₀ ξ₀ hξ₀ (ZFSet.pair α'' β₀) (ZFSet.pair_mem_prod.mpr ⟨hα''1, hβ₀1⟩)
            rfl hψ₀ (ZFSet.pair ∅ ξ₀) (ZFSet.pair_mem_prod.mpr ⟨h0κ, hξ₀⟩) rfl
        · rintro ⟨h1, h2, hMin⟩
          have hα''1 := (ZFSet.mem_sep.mp hα'').1
          exact ⟨ZFSet.pair α'' β'', ZFSet.pair_mem_prod.mpr ⟨hα''1, hβ''⟩, rfl, h1, h2,
            fun β₀ hβ₀ ξ₀ hξ₀ _ _ hE hψ₀ _ _ hE2 => hE2 ▸ hMin β₀ hβ₀ ξ₀ hξ₀ (hE ▸ hψ₀)⟩)
        (TransitiveModel.prod_mem hUM (dom_mem hqM))
    have hgInj : IsInjection U (dom q) g := by
      refine ⟨⟨ZFSet.sep_subset, fun α'' hα'' => ?_⟩, fun α₁ hα₁ α₂ hα₂ x _ h1 h2 => ?_⟩
      · obtain ⟨_, β₀, hβ₀1, ξ₀, hξ₀1, hψ₀, h0ξ₀⟩ := ZFSet.mem_sep.mp hα''
        let S : Set Ordinal.{u} :=
          { rk | ∃ β'' ∈ aleph1In M, rk = β''.rank ∧
              ∃ ξ ∈ aleph1In M, ZFSet.pair (ZFSet.pair α'' β'') ξ ∈ ψ ∧
                ZFSet.pair (∅ : ZFSet.{u}) ξ ∈ dom q }
        obtain ⟨β'', hβ''1, hβrk, ξ, hξ1, hψp, h0ξ⟩ :=
          WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
            ⟨β₀.rank, β₀, hβ₀1, rfl, ξ₀, hξ₀1, hψ₀, h0ξ₀⟩
        have hMin : ∀ β' ∈ β'', ∀ ξ' ∈ aleph1In M,
            ZFSet.pair (ZFSet.pair α'' β') ξ' ∈ ψ → ZFSet.pair (∅ : ZFSet.{u}) ξ' ∉ dom q :=
          fun β' hβ' ξ' hξ' hψ' h0ξ' =>
            WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
              ⟨β', isOrdinal_aleph1In.isTransitive _ hβ''1 hβ', rfl, ξ', hξ', hψ', h0ξ'⟩
              (hβrk ▸ ZFSet.rank_lt_of_mem hβ')
        refine ⟨ZFSet.pair ∅ ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα'', h0ξ⟩,
          α'', hα'', ZFSet.pair ∅ ξ, h0ξ, rfl, β'', hβ''1, ξ, hξ1, hψp, rfl, hMin⟩,
          fun x' hx' => ?_⟩
        obtain ⟨_, _, _, _, hx'D, hp, β', hβ'1, ξ', hξ'1, hψ', rfl, hMin'⟩ := ZFSet.mem_sep.mp hx'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hβ'1)
            (isOrdinal_aleph1In.mem hβ''1) with hlt | heq | hgt
        · exact (hMin β' hlt ξ' hξ'1 hψ' hx'D).elim
        · rw [(isFunction_of_isFunc hψInj.1).2 _ ξ' ξ (heq ▸ hψ') hψp]
        · exact (hMin' β'' hgt ξ hξ1 hψp h0ξ).elim
      · obtain ⟨_, _, _, _, _, hp1, β₁, hβ₁1, ξ₁, hξ₁1, hψ₁, hxeq1, _⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, _, _, _, _, hp2, β₂, hβ₂1, ξ₂, hξ₂1, hψ₂, hxeq2, _⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
        have hξEq : ξ₁ = ξ₂ := (ZFSet.pair_inj.mp (hxeq1.symm.trans hxeq2)).2
        have hα₁1 := (ZFSet.mem_sep.mp hα₁).1
        have hα₂1 := (ZFSet.mem_sep.mp hα₂).1
        exact (ZFSet.pair_inj.mp (hψInj.2 _ (ZFSet.pair_mem_prod.mpr ⟨hα₁1, hβ₁1⟩)
          _ (ZFSet.pair_mem_prod.mpr ⟨hα₂1, hβ₂1⟩) ξ₂ hξ₂1 (hξEq ▸ hψ₁) hψ₂)).1
    exact isCountableIn_of_hasInjectionIn hUM (dom_mem hqM) ⟨g, hgM, hgInj⟩ hqCnt
  obtain ⟨μ, hμ1, hμU⟩ := exists_bound_of_isCountableIn_aleph1 hUM ZFSet.sep_subset hUCnt
  refine ⟨μ, hμ1, fun α'' hα''1 β'' hβ''1 hDom => ?_⟩
  have hψp := pair_apply_mem (isFunction_of_isFunc hψInj.1)
    ((dom_eq_of_isFunc hψInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hα''1, hβ''1⟩)
  exact hμU α'' (ZFSet.mem_sep.mpr ⟨hα''1, β'', hβ''1, apply ψ (ZFSet.pair α'' β''),
    (ZFSet.pair_mem_prod.mp (hψInj.1.1 hψp)).2, hψp, hDom⟩)

end

end TopologyByExample.Forcing
