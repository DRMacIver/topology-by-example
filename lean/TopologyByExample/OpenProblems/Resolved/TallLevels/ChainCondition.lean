/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TallLevels.Reflection

/-!
# The chain condition for tall partial orders

In a family of conditions indexed by K, take the order at
the reflecting cut δ. Give it labels and record the labels at
points below δ. This code occurs earlier on a support below δ,
so the two occurrences can be amalgamated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TallOrder

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace Params

variable (c : Params M) {q x δ g A F : ZFSet.{u}}

theorem trace_code (hq : q ∈ c.pool) (hg : g ∈ M) (hδ : δ ∈ c.K)
    (hs : dom q ∩ δ ⊆ x) (ha : A ∈ powersetIn M (prod c.D c.D)) (ht : Table c.D q g A) :
    c.Code x (pair A (restrict g (dom q ∩ δ))) := by
  obtain ⟨haM, ha'⟩ := (mem_powersetIn (prod_mem c.mem c.mem)).mp ha
  have hm := dom_mem (c.obj hq)
  have hr := inter_mem hm (c.kmem hδ)
  have hb := restrict_mem hg hr
  have hR : dom q ∩ δ ⊆ dom q := fun _ h ↦ (mem_inter.mp h).1
  have he := (isFunc_restrict_of_subset ht.1.1 hR).1
  have hsmall := hasInjectionIn_prod_of_bounds c.mem c.card c.inf hr c.mem
    (c.small_sub hr hm hR (c.size hq)) (hasInjectionIn_refl c.mem)
  refine ⟨A, haM, _, hb, rfl, ha', ?_, c.small_sub hb (prod_mem hr c.mem) he hsmall⟩
  intro z hz
  obtain ⟨a, h₁, b, h₂, rfl⟩ := mem_prod.mp (he hz)
  exact pair_mem_prod.mpr ⟨hs h₁, h₂⟩

theorem earlier_copy (hc : ∀ i ∈ c.K, apply F i ∈ c.pool)
    (hδ : δ ∈ c.K) (hs : dom (apply F δ) ∩ δ ⊆ x) (he : c.Reflects F x δ) :
    ∃ i ∈ δ, c.poset.Compat (apply F i) (apply F δ) := by
  let q := apply F δ
  have hq : q ∈ c.pool := hc _ hδ
  obtain ⟨g, hg, hi⟩ := c.size hq
  obtain ⟨A, ha, ht⟩ := make_table c.mem (c.obj hq) hg hi
  have hA := ((mem_powersetIn (prod_mem c.mem c.mem)).mp ha).1
  let B := restrict g (dom q ∩ δ)
  have hb : B ∈ M := restrict_mem hg (inter_mem (dom_mem (c.obj hq)) (c.kmem hδ))
  have hcode := c.trace_code hq hg hδ hs ha ht
  obtain ⟨i, hi, hsub, a, _, b, _, f, hf, hpair, hb', tf⟩ :=
    he _ (pair_mem hA hb) hcode ⟨δ, hδ, (c.shape hq).sub, A, hA, B, hb, g, hg, rfl,
      fun _ hw ↦ (mem_restrict.mp hw).1, ht⟩
  obtain ⟨rfl, rfl⟩ := pair_inj.mp hpair
  have hp := hc _ (c.ord.subset_of_mem hδ hi)
  have fixed (w) (hw : w ∈ dom q) (h : w ∈ δ) : pair w (apply g w) ∈ f :=
    hb' (pair_mem_restrict.mpr ⟨pair_apply_mem_of_isFunc ht.1.1 hw, mem_inter.mpr ⟨hw, h⟩⟩)
  refine ⟨i, hi, c.compat hp hq hA (union_mem hf hg)
    (tf.copies ht (c.shape hp) (c.shape hq) ?_ ?_)⟩
  · intro w hw v hv hn
    have hnv : v ∉ δ := fun h ↦
      hn (pair_mem_prod.mp (tf.1.1.1 (fixed v hv h))).1
    rcases (c.ord.mem hδ).mem_trichotomous (c.ord.mem ((c.shape hq).sub hv)) with h | h | h
    · exact (c.ord.mem ((c.shape hq).sub hv)).subset_of_mem h (hsub hw)
    · exact h ▸ hsub hw
    exact (hnv h).elim
  intro w hw hv
  exact apply_eq_of_mem (isFunction_of_isFunc tf.1.1) (fixed w hv (hsub hw))

theorem chain_condition (hg : GCHIn M) : HasKappaCC M c.poset c.K := by
  intro T ht hanti
  refine ⟨_, c.wk, ?_⟩
  by_contra hn
  obtain ⟨F, hf, hi⟩ := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn ht c.wm hn
  have hc (i) (hi' : i ∈ c.K) : apply F i ∈ c.pool :=
    hanti.1 (apply_mem_codomain hi.1 hi')
  obtain ⟨δ, hd, x, _, hs, he⟩ := c.reflection hg hf hc
  obtain ⟨i, hii, h⟩ := c.earlier_copy hc hd hs he
  have hi' := c.ord.subset_of_mem hd hii
  exact hanti.2 _ (apply_mem_codomain hi.1 hi') _ (apply_mem_codomain hi.1 hd)
    (fun e ↦ mem_irrefl _ ((hi.apply_inj hi' hd e) ▸ hii)) h

end Params

end TopologyByExample.Forcing.TallOrder
