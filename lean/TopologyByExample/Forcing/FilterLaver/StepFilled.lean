/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterLaver.FillBook
public import TopologyByExample.Forcing.FilterLaver.StepIterand
public import TopologyByExample.Forcing.FilterLaver.StepReflect
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.SequentialModels.GuessedSets
import TopologyByExample.Forcing.ProperModels.LimitStages

/-!
# Bookkeeping on stationary sets and filling

Over a model of GCH with the diamond principle for stationary systems there is a function which
gives each small set at some closed stage of uncountable cofinality, for each test, and which
gives the empty set at the other stages. If it is used in the iteration which fills families and
prolongs a tower, then in the last model each sequential family of `ℵ₁` sets of natural numbers
has an infinite pseudo-intersection.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FilterLaver.Iteration

open TransitiveModel MillerReflect ProperIteration StageReflect TrivialAutomorphisms OCAZFC
open PartitionForcing PPointLimit CoidealTree CreatureTower

/-- **Bookkeeping on the support of a guessing sequence.** If the guesses are empty off `U`,
the small sets can be scheduled at closed stages in `U`. -/
theorem exists_stationary_book_on {M : Set ZFSet.{u}} [TransitiveModel M] (hGCH : GCHIn M)
    {U g : ZFSet.{u}} (hg : g ∈ M) (hgg : IsGuessingSequence M g)
    (hU : ∀ α ∈ aleph2In M, α ∉ U → ZFSet.pair α ∅ ∈ g) :
    ∃ b ∈ M, (∀ β, entry b β ≠ ∅ → IsLimitOrdinal β) ∧
      GuessesAtClosedStages M b U := by
  have h2 := aleph2In_mem (M := M)
  have hN := small_mem (V := M)
  have h0 := empty_mem M
  have hG := powersetIn_mem (prod_mem h2 h2)
  have hcb := definable1_countablyBounded (M := M)
  obtain ⟨E, hE, hEf, hEs⟩ := hasSurjectionIn_of_hasInjectionIn hN h2 small_empty
    (small_card hGCH)
  obtain ⟨hgf, hgs⟩ := hgg
  let D (α F : ZFSet.{u}) : Prop := CountablyBounded M α ∧ ∃ i ∈ aleph2In M,
    ∃ Γ ∈ powersetIn M (ZFSet.prod (aleph2In M) (aleph2In M)),
      ZFSet.pair α Γ ∈ g ∧ ZFSet.pair ∅ i ∈ Γ ∧ ZFSet.pair i F ∈ E
  have hDd : Definable2 M D := by
    unfold D
    zfdef [hcb]
  obtain ⟨b, hb, hbf, hbs⟩ := exists_selector_of_definable h2 hN
    (P := fun α F ↦ D α F ∨ (F = ∅ ∧ ¬ ∃ F' ∈ PartitionForcing.Small M, D α F')) (by zfdef [hDd])
      fun α _ ↦ by
        by_cases h : ∃ F' ∈ PartitionForcing.Small M, D α F'
        · obtain ⟨F, hF, h⟩ := h
          exact ⟨F, hF, .inl h⟩
        · exact ⟨∅, small_empty, .inr ⟨rfl, h⟩⟩
  have hbi := isFunction_of_isFunc hbf
  have hbe {α : ZFSet.{u}} (hα : α ∈ aleph2In M) : entry b α = apply b α :=
    entry_eq hbi ((pair_mem_iff_eq_apply hbf hα).mpr rfl)
  refine ⟨b, hb, fun β hβ ↦ ?_, fun F hF P hP ↦ ?_⟩
  · obtain ⟨z, hz⟩ : ∃ z, z ∈ entry b β := by
      by_contra h
      exact hβ (ZFSet.eq_empty _ |>.mpr fun z hz ↦ h ⟨z, hz⟩)
    obtain ⟨y, hy, hzy⟩ := mem_entry.mp hz
    have hβκ := (ZFSet.pair_mem_prod.mp (hbf.1 hy)).1
    rcases hbs β hβκ with h | h
    · exact isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hβκ) (trans h2 hβκ) h.1
    · exact (hβ ((hbe hβκ).trans h.1)).elim
  obtain ⟨i, hi, hiF⟩ := hEs F hF
  have hf : ZFSet.IsFunc (aleph2In M) (aleph2In M) (ZFSet.prod (aleph2In M) {i}) := by
    refine ⟨fun p hp ↦ ?_, fun x hx ↦ ⟨i, ZFSet.pair_mem_prod.mpr
      ⟨hx, ZFSet.mem_singleton.mpr rfl⟩, fun y hy ↦
        ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mp hy ▸ hi⟩
  obtain ⟨α, hα, hbα, hcl, hgα⟩ := hgs _ (prod_mem h2 (singleton_mem (trans h2 hi))) hf P
    hP.definable hP.cofinal hP.mono
  have h0α : ∅ ∈ α := by
    have hl := isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hα) (trans h2 hα) hbα
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem ZFSet.omega_zero) hl.1 with
      h | h | h
    exacts [h, (hl.2.1 h.symm).elim, (ZFSet.notMem_empty _ h).elim]
  have hp : ZFSet.pair α (apply g α) ∈ g := (pair_mem_iff_eq_apply hgf hα).mpr rfl
  have hval : ZFSet.pair ∅ i ∈ apply g α := by
    rw [hgα]
    exact pair_mem_restrict.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨isOrdinal_aleph2In.isTransitive _ hα h0α, ZFSet.mem_singleton.mpr rfl⟩, h0α⟩
  have hu : α ∈ U := by
    by_contra h
    exact ZFSet.notMem_empty _ (((pair_mem_iff_eq_apply hgf hα).mp (hU α hα h)).symm ▸ hval)
  refine ⟨α, hα, hbα, hcl, hu, (hbe hα).trans ?_⟩
  rcases hbs α hα with ⟨-, j, -, Γ, -, h1, h3, h4⟩ | ⟨-, h⟩
  · obtain rfl := (pair_mem_iff_eq_apply hgf hα).mp h1
    rw [hgα] at h3
    obtain rfl := ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp (pair_mem_restrict.mp h3).1).2
    exact (isFunction_of_isFunc hEf).2 _ _ _ h4 hiF
  · exact (h ⟨F, hF, hbα, i, hi, _, apply_mem_codomain hgf hα, hp, hval, hiF⟩).elim

