/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreePoset.Poset
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Layer028
import all TopologyByExample.Forcing.Layer023

/-!
# The number of countable subsets

Under CH, a set of size at most `ℵₙ₊₁` has at most `ℵₙ₊₁` countable subsets.

* `size_product`: the product of two sets of size at most `ℵₙ`.
* `size_countable_subsets`: the countable subsets of a set of size at most `ℵₙ₊₁`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

open TreePoset (ctbl ctbl_mem mem_ctbl)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X Y : ZFSet.{u}}

/-- Product of two sets bounded by the same infinite cardinal. -/
theorem size_product (n : ℕ) (hX : X ∈ V) (hY : Y ∈ V)
    (hx : HasInjectionIn V X (alephNatIn V n)) (hy : HasInjectionIn V Y (alephNatIn V n)) :
    HasInjectionIn V (ZFSet.prod X Y) (alephNatIn V n) := by
  have hκ := alephNatIn_mem (M := V) n
  exact hasInjectionIn_trans (prod_mem hX hY) (prod_mem hκ hκ) hκ
    (hasInjectionIn_prod_map hX hY hκ hκ hx hy)
    (hasInjectionIn_card_prod_self hκ (isCardinalIn_alephNatIn n) (omega_subset_alephNatIn n))

/-- The same cardinal bound holds for countable subsets under CH. -/
theorem size_countable_subsets (n : ℕ) (hCH : CHIn V) (hX : X ∈ V)
    (hx : HasInjectionIn V X (alephNatIn V (n + 1))) :
    HasInjectionIn V (ctbl V X) (alephNatIn V (n + 1)) := by
  have hκ := alephNatIn_mem (M := V) (n + 1)
  have hw := omega_subset_alephNatIn (M := V) (n + 1)
  have hF := funsIn_mem omega_mem hX
  have hFκ := hasInjectionIn_trans hF (funsIn_mem omega_mem hκ) hκ
    (hasInjectionIn_funsIn_of_codomain omega_mem hX hκ hx)
    (hasInjectionIn_funsIn_omega_alephNat_of_ch hCH n)
  obtain ⟨R, hm, hf, hd, he⟩ := mkFuncIn_mem hF
    (fun _ h ↦ ran_mem (trans hF h)) definable2_rangeMap
  have hr := ran_mem hm
  have hR := hasInjectionIn_trans hr hF hκ
    (hd ▸ hasInjectionIn_ran_of_func (dom_mem hm) hm hf.isFunc_dom_ran) hFκ
  have h0 := singleton_mem (empty_mem V)
  have h0' : HasInjectionIn V ({∅} : ZFSet.{u}) (alephNatIn V (n + 1)) :=
    hasInjectionIn_of_subset h0 fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hw ZFSet.omega_zero
  refine hasInjectionIn_trans (ctbl_mem hX) (union_mem h0 hr) hκ
    (hasInjectionIn_of_subset (ctbl_mem hX) ?_)
    (hasInjectionIn_union_of_card hκ (isCardinalIn_alephNatIn (n + 1)) hw h0 hr h0' hR)
  intro A ha
  obtain ⟨ham, hs, hc⟩ := (mem_ctbl hX).mp ha
  rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨a, ha⟩
  · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_singleton.mpr rfl))
  obtain ⟨f, hf', hr⟩ := exists_funsIn_ran_eq_of_isCountableIn ham hX hs hc ha
  refine ZFSet.mem_union.mpr (.inr (mem_ran.mpr ⟨f, ?_⟩))
  rw [← hr, ← he f hf']
  exact pair_apply_mem hf (by rw [hd]; exact hf')

end TopologyByExample.Forcing
