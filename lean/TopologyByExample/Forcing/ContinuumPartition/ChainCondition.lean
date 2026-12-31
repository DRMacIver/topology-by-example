/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.Diagonal
public import TopologyByExample.Forcing.ContinuumPartition.Powers
public import TopologyByExample.Forcing.Cardinals.OrdinalCollapse

/-!
# The chain condition of the pseudo-product

For an alleged antichain of size κ, repeat its enumeration on each row
of a matrix. Uniformity makes two entries of a row agree on their common
domain, contradicting incompatibility.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CohenPseudoProduct

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ : ZFSet.{u}}

/-- The κ-chain condition at a weakly compact index. -/
theorem kappaCC (w : IsWeaklyCompactIn M κ) : HasKappaCC M (poset w.mem) κ := by
  intro A ha hA
  refine exists_mem_hasInjectionIn_of_not_hasInjectionIn w.mem w.ord ha ?_
  rintro ⟨g, hg, hgi⟩
  have hk := w.mem
  let R (t p : ZFSet.{u}) := ∃ i ∈ κ, ∃ j ∈ κ, t = pair i j ∧ p = apply g j
  have hd : Definable2 M R := by unfold R; zfdef
  obtain ⟨f, hf, hff, hsel⟩ := exists_selector_of_definable (prod_mem hk hk)
    (poset hk).P_mem hd fun t ht ↦ by
      obtain ⟨i, hi, j, hj, rfl⟩ := mem_prod.mp ht
      exact ⟨_, hA.1 (apply_mem_codomain hgi.1 hj), i, hi, j, hj, rfl, rfl⟩
  have he {i j} (hi : i ∈ κ) (hj : j ∈ κ) : entry f i j = apply g j := by
    obtain ⟨_, _, _, _, h, h'⟩ := hsel _ (pair_mem_prod.mpr ⟨hi, hj⟩)
    obtain ⟨rfl, rfl⟩ := pair_inj.mp h
    exact h'
  obtain ⟨U, e, h⟩ := exists_uniform w hf hff (empty_mem M)
  obtain ⟨i, hi⟩ := h.inhabited
  obtain ⟨j, hij⟩ := h.later hi
  obtain ⟨k, hijk⟩ := h.triple hij
  have hj := h.cof.1 hij.second
  have hku := h.cof.1 hijk.third
  have hn : apply g j ≠ apply g k := fun he ↦
    (rank_lt_of_mem hijk.right).ne (congrArg rank (hgi.apply_inj hj hku he))
  have hr := h.agree_row hij (h.outer hijk)
  rw [he (h.cof.1 hi) hj, he (h.cof.1 hi) hku] at hr
  have haj := apply_mem_codomain hgi.1 hj
  have hak := apply_mem_codomain hgi.1 hku
  exact hA.2 _ haj _ hak hn ⟨_, union_cond (hA.1 haj) (hA.1 hak) hr,
    union_le (hA.1 haj) (hA.1 hak) hr⟩

end TopologyByExample.Forcing.CohenPseudoProduct
