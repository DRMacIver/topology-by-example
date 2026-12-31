/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Club.Amalgamate
public import TopologyByExample.Forcing.MarkedTree.Reflection

/-!
# Finite club conditions in elementary submodels

Membership in a countable elementary submodel is equivalent to having both
coordinates of every pair below its height. The set of limit heights to be
covered lies in the submodel whenever the forcing does. Indeed these are
exactly the heights where selection is impossible or a commitment is possible.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MarkedTree.Club

open TransitiveModel PPointLimit PartitionTight

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N T S Y p e : ZFSet.{u}}

local notation "κ" => aleph1In V
local notation "δ" => Model.height V N

theorem height_limit (h : Model V θ N) (hκ : κ ∈ N) : IsLimitOrdinal δ := by
  have hem := elemSubmodel_empty_mem h.mem h.regular h.omega h.elem.2.2 ⟨_, hκ⟩
  have hz : ∅ ∈ δ := ZFSet.mem_inter.mpr ⟨hem, zero_mem_aleph1⟩
  refine ⟨isOrdinal_aleph1In.mem h.height_mem, fun he ↦ ZFSet.notMem_empty _ (he ▸ hz),
    fun x hx ↦ ?_⟩
  obtain ⟨hx, hxκ⟩ := ZFSet.mem_inter.mp hx
  exact ZFSet.mem_inter.mpr
    ⟨elemSubmodel_insert_mem h.mem h.regular h.omega h.elem.2.2 hx hx,
      isLimitOrdinal_aleph1In.2.2 _ hxκ⟩

theorem supported_iff (h : Model V θ N) (hκ : κ ∈ N) (hp : Cond κ T S p) :
    p ∈ N ↔ p ⊆ ZFSet.prod δ δ := by
  constructor
  · intro hpN z hz
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hp.sub hz)
    obtain ⟨hxN, hyN⟩ := h.unpair
      (h.countable_subset hpN (isCountableIn_of_finite (h.trans hpN) hp.fin) hz)
    exact ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.mem_inter.mpr ⟨hxN, hx⟩, ZFSet.mem_inter.mpr ⟨hyN, hy⟩⟩
  · refine fun hs ↦ h.finite_mem hκ hp.fin fun z hz ↦ ?_
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
    exact h.pair (ZFSet.mem_inter.mp hx).1 (ZFSet.mem_inter.mp hy).1

theorem hereditary (hp : Cond κ T S p) : p ∈ heredCardLtIn V κ := by
  have hκ := aleph1In_mem (M := V)
  have hpV := mem_of_mem_finSubsetsIn (prod_mem hκ hκ)
    (mem_finSubsetsIn_of_finite (prod_mem hκ hκ) hp.fin hp.sub)
  refine mem_heredCardLtIn_of_subset hκ isRegularCardinalIn_aleph1In omega_mem_aleph1In hpV
    (fun z hz ↦ ?_) ⟨_, omega_mem_aleph1In, isCountableIn_of_finite hpV hp.fin⟩
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hp.sub hz)
  exact pair_mem_heredCardLtIn hκ isRegularCardinalIn_aleph1In omega_mem_aleph1In
    (ordinal_mem_heredCardLtIn hκ isCardinalIn_aleph1In hx)
    (ordinal_mem_heredCardLtIn hκ isCardinalIn_aleph1In hy)

private theorem target_iff (ht : Labels κ T) (he : e ∈ κ) :
    e ∈ target κ Y ↔
      (∀ p ∈ conditions V κ T (target κ Y), ZFSet.pair e e ∉ p) ∨
      ∃ p ∈ conditions V κ T (target κ Y), ∃ k ∈ e, ZFSet.pair e k ∈ p := by
  have hκ := aleph1In_mem (M := V)
  constructor
  · intro heY
    by_cases hr : Ready T (target κ Y) e
    · right
      have hl := (mem_target.mp heY).1.2
      obtain ⟨k, hk, hp⟩ := commit isOrdinal_aleph1In ht empty he hl hr
      exact ⟨_, (mem_conditions hκ).mpr hp, k, omega_subset hl hk, ZFSet.mem_insert _ _⟩
    · exact .inl fun _ hp hee ↦ hr ((((mem_conditions hκ).mp hp).admits hee).1 rfl heY)
  · rintro (h | ⟨p, hp, k, hk, hek⟩)
    · by_contra hn
      have hp : Cond κ T (target κ Y) (insert (ZFSet.pair e e) ∅) :=
        empty.hit he (fun hy ↦ (hn hy).elim) (fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim)
      exact h _ ((mem_conditions hκ).mpr hp) (ZFSet.mem_insert _ _)
    · exact ((((mem_conditions hκ).mp hp).admits hek).2 hk).2.1

theorem target_mem_model (h : Model V θ N) (hκ : κ ∈ N) (ht : Labels κ T)
    (hP : conditions V κ T (target κ Y) ∈ N) : target κ Y ∈ N := by
  have he : target κ Y = ZFSet.sep (fun e ↦
      (∀ p ∈ conditions V κ T (target κ Y), ZFSet.pair e e ∉ p) ∨
      ∃ p ∈ conditions V κ T (target κ Y), ∃ k ∈ e, ZFSet.pair e k ∈ p) κ := by
    ext e
    rw [ZFSet.mem_sep]
    exact ⟨fun hx ↦ ⟨(mem_target.mp hx).1.1, (target_iff ht (mem_target.mp hx).1.1).mp hx⟩,
      fun hx ↦ (target_iff ht hx.1).mpr hx.2⟩
  have hne : ∃ x, x ∈ N := ⟨_, hκ⟩
  rw [he]
  exact sep_mem_model h hκ (by bdef hne)

theorem ready_height (h : Model V θ N) (hS : S ∈ N)
    (hr : Reflects N δ (ancestors T δ)) (hd : δ ∈ S) : Ready T S δ := by
  have hne : ∃ x, x ∈ N := ⟨_, hS⟩
  refine ⟨hd, fun i hi ↦ ?_⟩
  have hiN := (ZFSet.mem_inter.mp hi).1
  have hf : ZFSet.sep (fun a ↦ i ∈ a) S ∈ N := sep_mem_model h hS (by bdef hne)
  obtain ⟨a, ha, hia⟩ := hr _ hf (ZFSet.mem_sep.mpr ⟨hd, hi⟩)
  obtain ⟨ha, hs⟩ := mem_ancestors.mp ha
  obtain ⟨haS, hi'⟩ := ZFSet.mem_sep.mp hia
  exact ⟨a, ha, haS, hi', hs⟩

end TopologyByExample.Forcing.MarkedTree.Club