/-- **Bookkeeping on stationary sets.** One function gives each small set at some stage of
uncountable cofinality which is closed under any given test, and gives the empty set at the
successor stages. -/
theorem exists_stationary_book {M : Set ZFSet.{u}} [TransitiveModel M] (hGCH : GCHIn M)
    (hD : DiamondStatIn M) :
    ∃ b ∈ M, (∀ β, entry b β ≠ ∅ → IsLimitOrdinal β) ∧
      GuessesAtClosedStages M b := by
  obtain ⟨g, hg, hgg⟩ := OCAZFC.exists_guessing_sequence hD
  exact exists_stationary_book_on hGCH hg hgg fun _ h h' ↦ (h' h).elim

section Filling

variable {M : CTM.{u}} {J b : ZFSet.{u}} {B : CSIterSpec M (aleph2In M.carrier)}

/-- **Filling.** If the names for the families are given at closed stages, then each sequential
family of `ℵ₁` sets in the last model has an infinite pseudo-intersection. -/
theorem sequentialFamiliesFilledIn_mix (hCH : CHIn M.carrier)
    (hE : evens (aleph2In M.carrier) ∈ M.carrier) (hne : (aleph1In M.carrier).Nonempty)
    (hJ : J ∈ M.carrier) (hJc : IsCoding J) (hb : b ∈ M.carrier)
    (hbl : ∀ β, entry b β ≠ ∅ → IsLimitOrdinal β)
    (hbs : GuessesAtClosedStages M.carrier b)
    (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q)
    (hPs : (csIterPoset M (mix (fillSpec hE aleph1In_mem hne hJ hJc hb) B hE)
      (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (StageReflect.full (mix (fillSpec hE aleph1In_mem hne hJ hJc hb) B hE)) G) :
    SequentialFamiliesFilledIn (M.extend _ hG).carrier := by
  let S := mix (fillSpec hE aleph1In_mem hne hJ hJc hb) B hE
  have hAll : AllPic S := allPic_mix hE (supplies_fillSpec_isPicIn hE aleph1In_mem hne hJ hJc hb) hB
  have hU := usesSteps_mix hE aleph1In_mem hne hJ hJc hb hB
  have hsp := (isEvenPart_fillSpec aleph1In_mem hne hJ hJc hb hE hbl).spaced
  refine filled_of_guesses hAll hCH hbs hPs hG fun α hα hcb K hK hs H hH ↦ ?_
  have hαE : α ∈ evens (aleph2In M.carrier) := mem_evens_of_isLimitOrdinal hα
    (isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hα)
      (trans aleph2In_mem hα) hcb)
  exact isFilledIn_fillSpec hE aleph1In_mem hne hJ hJc hb hα hαE hK
    (selectiveAt hU hsp α hα hαE K hK) hs hH

end Filling

end TopologyByExample.Forcing.FilterLaver.Iteration
