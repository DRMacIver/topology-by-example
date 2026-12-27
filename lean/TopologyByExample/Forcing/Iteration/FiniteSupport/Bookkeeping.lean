/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Recursion
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Stage
import TopologyByExample.Forcing.Iteration.Listing

/-!
# Bookkeeping functions for finite support iterations

* `FSFrame.emptyName`: a name for the empty relation, which is never used.
* `FSFrame.cccPreorders_hasInjectionIn_names`: if `L ^ ω₁ = L`, then there are at most `L` names for
  relations on `ω₁` in an iteration of length `L`.
* `FSFrame.cccPreorders_exists_book`: then there is a function on `L` which has each name as value
  at arbitrarily late stages.
* `FSFrame.cccPreorders_exists_restricted_book`: given a definable condition, there is a book which
  only uses names with this condition, and which has each name that satisfies the condition at all
  late stages as value at arbitrarily late stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FSFrame

open TransitiveModel

section

variable {M : Set ZFSet.{u}} [TransitiveModel M] (I : FSFrame M)

/-- A name for the empty relation. -/
@[expose] def emptyName : ZFSet.{u} := ZFSet.prod (ZFSet.prod I.W I.W) {∅}

/-- The name for the empty relation is a nice name. -/
theorem emptyName_mem : I.emptyName ∈ I.names := by
  have hww := prod_mem I.W_mem I.W_mem
  have hP := I.conds_mem I.L_mem
  refine (mem_funsIn hww (cntSubsetsIn_mem hP)).mpr ⟨prod_mem hww (singleton_mem (empty_mem M)),
    fun z hz ↦ ?_, fun u hu ↦ ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hu, ZFSet.mem_singleton.mpr rfl⟩,
      fun y hy ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
  obtain ⟨u, hu, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hu, ZFSet.mem_singleton.mp hy ▸ (mem_cntSubsetsIn hP).mpr
    ⟨empty_mem M, ZFSet.empty_subset _, isCountableIn_empty⟩⟩

/-- The name for the empty relation is never used. -/
theorem not_good_emptyName {book α : ZFSet.{u}} (hα : α ∈ insert I.L I.L) :
    ¬ I.Good α (I.le book α) I.emptyName := fun h ↦ by
  have h0 := I.empty_mem_conds (I.stage_mem hα)
  obtain ⟨r, -, -, t, ht, -⟩ := (I.good_preorder h).1 ∅ I.zero ∅ h0 (I.le_empty hα h0)
  obtain ⟨-, hf⟩ := (mem_funsIn (prod_mem I.W_mem I.W_mem) (cntSubsetsIn_mem
    (I.conds_mem I.L_mem))).mp I.emptyName_mem
  have := pair_apply_mem (isFunction_of_isFunc hf) (dom_eq_of_isFunc hf ▸
    ZFSet.pair_mem_prod.mpr ⟨I.zero, I.zero⟩)
  rw [ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp this).2] at ht
  exact ZFSet.notMem_empty _ ht

end

variable {M : Set ZFSet.{u}} [TransitiveModel M] {L : ZFSet.{u}} (hLM : L ∈ M)
  (ho : ZFSet.IsOrdinal L)

