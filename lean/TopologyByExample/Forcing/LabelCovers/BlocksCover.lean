/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Ccc
public import TopologyByExample.Forcing.LabelCovers.Tests
public import TopologyByExample.Forcing.LabelCovers.Together

/-!
# A compatible pair from a countable ω-cover

For each lower bound on the vertices, the covering indices form a bounded block. A finite
set of labels tests whether all of them are covered by the same member. Apply the block
condition to these tests, and take the forbidden rows to be the petal of a later term of the
list. The singleton test for that term gives the required pair.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {R J p r k g L : ZFSet.{u}} {U : ZFSet.{u} → ZFSet.{u} → Prop}

private theorem Petals.bound_initial (h : Petals V R J p r k) (hg : g ∈ V)
    (hgs : ∀ i ∈ J, apply g i ∈ aleph1In V) {η : ZFSet.{u}} (hη : η ∈ aleph1In V) :
    ∃ β ∈ aleph1In V, ∀ i ∈ J, i ∈ η → apply p i \ r ⊆ β ∧ apply g i ∈ β := by
  have hηV := trans aleph1In_mem hη
  have hI := inter_mem h.mem hηV
  have hc := isCountableIn_of_subset hI hηV (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
    (isCountableIn_of_mem_aleph1In hη)
  have hp := h.family
  have hr := h.base
  obtain ⟨β, hβ, hw⟩ := exists_countable_bound hI hc
    (R := fun i ξ ↦ apply p i \ r ⊆ ξ ∧ apply g i ∈ ξ)
    (by zfdef [def_sdiff (V := V), closed_sdiff (V := V)]) fun i hi ↦ by
      have hiJ := (ZFSet.mem_inter.mp hi).1
      obtain ⟨ξ, hξ, he⟩ := bound_fin
        (insert_mem_finSubsetsIn aleph1In_mem (hgs i hiJ) (h.finite hiJ))
      exact ⟨ξ, hξ, fun _ hx ↦ he (ZFSet.mem_insert_of_mem _ hx), he (ZFSet.mem_insert _ _)⟩
  refine ⟨β, hβ, fun i hi hiη ↦ ?_⟩
  obtain ⟨ξ, hξ, hs, hg⟩ := hw i (ZFSet.mem_inter.mpr ⟨hi, hiη⟩)
  exact ⟨fun _ hx ↦ mem_aleph1In_trans hβ (hs hx) hξ, mem_aleph1In_trans hβ hg hξ⟩

/-- If each tail gives a bounded ω-cover of a cofinal set of terms, then some member
covers a later term whose condition is compatible with its own. The required gap can
be assigned separately to each member by `g`. -/
theorem Petals.compat_cover (h : Petals V R J p r k) (hR : R ∈ V) (ht : Blocks V R)
    (hg : g ∈ V) (hgs : ∀ i ∈ J, apply g i ∈ aleph1In V) (hd : Definable2 V U)
    (hL : L ∈ V) (hLJ : L ⊆ J) (hu : IsCofinalAleph1In V L)
    (hc : ∀ α ∈ aleph1In V, ∃ β ∈ aleph1In V, ∀ D ∈ finSubsetsIn V (aleph1In V),
      D ⊆ L → ∃ i ∈ J, α ∈ i ∧ i ∈ β ∧ ∀ j ∈ D, U i j) :
    ∃ i ∈ J, ∃ j ∈ J, apply g i ∈ j ∧ U i j ∧ (poset hR).Compat (apply p i) (apply p j) := by
  let P (β D s : ZFSet.{u}) := ∃ i ∈ J, s = apply p i \ r ∧ apply g i ∈ β ∧ ∀ j ∈ D, U i j
  have hp := h.family
  have hr := h.base
  have hJ := h.mem
  have hP : Definable3 V P := by zfdef [hd, def_sdiff (V := V), closed_sdiff (V := V)]
  have hmono : ∀ β ∈ aleph1In V, ∀ D E : ZFSet.{u}, D ⊆ E → ∀ s, P β E s → P β D s := by
    rintro β _ D E hs s ⟨i, hi, he, hg, hw⟩
    exact ⟨i, hi, he, hg, fun j hj ↦ hw j (hs hj)⟩
  obtain ⟨ξ, hξ, hw⟩ := ht.reflect h.nat (H := fun _ d ↦ d ∈ L)
    (by zfdef) hP hmono fun α hα ↦ by
      obtain ⟨θ, hθ, ha⟩ := h.high α hα
      obtain ⟨η, hη, hl⟩ := hc θ hθ
      obtain ⟨β, hβ, hb⟩ := h.bound_initial hg hgs hη
      refine ⟨β, hβ, fun D hD hx ↦ ?_⟩
      obtain ⟨i, hi, hθi, hiη, hu⟩ := hl D hD hx
      obtain ⟨hp, hgi⟩ := hb i hi hiη
      exact ⟨_, h.finite hi, hp, fun x he ↦ ZFSet.mem_asymm (ha i hi hθi x he),
        h.size i hi, i, hi, rfl, hgi, hu⟩
  obtain ⟨δ, hδ, hh⟩ := h.high ξ hξ
  obtain ⟨γ, hγ, hδγ, hξγ⟩ := bound_pair hδ hξ
  obtain ⟨j, hj, hγj⟩ := hu γ hγ
  have hjJ := hLJ hj
  have hjκ := h.sub hjJ
  obtain ⟨β, hβ, he⟩ := hw _ (h.finite hjJ)
  obtain ⟨s, -, hs, ⟨i, hi, rfl, hgi, hit⟩, hm⟩ :=
    he _ (singleton_mem_finSubsetsIn aleph1In_mem hjκ)
      fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hj
  refine ⟨i, hi, j, hjJ, mem_aleph1In_trans hjκ (mem_aleph1In_trans hξ hgi hβ)
    (mem_aleph1In_trans hjκ hξγ hγj), hit j (ZFSet.mem_singleton.mpr rfl),
    h.compat hR hi hjJ hm fun x hx y hy ↦ ?_⟩
  exact mem_aleph1In_trans (subset_of_mem_finSubsetsIn aleph1In_mem (h.finite hjJ) hy)
    (mem_aleph1In_trans hξ (hs hx) hβ) (hh j hjJ (mem_aleph1In_trans hjκ hδγ hγj) y hy)

end TopologyByExample.Forcing.LabelCovers
