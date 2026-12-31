/-
Copyright (c) 2026 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Cardinals.Unions
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Order
public import TopologyByExample.Forcing.Poset.Density
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Dense subsets at limits of finite-support iterations

The recursion graph of the orders permits a single choice of earlier dense
sets inside the ground. The stage maps are inclusions of finite functions,
so the union needs no translation. Every finite domain is bounded at a limit,
even at countable cofinality.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.FSFrame

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] (I : FSFrame M) {book γ μ : ZFSet.{u}}
  (hb : book ∈ M) (hbf : ZFSet.IsFunc I.L I.names book) (hγ : γ ∈ insert I.L I.L)

/-- Collect the preceding dense sets into one function of the ground, retaining
a common bound on their sizes. -/
theorem exists_dense_family (hμ : μ ∈ M)
    (ih : ∀ β (hβ : β ∈ γ), (I.poset book hb hbf β (I.stage_of_mem hγ hβ)).HasDenseSubset μ) :
    ∃ F ∈ M, ZFSet.IsFunc γ (powersetIn M (I.conds γ)) F ∧
      ∀ β (hβ : β ∈ γ), apply F β ⊆ I.conds β ∧
        (I.poset book hb hbf β (I.stage_of_mem hγ hβ)).IsDense (apply F β) ∧
        HasInjectionIn M (apply F β) μ := by
  let L := wfRecGraph (I.step book) (insert I.L I.L)
  let R (β D : ZFSet.{u}) := D ⊆ I.conds β ∧
    (∀ p ∈ I.conds β, ∃ q ∈ D, ZFSet.pair q p ∈ apply L β) ∧ HasInjectionIn M D μ
  have hr : Definable2 M R := by
    unfold Definable2 R
    exact .and (.subset' (.var 1) (I.defTerm_conds (.var 0))) (.and
      (.ball' (I.defTerm_conds (.var 0)) (.bex' (.var 2)
        (.mem' (.pair (.var 0) (.var 1)) (.apply (.const (I.le_graph_mem hb)) (.var 2)))))
      (definable_hasInjectionIn.app (.var 1) (.const hμ)))
  have he (β) (hβ : β ∈ γ) : apply L β = I.le book β :=
    (wfRecGraph_props _ _).2.2 β (I.stage_of_mem hγ hβ)
  have hγM := I.stage_mem hγ
  have hp := I.conds_mem hγM
  obtain ⟨F, hF, hf, hs⟩ := exists_selector_of_definable hγM (powersetIn_mem hp) hr
    fun β hβ ↦ by
      obtain ⟨D, hD, hsub, hd, hi⟩ := ih β hβ
      have h := I.conds_mono (trans hγM hβ) hγM ((I.ordinal hγ).isTransitive _ hβ)
      refine ⟨D, (mem_powersetIn hp).mpr ⟨hD, fun _ hx ↦ h (hsub hx)⟩, ?_⟩
      unfold R
      rw [he β hβ]
      exact ⟨hsub, hd, hi⟩
  refine ⟨F, hF, hf, fun β hβ ↦ ?_⟩
  have h := hs β hβ
  unfold R at h
  rw [he β hβ] at h
  exact h

/-- At a limit the union of any family of dense subsets of the earlier
orders is dense. A condition and its refinement both lie in an earlier order. -/
theorem isDense_sUnion_of_limit (hl : IsLimitOrdinal γ) {F A : ZFSet.{u}}
    (hf : ZFSet.IsFunc γ A F)
    (hd : ∀ β (hβ : β ∈ γ), (I.poset book hb hbf β (I.stage_of_mem hγ hβ)).IsDense
      (apply F β)) :
    (I.poset book hb hbf γ hγ).IsDense (ZFSet.sUnion (ran F)) := by
  intro p hp
  have hγM := I.stage_mem hγ
  have hdom := ((I.mem_conds_iff hγM hγM subset_rfl).mp hp).2
  obtain ⟨β, hβ, hbnd⟩ := exists_bound_finite_subset_limit hl.1 hl.2.1 hl.2.2 hdom
    ((I.mem_conds hγM).mp hp).2.2.2
  have hsub := hl.1.isTransitive _ hβ
  have hp' := (I.mem_conds_iff (trans hγM hβ) hγM hsub).mpr ⟨hp, hbnd⟩
  obtain ⟨q, hq, hle⟩ := hd β hβ p hp'
  exact ⟨q, ZFSet.mem_sUnion.mpr ⟨_, apply_mem_ran_of_isFunc hf hβ, hq⟩,
    (I.iter_le_iff_of_mem hγ (I.stage_of_mem hγ hβ) hsub hle.mem_left hp').mpr hle⟩

/-- An infinite cardinal bounding the length and all earlier densities
bounds the density of the limit order. -/
theorem density_limit (hl : IsLimitOrdinal γ) (hμ : μ ∈ M) (hc : IsCardinalIn M μ)
    (hω : ZFSet.omega.{u} ⊆ μ) (hi : HasInjectionIn M γ μ)
    (ih : ∀ β (hβ : β ∈ γ), (I.poset book hb hbf β (I.stage_of_mem hγ hβ)).HasDenseSubset μ) :
    (I.poset book hb hbf γ hγ).HasDenseSubset μ := by
  obtain ⟨F, hF, hf, hd⟩ := I.exists_dense_family hb hbf hγ hμ ih
  refine ⟨_, sUnion_mem (ran_mem hF), ?_,
    I.isDense_sUnion_of_limit hb hbf hγ hl hf (fun β hβ ↦ (hd β hβ).2.1),
    hasInjectionIn_sUnion_of_indexed_card hμ hc hω (I.stage_mem hγ) hi hF
      (isFunction_of_isFunc hf) (dom_eq_of_isFunc hf) (fun β hβ ↦ (hd β hβ).2.2)⟩
  intro p hp
  obtain ⟨D, hD, h⟩ := ZFSet.mem_sUnion.mp hp
  exact ((mem_powersetIn (I.conds_mem (I.stage_mem hγ))).mp (ran_subset_of_isFunc hf hD)).2 h

end TopologyByExample.Forcing.FSFrame
