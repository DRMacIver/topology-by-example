/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VaughanSpace
public import Mathlib.Topology.Order.SuccPred

/-!
# The ordinary points of Vaughan's space

The canonical map from the product of the countable ordinals with the
discrete natural numbers is an open embedding with dense image.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.VaughanSpace

open Set Filter Topology Order OmegaOne

/-- The ordinary columns, with the product topology. -/
def columns (x : OmegaOne × ℕ) : VaughanSpace := pt x.1 x.2

theorem continuous_columns : Continuous columns := by
  apply continuous_iff_continuousAt.2
  rintro ⟨α, i⟩
  apply ((hasBasis_nhds (pt α i)).tendsto_right_iff).2
  intro k hk
  by_cases h : IsSuccLimit α
  · have h₁ : Ioc k.1 α ∈ 𝓝 α :=
      SuccOrder.isOpen_Ioc.mem_nhds ⟨hk.lt h, le_rfl⟩
    filter_upwards [prod_mem_nhds h₁ (isOpen_discrete ({i} : Set ℕ) |>.mem_nhds rfl)]
      with ⟨δ, j⟩ hj
    obtain ⟨hd, rfl : j = i⟩ := hj
    exact ⟨δ, rfl, fun _ ↦ hd, fun hn ↦ (hn h).elim⟩
  · have h₁ := (SuccOrder.isOpen_singleton_iff.mpr h).mem_nhds (mem_singleton α)
    filter_upwards [prod_mem_nhds h₁ (isOpen_discrete ({i} : Set ℕ) |>.mem_nhds rfl)]
      with ⟨δ, j⟩ hj
    obtain ⟨rfl : δ = α, rfl : j = i⟩ := hj
    exact mem_basic_self hk

theorem isOpenMap_columns : IsOpenMap columns := by
  rw [isOpenMap_iff_nhds_le]
  rintro ⟨α, i⟩ s hs
  obtain ⟨U, hu, V, hv, huv⟩ := mem_nhds_prod_iff.1 (mem_map.1 hs)
  by_cases h : IsSuccLimit α
  · obtain ⟨β, hb, hs⟩ := exists_Ioc_subset_of_mem_nhds hu ⟨⊥, h.bot_lt⟩
    refine (hasBasis_nhds (pt α i)).mem_of_superset (i := (β, 0)) (Or.inr hb) ?_
    rintro _ ⟨δ, rfl, hd, -⟩
    exact huv (a := (δ, i)) ⟨hs (hd h), mem_of_mem_nhds hv⟩
  refine (hasBasis_nhds (pt α i)).mem_of_superset (isIndex_bot _ 0) ?_
  rw [basic_pt_of_not_isSuccLimit h]
  exact singleton_subset_iff.mpr (huv (a := (α, i)) ⟨mem_of_mem_nhds hu, mem_of_mem_nhds hv⟩)

/-- Vaughan's property (5). -/
theorem isOpenEmbedding_columns : IsOpenEmbedding columns := by
  refine isOpenEmbedding_iff_continuous_injective_isOpenMap.mpr
    ⟨continuous_columns, ?_, isOpenMap_columns⟩
  rintro ⟨α, i⟩ ⟨β, j⟩ h
  cases h
  rfl

/-- Each horizontal copy of the countable ordinals is clopen. -/
theorem isClopen_height (i : ℕ) : IsClopen (range fun α ↦ pt α i) := by
  constructor
  · apply isClosed_of_forall
    intro y hy
    obtain ⟨k, hk, hs⟩ := exists_basic_subset_ne_pt (i := i) (y := y)
      fun δ h ↦ hy ⟨δ, h.symm⟩
    exact ⟨k, hk, fun z hz ⟨δ, h⟩ ↦ hs z hz δ h.symm⟩
  · apply isOpen_iff_mem_nhds.2
    rintro _ ⟨α, rfl⟩
    refine (hasBasis_nhds (pt α i)).mem_of_superset (isIndex_bot _ 0) fun y hy ↦ ?_
    obtain ⟨δ, he⟩ := exists_pt_of_mem_basic_pt hy
    exact ⟨δ, he.symm⟩

theorem exists_false_below {α β : OmegaOne} (h : IsSuccLimit α) (hb : β < α) :
    ∃ δ, β < δ ∧ δ < α ∧ ¬IsSuccLimit δ ∧ tipColour δ = false := by
  cases hc : tipColour (succ β) with
  | false => exact ⟨_, lt_succ β, h.succ_lt hb, not_isSuccLimit_succ _, hc⟩
  | true =>
    refine ⟨_, (lt_succ β).trans (lt_succ _), h.succ_lt (h.succ_lt hb),
      not_isSuccLimit_succ _, ?_⟩
    rw [← Bool.not_eq_true, tipColour_eq_true_iff]
    have he := (tipColour_eq_true_iff.mp hc).1
    rw [toOrd_succ (succ β), Ordinal.add_one_mod_two, he, zero_add,
      Ordinal.mod_eq_of_lt one_lt_two]
    simp

/-- Every nonempty open set meets the ordinary part. -/
theorem denseRange_columns : DenseRange columns := by
  intro x
  apply (mem_closure_iff_nhds_basis (hasBasis_nhds x)).2
  intro k hk
  cases x with
  | pt α i => exact ⟨pt α i, ⟨(α, i), rfl⟩, mem_basic_self hk⟩
  | tip α h =>
    exact ⟨pt α k.2, ⟨(α, k.2), rfl⟩, Or.inr ⟨k.2, rfl, le_rfl⟩⟩
  | top α h c =>
    cases c
    · obtain ⟨δ, hl, hu, hn, hf⟩ := exists_false_below h (hk.lt h)
      let i := max k.2 (coherentSeq α δ)
      exact ⟨pt δ i, ⟨(δ, i), rfl⟩, hl, hu.le,
        colour_pt_eq_false_iff.2 ⟨hn, hf, le_max_right _ _⟩, le_max_left _ _⟩
    · exact ⟨pt α k.2, ⟨(α, k.2), rfl⟩, hk.lt h, le_rfl,
        colour_pt_of_isSuccLimit h, le_rfl⟩

end TopologyByExample.VaughanSpace
