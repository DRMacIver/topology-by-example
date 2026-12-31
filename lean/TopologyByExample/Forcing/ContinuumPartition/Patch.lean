/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.Unions

/-!
# Finite changes in the pseudo-product

Every extension factors into a pure extension followed by a finite change.
Finite changes can be anticipated before a pure extension is chosen.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenPseudoProduct

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ p q r t i A : ZFSet.{u}} {hk : κ ∈ M}

/-- Override the values of p on the domain of q. -/
def patch (p q : ZFSet.{u}) : ZFSet.{u} :=
  q ∪ restrict p (dom p \ dom q)

theorem sub_patch (p q : ZFSet.{u}) : q ⊆ patch p q :=
  fun _ hz ↦ mem_union.mpr (.inl hz)

theorem outside_patch (h : pair i t ∈ p) (hi : i ∉ dom q) : pair i t ∈ patch p q :=
  mem_union.mpr (.inr (pair_mem_restrict.mpr ⟨h, mem_sdiff.mpr
    ⟨mem_dom.mpr ⟨_, h⟩, hi⟩⟩))

theorem patch_cond (hp : p ∈ (poset hk).P) (hq : q ∈ (poset hk).P) :
    patch p q ∈ (poset hk).P := by
  refine union_cond hq (restrict_cond hp (sdiff_mem (dom_mem (cond_mem hp))
    (dom_mem (cond_mem hq)))) ?_
  intro i hi h
  rw [dom_restrict] at h
  exact ((mem_sdiff.mp (mem_inter.mp h).2).2 hi).elim

theorem dom_patch (p q : ZFSet.{u}) : dom (patch p q) = dom p ∪ dom q := by
  ext i
  constructor
  · intro h
    obtain ⟨y, hy⟩ := mem_dom.mp h
    exact mem_union.mpr ((mem_union.mp hy).elim
      (fun h ↦ .inr (mem_dom.mpr ⟨y, h⟩))
      (fun h ↦ .inl (mem_dom.mpr ⟨y, (pair_mem_restrict.mp h).1⟩)))
  intro h
  by_cases hq : i ∈ dom q
  · exact finSeqs_subset_dom_of_subset (sub_patch p q) hq
  obtain ⟨y, hy⟩ := mem_dom.mp ((mem_union.mp h).resolve_right hq)
  exact mem_dom.mpr ⟨y, outside_patch hy hq⟩

theorem patch_at (hp : p ∈ (poset hk).P) (hq : q ∈ (poset hk).P) (hi : i ∈ dom q) :
    apply (patch p q) i = apply q i :=
  value_eq (patch_cond hp hq) (sub_patch p q) (func hq) hi

theorem patch_off (hp : p ∈ (poset hk).P) (hq : q ∈ (poset hk).P)
    (hi : i ∈ dom p) (h : i ∉ dom q) : apply (patch p q) i = apply p i :=
  apply_eq_of_mem (func (patch_cond hp hq)) (outside_patch (pair_apply_mem (func hp) hi) h)

theorem patch_le (hp : p ∈ (poset hk).P) (hq : q ∈ (poset hk).P)
    (h : ∀ i ∈ dom p, i ∈ dom q → apply p i ⊆ apply q i)
    (hs : A ∈ finSubsetsIn M κ)
    (he : ∀ i ∈ dom p, i ∈ dom q → i ∉ A → apply q i = apply p i) :
    (poset hk).Le (patch p q) p := by
  refine (le_poset hk).mpr ⟨patch_cond hp hq, hp, ?_, ?_, A, hs, ?_⟩
  · rw [dom_patch]
    exact fun _ hi ↦ mem_union.mpr (.inl hi)
  · intro i hi
    by_cases hq' : i ∈ dom q
    · rw [patch_at hp hq hq']
      exact h i hi hq'
    rw [patch_off hp hq hi hq']
  · intro i hi hn
    by_cases hq' : i ∈ dom q
    · exact (patch_at hp hq hq').trans (he i hi hq' hn)
    exact patch_off hp hq hi hq'

/-- The finite changes one may propose to conditions. -/
def patches (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) : ZFSet.{u} :=
  finPartialFunsIn M κ (words M)

theorem patches_mem (hk : κ ∈ M) : patches M κ ∈ M :=
  finPartialFunsIn_mem hk words_mem

theorem patch_is_cond (hk : κ ∈ M) (hq : q ∈ patches M κ) : q ∈ (poset hk).P := by
  obtain ⟨hm, hs, hf, hc⟩ := (mem_finPartialFunsIn hk words_mem).mp hq
  exact (mem_poset hk).mpr ⟨hm, hs, hf, isCountableIn_of_isFiniteIn (dom_mem hm) hc⟩

theorem patch_finite (hk : κ ∈ M) (hq : q ∈ patches M κ) :
    dom q ∈ finSubsetsIn M κ :=
  (mem_finSubsetsIn hk).mpr ⟨dom_mem (trans (patches_mem hk) hq),
    dom_sub (patch_is_cond hk hq), ((mem_finPartialFunsIn hk words_mem).mp hq).2.2.2⟩

/-- Every new value extends the old value, where one was present. -/
def Fits (p q : ZFSet.{u}) : Prop :=
  ∀ i ∈ dom p, i ∈ dom q → apply p i ⊆ apply q i

theorem le_patch_of_fits (hp : p ∈ (poset hk).P) (hq : q ∈ patches M κ)
    (h : Fits p q) : (poset hk).Le (patch p q) p :=
  patch_le hp (patch_is_cond hk hq) h (patch_finite hk hq) fun _ _ hi hn ↦ (hn hi).elim

end TopologyByExample.Forcing.CohenPseudoProduct
