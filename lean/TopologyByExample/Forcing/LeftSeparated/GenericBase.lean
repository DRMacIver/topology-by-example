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
public import TopologyByExample.Forcing.HigherSouslin.Cardinals
public import TopologyByExample.Forcing.HigherSouslin.Chains
public import TopologyByExample.Forcing.HigherSouslin.Distributive
public import TopologyByExample.Forcing.HigherSouslin.GenericTree
public import TopologyByExample.Forcing.HigherSouslin.LowerBounds
public import TopologyByExample.Forcing.HigherSouslin.Model
public import TopologyByExample.Forcing.HigherSouslin.Poset
public import TopologyByExample.Forcing.HigherSouslin.PosetSize
public import TopologyByExample.Forcing.HigherSouslin.Sealing
public import TopologyByExample.Forcing.HigherSouslin.Sentence
public import TopologyByExample.Forcing.HigherSouslin.Sequences
public import TopologyByExample.Forcing.HigherSouslin.SmallForcing
public import TopologyByExample.Forcing.HigherSouslin.Souslin
public import TopologyByExample.Forcing.LeftSeparated.ChainCondition
public import TopologyByExample.Forcing.LeftSeparated.Closed
public import TopologyByExample.Forcing.LeftSeparated.FreshPoints
public import TopologyByExample.Forcing.LeftSeparated.Limits
public import TopologyByExample.Forcing.LeftSeparated.Poset
public import TopologyByExample.Forcing.LeftSeparated.Principles
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Sequence.Binary
import Mathlib.Tactic.Lemma

/-!
# The generic neighbourhood bases

Over a model of GCH a generic filter gives two systems of neighbourhood bases on `ω₂` in the
extension. In the second some closed discrete set has size `ℵ₂`; the proof takes the set of limit
ordinals.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-!
## The generic bases in `M[G]`
-/

section GenericBases

