/-
Copyright (c) 2026 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.LimitDensity
public import TopologyByExample.Forcing.Iteration.FiniteSupport.SuccessorDensity

/-!
# Density of finite-support iterations

Vinicius de Oliveira Rodrigues, *Teoria dos Conjuntos* (26 November 2026),
[Theorem 16.4.12, p. 469](https://vo-rodrigues.github.io/settheory/settheory.pdf#page=479).

If the density of each iterand is forced to be at most the infinite ground
cardinal `κ`, the density at stage `γ` is at most `max(κ, |γ|)` in the ground.
Neither the size of the label set nor preservation of cardinals is assumed.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.FSFrame

open TransitiveModel

variable {M : CTM.{u}} (I : FSFrame M.carrier) {book γ κ μ : ZFSet.{u}}
  (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book)

/-- An infinite ground cardinal bounding the stage and the index set for the
iterands bounds the density of the finite-support order at that stage. -/
theorem density_of_bound (hκ : κ ∈ M.carrier) (hne : κ.Nonempty)
    (hμ : μ ∈ M.carrier) (hc : IsCardinalIn M.carrier μ) (hω : ZFSet.omega.{u} ⊆ μ)
    (hk : HasInjectionIn M.carrier κ μ) (hγ : γ ∈ insert I.L I.L)
    (hi : HasInjectionIn M.carrier γ μ)
    (hs : ∀ β (hβ : β ∈ γ), I.StageDensity hb hbf κ (I.stage_subset hγ hβ)) :
    (I.poset book hb hbf γ hγ).HasDenseSubset μ := by
  induction γ using ZFSet.inductionOn with
  | _ γ ih =>
  by_cases h0 : γ = ∅
  · subst γ
    let P := I.poset book hb hbf ∅ hγ
    refine P.hasDenseSubset_of_le_all hμ (hω ZFSet.omega_zero) P.one_mem_P fun p hp ↦ ?_
    have he : p = ∅ := (ZFSet.eq_empty p).mpr fun z hz ↦ by
      obtain ⟨a, ha, _⟩ := ZFSet.mem_prod.mp (((I.mem_conds (empty_mem M.carrier)).mp hp).2.1 hz)
      exact ZFSet.notMem_empty _ ha
    rw [he]
    exact .refl P.one_mem_P
  have ho := I.ordinal hγ
  have hγM := I.stage_mem hγ
  have hprev (β) (hβ : β ∈ γ) :
      (I.poset book hb hbf β (I.stage_of_mem hγ hβ)).HasDenseSubset μ :=
    ih β hβ (I.stage_of_mem hγ hβ)
      (hasInjectionIn_trans (trans hγM hβ) hγM hμ
        (hasInjectionIn_of_subset (trans hγM hβ) (ho.isTransitive _ hβ)) hi)
      fun ξ hξ ↦ hs ξ (ho.isTransitive _ hβ hξ)
  by_cases hl : ∀ β ∈ γ, insert β β ∈ γ
  · exact I.density_limit hb hbf hγ ⟨ho, h0, hl⟩ hμ hc hω hi hprev
  push Not at hl
  obtain ⟨β, hβ, hn⟩ := hl
  have he := eq_succ_of_notMem ho hβ hn
  subst γ
  obtain ⟨D, hD, hsub, hd, hbnd⟩ := I.density_succ hb hbf (I.stage_subset hγ hβ) hγ
    hμ hκ hne (hprev β hβ) (hs β hβ)
  exact ⟨D, hD, hsub, hd, hasInjectionIn_trans hD (prod_mem hμ hκ) hμ hbnd
    (hasInjectionIn_prod_of_bounds hμ hc hω hμ hκ (hasInjectionIn_refl hμ) hk)⟩

/-- Rodrigues's Theorem 16.4.12. The larger of the two initial ordinals
`κ` and `cardIn M.carrier γ` is their union. The dense set and its injection
into this maximum both belong to the ground. -/
theorem dense_bound_of_size (hκ : κ ∈ M.carrier) (hc : IsCardinalIn M.carrier κ)
    (hω : ZFSet.omega.{u} ⊆ κ) (hγ : γ ∈ insert I.L I.L)
    (hs : ∀ β (hβ : β ∈ γ), I.StageDensity hb hbf κ (I.stage_subset hγ hβ)) :
    ∃ D ∈ M.carrier, D ⊆ I.conds γ ∧ (I.poset book hb hbf γ hγ).IsDense D ∧
      HasInjectionIn M.carrier D (κ ∪ cardIn M.carrier γ) := by
  have hγM := I.stage_mem hγ
  have hcard := cardIn_mem hγM
  have hμ := union_mem hκ hcard
  have hmax : IsCardinalIn M.carrier (κ ∪ cardIn M.carrier γ) := by
    rcases ord_union_eq_left_or_right hc.1 (isOrdinal_cardIn hγM) with ⟨he, _⟩ | ⟨he, _⟩
    · rw [he]
      exact hc
    · rw [he]
      exact isCardinalIn_cardIn hγM
  exact I.density_of_bound hb hbf hκ ⟨∅, hω ZFSet.omega_zero⟩ hμ hmax
    (fun _ hx ↦ ZFSet.mem_union.mpr (.inl (hω hx)))
    (hasInjectionIn_of_subset hκ fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)) hγ
    (hasInjectionIn_trans hγM hcard hμ (hasInjectionIn_cardIn hγM)
      (hasInjectionIn_of_subset hcard fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx))) hs

end TopologyByExample.Forcing.FSFrame
