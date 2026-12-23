/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Rows.Requirements
public import TopologyByExample.Forcing.FarRelationRows.Uniformity
public import TopologyByExample.Forcing.FarRelationRows.NoQSet
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Internal.ElementarySeparation
import TopologyByExample.Forcing.TreePoset.Iso

/-!
# Row preserving copies, and iterations with free sequences and without `Q`-sets

* A poset with reductions to countable elementary submodels is row preserving, for rows indexed by
  any set, and a copy of a countable poset has reductions.
* If the copies of the iterands of `A` are row preserving, then so are all iterands of
  `withFree B A` (`rowPreserving_withFree`), and there is no uncountable `Q`-set in the last model
  (`not_existsQSetIn_withFree`).
* This applies to `withTree B A` if all iterands of `A` are totally proper or countable
  (`not_existsQSetIn_withTree`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel ProperIteration StageReflect NamedOrder SymmetricSystems
open RowHitting (TotallyProper HasReductions)

section Reductions

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}

/-- A poset with reductions is row preserving, and every condition serves. -/
theorem rowPreserving_of_hasReductions (h : HasReductions V Q) :
    IndexedRows.RowPreserving V Q := by
  intro J e θ N H T hθ hr h1 _ hn hP hl _ _ _ _ hit _ hTP
  have hw := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  refine ⟨T, .refl hTP, ⟨hTP, fun D hD hs hden r hr' ↦ ?_⟩, fun D hD hD' r hr' ↦ ?_⟩
  · obtain ⟨t, ht, htP, hc⟩ := h hθ hr h1 hn hP hl r hr'.mem_left
    obtain ⟨X, hX, hXN, hXt⟩ := elemSubmodel_dense_witness hθ hr hn.2.2 Q hP hl hD hden htP ht
    exact ⟨X, ZFSet.mem_inter.mpr ⟨hX, hXN⟩, hc X hXN hXt⟩
  · obtain ⟨t, ht, htP, hc⟩ := h hθ hr h1 hn hP hl r hr'.mem_left
    obtain ⟨X, hX, i, -, hi, hXD, hXt⟩ :=
      IndexedRows.choice_below hθ hr hw hn hP hl hit hD hD' ht htP
    exact ⟨X, ZFSet.mem_sep.mpr ⟨hXt.mem_left, i, hi, hXD⟩, hc X hX hXt⟩