/-- If `L ^ ω₁ = L`, then there are at most `L` names. -/
theorem cccPreorders_hasInjectionIn_names (hc : IsCardinalIn M L) (h1 : aleph1In M ⊆ L)
    (hp : HasInjectionIn M (funsIn M (aleph1In M) L) L) :
    HasInjectionIn M (cccPreorders hLM ho).names L := by
  have hw : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hww := prod_mem hw hw
  have hω1 : ZFSet.omega.{u} ⊆ aleph1In M := omega_subset_aleph1In
  have hωL := hω1.trans h1
  have h0 := hωL ZFSet.omega_zero
  have hP : finPartialFunsIn M L (aleph1In M) ∈ M := finPartialFunsIn_mem hLM hw
  have hC := cntSubsetsIn_mem hP
  have hCi := hasInjectionIn_cntSubsetsIn hLM hωL (hasInjectionIn_trans (funsIn_mem hW hLM)
    (funsIn_mem hw hLM) hLM (hasInjectionIn_funsIn_of_domain_inj hW hw hLM h0
      (hasInjectionIn_of_subset hW hω1)) hp) hP (hasInjectionIn_finPartialFunsIn hLM hw hLM hc hωL
        (hasInjectionIn_refl hLM) (hasInjectionIn_of_subset hw h1))
  exact hasInjectionIn_trans (funsIn_mem hww hC) (funsIn_mem hww hLM) hLM
    (hasInjectionIn_funsIn_of_codomain hww hC hLM hCi) (hasInjectionIn_trans (funsIn_mem hww hLM)
      (funsIn_mem hw hLM) hLM (hasInjectionIn_funsIn_of_domain_inj hww hw hLM h0
        (hasInjectionIn_card_prod_self hw isCardinalIn_aleph1In hω1)) hp)

/-- **Bookkeeping.** If there are at most `L` names, then there is a function on `L` which has each
name as value at arbitrarily late stages. -/
theorem cccPreorders_exists_book (hc : IsCardinalIn M L) (h1 : aleph1In M ⊆ L)
    (hp : HasInjectionIn M (funsIn M (aleph1In M) L) L) :
    ∃ book ∈ M, ZFSet.IsFunc L (cccPreorders hLM ho).names book ∧
      ∀ F ∈ (cccPreorders hLM ho).names, ∀ α₀ ∈ L, ∃ α ∈ L, α₀ ∈ α ∧ apply book α = F :=
  exists_cofinal_listing_of_isCardinalIn hLM hc (omega_subset_aleph1In.trans h1)
    (cccPreorders hLM ho).names_mem (cccPreorders hLM ho).emptyName_mem
    (cccPreorders_hasInjectionIn_names hLM ho hc h1 hp)

/-- **Bookkeeping for a definable class of iterands.** Let `A` be a definable condition on a stage,
its order and a name. If there are at most `L` names, then there is a book such that every name
that is used satisfies `A`, and which has each name that satisfies `A` at all late stages as value
at arbitrarily late stages. -/
theorem cccPreorders_exists_restricted_book (hc : IsCardinalIn M L) (h1 : aleph1In M ⊆ L)
    (hp : HasInjectionIn M (funsIn M (aleph1In M) L) L)
    {A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hA : Definable3 M fun α l F ↦
      α ∈ L ∧ F ∈ (cccPreorders hLM ho).names ∧ A α l F) :
    ∃ book ∈ M, ZFSet.IsFunc L (cccPreorders hLM ho).names book ∧
      (∀ β ∈ L, (cccPreorders hLM ho).Good β ((cccPreorders hLM ho).le book β) (apply book β) →
        A β ((cccPreorders hLM ho).le book β) (apply book β)) ∧
      ∀ F ∈ (cccPreorders hLM ho).names, ∀ α₀ ∈ L,
        (∀ α ∈ L, α₀ ∈ α → A α ((cccPreorders hLM ho).le book α) F) →
          ∃ α ∈ L, α₀ ∈ α ∧ apply book α = F := by
  let I : FSFrame M := cccPreorders hLM ho
  obtain ⟨raw, hr, hrf, hh⟩ := cccPreorders_exists_book hLM ho hc h1 hp
  obtain ⟨b, hb, hbf, hbA, hbh⟩ := I.exists_restricted_book I.emptyName_mem hr hrf hh hA
  exact ⟨b, hb, hbf, fun β hβ hg ↦ ((hbA β hβ).resolve_left fun h ↦ I.not_good_emptyName
    (ZFSet.mem_insert_of_mem _ hβ) (h ▸ hg)).2.2, fun F hF α₀ hα₀ h ↦ hbh F hF α₀ hα₀
      fun α hα h' ↦ ⟨hα, hF, h α hα h'⟩⟩

end TopologyByExample.Forcing.FSFrame
