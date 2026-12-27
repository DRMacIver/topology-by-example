/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitReflect
public import TopologyByExample.Forcing.Proper.ClubWitness
public import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
public import TopologyByExample.Forcing.ProperForcingAxiom.Sentence
public import TopologyByExample.Forcing.ProperForcingAxiom.Statement
public import TopologyByExample.Forcing.Submodels.FiniteCharacter

/-!
# Properness for submodels with a parameter

To prove that a poset is proper, it is enough to consider countable elementary submodels which
contain a fixed parameter. The proof builds a closure function whose closed sets are the traces
of such submodels. It is adapted from the proof without a parameter in `Forcing/Proper/ClubWitness`,
which was written by Gemini and Antigravity (Google's AI models).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FilterMiller

open TransitiveModel PPointLimit

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem exists_witness (poset : ForcingPoset M) {c : ZFSet.{u}} (hc : c ∈ M)
    (hProp : ∀ θ N, Model M θ N → poset.P ∈ N → poset.le ∈ N → c ∈ N →
      ∀ p ∈ poset.P, p ∈ N → ∃ q ∈ poset.P, poset.Le q p ∧ IsNGenericIn M poset N q) :
    ∃ g ∈ M, IsClubProperWitness M poset g := by
  let b := ZFSet.pair poset.le c
  have hbM : b ∈ M := TransitiveModel.pair_mem poset.le_mem hc
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowM : TransitiveModel.powersetIn M poset.P ∈ M :=
    TransitiveModel.powersetIn_mem poset.P_mem
  let μ := poset.P ∪ TransitiveModel.powersetIn M poset.P
  have hμM : μ ∈ M := TransitiveModel.union_mem poset.P_mem hPowM
  have hFSμM : finSeqs μ ∈ M := finSeqs_mem_of_mem hμM
  have hPackM : insert poset.P (insert b
      (insert (TransitiveModel.powersetIn M poset.P) (insert (aleph1In M) ∅))) ∈ M :=
    TransitiveModel.insert_mem poset.P_mem (TransitiveModel.insert_mem hbM
      (TransitiveModel.insert_mem hPowM (TransitiveModel.insert_mem aleph1In_mem
        (TransitiveModel.empty_mem M))))
  obtain ⟨θ, hθM, hθReg, _, hPackH⟩ := exists_regular_uncountable_cardinal_with hPackM
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hPH : poset.P ∈ heredCardLtIn M θ := hHTrans _ hPackH (ZFSet.mem_insert _ _)
  have hLeH : b ∈ heredCardLtIn M θ :=
    hHTrans _ hPackH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  have hPowH : TransitiveModel.powersetIn M poset.P ∈ heredCardLtIn M θ :=
    hHTrans _ hPackH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))
  have h1H : aleph1In M ∈ heredCardLtIn M θ :=
    hHTrans _ hPackH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))))
  have h1θ : aleph1In M ∈ θ := by
    have h1Ord := isOrdinal_aleph1In (M := M)
    obtain ⟨_, κ, hκθ, htcInj⟩ := (mem_heredCardLtIn hθM hθReg.1).mp h1H
    have h1Inj : HasInjectionIn M (aleph1In M) κ :=
      hasInjectionIn_trans aleph1In_mem (tc_mem aleph1In_mem) (hTrans hθM hκθ)
        (hasInjectionIn_of_subset aleph1In_mem (subset_tc _)) htcInj
    rcases ZFSet.IsOrdinal.mem_trichotomous h1Ord (hθReg.1.1.mem hκθ) with hlt | rfl | hgt
    · exact hθReg.1.1.isTransitive _ hκθ hlt
    · exact hκθ
    · exact (isCardinalIn_aleph1In.2 κ hgt h1Inj).elim
  let H := heredCardLtIn M θ
  have hHM : H ∈ M := heredCardLtIn_mem hθM
  obtain ⟨R, hRM, hWO⟩ := exists_strictWellOrder_mem hHM
  let B : ZFSet.{u} := {poset.P, b}
  have hBM : B ∈ M := TransitiveModel.upair_mem poset.P_mem hbM
  have hBH : B ⊆ H := fun z hz => by
    rcases ZFSet.mem_pair.mp hz with rfl | rfl <;> assumption
  have hμH : μ ⊆ H := fun z hz => by
    rcases ZFSet.mem_union.mp hz with hz1 | hz2
    · exact hHTrans _ hPH hz1
    · exact hHTrans _ hPowH hz2
  have hSkDef := definable2_skolemHull hHM hRM
  have hAppDef : Definable2 M (fun s Y => Y = skolemHull H R (ran s ∪ B) ∩ μ) := by
    have hUDef : Definable2 M (fun s U => U = ran s ∪ B) := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∀ z ∈ ρ 1, z ∈ ran (ρ 0) ∨ z ∈ ρ 2) ∧
          (∀ z ∈ ran (ρ 0), z ∈ ρ 1) ∧ ρ 2 ⊆ ρ 1) :=
        (PureDelta0.ball 1 ((PureDelta0.mem_ran 0 1).or (PureDelta0.mem 0 3))).and
          ((PureDelta0.ball_ran 0 (PureDelta0.mem 0 2)).and (PureDelta0.subset 2 1))
      refine (((hRaw.toDefinablePred (M := M)).reindex
        (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hBM).of_iff fun ρ _ => ?_
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
      constructor
      · rintro ⟨h1, h2, h3⟩; ext z; rw [ZFSet.mem_union]
        exact ⟨h1 z, fun h => h.elim (h2 z) (fun h => h3 h)⟩
      · intro hEq; rw [hEq]
        exact ⟨fun z hz => ZFSet.mem_union.mp hz,
          fun _ hz => ZFSet.mem_union.mpr (Or.inl hz),
          fun _ hz => ZFSet.mem_union.mpr (Or.inr hz)⟩
    have hIDef : Definable2 M (fun K Y => Y = K ∩ μ) := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∀ z ∈ ρ 1, z ∈ ρ 0 ∧ z ∈ ρ 2) ∧ ∀ z ∈ ρ 0, z ∈ ρ 2 → z ∈ ρ 1) :=
        (PureDelta0.ball 1 ((PureDelta0.mem 0 1).and (PureDelta0.mem 0 3))).and
          (PureDelta0.ball 0 ((PureDelta0.mem 0 3).imp (PureDelta0.mem 0 2)))
      refine (((hRaw.toDefinablePred (M := M)).reindex
        (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hμM).of_iff fun ρ _ => ?_
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
      constructor
      · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_inter]; exact ⟨h1 z, fun ⟨a, b⟩ => h2 z a b⟩
      · intro hEq; rw [hEq]
        exact ⟨fun z hz => ZFSet.mem_inter.mp hz, fun z a b => ZFSet.mem_inter.mpr ⟨a, b⟩⟩
    have h1 : DefinablePred M (fun ρ =>
        ∃ U ∈ M, U = ran (ρ 0) ∪ B ∧ ∃ K ∈ M, K = skolemHull H R U ∧ ρ 1 = K ∩ μ) :=
      DefinablePred.ex ((hUDef.reindex (fun | 0 => 1 | _ => 0)).and
        (DefinablePred.ex ((hSkDef.reindex (fun | 0 => 1 | _ => 0)).and
          (hIDef.reindex (fun | 0 => 0 | _ => 3)))))
    refine h1.of_iff fun ρ hρ => ?_
    constructor
    · rintro ⟨U, _, rfl, K, _, rfl, hEq⟩; exact hEq
    · intro hEq
      have hUM : ran (ρ 0) ∪ B ∈ M := TransitiveModel.union_mem (ran_mem (hρ 0)) hBM
      exact ⟨ran (ρ 0) ∪ B, hUM, rfl, skolemHull H R (ran (ρ 0) ∪ B),
        skolemHull_mem_general hHM hRM hUM, rfl, hEq⟩
  obtain ⟨g, hgM, hgFn, hgDom, hgApp⟩ := mkFuncIn_mem hFSμM
    (fun s hs => TransitiveModel.inter_mem
      (skolemHull_mem_general hHM hRM (TransitiveModel.union_mem (ran_mem (hTrans hFSμM hs)) hBM))
      hμM) hAppDef
  refine ⟨g, hgM, hgFn, hgDom, fun s hs => ?_, fun X hXM hXSub hXCnt hXCl p hpP hpX => ?_⟩
  · rw [hgApp s hs]
    have hsM := hTrans hFSμM hs
    have hRanSubμ : ran s ⊆ μ := fun z hz => by
      obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp hs
      obtain ⟨_, hjz⟩ := mem_ran.mp hz
      exact (ZFSet.pair_mem_prod.mp (hsF.1 hjz)).2
    have hRanCnt : IsCountableIn M (ran s) := by
      obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hs
      have hmM := hTrans hW hmW
      have hSurj : HasSurjectionIn M m (ran s) :=
        ⟨s, hsM, ⟨fun pr hpr => by
            obtain ⟨j, hj, y, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
            exact ZFSet.pair_mem_prod.mpr ⟨hj, mem_ran.mpr ⟨j, hpr⟩⟩, hsF.2⟩,
          fun y hy =>
            let ⟨j, hjy⟩ := mem_ran.mp hy
            ⟨j, (ZFSet.pair_mem_prod.mp (hsF.1 hjy)).1, hjy⟩⟩
      exact isCountableIn_of_hasSurjectionIn (ran_mem hsM) hmM hSurj
        (hasInjectionIn_of_subset hmM (isOrdinal_omega.isTransitive _ hmW))
    have hBCnt : IsCountableIn M B := isCountableIn_upair poset.P_mem hbM
    have hUcnt : IsCountableIn M (ran s ∪ B) :=
      isCountableIn_union (ran_mem hsM) hBM hRanCnt hBCnt
    have hUM : ran s ∪ B ∈ M := TransitiveModel.union_mem (ran_mem hsM) hBM
    have hUH : ran s ∪ B ⊆ H := fun z hz => (ZFSet.mem_union.mp hz).elim
      (fun h => hμH (hRanSubμ h)) (fun h => hBH h)
    have hSkCnt := isCountableIn_skolemHull hHM hRM hUM hUH hWO hUcnt
    exact ⟨fun _ hz => (ZFSet.mem_inter.mp hz).2,
      isCountableIn_of_subset (TransitiveModel.inter_mem (skolemHull_mem_general hHM hRM hUM) hμM)
        (skolemHull_mem_general hHM hRM hUM) (fun _ hz => (ZFSet.mem_inter.mp hz).1) hSkCnt⟩
  · let N := skolemHull H R (X ∪ B)
    have hXBM : X ∪ B ∈ M := TransitiveModel.union_mem hXM hBM
    have hXBH : X ∪ B ⊆ H := fun z hz => (ZFSet.mem_union.mp hz).elim
      (fun h => hμH (hXSub h)) (fun h => hBH h)
    have hNM : N ∈ M := skolemHull_mem_general hHM hRM hXBM
    have hNEl : IsCountableElemSubmodel M N H :=
      ⟨hNM, isCountableIn_skolemHull hHM hRM hXBM hXBH hWO
        (isCountableIn_union hXM hBM hXCnt (isCountableIn_upair poset.P_mem hbM)),
       skolemHull_subset_ambient, fun φ ρ hρ => skolemHull_realize_iff hWO φ ρ hρ⟩
    have hPN : poset.P ∈ N := skolemHull_subset_base hXBH
      (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_pair.mpr (Or.inl rfl))))
    have hLeN : b ∈ N := skolemHull_subset_base hXBH
      (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_pair.mpr (Or.inr rfl))))
    have hm : Model M θ N := ⟨hθM, hθReg, h1θ, hNEl⟩
    obtain ⟨hLeN', hcN⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hLeN
    have hpN : p ∈ N := skolemHull_subset_base hXBH (ZFSet.mem_union.mpr (Or.inl hpX))
    obtain ⟨q, hqP, hqp, hqGen⟩ := hProp θ N hm hPN hLeN' hcN p hpP hpN
    have hNInterμ : N ∩ μ = X := ZFSet.ext fun z => by
      rw [ZFSet.mem_inter]
      constructor
      · rintro ⟨hzN, hzμ⟩
        obtain ⟨s, hsX, hzs⟩ := skolemHull_finite_char (fun _ h => hμH (hXSub h)) hBH z hzN
        have hsμ : s ∈ finSeqs μ := by
          obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hsX
          exact mem_finSeqs.mpr ⟨m, hmW, ⟨fun pr hpr =>
            let ⟨j, hj, y, hy, hE⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
            hE ▸ ZFSet.pair_mem_prod.mpr ⟨hj, hXSub hy⟩, hsF.2⟩⟩
        exact hXCl s hsX (hgApp s hsμ ▸ ZFSet.mem_inter.mpr ⟨hzs, hzμ⟩)
      · intro hzX
        exact ⟨skolemHull_subset_base hXBH (ZFSet.mem_union.mpr (Or.inl hzX)), hXSub hzX⟩
    refine ⟨q, hqP, hqp, hqP, fun D hDX hDSub hDDense r hrq => ?_⟩
    have hDN : D ∈ N := (ZFSet.mem_inter.mp (hNInterμ.symm ▸ hDX)).1
    obtain ⟨a, haDN, hCompat⟩ := hqGen.2 D hDN hDSub hDDense r hrq
    obtain ⟨haD, haN⟩ := ZFSet.mem_inter.mp haDN
    have haX : a ∈ X :=
      hNInterμ ▸ ZFSet.mem_inter.mpr ⟨haN, ZFSet.mem_union.mpr (Or.inl (hDSub haD))⟩
    exact ⟨a, ZFSet.mem_inter.mpr ⟨haD, haX⟩, hCompat⟩

/-- A poset is proper if there are generic conditions for all countable elementary submodels
which contain a given parameter. -/
theorem isProperIn_of_param {poset : ForcingPoset M} {c : ZFSet.{u}} (hc : c ∈ M)
    (h : ∀ θ N, Model M θ N → poset.P ∈ N → poset.le ∈ N → c ∈ N →
      ∀ p ∈ poset.P, p ∈ N → ∃ q ∈ poset.P, poset.Le q p ∧ IsNGenericIn M poset N q) :
    IsProperIn M poset :=
  (isProperIn_iff_exists_clubProperWitness poset).mpr (exists_witness poset hc h)

end TopologyByExample.Forcing.FilterMiller
