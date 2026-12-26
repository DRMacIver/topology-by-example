/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterLaver.StepIterand
public import TopologyByExample.Forcing.FilterLaver.StepReflect
public import TopologyByExample.Forcing.FilterLaver.Stationary
public import TopologyByExample.Forcing.FilterLaver.Filled
import all TopologyByExample.Forcing.FilterLaver.Filled
import TopologyByExample.Forcing.PartitionForcing.Different.Avoid
import TopologyByExample.Forcing.ProperModels.LimitStages

/-!
# Bookkeeping on stationary sets and filling

Over a model of GCH with the diamond principle for stationary systems there is a function which
gives each small set at some closed stage of uncountable cofinality, for each test, and which
gives the empty set at the other stages. If it is used in the iteration which fills families and
prolongs a tower, then in the last model each sequential family of `ℵ₁` sets of natural numbers
has an infinite pseudo-intersection.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FilterLaver.Iteration

open TransitiveModel MillerReflect ProperIteration StageReflect TrivialAutomorphisms OCAZFC
open PartitionForcing PPointLimit CoidealTree

/-- A stage whose countable subsets are bounded is a limit. -/
theorem isLimitOrdinal_of_countablyBounded {M : Set ZFSet.{u}} [TransitiveModel M] {α : ZFSet.{u}}
    (hα : ZFSet.IsOrdinal α) (hαM : α ∈ M) (h : CountablyBounded M α) : IsLimitOrdinal α := by
  rcases ordinal_cases hα with rfl | ⟨c, rfl⟩ | hl
  · obtain ⟨β, hβ⟩ := countablyBounded_nonempty h
    exact (ZFSet.notMem_empty _ hβ).elim
  · have hc : c ∈ zfSucc c := ZFSet.mem_insert _ _
    obtain ⟨β, hβ, hs⟩ := h {c} (singleton_mem (trans hαM hc))
      (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hc) (isCountableIn_singleton (trans hαM hc))
    have hcβ := hs (ZFSet.mem_singleton.mpr rfl)
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | hβ
    exacts [(ZFSet.mem_irrefl _ hcβ).elim, (ZFSet.mem_asymm hcβ hβ).elim]
  · exact hl

/-- **Bookkeeping on stationary sets.** One function gives each small set at some stage of
uncountable cofinality which is closed under any given test, and gives the empty set at the
successor stages. -/
theorem exists_stationary_book {M : Set ZFSet.{u}} [TransitiveModel M] (hGCH : GCHIn M)
    (hD : DiamondStatIn M) :
    ∃ b ∈ M, (∀ β, entry b β ≠ ∅ → IsLimitOrdinal β) ∧
      ∀ F ∈ PartitionForcing.Small M, ∀ P, ClosureTest M P →
        ∃ α ∈ aleph2In M, CountablyBounded M α ∧ ClosedFor P α ∧ entry b α = F := by
  have h2 := aleph2In_mem (M := M)
  have hN := small_mem (V := M)
  have h0 := empty_mem M
  have hG := powersetIn_mem (prod_mem h2 h2)
  have hcb := definable1_countablyBounded (M := M)
  obtain ⟨E, hE, hEf, hEs⟩ := hasSurjectionIn_of_hasInjectionIn hN h2 small_empty
    (small_card hGCH)
  obtain ⟨g, hg, hgf, hgs⟩ := OCAZFC.exists_guessing_sequence hD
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
    entry_eq hbi ((pair_mem_iff_apply hbf hα).mpr rfl)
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
  refine ⟨α, hα, hbα, hcl, (hbe hα).trans ?_⟩
  have h0α : ∅ ∈ α := by
    have hl := isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hα) (trans h2 hα) hbα
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem ZFSet.omega_zero) hl.1 with
      h | h | h
    exacts [h, (hl.2.1 h.symm).elim, (ZFSet.notMem_empty _ h).elim]
  have hp : ZFSet.pair α (apply g α) ∈ g := (pair_mem_iff_apply hgf hα).mpr rfl
  have hval : ZFSet.pair ∅ i ∈ apply g α := by
    rw [hgα]
    exact pair_mem_restrict.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨isOrdinal_aleph2In.isTransitive _ hα h0α, ZFSet.mem_singleton.mpr rfl⟩, h0α⟩
  rcases hbs α hα with ⟨-, j, -, Γ, -, h1, h3, h4⟩ | ⟨-, h⟩
  · obtain rfl := (pair_mem_iff_apply hgf hα).mp h1
    rw [hgα] at h3
    obtain rfl := ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp (pair_mem_restrict.mp h3).1).2
    exact (isFunction_of_isFunc hEf).2 _ _ _ h4 hiF
  · exact (h ⟨F, hF, hbα, i, hi, _, apply_mem_codomain hgf hα, hp, hval, hiF⟩).elim

section Filling

variable {M : CTM.{u}} {J b : ZFSet.{u}} {B : CSIterSpec M (aleph2In M.carrier)}