/-- **A copy of a countable poset has reductions.** -/
theorem IsCopy.hasReductions_of_countable {R : ForcingPoset V} {π : ZFSet.{u}} (C : IsCopy R Q π)
    (hc : IsCountableIn V Q.P) : HasReductions V R := by
  have hπ := C.mem
  have hQV := Q.P_mem
  have hRV := R.P_mem
  have hLV := R.le_mem
  obtain ⟨e, he, hei⟩ := hc
  -- A sequence which meets all classes of equivalent conditions.
  let Step (n _r y : ZFSet.{u}) : Prop := ∀ q ∈ Q.P, ZFSet.pair q n ∈ e → ZFSet.pair y q ∈ π
  have hStep : Definable3 V Step := by
    have h : DefinablePred V fun ρ : ℕ → ZFSet.{u} ↦ Step (ρ 0) (ρ 1) (ρ 2) := by
      unfold Step
      zfdef
    exact h
  obtain ⟨f, hf, hst⟩ := exists_ord_seq_of_step omega_mem isOrdinal_omega hRV R.one_mem_P hStep
    fun n _ r _ _ _ ↦ by
      by_cases h : ∃ q ∈ Q.P, ZFSet.pair q n ∈ e
      · obtain ⟨q, hq, hqn⟩ := h
        obtain ⟨a, ha, rfl⟩ := C.onto q hq
        refine ⟨a, ha, fun q' hq' hqn' ↦ (C.pair_iff ha).mpr ?_⟩
        exact hei.2 _ hq _ hq' n (ZFSet.pair_mem_prod.mp (hei.1.1 hqn)).2 hqn hqn'
      · exact ⟨_, R.one_mem_P, fun q hq hqn ↦ (h ⟨q, hq, hqn⟩).elim⟩
  obtain ⟨hfV, hff⟩ := (mem_funsIn omega_mem hRV).mp hf
  have hall : ∀ r ∈ R.P, ∃ n ∈ ZFSet.omega, ∃ c ∈ R.P, ZFSet.pair n c ∈ f ∧
      ZFSet.pair r c ∈ R.le ∧ ZFSet.pair c r ∈ R.le := fun r hr ↦ by
    obtain ⟨n, hn, -⟩ := hei.1.2 _ (C.map_mem hr)
    have hnω := (ZFSet.pair_mem_prod.mp (hei.1.1 hn)).2
    have hc := apply_mem_codomain hff hnω
    have h := (C.pair_iff hc).mp (hst n hnω _ (C.map_mem hr) hn)
    exact ⟨n, hnω, _, hc, pair_apply_mem (isFunction_of_isFunc hff)
      ((dom_eq_of_isFunc hff).symm ▸ hnω), (C.le_iff _ hr _ hc).mpr (by
        rw [h]; exact Q.le_refl _ (C.map_mem hr)), (C.le_iff _ hc _ hr).mpr (by
        rw [h]; exact Q.le_refl _ (C.map_mem hr))⟩
  intro θ K hθ hr h1 hK hP hle p hp
  obtain ⟨h, H, -⟩ := IsoPair.refl hθ hr h1 hK
  have hHt := heredCardLtIn_isTransitive hθ hr.1
  have hω : ZFSet.omega.{u} ∈ K := elemSubmodel_omega_mem hθ hr H.omega hK.2.2 ⟨_, hP⟩
  have hfH : f ∈ heredCardLtIn V θ := subset_mem_heredCardLtIn_of_mem hθ hr.1 hfV
    (prod_mem_heredCardLtIn hθ hr H.omega (hK.2.2.1 hω) (hK.2.2.1 hP)) hff.1
  obtain ⟨f', hf'K, hf's, hf'a⟩ := exists_mem_left H
    (R := fun ρ ↦ (∀ z ∈ ρ 0, ∃ n ∈ ρ 1, ∃ c ∈ ρ 2, z = ZFSet.pair n c ∧
        ∀ c' ∈ ρ 2, ZFSet.pair n c' ∈ ρ 0 → c' = c) ∧
      ∀ r ∈ ρ 2, ∃ n ∈ ρ 1, ∃ c ∈ ρ 2, ZFSet.pair n c ∈ ρ 0 ∧
        ZFSet.pair r c ∈ ρ 3 ∧ ZFSet.pair c r ∈ ρ 3)
    ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.bex 4 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.ball 5 ((PureDelta0.pair_mem 2 0 4).imp (PureDelta0.eq 0 1))))))).and
        (PureDelta0.ball 2 (PureDelta0.bex 2 (PureDelta0.bex 4 ((PureDelta0.pair_mem 1 0 3).and
          ((PureDelta0.pair_mem 2 0 6).and (PureDelta0.pair_mem 0 2 6)))))))
    (ρ := fun | 0 => ZFSet.omega | 1 => R.P | _ => R.le)
    (fun i ↦ by rcases i with _ | _ | i <;> assumption)
    ⟨f, hfH, fun z hz ↦ by
      obtain ⟨n, hn, c, hc, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
      exact ⟨n, hn, c, hc, rfl, fun c' _ h ↦ (isFunction_of_isFunc hff).2 _ _ _ h hz⟩, hall⟩
  change ∀ z ∈ f', ∃ n ∈ ZFSet.omega, ∃ c ∈ R.P, z = ZFSet.pair n c ∧
    ∀ c' ∈ R.P, ZFSet.pair n c' ∈ f' → c' = c at hf's
  change ∀ r ∈ R.P, ∃ n ∈ ZFSet.omega, ∃ c ∈ R.P, ZFSet.pair n c ∈ f' ∧
    ZFSet.pair r c ∈ R.le ∧ ZFSet.pair c r ∈ R.le at hf'a
  obtain ⟨n, hn, c, hc, hnc, hpc, hcp⟩ := hf'a p hp
  have hnK := elemSubmodel_omega_subset hθ hr H.omega hK.2.2 ⟨_, hP⟩ hn
  obtain ⟨c', hc'K, hc', hnc'⟩ := exists_mem_left H
    ((PureDelta0.mem 0 1).and (PureDelta0.pair_mem 2 0 3))
    (ρ := fun | 0 => R.P | 1 => n | _ => f') (fun i ↦ by rcases i with _ | _ | i <;> assumption)
    ⟨c, hHt _ (hK.2.2.1 hP) hc, hc, hnc⟩
  change c' ∈ R.P at hc'
  change ZFSet.pair n c' ∈ f' at hnc'
  obtain ⟨n₁, -, c₁, -, he₁, hu⟩ := hf's _ hnc
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
  obtain rfl := hu c' hc' hnc'
  have hcp : R.Le c' p := hcp
  exact ⟨c', hc'K, hc', fun a _ ha ↦ ⟨a, ha.mem_left, ha.trans hcp, .refl ha.mem_left⟩⟩

end Reductions

variable {M : CTM.{u}}

/-- **Small copies are row preserving** if the posets are totally proper or countable. -/
theorem supplies_copy_indexedRowPreserving {A : CSIterSpec M (aleph2In M.carrier)}
    (hA : Supplies A fun N Q ↦ TotallyProper N.carrier Q ∨ IsCountableIn N.carrier Q.P) :
    Supplies (copyChoice A).orders.spec fun N Q ↦ IndexedRows.RowPreserving N.carrier Q := by
  refine supplies_of_form _ fun β hβ P ho G hG r hX hr hor h ↦ ?_
  rcases h with h | h
  · obtain ⟨Q, -, h₁, h₂, h₃⟩ := A.stage_forced β hβ P ho
    rw [copy_form_iff hβ P ho hG Q h₁ h₂] at h
    obtain ⟨⟨π, C⟩, -, ht⟩ := (copyF_iff hX hr hor _).mp h
    rcases hA β hβ P ho Q h₁ h₂ h₃ G hG with hQ | hQ
    · exact IndexedRows.rowPreserving_of_totallyProper (ht hQ)
    · exact rowPreserving_of_hasReductions (IsCopy.hasReductions_of_countable C hQ)
  · exact IndexedRows.rowPreserving_of_totallyProper (totallyProper_trivial h)

variable (B : Book M) {A : CSIterSpec M (aleph2In M.carrier)}

/-- **All iterands are row preserving** if the copies of the iterands of `A` are. -/
theorem rowPreserving_withFree
    (hA : Supplies (copyChoice A).orders.spec fun N Q ↦ IndexedRows.RowPreserving N.carrier Q)
    (γ : ZFSet.{u}) (hγ : γ ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
    (hK : IsGeneric (csIterPoset M (withFree B A) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    IndexedRows.RowPreserving (M.extend _ hK).carrier
      ((csIterStageQ M (withFree B A) hγ).eval hK) := by
  by_cases h : γ ∈ limits M
  · exact stage_limit (Φ := fun N Q ↦ IndexedRows.RowPreserving N.carrier Q) hγ hK
      (supplies_inf_totallyProper.mono fun _ _ h ↦ IndexedRows.rowPreserving_of_totallyProper h) h
  by_cases h' : γ ∈ nexts M
  · exact IndexedRows.rowPreserving_of_totallyProper (withFree_totallyProper hγ hK h h')
  · exact stage_rest (Φ := fun N Q ↦ IndexedRows.RowPreserving N.carrier Q) hγ hK hA h h'

/-- **No uncountable `Q`-sets with free sequences.** If the iterands of `A` satisfy the isomorphism
condition and their copies are row preserving, then there is no uncountable `Q`-set in the last
model of `withFree B A`. -/
theorem not_existsQSetIn_withFree (hCH : CHIn M.carrier)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hA' : Supplies (copyChoice A).orders.spec fun N Q ↦ IndexedRows.RowPreserving N.carrier Q)
    {G : Set ZFSet.{u}} (hG : IsGeneric (full (withFree B A)) G) :
    ¬ ExistsQSetIn (finalModel hG).carrier :=
  not_existsQSetIn_of_rowPreserving (allPic_withFree B hA) hCH (rowPreserving_withFree B hA') hG

/-- **No uncountable `Q`-sets with free sequences and without Souslin trees**, if every iterand of
`A` is totally proper or countable. -/
theorem not_existsQSetIn_withTree (hCH : CHIn M.carrier)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hA' : Supplies A fun N Q ↦ TotallyProper N.carrier Q ∨ IsCountableIn N.carrier Q.P)
    {G : Set ZFSet.{u}} (hG : IsGeneric (full (withFree B (withTree B A))) G) :
    ¬ ExistsQSetIn (finalModel hG).carrier :=
  not_existsQSetIn_withFree B hCH (supplies_withTree_isPicIn (B := B) hA)
    (supplies_copy_indexedRowPreserving (supplies_mix _
      ((supplies_guess_isPicIn _ B).mono fun _ _ h ↦ .inl h.2) hA')) hG

end TopologyByExample.Forcing.FarRelationRows
