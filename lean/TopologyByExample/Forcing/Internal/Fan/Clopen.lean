/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Internal.Fan.Topology
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The clopen cones of the fan

The cone at a tip is its singleton. The cone at a centre is the whole
branch. These sets separate points, and each point belongs to at most
two of them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal.Fan

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {A E D x y p q U V : ZFSet.{u}}

theorem branch_open (ha : A ∈ M) (he : E ∈ A) : branch E ∈ opens M A := by
  refine (mem_opens ha).mpr ⟨branch_mem (trans ha he), fun _ h ↦ total_sub A (branch_sub he h),
    fun h ↦ (ne_empty_of_mem h rfl).elim, fun D hd h ↦ ?_⟩
  obtain rfl := same_branch (centre_mem D) h
  exact .of_all (trans ha hd) fun _ hx ↦ tip_mem hx

theorem branch_closed (ha : A ∈ M) (he : E ∈ A) :
    carrier A \ branch E ∈ opens M A := by
  refine (mem_opens ha).mpr ⟨sdiff_mem (carrier_mem ha) (branch_mem (trans ha he)),
    fun _ h ↦ (ZFSet.mem_sdiff.mp h).1, fun _ ↦ .except ha he ?_, fun D hd h ↦ ?_⟩
  · exact fun _ hd hne _ hx ↦ ZFSet.mem_sdiff.mpr ⟨total_sub A (branch_sub hd hx),
      fun hh ↦ hne (same_branch hx hh)⟩
  refine .of_all (trans ha hd) fun _ hx ↦ ZFSet.mem_sdiff.mpr
    ⟨total_sub A (branch_sub hd (tip_mem hx)), fun hh ↦ ?_⟩
  exact (ZFSet.mem_sdiff.mp h).2 (same_branch (tip_mem hx) hh ▸ centre_mem D)

theorem tip_open (ha : A ∈ M) (he : E ∈ A) (hx : x ∈ E) : {tip E x} ∈ opens M A := by
  refine (mem_opens ha).mpr ⟨singleton_mem (tip_mem_of (trans ha he) hx),
    fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ total_sub A (branch_sub he (tip_mem hx)),
    fun h ↦ (tip_ne_empty _ _ (ZFSet.mem_singleton.mp h).symm).elim, fun _ _ h ↦ ?_⟩
  exact (tip_ne_centre _ _ _ (ZFSet.mem_singleton.mp h).symm).elim

theorem tip_closed (ha : A ∈ M) (he : E ∈ A) (hx : x ∈ E) :
    carrier A \ {tip E x} ∈ opens M A := by
  refine (mem_opens ha).mpr ⟨sdiff_mem (carrier_mem ha)
    (singleton_mem (tip_mem_of (trans ha he) hx)), fun _ h ↦ (ZFSet.mem_sdiff.mp h).1,
    fun _ ↦ .except ha he ?_, fun D hd _ ↦ ?_⟩
  · intro D hd hne p hp
    refine ZFSet.mem_sdiff.mpr ⟨total_sub A (branch_sub hd hp), fun h ↦ ?_⟩
    obtain rfl := ZFSet.mem_singleton.mp h
    exact hne (same_branch hp (tip_mem hx))
  by_cases hh : D = E
  · subst D
    exact .except (trans ha he) hx fun _ hy hn ↦ ZFSet.mem_sdiff.mpr
      ⟨total_sub A (branch_sub he (tip_mem hy)),
        fun h ↦ hn (tip_inj.mp (ZFSet.mem_singleton.mp h)).2⟩
  exact .of_all (trans ha hd) fun _ hy ↦ ZFSet.mem_sdiff.mpr
    ⟨total_sub A (branch_sub hd (tip_mem hy)),
      fun h ↦ hh (tip_inj.mp (ZFSet.mem_singleton.mp h)).1⟩

/-- The cone based at a point of the disjoint sum. -/
def cone (A p : ZFSet.{u}) :=
  ZFSet.sep (fun q ↦ q = p ∨ p = centre (pairLeft q)) (total A)

theorem mem_cone : q ∈ cone A p ↔ q ∈ total A ∧ (q = p ∨ p = centre (pairLeft q)) :=
  ZFSet.mem_sep

theorem cone_centre (he : E ∈ A) : cone A (centre E) = branch E := by
  ext q
  constructor
  · intro h
    obtain ⟨h, hq⟩ := mem_cone.mp h
    obtain ⟨D, _, hD⟩ := mem_total.mp h
    rcases hq with rfl | hq
    · exact centre_mem E
    rw [left_of_mem hD] at hq
    exact (ZFSet.pair_inj.mp hq).1.symm ▸ hD
  exact fun h ↦ mem_cone.mpr ⟨branch_sub he h, .inr (by rw [left_of_mem h])⟩

theorem cone_tip (he : E ∈ A) (hx : x ∈ E) : cone A (tip E x) = {tip E x} := by
  ext q
  rw [mem_cone, ZFSet.mem_singleton]
  exact ⟨fun h ↦ h.2.resolve_right (tip_ne_centre _ _ _),
    fun h ↦ ⟨h.symm ▸ branch_sub he (tip_mem hx), .inl h⟩⟩

theorem clopen (ha : A ∈ M) (hp : p ∈ total A) :
    cone A p ∈ opens M A ∧ carrier A \ cone A p ∈ opens M A := by
  obtain ⟨E, he, hp⟩ := mem_total.mp hp
  rcases mem_branch.mp hp with rfl | ⟨x, hx, rfl⟩
  · rw [cone_centre he]
    exact ⟨branch_open ha he, branch_closed ha he⟩
  rw [cone_tip he hx]
  exact ⟨tip_open ha he hx, tip_closed ha he hx⟩

theorem separating (hp : p ∈ carrier A) (hq : q ∈ carrier A) (hne : p ≠ q) :
    ∃ i ∈ total A, (p ∈ cone A i ∧ q ∉ cone A i) ∨ (q ∈ cone A i ∧ p ∉ cone A i) := by
  by_cases h : p ∈ total A
  · by_cases ht : q ∈ cone A p
    · obtain ⟨ht, hq⟩ := mem_cone.mp ht
      have he := hq.resolve_left hne.symm
      refine ⟨q, ht, .inr ⟨mem_cone.mpr ⟨ht, .inl rfl⟩, fun hh ↦ ?_⟩⟩
      have he' := (mem_cone.mp hh).2.resolve_left hne
      apply hne
      rw [he', he]
      simp [centre]
    exact ⟨p, h, .inl ⟨mem_cone.mpr ⟨h, .inl rfl⟩, ht⟩⟩
  have he := (mem_carrier.mp hp).resolve_right h
  have ht := (mem_carrier.mp hq).resolve_left fun hh ↦ hne (he.trans hh.symm)
  exact ⟨q, ht, .inr ⟨mem_cone.mpr ⟨ht, .inl rfl⟩, fun hh ↦ h (mem_cone.mp hh).1⟩⟩

end TopologyByExample.Forcing.Internal.Fan