/-- If `val G τ` is a function from `A` to `B`, with `A, B ∈ M`, then some `p₀ ∈ G` forces this:
`val G' τ` is a function from `A` to `B` for every `M`-generic `G'` which contains `p₀`. -/
lemma exists_cond_forcing_isFunc (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {A B τ : ZFSet.{u}} (hAM : A ∈ M.carrier) (hBM : B ∈ M.carrier)
    (hτM : τ ∈ M.carrier) (hτName : IsName poset.P τ)
    (hFunc : ZFSet.IsFunc A B (val G τ)) :
    ∃ p₀ ∈ G, ∀ {G' : Set ZFSet.{u}}, IsGeneric poset G' → p₀ ∈ G' →
      ZFSet.IsFunc A B (val G' τ) := by
  have : TransitiveModel M.carrier := M.model
  let φ := ZFFormula.isFunc 0 1 2
  let σ : ℕ → ZFSet.{u} := fun | 0 => check poset.one A | 1 => check poset.one B | 2 => τ | _ => ∅
  have hσM : ∀ i, σ i ∈ M.carrier := fun i => by
    rcases i with _ | _ | _ | _ <;>
      first | exact check_mem poset.one_mem hAM | exact check_mem poset.one_mem hBM
            | exact hτM | exact TransitiveModel.empty_mem M.carrier
  have hσName : ∀ i, IsName poset.P (σ i) := fun i => by
    rcases i with _ | _ | _ | _ <;>
      first | exact isName_check poset.one_mem_P _ | exact hτName | exact isName_empty poset.P
  have hVal : ∀ {G' : Set ZFSet.{u}} (hG' : IsGeneric poset G'),
      val G' ∘ σ = (fun | 0 => A | 1 => B | 2 => val G' τ | _ => ∅) := by
    intro G' hG'; funext i
    rcases i with _ | _ | _ | _ <;> simp [σ, val_check hG'.one_mem, val_empty]
  have hEval : Realize (M.extend poset hG).carrier φ (val G ∘ σ) := by
    rw [hVal hG]
    have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
    exact (realize_isFunc (M := (M.extend poset hG).carrier) TransitiveModel.trans
      (subset_genericExtension poset hG.one_mem hAM)
      (subset_genericExtension poset hG.one_mem hBM)
      ⟨τ, hτM, hτName, rfl⟩).mpr hFunc
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φ hσM hσName).mp hEval
  refine ⟨p₀, hp₀G, fun {G'} hG' hp₀G' => ?_⟩
  have hEval' : Realize (M.extend poset hG').carrier φ (val G' ∘ σ) :=
    (truth_lemma hG' φ hσM hσName).mpr ⟨p₀, hp₀G', hp₀F⟩
  rw [hVal hG'] at hEval'
  have : TransitiveModel (M.extend poset hG').carrier := (M.extend poset hG').model
  exact (realize_isFunc (M := (M.extend poset hG').carrier) TransitiveModel.trans
    (subset_genericExtension poset hG'.one_mem hAM)
    (subset_genericExtension poset hG'.one_mem hBM)
    ⟨τ, hτM, hτName, rfl⟩).mp hEval'

/-- A generic filter which contains `p₀` meets every set of the ground model which is dense below
`p₀`. -/
lemma generic_meets_dense_below {M : CTM.{u}} {poset : ForcingPoset M.carrier}
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) {p₀ D : ZFSet.{u}}
    (hp₀G : p₀ ∈ G) (hDM : D ∈ M.carrier) (hDSub : D ⊆ poset.P)
    (hDense : ∀ s ∈ poset.P, poset.Le s p₀ → ∃ r ∈ D, poset.Le r s) :
    ∃ r ∈ G, r ∈ D := by
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hLeDef : DefinablePred M.carrier (fun ρ => poset.Le (ρ 0) (ρ 1)) :=
    (Delta0Pred.pair_mem_const hT hNe poset.le_mem 0 1).toDefinable
  let D' := ZFSet.sep (fun r => r ∈ D ∨ poset.Incompat r p₀) poset.P
  have hD'M : D' ∈ M.carrier := by
    have hInc : Definable1 M.carrier (fun r => poset.Incompat r p₀) := by
      have hEx : DefinablePred M.carrier (fun ρ =>
          ∃ s ∈ poset.P, poset.Le s (ρ 0) ∧ poset.Le s p₀) :=
        DefinablePred.bex_const hT poset.P_mem
          ((hLeDef.reindex (fun | 0 => 0 | 1 => 1 | n => n)).and
           ((hLeDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).spec
             (hT poset.P_mem (hG.subset hp₀G))))
      exact hEx.not.of_iff fun ρ _ => by
        simp only [ForcingPoset.Incompat, ForcingPoset.Compat]
    have hD1 := (Delta0Pred.mem_const hDM 0).toDefinable.or hInc
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by rfl) poset.P_mem
  have hD'Dense : poset.IsDense D' := fun q hq => by
    by_cases hComp : poset.Compat q p₀
    · obtain ⟨s, hsP, hsq, hsp₀⟩ := hComp
      obtain ⟨r, hrD, hrs⟩ := hDense s hsP hsp₀
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hDSub hrD, Or.inl hrD⟩, poset.le_trans hrs hsq⟩
    · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, Or.inr hComp⟩, poset.le_refl q hq⟩
  obtain ⟨r, hrG, hrD'⟩ := hG.meets_dense D' hD'M hD'Dense
  rcases (ZFSet.mem_sep.mp hrD').2 with hrD | hInc
  · exact ⟨r, hrG, hrD⟩
  · obtain ⟨s, hsG, hsr, hsp₀⟩ := hG.directed hrG hp₀G
    exact (hInc ⟨s, hG.subset hsG, hsr, hsp₀⟩).elim

/-- Every `γ ∈ ω₂^M` belongs to the domain of some condition in an `M`-generic filter `G`
for `leftSepBasePoset M`. -/
private lemma generic_exists_cond_with_dom (M : CTM.{u})
    {G : Set ZFSet.{u}} (hG : IsGeneric (leftSepBasePoset M.carrier) G)
    {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) :
    ∃ D B1 B2, ZFSet.pair D (ZFSet.pair B1 B2) ∈ G ∧
      IsLeftSepBaseCond M.carrier D B1 B2 ∧ γ ∈ D := by
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hCM : cntSubsetsIn M.carrier (aleph2In M.carrier) ∈ M.carrier := cntSubsetsIn_mem h2M
  have hBM : leftSepBaseSpace M.carrier ∈ M.carrier := leftSepBaseSpace_mem
  let Dγ := ZFSet.sep (fun p => ∃ D ∈ cntSubsetsIn M.carrier (aleph2In M.carrier),
      ∃ B1 ∈ leftSepBaseSpace M.carrier, ∃ B2 ∈ leftSepBaseSpace M.carrier,
        p = ZFSet.pair D (ZFSet.pair B1 B2) ∧ γ ∈ D) (leftSepBasePoset M.carrier).P
  have hDγM : Dγ ∈ M.carrier := by
    have hTriple : DefinablePred M.carrier (fun ρ =>
      ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
      (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
        (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
          fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
    have hMemγ : DefinablePred M.carrier (fun ρ => γ ∈ ρ 2) :=
      ((PureDelta0.mem 0 3).toDefinablePred (M := M.carrier)).spec (hT h2M hγ)
    have hD := DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
      (DefinablePred.bex_const hT hBM
        ((hTriple.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and hMemγ)))
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ])
      (leftSepBasePoset M.carrier).P_mem
  have hDγDense : (leftSepBasePoset M.carrier).IsDense Dγ := fun p hp => by
    obtain ⟨q, hqP, hqp, Dq, Bq1, Bq2, rfl, hγDq⟩ := exists_leftSepBase_extend_domain hp hγ
    obtain ⟨D', B1', B2', hE, hCQ⟩ := mem_leftSepBasePoset_P.mp hqP
    obtain ⟨rfl, hE2⟩ := ZFSet.pair_inj.mp hE
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hqP, Dq, hCQ.1,
      Bq1, mem_leftSepBaseSpace_of_isLeftSepBase hCQ.1 hCQ.2.1 hCQ.2.2.2.1,
      Bq2, mem_leftSepBaseSpace_of_isLeftSepBase hCQ.1 hCQ.2.2.1 hCQ.2.2.2.2, rfl, hγDq⟩, hqp⟩
  obtain ⟨p, hpG, hpDγ⟩ := hG.meets_dense Dγ hDγM hDγDense
  obtain ⟨hpP, D, _, B1, _, B2, _, rfl, hγD⟩ := ZFSet.mem_sep.mp hpDγ
  obtain ⟨D', B1', B2', hE, hC⟩ := mem_leftSepBasePoset_P.mp hpP
  obtain ⟨rfl, hE2⟩ := ZFSet.pair_inj.mp hE
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
  exact ⟨D, B1, B2, hpG, hC, hγD⟩

/-- Proves membership of the generic base graph `BG' ∈ MG`. -/
private lemma genericLeftSepBase_mem (M : CTM.{u})
    {G : Set ZFSet.{u}} (hG : IsGeneric (leftSepBasePoset M.carrier) G) (useB1 : Bool) :
    let poset := leftSepBasePoset M.carrier
    let MG := (M.extend poset hG).carrier
    letI : TransitiveModel MG := (M.extend poset hG).model
    let GSet := genericSet poset G
    let Sel : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun B1 B2 => if useB1 then B1 else B2
    ZFSet.sep (fun pr => ∃ α ∈ aleph2In MG, ∃ n ∈ ZFSet.omega,
      ∃ U ∈ TransitiveModel.powersetIn MG (aleph2In MG),
      pr = ZFSet.pair (ZFSet.pair α n) U ∧
      (∀ z ∈ U, ∃ p ∈ GSet, ∃ D B1 B2, p = ZFSet.pair D (ZFSet.pair B1 B2) ∧
        ∃ V ∈ ran (Sel B1 B2), ZFSet.pair (ZFSet.pair α n) V ∈ Sel B1 B2 ∧ z ∈ V) ∧
      (∀ p ∈ GSet, ∀ D B1 B2, p = ZFSet.pair D (ZFSet.pair B1 B2) →
        ∀ V ∈ ran (Sel B1 B2), ZFSet.pair (ZFSet.pair α n) V ∈ Sel B1 B2 → ∀ z ∈ V, z ∈ U))
    (ZFSet.prod (ZFSet.prod (aleph2In MG) ZFSet.omega)
      (TransitiveModel.powersetIn MG (aleph2In MG))) ∈ MG := by
  have : TransitiveModel M.carrier := M.model
  let poset := leftSepBasePoset M.carrier
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hW : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  have h2M : aleph2In MG ∈ MG := aleph2In_mem
  have hP2M := TransitiveModel.powersetIn_mem h2M
  let GSet := genericSet poset G
  have hGSetM : GSet ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  have hCM' : cntSubsetsIn M.carrier (aleph2In M.carrier) ∈ MG :=
    hSub (cntSubsetsIn_mem aleph2In_mem)
  have hBM' : leftSepBaseSpace M.carrier ∈ MG := hSub leftSepBaseSpace_mem
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ α ∈ ρ 1, ∃ n ∈ ρ 2, ∃ U ∈ ρ 3,
        (∃ q ∈ ρ 7, q = ZFSet.pair α n ∧ ρ 0 = ZFSet.pair q U) ∧
        (∀ z ∈ U, ∃ p ∈ ρ 4, ∃ D ∈ ρ 5, ∃ B1 ∈ ρ 6, ∃ B2 ∈ ρ 6,
          (∃ pr2 ∈ ρ 8, pr2 = ZFSet.pair B1 B2 ∧ p = ZFSet.pair D pr2) ∧
          ∃ V ∈ ran (if useB1 then B1 else B2),
            ∃ q ∈ ρ 7, q = ZFSet.pair α n ∧ ZFSet.pair q V ∈ (if useB1 then B1 else B2) ∧ z ∈ V) ∧
        (∀ p ∈ ρ 4, ∀ D ∈ ρ 5, ∀ B1 ∈ ρ 6, ∀ B2 ∈ ρ 6,
          ∀ pr2 ∈ ρ 8, pr2 = ZFSet.pair B1 B2 → p = ZFSet.pair D pr2 →
          ∀ V ∈ ran (if useB1 then B1 else B2),
            ∀ q ∈ ρ 7, q = ZFSet.pair α n → ZFSet.pair q V ∈ (if useB1 then B1 else B2) →
              ∀ z ∈ V, z ∈ U)) := by
    cases useB1
    · exact PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
        ((PureDelta0.bex 10 ((PureDelta0.isPair 3 2 0).and (PureDelta0.isPair 0 1 4))).and
        ((PureDelta0.ball 0 (PureDelta0.bex 8 (PureDelta0.bex 10 (PureDelta0.bex 12
          (PureDelta0.bex 13
          ((PureDelta0.bex 16 ((PureDelta0.isPair 2 1 0).and (PureDelta0.isPair 3 0 4))).and
          (PureDelta0.bex_ran 0 (PureDelta0.bex 16 ((PureDelta0.isPair 9 8 0).and
            ((PureDelta0.pair_mem 0 1 2).and (PureDelta0.mem 6 1))))))))))).and
        (PureDelta0.ball 7 (PureDelta0.ball 9 (PureDelta0.ball 11 (PureDelta0.ball 12
          (PureDelta0.ball 15 ((PureDelta0.isPair 2 1 0).imp ((PureDelta0.isPair 3 0 4).imp
            (PureDelta0.ball_ran 1 (PureDelta0.ball 16 ((PureDelta0.isPair 9 8 0).imp
              ((PureDelta0.pair_mem 0 1 3).imp (PureDelta0.ball 1
                (PureDelta0.mem 0 8)))))))))))))))))
    · exact PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
        ((PureDelta0.bex 10 ((PureDelta0.isPair 3 2 0).and (PureDelta0.isPair 0 1 4))).and
        ((PureDelta0.ball 0 (PureDelta0.bex 8 (PureDelta0.bex 10 (PureDelta0.bex 12
          (PureDelta0.bex 13
          ((PureDelta0.bex 16 ((PureDelta0.isPair 2 1 0).and (PureDelta0.isPair 3 0 4))).and
          (PureDelta0.bex_ran 1 (PureDelta0.bex 16 ((PureDelta0.isPair 9 8 0).and
            ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.mem 6 1))))))))))).and
        (PureDelta0.ball 7 (PureDelta0.ball 9 (PureDelta0.ball 11 (PureDelta0.ball 12
          (PureDelta0.ball 15 ((PureDelta0.isPair 2 1 0).imp ((PureDelta0.isPair 3 0 4).imp
            (PureDelta0.ball_ran 2 (PureDelta0.ball 16 ((PureDelta0.isPair 9 8 0).imp
              ((PureDelta0.pair_mem 0 1 4).imp (PureDelta0.ball 1
                (PureDelta0.mem 0 8)))))))))))))))))
  have hD1 := hRaw.toDefinable1 (M := MG)
    [aleph2In MG, ZFSet.omega, TransitiveModel.powersetIn MG (aleph2In MG), GSet,
      cntSubsetsIn M.carrier (aleph2In M.carrier), leftSepBaseSpace M.carrier,
      ZFSet.prod (aleph2In MG) ZFSet.omega,
      ZFSet.prod (leftSepBaseSpace M.carrier) (leftSepBaseSpace M.carrier)] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact h2M
    · exact hW
    · exact hP2M
    · exact hGSetM
    · exact hCM'
    · exact hBM'
    · exact TransitiveModel.prod_mem h2M hW
    · exact TransitiveModel.prod_mem hBM' hBM')
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
    (TransitiveModel.prod_mem (TransitiveModel.prod_mem h2M hW) hP2M)
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  refine exists_congr fun α => and_congr_right fun hα =>
    exists_congr fun n => and_congr_right fun hn =>
    exists_congr fun U => and_congr_right fun _ => ?_
  have hEqP : (∃ q ∈ ZFSet.prod (aleph2In MG) ZFSet.omega, q = ZFSet.pair α n ∧
    ρ 0 = ZFSet.pair q U) ↔
      ρ 0 = ZFSet.pair (ZFSet.pair α n) U :=
    ⟨fun ⟨q, _, hq, h0⟩ => hq ▸ h0, fun h0 =>
      ⟨ZFSet.pair α n, ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩, rfl, h0⟩⟩
  rw [hEqP]
  refine and_congr_right fun _ => and_congr ?_ ?_
  · refine forall_congr' fun z => imp_congr_right fun _ => exists_congr fun p =>
      and_congr_right fun hpGSet => ?_
    have hpP : p ∈ poset.P := hG.subset ((mem_genericSet hG.subset).mp hpGSet)
    constructor
    · rintro ⟨D, _, B1, _, B2, _, ⟨pr2, _, hpr2, hpE⟩, V, hVR, q, _, hq, hqV, hzV⟩
      exact ⟨D, B1, B2, hpr2 ▸ hpE, V, hVR, hq ▸ hqV, hzV⟩
    · rintro ⟨D, B1, B2, hpE, V, hVR, hqV, hzV⟩
      obtain ⟨D', B1', B2', hE', hC'⟩ := mem_leftSepBasePoset_P.mp hpP
      obtain ⟨rfl, hE2⟩ := ZFSet.pair_inj.mp (hpE.symm.trans hE')
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
      have hB1In := mem_leftSepBaseSpace_of_isLeftSepBase hC'.1 hC'.2.1 hC'.2.2.2.1
      have hB2In := mem_leftSepBaseSpace_of_isLeftSepBase hC'.1 hC'.2.2.1 hC'.2.2.2.2
      exact ⟨D, hC'.1, B1, hB1In, B2, hB2In,
        ⟨ZFSet.pair B1 B2, ZFSet.pair_mem_prod.mpr ⟨hB1In, hB2In⟩, rfl, hpE⟩,
        V, hVR, ZFSet.pair α n, ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩, rfl, hqV, hzV⟩
  · refine forall_congr' fun p => imp_congr_right fun hpGSet => ?_
    have hpP : p ∈ poset.P := hG.subset ((mem_genericSet hG.subset).mp hpGSet)
    constructor
    · intro h D B1 B2 hpE V hVR hqV z hzV
      obtain ⟨D', B1', B2', hE', hC'⟩ := mem_leftSepBasePoset_P.mp hpP
      obtain ⟨rfl, hE2⟩ := ZFSet.pair_inj.mp (hpE.symm.trans hE')
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
      have hB1In := mem_leftSepBaseSpace_of_isLeftSepBase hC'.1 hC'.2.1 hC'.2.2.2.1
      have hB2In := mem_leftSepBaseSpace_of_isLeftSepBase hC'.1 hC'.2.2.1 hC'.2.2.2.2
      exact h D hC'.1 B1 hB1In B2 hB2In (ZFSet.pair B1 B2)
        (ZFSet.pair_mem_prod.mpr ⟨hB1In, hB2In⟩) rfl hpE V hVR
        (ZFSet.pair α n) (ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩) rfl hqV z hzV
    · intro h D _ B1 _ B2 _ pr2 _ hpr2 hpE V hVR q _ hq hqV z hzV
      exact h D B1 B2 (hpr2 ▸ hpE) V hVR (hq ▸ hqV) z hzV

/-- Builds the generic base function `BG' ∈ MG` and characterizes membership in `apply BG' (α,
n)`. -/
private lemma genericLeftSepBase_mk (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (leftSepBasePoset M.carrier) G) (useB1 : Bool) :
    let MG := (M.extend (leftSepBasePoset M.carrier) hG).carrier
    letI : TransitiveModel MG := (M.extend (leftSepBasePoset M.carrier) hG).model
    ∃ BG' ∈ MG,
      ZFSet.IsFunc (ZFSet.prod (aleph2In MG) ZFSet.omega)
        (TransitiveModel.powersetIn MG (aleph2In MG)) BG' ∧
      (∀ α ∈ aleph2In MG, ∀ n ∈ ZFSet.omega, ∀ z, z ∈ apply BG' (ZFSet.pair α n) ↔
        ∃ D B1 B2, ZFSet.pair D (ZFSet.pair B1 B2) ∈ G ∧ α ∈ D ∧
          z ∈ apply (if useB1 then B1 else B2) (ZFSet.pair α n)) := by
  have : TransitiveModel M.carrier := M.model
  let poset := leftSepBasePoset M.carrier
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hT := TransitiveModel.trans (M := MG)
  have hW : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  have hClosed := leftSepBasePoset_countablyClosed (M := M.carrier)
  have hCC := leftSepBasePoset_aleph2_cc (M := M.carrier) hGCH
  have hAleph2Eq : aleph2In MG = aleph2In M.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephNat M poset hClosed hCC hG 2
  have h2M : aleph2In MG ∈ MG := aleph2In_mem
  have hP2M := TransitiveModel.powersetIn_mem h2M
  let GSet := genericSet poset G
  have hGSetM : GSet ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  let Sel : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun B1 B2 => if useB1 then B1 else B2
  let BG' := ZFSet.sep (fun pr => ∃ α ∈ aleph2In MG, ∃ n ∈ ZFSet.omega,
      ∃ U ∈ TransitiveModel.powersetIn MG (aleph2In MG),
      pr = ZFSet.pair (ZFSet.pair α n) U ∧
      (∀ z ∈ U, ∃ p ∈ GSet, ∃ D B1 B2, p = ZFSet.pair D (ZFSet.pair B1 B2) ∧
        ∃ V ∈ ran (Sel B1 B2), ZFSet.pair (ZFSet.pair α n) V ∈ Sel B1 B2 ∧ z ∈ V) ∧
      (∀ p ∈ GSet, ∀ D B1 B2, p = ZFSet.pair D (ZFSet.pair B1 B2) →
        ∀ V ∈ ran (Sel B1 B2), ZFSet.pair (ZFSet.pair α n) V ∈ Sel B1 B2 → ∀ z ∈ V, z ∈ U))
    (ZFSet.prod (ZFSet.prod (aleph2In MG) ZFSet.omega)
      (TransitiveModel.powersetIn MG (aleph2In MG)))
  have hBG'M : BG' ∈ MG := genericLeftSepBase_mem M hG useB1
  have hCondOfG : ∀ D B1 B2, ZFSet.pair D (ZFSet.pair B1 B2) ∈ G →
      IsLeftSepBaseCond M.carrier D B1 B2 := by
    intro D B1 B2 hpG
    obtain ⟨D', B1', B2', hE, hC⟩ := mem_leftSepBasePoset_P.mp (hG.subset hpG)
    obtain ⟨rfl, hE2⟩ := ZFSet.pair_inj.mp hE
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2; exact hC
  have hSelBase : ∀ D B1 B2, IsLeftSepBaseCond M.carrier D B1 B2 →
      IsLeftSepBase M.carrier (if useB1 then ∅ else limitOrdsOmega2 M.carrier) D (Sel B1 B2) := by
    intro D B1 B2 hC; cases useB1 <;> dsimp only [Sel]
    · exact hC.2.2.2.2
    · exact hC.2.2.2.1
  have hBG'Func : ZFSet.IsFunc (ZFSet.prod (aleph2In MG) ZFSet.omega)
      (TransitiveModel.powersetIn MG (aleph2In MG)) BG' := by
    refine ⟨ZFSet.sep_subset, fun pr hpr => ?_⟩
    obtain ⟨α, hα, n, hn, rfl⟩ := ZFSet.mem_prod.mp hpr
    let U := ZFSet.sep (fun z => ∃ p ∈ GSet, ∃ D B1 B2, p = ZFSet.pair D (ZFSet.pair B1 B2) ∧
        ∃ V ∈ ran (Sel B1 B2), ZFSet.pair (ZFSet.pair α n) V ∈ Sel B1 B2 ∧ z ∈ V) (aleph2In MG)
    have hUM : U ∈ MG := by
      have hCM' : cntSubsetsIn M.carrier (aleph2In M.carrier) ∈ MG :=
        hSub (cntSubsetsIn_mem aleph2In_mem)
      have hBM' : leftSepBaseSpace M.carrier ∈ MG := hSub leftSepBaseSpace_mem
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ p ∈ ρ 1, ∃ D ∈ ρ 2, ∃ B1 ∈ ρ 3, ∃ B2 ∈ ρ 3,
            (∃ pr2 ∈ ρ 5, pr2 = ZFSet.pair B1 B2 ∧ p = ZFSet.pair D pr2) ∧
            ∃ V ∈ ran (if useB1 then B1 else B2),
              ZFSet.pair (ρ 4) V ∈ (if useB1 then B1 else B2) ∧ ρ 0 ∈ V) := by
        cases useB1
        · exact PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 6
            ((PureDelta0.bex 9 ((PureDelta0.isPair 2 1 0).and (PureDelta0.isPair 3 0 4))).and
            (PureDelta0.bex_ran 0 ((PureDelta0.pair_mem 9 0 1).and (PureDelta0.mem 5 0)))))))
        · exact PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 6
            ((PureDelta0.bex 9 ((PureDelta0.isPair 2 1 0).and (PureDelta0.isPair 3 0 4))).and
            (PureDelta0.bex_ran 1 ((PureDelta0.pair_mem 9 0 2).and (PureDelta0.mem 5 0)))))))
      have hD1 := hRaw.toDefinable1 (M := MG)
        [GSet, cntSubsetsIn M.carrier (aleph2In M.carrier), leftSepBaseSpace M.carrier,
          ZFSet.pair α n, ZFSet.prod (leftSepBaseSpace M.carrier) (leftSepBaseSpace M.carrier)]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl
          · exact hGSetM
          · exact hCM'
          · exact hBM'
          · exact TransitiveModel.pair_mem (hT h2M hα) (hT hW hn)
          · exact TransitiveModel.prod_mem hBM' hBM')
      refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) h2M
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        Sel]
      refine exists_congr fun p => and_congr_right fun hpGSet => ?_
      have hpP : p ∈ poset.P := hG.subset ((mem_genericSet hG.subset).mp hpGSet)
      constructor
      · rintro ⟨D, _, B1, _, B2, _, ⟨pr2, _, hpr2, hpE⟩, V, hVR, hqV, hzV⟩
        exact ⟨D, B1, B2, hpr2 ▸ hpE, V, hVR, hqV, hzV⟩
      · rintro ⟨D, B1, B2, hpE, V, hVR, hqV, hzV⟩
        obtain ⟨D', B1', B2', hE', hC'⟩ := mem_leftSepBasePoset_P.mp hpP
        obtain ⟨rfl, hE2⟩ := ZFSet.pair_inj.mp (hpE.symm.trans hE')
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
        have hB1In := mem_leftSepBaseSpace_of_isLeftSepBase hC'.1 hC'.2.1 hC'.2.2.2.1
        have hB2In := mem_leftSepBaseSpace_of_isLeftSepBase hC'.1 hC'.2.2.1 hC'.2.2.2.2
        exact ⟨D, hC'.1, B1, hB1In, B2, hB2In,
          ⟨ZFSet.pair B1 B2, ZFSet.pair_mem_prod.mpr ⟨hB1In, hB2In⟩, rfl, hpE⟩, V, hVR, hqV, hzV⟩
    have hUPow : U ∈ TransitiveModel.powersetIn MG (aleph2In MG) :=
      (TransitiveModel.mem_powersetIn h2M).mpr ⟨hUM, ZFSet.sep_subset⟩
    refine ⟨U, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hUPow⟩, α, hα, n, hn, U, hUPow, rfl,
      fun z hz => (ZFSet.mem_sep.mp hz).2, fun p hpGSet D B1 B2 hpE V hVR hqV z hzV => ?_⟩,
      fun U' hU' => ?_⟩
    · have hC := hCondOfG D B1 B2 (hpE ▸ (mem_genericSet hG.subset).mp hpGSet)
      have hBase := hSelBase D B1 B2 hC
      obtain ⟨hDM, hDSub, _⟩ := (mem_cntSubsetsIn aleph2In_mem).mp hC.1
      have hVSub :=
        ((TransitiveModel.mem_powersetIn hDM).mp (ZFSet.pair_mem_prod.mp (hBase.1.1 hqV)).2).2
      exact ZFSet.mem_sep.mpr ⟨hAleph2Eq.symm ▸ hDSub (hVSub hzV), p, hpGSet, D, B1, B2, hpE, V,
        hVR, hqV, hzV⟩
    · obtain ⟨_, _, _, _, _, U1, hU1Pow, hE, hF, hB⟩ := ZFSet.mem_sep.mp hU'
      obtain ⟨hPr, rfl⟩ := ZFSet.pair_inj.mp hE
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hPr
      have hU1Sub := ((TransitiveModel.mem_powersetIn h2M).mp hU1Pow).2
      ext z; rw [ZFSet.mem_sep]
      exact ⟨fun hz => ⟨hU1Sub hz, hF z hz⟩,
        fun ⟨_, p, hpGSet, D, B1, B2, hpE, V, hVR, hqV, hzV⟩ =>
          hB p hpGSet D B1 B2 hpE V hVR hqV z hzV⟩
  refine ⟨BG', hBG'M, hBG'Func, fun α hα n hn z => ?_⟩
  have hP := pair_apply_mem (isFunction_of_isFunc hBG'Func)
    (dom_eq_of_isFunc hBG'Func ▸ ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩)
  obtain ⟨_, _, _, _, _, U, _, hE, hF, hB⟩ := ZFSet.mem_sep.mp hP
  obtain ⟨hPr, hUEq⟩ := ZFSet.pair_inj.mp hE
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hPr
  rw [← hUEq] at hF hB
  constructor
  · intro hz
    obtain ⟨p, hpGSet, D, B1, B2, hpE, V, _, hqV, hzV⟩ := hF z hz
    have hpG : ZFSet.pair D (ZFSet.pair B1 B2) ∈ G := hpE ▸ (mem_genericSet hG.subset).mp hpGSet
    have hBase := hSelBase D B1 B2 (hCondOfG D B1 B2 hpG)
    have hαD : α ∈ D := (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hBase.1.1 hqV)).1).1
    have hVEq := apply_eq_of_mem (isFunction_of_isFunc hBase.1) hqV
    exact ⟨D, B1, B2, hpG, hαD, hVEq ▸ hzV⟩
  · rintro ⟨D, B1, B2, hpG, hαD, hzV⟩
    have hBase := hSelBase D B1 B2 (hCondOfG D B1 B2 hpG)
    have hqV := pair_apply_mem (isFunction_of_isFunc hBase.1)
      (dom_eq_of_isFunc hBase.1 ▸ ZFSet.pair_mem_prod.mpr ⟨hαD, hn⟩)
    exact hB _ ((mem_genericSet hG.subset).mpr hpG) D B1 B2 rfl _ (mem_ran.mpr ⟨_, hqV⟩) hqV z hzV

/-- Under GCH in `M`, there is a base `BG` in `M[G]` on `ω₂` with
`IsFirstCountableOmegaTwoBaseIn MG BG` whose basic set at `(α, n)` is the union of the sets at
`(α, n)` of the conditions in `G` with `α` in the domain. We use the first base of each condition if
`useB1 = true` and the second if `useB1 = false`; in the second case `BG` has a closed discrete set
of size `ℵ₂`. -/
lemma genericLeftSepBase_spec (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (leftSepBasePoset M.carrier) G) (useB1 : Bool) :
    let MG := (M.extend (leftSepBasePoset M.carrier) hG).carrier
    letI : TransitiveModel MG := (M.extend (leftSepBasePoset M.carrier) hG).model
    ∃ BG ∈ MG,
      IsFirstCountableOmegaTwoBaseIn MG BG ∧
      (∀ D B1 B2, ZFSet.pair D (ZFSet.pair B1 B2) ∈ G → ∀ α ∈ D, ∀ n ∈ ZFSet.omega,
        ∀ z, z ∈ apply (if useB1 then B1 else B2) (ZFSet.pair α n) →
          z ∈ apply BG (ZFSet.pair α n)) ∧
      (∀ α ∈ aleph2In MG, ∀ n ∈ ZFSet.omega, ∀ z, z ∈ apply BG (ZFSet.pair α n) ↔
        ∃ D B1 B2, ZFSet.pair D (ZFSet.pair B1 B2) ∈ G ∧ α ∈ D ∧
          z ∈ apply (if useB1 then B1 else B2) (ZFSet.pair α n)) ∧
      (useB1 = false → HasClosedDiscreteAleph2In MG BG) := by
  have : TransitiveModel M.carrier := M.model
  let poset := leftSepBasePoset M.carrier
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hClosed := leftSepBasePoset_countablyClosed (M := M.carrier)
  have hCC := leftSepBasePoset_aleph2_cc (M := M.carrier) hGCH
  have hAleph2Eq : aleph2In MG = aleph2In M.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephNat M poset hClosed hCC hG 2
  let Sel : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun B1 B2 => if useB1 then B1 else B2
  obtain ⟨BG', hBG'M, hBG'Func, hMemBG⟩ := genericLeftSepBase_mk M hGCH hG useB1
  have hCondOfG : ∀ D B1 B2, ZFSet.pair D (ZFSet.pair B1 B2) ∈ G →
      IsLeftSepBaseCond M.carrier D B1 B2 := by
    intro D B1 B2 hpG
    obtain ⟨D', B1', B2', hE, hC⟩ := mem_leftSepBasePoset_P.mp (hG.subset hpG)
    obtain ⟨rfl, hE2⟩ := ZFSet.pair_inj.mp hE
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2; exact hC
  have hSelBase : ∀ D B1 B2, IsLeftSepBaseCond M.carrier D B1 B2 →
      IsLeftSepBase M.carrier (if useB1 then ∅ else limitOrdsOmega2 M.carrier) D (Sel B1 B2) := by
    intro D B1 B2 hC; cases useB1 <;> dsimp only [Sel]
    · exact hC.2.2.2.2
    · exact hC.2.2.2.1
  have hSelLe : ∀ Dp Bp1 Bp2 Dq Bq1 Bq2,
      poset.Le (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2)) (ZFSet.pair Dp (ZFSet.pair Bp1 Bp2)) →
      LeftSepLe Dp (Sel Bp1 Bp2) Dq (Sel Bq1 Bq2) := by
    intro Dp Bp1 Bp2 Dq Bq1 Bq2 hLe
    rw [le_leftSepBasePoset_iff] at hLe
    cases useB1 <;> dsimp only [Sel]
    · exact hLe.2.2.2
    · exact hLe.2.2.1
  -- Helper: restriction, inclusion, and disjointness lift from any `p ∈ G` to `BG'`!
  have hRestr : ∀ D B1 B2, ZFSet.pair D (ZFSet.pair B1 B2) ∈ G → ∀ α ∈ D, ∀ n ∈ ZFSet.omega,
      ∀ z ∈ D, z ∈ apply BG' (ZFSet.pair α n) ↔ z ∈ apply (Sel B1 B2) (ZFSet.pair α n) := by
    intro D B1 B2 hpG α hαD n hn z hzD
    have hα2 : α ∈ aleph2In MG := hAleph2Eq.symm ▸
      ((mem_cntSubsetsIn aleph2In_mem).mp (hCondOfG D B1 B2 hpG).1).2.1 hαD
    rw [hMemBG α hα2 n hn z]
    refine ⟨?_, fun hz => ⟨D, B1, B2, hpG, hαD, hz⟩⟩
    rintro ⟨Dq, Bq1, Bq2, hqG, hαDq, hzQ⟩
    obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpG hqG
    obtain ⟨Dr, Br1, Br2, rfl, _⟩ := mem_leftSepBasePoset_P.mp (hG.subset hrG)
    have hLp := hSelLe D B1 B2 Dr Br1 Br2 hrp
    have hLq := hSelLe Dq Bq1 Bq2 Dr Br1 Br2 hrq
    have hzR : z ∈ apply (Sel Br1 Br2) (ZFSet.pair α n) :=
      (ZFSet.mem_inter.mp ((hLq.2.1 α hαDq n hn).symm ▸ hzQ)).1
    exact (hLp.2.1 α hαD n hn) ▸ ZFSet.mem_inter.mpr ⟨hzR, hzD⟩
  have hLiftInc : ∀ D B1 B2, ZFSet.pair D (ZFSet.pair B1 B2) ∈ G →
      ∀ α ∈ D, ∀ n ∈ ZFSet.omega, ∀ β ∈ D, ∀ m ∈ ZFSet.omega,
      apply (Sel B1 B2) (ZFSet.pair β m) ⊆ apply (Sel B1 B2) (ZFSet.pair α n) →
      apply BG' (ZFSet.pair β m) ⊆ apply BG' (ZFSet.pair α n) := by
    intro D B1 B2 hpG α hαD n hn β hβD m hm hInc z hz
    have hC := hCondOfG D B1 B2 hpG
    have hSub2 := ((mem_cntSubsetsIn aleph2In_mem).mp hC.1).2.1
    obtain ⟨Dq, Bq1, Bq2, hqG, hβDq, hzQ⟩ := (hMemBG β (hAleph2Eq.symm ▸ hSub2 hβD) m hm z).mp hz
    obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpG hqG
    obtain ⟨Dr, Br1, Br2, rfl, _⟩ := mem_leftSepBasePoset_P.mp (hG.subset hrG)
    have hLp := hSelLe D B1 B2 Dr Br1 Br2 hrp
    have hLq := hSelLe Dq Bq1 Bq2 Dr Br1 Br2 hrq
    have hzR : z ∈ apply (Sel Br1 Br2) (ZFSet.pair β m) :=
      (ZFSet.mem_inter.mp ((hLq.2.1 β hβDq m hm).symm ▸ hzQ)).1
    exact (hMemBG α (hAleph2Eq.symm ▸ hSub2 hαD) n hn z).mpr
      ⟨Dr, Br1, Br2, hrG, hLp.1 hαD, hLp.2.2.1 α hαD n hn β hβD m hm hInc hzR⟩
  have hLiftDisj : ∀ D B1 B2, ZFSet.pair D (ZFSet.pair B1 B2) ∈ G →
      ∀ α ∈ D, ∀ n ∈ ZFSet.omega, ∀ β ∈ D, ∀ m ∈ ZFSet.omega,
      apply (Sel B1 B2) (ZFSet.pair β m) ∩ apply (Sel B1 B2) (ZFSet.pair α n) = ∅ →
      apply BG' (ZFSet.pair β m) ∩ apply BG' (ZFSet.pair α n) = ∅ := by
    intro D B1 B2 hpG α hαD n hn β hβD m hm hDisj
    have hC := hCondOfG D B1 B2 hpG
    have hSub2 := ((mem_cntSubsetsIn aleph2In_mem).mp hC.1).2.1
    ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
    intro hz1 hz2
    obtain ⟨D1, B1a, B1b, h1G, hβ1, hzm⟩ := (hMemBG β (hAleph2Eq.symm ▸ hSub2 hβD) m hm z).mp hz1
    obtain ⟨D2, B2a, B2b, h2G, hα2, hzn⟩ := (hMemBG α (hAleph2Eq.symm ▸ hSub2 hαD) n hn z).mp hz2
    obtain ⟨r1, hr1G, hr1p, hr11⟩ := hG.directed hpG h1G
    obtain ⟨r, hrG, hrr1, hrr2⟩ := hG.directed hr1G h2G
    obtain ⟨Dr, Br1, Br2, rfl, _⟩ := mem_leftSepBasePoset_P.mp (hG.subset hrG)
    have hLp := hSelLe D B1 B2 Dr Br1 Br2 (poset.le_trans hrr1 hr1p)
    have hL1 := hSelLe D1 B1a B1b Dr Br1 Br2 (poset.le_trans hrr1 hr11)
    have hL2 := hSelLe D2 B2a B2b Dr Br1 Br2 hrr2
    have h1r : z ∈ apply (Sel Br1 Br2) (ZFSet.pair β m) :=
      (ZFSet.mem_inter.mp ((hL1.2.1 β hβ1 m hm).symm ▸ hzm)).1
    have h2r : z ∈ apply (Sel Br1 Br2) (ZFSet.pair α n) :=
      (ZFSet.mem_inter.mp ((hL2.2.1 α hα2 n hn).symm ▸ hzn)).1
    exact ZFSet.notMem_empty z (hLp.2.2.2 α hαD n hn β hβD m hm hDisj ▸ ZFSet.mem_inter.mpr ⟨h1r,
      h2r⟩)
  -- Helper: given any two points `α, β ∈ ω₂^MG`, find a single `p ∈ G` with `α, β ∈ D_p`!
  have hPairInG : ∀ α ∈ aleph2In MG, ∀ β ∈ aleph2In MG,
      ∃ D B1 B2, ZFSet.pair D (ZFSet.pair B1 B2) ∈ G ∧ IsLeftSepBaseCond M.carrier D B1 B2 ∧ α ∈ D ∧
        β ∈ D := by
    intro α hα β hβ
    obtain ⟨D1, B1a, B1b, h1G, _, hα1⟩ := generic_exists_cond_with_dom M hG (hAleph2Eq ▸ hα)
    obtain ⟨D2, B2a, B2b, h2G, _, hβ2⟩ := generic_exists_cond_with_dom M hG (hAleph2Eq ▸ hβ)
    obtain ⟨r, hrG, hr1, hr2⟩ := hG.directed h1G h2G
    obtain ⟨Dr, Br1, Br2, rfl, hCR⟩ := mem_leftSepBasePoset_P.mp (hG.subset hrG)
    exact ⟨Dr, Br1, Br2, hrG, hCR, (hSelLe D1 B1a B1b Dr Br1 Br2 hr1).1 hα1,
      (hSelLe D2 B2a B2b Dr Br1 Br2 hr2).1 hβ2⟩
  refine ⟨BG', hBG'M, ⟨hBG'Func, ?_, ?_, ?_, ?_, ?_⟩, ?_, hMemBG, ?_⟩
  · -- `α ∈ BG'(α, n)`
    intro α hα n hn
    obtain ⟨D, B1, B2, hpG, hC, hαD⟩ := generic_exists_cond_with_dom M hG (hAleph2Eq ▸ hα)
    exact (hMemBG α hα n hn α).mpr ⟨D, B1, B2, hpG, hαD, (hSelBase D B1 B2 hC).2.1 α hαD n hn⟩
  · -- `BG'(α, n+1) ⊆ BG'(α, n)`
    intro α hα n hn
    obtain ⟨D, B1, B2, hpG, hC, hαD⟩ := generic_exists_cond_with_dom M hG (hAleph2Eq ▸ hα)
    exact hLiftInc D B1 B2 hpG α hαD n hn α hαD (zfSucc n) (zfSucc_mem_omega hn)
      ((hSelBase D B1 B2 hC).2.2.2.1 α hαD n hn).1
  · -- Openness
    intro α hα n hn β hβU
    obtain ⟨D, B1, B2, hpG, hαD, hβP⟩ := (hMemBG α hα n hn β).mp hβU
    have hC := hCondOfG D B1 B2 hpG
    have hBase := hSelBase D B1 B2 hC
    obtain ⟨hDM, _, _⟩ := (mem_cntSubsetsIn aleph2In_mem).mp hC.1
    have hβD : β ∈ D := ((TransitiveModel.mem_powersetIn hDM).mp
      (apply_mem_codomain hBase.1 (ZFSet.pair_mem_prod.mpr ⟨hαD, hn⟩))).2 hβP
    obtain ⟨m, hm, hInc⟩ := hBase.2.2.2.2.2.1 α hαD n hn β hβP
    exact ⟨m, hm, hLiftInc D B1 B2 hpG α hαD n hn β hβD m hm hInc⟩
  · -- Closedness
    intro α hα n hn β hβ2 hβNot
    obtain ⟨D, B1, B2, hpG, hC, hαD, hβD⟩ := hPairInG α hα β hβ2
    have hNotP : β ∉ apply (Sel B1 B2) (ZFSet.pair α n) := fun h =>
      hβNot ((hMemBG α hα n hn β).mpr ⟨D, B1, B2, hpG, hαD, h⟩)
    obtain ⟨m, hm, hDisj⟩ := (hSelBase D B1 B2 hC).2.2.2.2.2.2.1 α hαD n hn β hβD hNotP
    exact ⟨m, hm, hLiftDisj D B1 B2 hpG α hαD n hn β hβD m hm hDisj⟩
  · -- Hausdorff
    intro α hα β hβ hne
    obtain ⟨D, B1, B2, hpG, hC, hαD, hβD⟩ := hPairInG α hα β hβ
    obtain ⟨n, hn, hNot⟩ := (hSelBase D B1 B2 hC).2.2.2.2.1 α hαD β hβD hne
    exact ⟨n, hn, fun hIn => hNot ((hRestr D B1 B2 hpG α hαD n hn β hβD).mp hIn)⟩
  · -- Inclusion from `p ∈ G`
    intro D B1 B2 hpG α hαD n hn z hz
    have hα2 : α ∈ aleph2In MG := hAleph2Eq.symm ▸
      ((mem_cntSubsetsIn aleph2In_mem).mp (hCondOfG D B1 B2 hpG).1).2.1 hαD
    exact (hMemBG α hα2 n hn z).mpr ⟨D, B1, B2, hpG, hαD, hz⟩
  · -- `HasClosedDiscreteAleph2In MG BG'` when `useB1 = false`!
    intro hFalse; subst hFalse
    refine ⟨limitOrdsOmega2 M.carrier, hSub limitOrdsOmega2_mem,
      fun x hx => hAleph2Eq.symm ▸ (ZFSet.mem_sep.mp hx).1, ?_, ?_⟩
    · obtain ⟨f, hfM, hfInj⟩ := hasInjectionIn_aleph2_limitOrdsOmega2 (M := M.carrier)
      exact ⟨f, hSub hfM, hAleph2Eq.symm ▸ hfInj⟩
    · intro α hα
      refine ⟨∅, ZFSet.omega_zero, fun β hβE hβU => ?_⟩
      obtain ⟨D, B1, B2, hpG, hαD, hβP⟩ := (hMemBG α hα ∅ ZFSet.omega_zero β).mp hβU
      exact (hCondOfG D B1 B2 hpG).2.2.2.2.2.2.2.2.2.2.2 α hαD ∅ ZFSet.omega_zero β hβP hβE

end GenericBases

end TopologyByExample.Forcing
