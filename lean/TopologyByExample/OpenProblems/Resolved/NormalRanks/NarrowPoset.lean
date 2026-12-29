/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalRanks.NarrowBasic

/-!
# The forcing of initial segments

We order conditions by extension and append a prescribed small value
whenever the old domain has a suitable cofinal set. At successor
domains the final point alone suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Narrow

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {p q δ s : ZFSet.{u}}

theorem Cond.top (h : Cond M p) : sqTop p ∈ height M ∧ dom p = zfSucc (sqTop p) := by
  obtain ⟨δ, hδ, hd⟩ := h.2.1
  rw [sqTop_eq (height_ord.mem hδ) hd]
  exact ⟨hδ, hd⟩

theorem Cond.last (h : Cond M p) : sqTop p ∈ dom p := h.top.2.symm ▸ mem_zfSucc_self _

theorem Cond.mem_dom (h : Cond M p) : dom p ∈ height M := by
  rw [h.top.2]
  exact height_succ h.top.1

theorem Cond.dom_ord (h : Cond M p) : (dom p).IsOrdinal := height_ord.mem h.mem_dom

theorem Cond.subset_prod (h : Cond M p) (hp : p ∈ M) :
    p ⊆ prod (height M) (powersetIn M (height M)) := by
  intro z hz
  obtain ⟨i, x, rfl⟩ := h.1.1 z hz
  have hi : i ∈ dom p := Forcing.mem_dom.mpr ⟨x, hz⟩
  have hi' := height_ord.subset_of_mem h.mem_dom hi
  rw [← apply_eq_of_mem h.1 hz]
  exact pair_mem_prod.mpr ⟨hi', (mem_powersetIn height_mem).mpr
    ⟨apply_mem hp (mem_of_mem_dom hp hi), (h.2.2 i hi).1.trans (height_ord.subset_of_mem hi')⟩⟩

/-- The set of conditions inside the ground model. -/
def pool (M : Set ZFSet.{u}) [TransitiveModel M] :=
  ZFSet.sep (Cond M) (powersetIn M (prod (height M) (powersetIn M (height M))))

theorem pool_mem : pool M ∈ M :=
  sep_mem_of_definable definable_cond
    (powersetIn_mem (prod_mem height_mem (powersetIn_mem height_mem)))

theorem mem_pool : p ∈ pool M ↔ p ∈ M ∧ Cond M p := by
  rw [pool, mem_sep, mem_powersetIn (prod_mem height_mem (powersetIn_mem height_mem))]
  exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, h.2.subset_prod h.1⟩, h.2⟩⟩

theorem initial : sqOne ∈ pool M := by
  refine mem_pool.mpr ⟨sqOne_mem, isFunction_sqOne,
    ⟨∅, height_reg.2.1 omega_zero, dom_sqOne⟩, fun β hβ ↦ ?_⟩
  rw [dom_sqOne, mem_zfSucc] at hβ
  rcases hβ with rfl | h
  · rw [GoodAt, apply_sqOne_empty]
    exact ⟨subset_rfl, small_zero, hits_zero ..⟩
  exact (notMem_empty _ h).elim

theorem weakest (p : ZFSet.{u}) (hp : p ∈ pool M) : sqOne ⊆ p := by
  have h := (mem_pool.mp hp).2
  have h0 : (∅ : ZFSet.{u}) ∈ dom p := by
    rw [h.top.2, mem_zfSucc]
    rcases isOrdinal_empty.mem_trichotomous (height_ord.mem h.top.1) with h' | h' | h'
    · exact Or.inr h'
    · exact Or.inl h'
    exact (notMem_empty _ h').elim
  have he := (ZFSet.eq_empty _).mpr fun z hz ↦ notMem_empty z ((h.2.2 ∅ h0).1 hz)
  have hp0 := pair_apply_mem h.1 h0
  rw [he] at hp0
  exact fun z hz ↦ (mem_singleton.mp hz).symm ▸ hp0

/-- The order is reverse inclusion. -/
def poset (M : Set ZFSet.{u}) [TransitiveModel M] : ForcingPoset M :=
  supersetPoset pool_mem initial weakest

theorem le_iff : (poset M).Le p q ↔ p ∈ pool M ∧ q ∈ pool M ∧ q ⊆ p :=
  supersetPoset_le

theorem GoodAt.extend (h : GoodAt M p δ) (hp : IsFunction p) (hq : IsFunction q)
    (hsub : p ⊆ q) (ho : (dom p).IsOrdinal) (hd : δ ∈ dom p) :
    GoodAt M q δ := by
  rw [GoodAt, apply_eq_of_subset hp hq hsub hd]
  exact ⟨h.1, h.2.1, h.2.2.extend hp hq hsub (ho.subset_of_mem hd)⟩

theorem finish (hp : p ∈ M) (hf : IsFunction p) (hd : dom p ∈ height M)
    (hg : ∀ i ∈ dom p, GoodAt M p i) (ha : Hits M p (dom p))
    (hs : s ∈ M) (hsub : s ⊆ dom p) (hsmall : Small M s) :
    ∃ q ∈ pool M, p ⊆ q ∧ sqTop q = dom p ∧ apply q (sqTop q) = s := by
  let q := insert (pair (dom p) s) p
  have hpm : q ∈ M := insert_mem (pair_mem (dom_mem hp) hs) hp
  have hq : IsFunction q := isFunction_insert_pair hf (mem_irrefl _)
  have hle : p ⊆ q := fun _ h ↦ mem_insert_of_mem _ h
  have he : dom q = zfSucc (dom p) := dom_insert_pair
  have hop := height_ord.mem hd
  have ht : sqTop q = dom p := sqTop_eq hop he
  have hv : apply q (dom p) = s := apply_insert_pair_self hf (mem_irrefl _)
  refine ⟨q, mem_pool.mpr ⟨hpm, hq, ⟨_, hd, he⟩, ?_⟩, hle, ht, ht.symm ▸ hv⟩
  intro i hi
  rw [he, mem_zfSucc] at hi
  rcases hi with rfl | h
  · rw [GoodAt, hv]
    exact ⟨hsub, hsmall, ha.extend hf hq hle subset_rfl⟩
  exact (hg _ h).extend hf hq hle hop h

theorem append (hp : p ∈ pool M) (hs : s ∈ M) (hsub : s ⊆ dom p) (hsmall : Small M s) :
    ∃ q ∈ pool M, p ⊆ q ∧ sqTop q = dom p ∧ apply q (sqTop q) = s := by
  obtain ⟨hm, h⟩ := mem_pool.mp hp
  refine finish hm h.1 h.mem_dom h.2.2 ?_ hs hsub hsmall
  rw [h.top.2]
  exact hits_succ (trans height_mem h.top.1) (height_ord.mem h.top.1) p

end TopologyByExample.Forcing.Narrow
