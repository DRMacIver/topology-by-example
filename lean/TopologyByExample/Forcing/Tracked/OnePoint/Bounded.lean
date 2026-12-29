/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.OnePoint.Compact
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Tests on bounded sets of countable ordinals

For an initial segment of the dense subspace, countably many
basic open sets suffice for a local base at each of its points.
Countably many neighbourhoods of the extra point have intersection
missing this segment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.OnePoint

open TransitiveModel SubOstaszewski

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H a x : ZFSet.{u}}
  (hH : H ∈ V) (h : IsDenseSystemIn V H)

private theorem below (ha : a ∈ aleph1In V) (hx : x ∈ aleph1In V) (hn : a ∉ x) :
    x ∈ insert a a := by
  rcases (isOrdinal_aleph1In.mem hx).mem_trichotomous (isOrdinal_aleph1In.mem ha) with he | he | he
  exacts [ZFSet.mem_insert_of_mem _ he, ZFSet.mem_insert_iff.mpr (.inl he), (hn he).elim]

private theorem succ_mem (ha : a ∈ aleph1In V) : insert a a ∈ aleph1In V :=
  isLimitOrdinal_aleph1In.2.2 _ ha

include hH h

theorem bounded (ha : a ∈ aleph1In V) :
    ∃ C ∈ V, C ⊆ base V H ∧ IsCountableIn V C ∧
      ∀ x ∈ aleph1In V, a ∉ x → ∀ b ∈ base V H, x ∈ b → ∃ u ∈ C, x ∈ u ∧ u ⊆ b := by
  let I := ZFSet.prod (insert a a) ZFSet.omega
  have h1 := aleph1In_mem (M := V)
  have hw := omega_mem (M := V)
  have hI : I ∈ V := prod_mem (trans h1 (succ_mem ha)) hw
  have hc : IsCountableIn V I := isCountableIn_prod (trans h1 (succ_mem ha)) hw
    (isCountableIn_of_mem_aleph1In (succ_mem ha)) isCountableIn_omega
  let P (q u : ZFSet.{u}) := u ⊆ aleph1In V ∧ ∀ x ∈ aleph1In V, ∀ n ∈ ZFSet.omega,
    q = ZFSet.pair x n → ∀ y ∈ aleph1In V, y ∈ u ↔ Nb H x n y
  have hd : Definable2 V P := by unfold P Nb; zfdef
  have hex (q) (hq : q ∈ I) : ∃ u ∈ base V H, P q u := by
    obtain ⟨x, hx, n, hn, rfl⟩ := ZFSet.mem_prod.mp hq
    have hx' := isOrdinal_aleph1In.isTransitive.mem_trans hx (succ_mem ha)
    refine ⟨_, unit_basic hH hx' hn, block_sub h, fun x' _ n' _ he y _ ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact mem_unit h hx' hn
  obtain ⟨f, hf, hfn, hp⟩ := exists_selector_of_definable hI (internal hH).b_mem hd hex
  refine ⟨_, ran_mem hf, ran_subset_of_isFunc hfn, isCountableIn_ran hI hc hf hfn,
    fun x hx hn b hb hxb ↦ ?_⟩
  obtain ⟨n, hm⟩ := local_base h hH hx hb hxb
  have hw' := zfNat_mem_omega.{u} n
  have hq : ZFSet.pair x (zfNat n) ∈ I := ZFSet.pair_mem_prod.mpr ⟨below ha hx hn, hw'⟩
  obtain ⟨hs, hr⟩ := hp _ hq
  have he := hr x hx _ hw' rfl
  exact ⟨_, apply_mem_ran_of_isFunc hfn hq, (he _ hx).mpr (h.2.1 _ hx _ hw'),
    fun y hy ↦ hm y ((he y (hs hy)).mp hy)⟩

theorem thin (ha : a ∈ aleph1In V) :
    ∃ C ∈ V, C ⊆ base V H ∧ IsCountableIn V C ∧
      (∀ b ∈ C, aleph1In V ∈ b) ∧ ∀ x ∈ aleph1In V, (∀ b ∈ C, x ∈ b) → a ∈ x := by
  have h1 := aleph1In_mem (M := V)
  have hi := trans h1 (succ_mem ha)
  have hd : Definable2 V fun x b ↦ aleph1In V ∈ b ∧ x ∉ b := by zfdef
  obtain ⟨f, hf, hfn, hp⟩ := exists_selector_of_definable hi (internal hH).b_mem hd fun x hx ↦ by
    have hx' := isOrdinal_aleph1In.isTransitive.mem_trans hx (succ_mem ha)
    exact separate hH h _ extra x (sub hx') fun he ↦ ZFSet.mem_irrefl _ (he ▸ hx')
  refine ⟨_, ran_mem hf, ran_subset_of_isFunc hfn, isCountableIn_ran hi
    (isCountableIn_of_mem_aleph1In (succ_mem ha)) hf hfn, fun b hb ↦ ?_, fun x hx he ↦ ?_⟩
  · obtain ⟨x, hm⟩ := mem_ran.mp hb
    rw [← apply_eq_of_mem (isFunction_of_isFunc hfn) hm]
    exact (hp x (ZFSet.pair_mem_prod.mp (hfn.1 hm)).1).1
  · by_contra hn
    have hx' := below ha hx hn
    exact (hp _ hx').2 (he _ (apply_mem_ran_of_isFunc hfn hx'))

/-- A point outside a tail has a neighbourhood disjoint from the tail. -/
theorem initial_open (hx : x ∈ aleph1In V) (hn : a ∉ x) :
    ∃ b ∈ base V H, x ∈ b ∧ ∀ y ∈ b, a ∉ y := by
  have hw := zfNat_mem_omega.{u} 0
  refine ⟨_, unit_basic hH hx hw, center h hx hw, fun y hy hm ↦ hn ?_⟩
  rcases h.nb_le hw ((mem_unit h hx hw).mp hy) with rfl | hlt
  · exact hm
  exact (isOrdinal_aleph1In.mem hx).isTransitive.mem_trans hm hlt

end TopologyByExample.Forcing.Tracked.OnePoint