/-- **Filling.** If the names for the families are given at closed stages, then each sequential
family of `ℵ₁` sets in the last model has an infinite pseudo-intersection. -/
theorem sequentialFamiliesFilledIn_mix (hCH : CHIn M.carrier)
    (hE : evens (aleph2In M.carrier) ∈ M.carrier) (hne : (aleph1In M.carrier).Nonempty)
    (hJ : J ∈ M.carrier) (hJc : IsCoding J) (hb : b ∈ M.carrier)
    (hbl : ∀ β, entry b β ≠ ∅ → IsLimitOrdinal β)
    (hbs : ∀ F ∈ PartitionForcing.Small M.carrier, ∀ P, ClosureTest M.carrier P →
      ∃ α ∈ aleph2In M.carrier, CountablyBounded M.carrier α ∧ ClosedFor P α ∧ entry b α = F)
    (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q)
    (hPs : (csIterPoset M (mix (fillSpec hE aleph1In_mem hne hJ hJc hb) B hE)
      (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (StageReflect.full (mix (fillSpec hE aleph1In_mem hne hJ hJc hb) B hE)) G) :
    SequentialFamiliesFilledIn (M.extend _ hG).carrier := by
  let S := mix (fillSpec hE aleph1In_mem hne hJ hJc hb) B hE
  have hAll : AllPic S := allPic_mix hE (supplies_fillSpec_isPicIn hE aleph1In_mem hne hJ hJc hb) hB
  have hU := usesSteps_mix hE aleph1In_mem hne hJ hJc hb hB
  have hsp := (isEvenPart_fillSpec aleph1In_mem hne hJ hJc hb hE hbl).spaced
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have hN1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ProperIteration.iter_aleph1 hU.proper (ZFSet.mem_insert _ _) hG
  have hsub : ZFSet.omega.{u} ⊆ aleph1In M.carrier := omega_subset_alephNatIn 1
  have hw := omega_mem (M := M.carrier)
  have hZ := prod_mem h1 hw
  have hZ1 : HasInjectionIn M.carrier (ZFSet.prod (aleph1In M.carrier) ZFSet.omega)
      (aleph1In M.carrier) :=
    hasInjectionIn_trans hZ (prod_mem h1 h1) h1 (hasInjectionIn_prod_map h1 hw h1 h1
      (hasInjectionIn_of_subset h1 fun _ h ↦ h) (hasInjectionIn_of_subset hw hsub))
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In hsub)
  have hZs : ZFSet.prod (aleph1In M.carrier) ZFSet.omega ⊆ PartitionForcing.Small M.carrier :=
    fun z hz ↦ by
      have ho {i : ZFSet.{u}} (hi : i ∈ aleph1In M.carrier) :
          i ∈ PartitionForcing.Small M.carrier := ordinal_mem_heredCardLtIn h2 isCardinalIn_aleph2In
        (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hi)
      obtain ⟨i, hi, t, ht, rfl⟩ := ZFSet.mem_prod.mp hz
      exact small_pair (ho hi) (ho (hsub ht))
  intro v hv hs
  rw [hN1] at hs ⊢
  obtain ⟨F, hF, α₀, hα₀, hFv⟩ := Different.exists_smallName_of_small (hAll.aleph2CC hCH) hPs hG
    hZ hZs hZ1 hv
  obtain ⟨T, hP, hPs'⟩ := exists_closureTest_sequential hG hAll hCH (ground_subset hG h1) hv hs
  have hα₀M := trans h2 hα₀
  have hQ : ClosureTest M.carrier (fun x y ↦ ∀ i ∈ x, ∃ j ∈ y, α₀ ∈ j) :=
    .of_bound (R := fun _ j ↦ α₀ ∈ j) (by zfdef) fun _ _ ↦
      ⟨_, isLimitOrdinal_aleph2In.2.2 α₀ hα₀, ZFSet.mem_insert _ _⟩
  obtain ⟨α, hα, hcb, hcl, hbα⟩ := hbs F hF _ (hP.and hQ)
  have hαo := isOrdinal_aleph2In.mem hα
  have hαα : α₀ ⊆ α := by
    obtain ⟨γ, hγ⟩ := countablyBounded_nonempty hcb
    obtain ⟨δ, -, hγδ, -, h⟩ := hcl γ hγ
    obtain ⟨j, hj, hβj⟩ := h γ hγδ
    exact hαo.isTransitive _ (hαo.isTransitive _ hj hβj)
  have hsα := hPs' α hα hcb (hcl.mono fun _ _ h ↦ h.1)
  have hαE : α ∈ evens (aleph2In M.carrier) := mem_evens_of_isLimitOrdinal hα
    (isLimitOrdinal_of_countablyBounded hαo (trans h2 hα) hcb)
  have hK := ProperIteration.generic_upTo hG hα
  -- the family given at the stage
  have hvw (a) (ha : a ∈ aleph1In M.carrier) (n) (hn : n ∈ ZFSet.omega.{u}) : ZFSet.pair a n ∈ v ↔
      ZFSet.pair a n ∈ famOf (aleph1In M.carrier) (entry b α)
        (genericSet (P S (ZFSet.mem_insert_of_mem _ hα)) (ProperIteration.upTo (S := S) α G)) := by
    have hz := ZFSet.pair_mem_prod.mpr ⟨ha, hn⟩
    rw [hFv α hα hαα _ hz, famOf, ZFSet.mem_sep, and_iff_right hz, hbα]
    exact exists_congr fun p ↦ and_congr_left fun _ ↦ (mem_genericSet hK.subset).symm
  have hsα' := FilterLaver.isSequentialIn_congr hvw hsα
  obtain ⟨H, hH, -, hle, -⟩ := exists_coord_read hU hG hα hαE hα
  obtain ⟨X, hX, hXi, hXa⟩ := isFilledIn_fillSpec hE h1 hne hJ hJc hb hα hαE hK
    (selectiveAt hU hsp α hα hαE _ hK) hsα' hH
  refine ⟨X, hle hX, hXi, fun a ha ↦ ?_⟩
  obtain ⟨k, hk, h⟩ := hXa a ha
  exact ⟨k, hk, fun n hn hkn hnX ↦ (hvw a ha n hn).mpr (h n hn hkn hnX)⟩

end Filling

end TopologyByExample.Forcing.FilterLaver.Iteration
