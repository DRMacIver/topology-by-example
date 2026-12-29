/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TallLevels.Extend
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Richness of the predecessor sets

Above every bound a there is a cut δ such that an extension can
put a fresh predecessor in the interval (a, δ) for any point at
or above δ. The new point avoids the ideals of every earlier point
of the condition except those above the prescribed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TallOrder

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace Params

variable (c : Params M) {a b p y z : ZFSet.{u}}

theorem limW : IsLimitOrdinal c.W :=
  isLimitOrdinal_of_isCardinalIn c.wm c.wr.1 c.wr.2.1

theorem limK : IsLimitOrdinal c.K :=
  isLimitOrdinal_of_isCardinalIn c.km c.kr.1 c.kr.2.1

theorem above_two (ha : a ∈ c.K) (hb : b ∈ c.K) : ∃ d ∈ c.K, a ∈ d ∧ b ∈ d := by
  rcases (c.ord.mem ha).mem_trichotomous (c.ord.mem hb) with h | rfl | h
  · exact ⟨_, c.limK.2.2 _ hb, mem_insert_of_mem _ h, mem_insert _ _⟩
  · exact ⟨_, c.limK.2.2 _ ha, mem_insert _ _, mem_insert _ _⟩
  exact ⟨_, c.limK.2.2 _ ha, mem_insert _ _, mem_insert_of_mem _ h⟩

/-- A cut leaving room above a for another predecessor below any high point. -/
theorem cut (ha : a ∈ c.K) :
    ∃ δ ∈ c.K, ∀ p ∈ c.pool, ∃ z ∈ δ, a ∈ z ∧ z ∉ dom p := by
  have haM := c.kmem ha
  obtain ⟨δ, hd, hl, hb, h⟩ := MillerReflect.exists_regular_closure c.wr c.dw c.km c.kr
    c.wm c.limW c.wk (P := fun _ d ↦ a ∈ d) (by zfdef)
    (fun _ he ↦ c.above_two he ha) fun _ _ _ _ _ hz hyz hay ↦
      (c.ord.mem hz).subset_of_mem hyz hay
  rcases eq_empty_or_nonempty δ with hδ | ⟨i, hi⟩
  · exact (hl.2.1 hδ).elim
  obtain ⟨_, _, _, hδ⟩ := h i hi
  refine ⟨δ, hd, fun p hp ↦ ?_⟩
  have he := dom_mem (c.obj hp)
  have hm := inter_mem he (c.kmem hd)
  obtain ⟨z, hz, hsub⟩ := hb _ hm (c.small_sub hm he (fun _ hw ↦ (mem_inter.mp hw).1)
    (c.size hp)) (fun _ hw ↦ (mem_inter.mp hw).2)
  have fresh (v) (hv : v ∈ δ) (h : z ⊆ v) : v ∉ dom p :=
    fun e ↦ mem_irrefl _ (h (hsub (mem_inter.mpr ⟨e, hv⟩)))
  rcases (hl.1.mem hδ).mem_trichotomous (hl.1.mem hz) with h | rfl | h
  · exact ⟨z, hz, h, fresh z hz subset_rfl⟩
  · exact ⟨_, hl.2.2 _ hδ, mem_insert _ _, fresh _ (hl.2.2 _ hδ) (fun _ ↦ mem_insert_of_mem _)⟩
  exact ⟨_, hl.2.2 _ hδ, mem_insert _ _, fresh _ (hl.2.2 _ hδ)
    (fun _ hw ↦ mem_insert_of_mem _ ((hl.1.mem hδ).subset_of_mem h hw))⟩

variable {G : Set ZFSet.{u}}

theorem covered (hg : IsGeneric c.poset G) (hy : y ∈ c.K) :
    ∃ p ∈ G, y ∈ dom p := by
  have := c.kmem hy
  obtain ⟨p, hp, h, _⟩ := hg.meets_definable_denseBelow hg.one_mem
    (Q := fun p ↦ y ∈ dom p) (by zfdef) fun q hq _ ↦ by
      obtain ⟨r, hr, he⟩ := c.include_point hq hy
      exact ⟨r, hr.mem_left, hr, he⟩
  exact ⟨p, hp, h⟩

theorem covered_finite (hg : IsGeneric c.poset G) {F : ZFSet.{u}}
    (hF : F ∈ finSubsetsIn M c.K) (hy : y ∈ c.K) :
    ∃ p ∈ G, y ∈ dom p ∧ F ⊆ dom p := by
  obtain ⟨p, hp, h⟩ := c.covered hg hy
  obtain ⟨q, hq, hqp, hf⟩ := filter_finite_lower_bound c.poset hg.toIsFilter c.km hF hp
    (P := fun x r ↦ x ∈ dom r) fun x hx ↦ c.covered hg (((mem_finSubsetsIn c.km).mp hF).2.1 hx)
  refine ⟨q, hq, (c.le_iff.mp hqp).2.2.sub h, fun x hx ↦ ?_⟩
  obtain ⟨_, _, he, hqr⟩ := hf x hx
  exact (c.le_iff.mp hqr).2.2.sub he

theorem reach (hg : IsGeneric c.poset G) (ha : a ∈ c.K) :
    ∃ δ ∈ c.K, ∀ y ∈ c.K, δ ⊆ y → ∀ F ∈ finSubsetsIn M c.K, F ⊆ y →
      ∃ q ∈ G, ∃ z ∈ y, a ∈ z ∧ Rel q z y ∧ F ⊆ dom q ∧ ∀ t ∈ F, ¬ Rel q z t := by
  obtain ⟨δ, hd, h⟩ := c.cut ha
  refine ⟨δ, hd, fun y hy hδ F hf hfy ↦ ?_⟩
  obtain ⟨p, hp, hyp, hfp⟩ := c.covered_finite hg hf hy
  have hfM := ((mem_finSubsetsIn c.km).mp hf).1
  have haM := c.kmem ha
  have hyM := c.kmem hy
  let Q (q) := ∃ z ∈ y, a ∈ z ∧ Rel q z y ∧ F ⊆ dom q ∧ ∀ t ∈ F, ¬ Rel q z t
  have hq : Definable1 M Q := by unfold Q Rel; zfdef
  obtain ⟨q, hq, he, _⟩ := hg.meets_definable_denseBelow hp hq fun r hr hrp ↦ by
    obtain ⟨z, hz, haz, hn⟩ := h r hr
    have hzk := c.ord.subset_of_mem hd hz
    have he := (c.le_iff.mp hrp).2.2
    have hqr := c.graft_le hr hzk hy hn ((c.ord.mem hy).subset_of_mem (hδ hz))
    refine ⟨_, hqr.mem_left, hqr, z, hδ hz, haz, (graft_iff (c.shape hr) hzk).mpr
      (.inr ⟨rfl, .inr ((c.shape hr).refl (he.sub hyp))⟩),
      hfp.trans (he.sub.trans (c.le_iff.mp hqr).2.2.sub), fun t ht ht' ↦ ?_⟩
    rcases (graft_iff (c.shape hr) hzk).mp ht' with hv | ⟨_, rfl | hv⟩
    · exact hn hv.mem
    · exact hn (he.sub (hfp ht))
    exact mem_irrefl _ ((c.shape hr).ord hv (hfy ht))
  exact ⟨q, hq, he⟩

end Params

end TopologyByExample.Forcing.TallOrder
