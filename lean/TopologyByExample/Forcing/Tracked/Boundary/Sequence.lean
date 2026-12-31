/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Compact
public import TopologyByExample.Forcing.Combinatorics.Often
import TopologyByExample.Forcing.Tracked.Cluster
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Sequences avoiding an exceptional set

If a sequence of points outside an exceptional set has no cluster point
among the terminal paths, a tail consists of branches. The branches of
the sequence have closure in the remainder. Thus to obtain a cluster
point outside the exception it suffices to check separation for countable
sets of branches whose closures stay in the remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.Space

open TransitiveModel Hechler

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}}
  {f x n B J : ZFSet.{u}}

private theorem omit_initial (h : T.Good V) (hf : ZFSet.IsFunc ZFSet.omega T.K f)
    (hx : x ∈ T.X) (hB : B ∈ T.B) (hxb : x ∈ B) (hn : n ∈ ZFSet.omega) :
    ∃ C ∈ T.B, x ∈ C ∧ C ⊆ B ∧ ∀ m ∈ n, apply f m ∈ T.R → apply f m ∉ C := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  clear hn
  induction k with
  | zero => exact ⟨B, hB, hxb, subset_rfl, fun _ hm ↦ (ZFSet.notMem_empty _ hm).elim⟩
  | succ k ih =>
    obtain ⟨C, hC, hxc, hs, hu⟩ := ih
    by_cases hr : apply f (zfNat k) ∈ T.R
    · have he : x ≠ apply f (zfNat k) := fun e ↦
        (ZFSet.mem_sdiff.mp (h.rem ▸ hr)).2 (e ▸ hx)
      obtain ⟨A, hA, hxa, hfa⟩ := h.separate _ (h.x_sub hx)
        _ (apply_mem_codomain hf (zfNat_mem_omega k)) he
      obtain ⟨D, hD, hxd, hd⟩ := h.refine _ hC _ hA _ hxc hxa
      refine ⟨D, hD, hxd, fun _ hy ↦ hs (ZFSet.mem_inter.mp (hd hy)).1, ?_⟩
      intro m hm hm' hy
      rcases ZFSet.mem_insert_iff.mp hm with rfl | hm
      · exact hfa (ZFSet.mem_inter.mp (hd hy)).2
      exact hu _ hm hm' (ZFSet.mem_inter.mp (hd hy)).1
    refine ⟨C, hC, hxc, hs, ?_⟩
    intro m hm hm'
    rcases ZFSet.mem_insert_iff.mp hm with rfl | hm
    · exact (hr hm').elim
    exact hu _ hm hm'

private theorem cluster_of_often (h : T.Good V) (hf : f ∈ V)
    (hu : Often fun m ↦ apply f m ∈ T.X) :
    ∃ x ∈ T.X, ∀ B ∈ T.B, x ∈ B → Often fun m ↦ apply f m ∈ B := by
  have hw := omega_mem (M := V)
  obtain ⟨g, hg, hgf, hs⟩ := exists_selector_of_definable hw h.x_mem
    (P := fun n x ↦ ∃ m ∈ ZFSet.omega, n ∈ m ∧ apply f m = x) (by zfdef)
    fun n hn ↦ by
      obtain ⟨m, hm, hnm, hf'⟩ := hu n hn
      exact ⟨_, hf', m, hm, hnm, rfl⟩
  obtain ⟨x, hx, ht⟩ := h.cluster g hg hgf
  refine ⟨x, hx, fun B hB hxb n hn ↦ ?_⟩
  obtain ⟨k, hk, hnk, hgk⟩ := ht B hB hxb n hn
  obtain ⟨m, hm, hkm, he⟩ := hs k hk
  exact ⟨m, hm, (isOrdinal_omega.mem hm).mem_trans hnk hkm, show apply f m ∈ B from he.symm ▸ hgk⟩

private theorem cluster_of_adh (h : T.Good V) (hfn : ZFSet.IsFunc ZFSet.omega T.K f)
    (hx : x ∈ T.X) (ha : T.Adh (ran f ∩ T.R) x) :
    ∀ B ∈ T.B, x ∈ B → Often fun m ↦ apply f m ∈ B := by
  intro B hB hxb n hn
  obtain ⟨C, hC, hxc, hs, hu⟩ := omit_initial h hfn hx hB hxb (ZFSet.omega_succ hn)
  obtain ⟨y, hy, hyc⟩ := ha _ hC hxc
  obtain ⟨hyr, hyR⟩ := ZFSet.mem_inter.mp hy
  obtain ⟨m, hm⟩ := mem_ran.mp hyr
  have hw := (ZFSet.pair_mem_prod.mp (hfn.1 hm)).1
  have he := apply_eq_of_mem (isFunction_of_isFunc hfn) hm
  subst y
  refine ⟨m, hw, ?_, hs hyc⟩
  by_contra hnm
  exact hu m (ZFSet.mem_insert_iff.mpr
    (((isOrdinal_omega.mem hw).subset_iff_eq_or_mem (isOrdinal_omega.mem hn)).mp
      (omega_subset_of_not_mem hn hw hnm))) hyR hyc

/-- Countable compactness off an exceptional set, tested on closures of
countable subsets contained in the remainder. -/
theorem cluster_off (h : T.Good V) (hJ : J ⊆ T.R)
    (hs : ∀ D ∈ V, IsCountableIn V D → D ⊆ T.R \ J → T.closure D ⊆ T.R →
      ∀ x ∈ J, ¬ T.Adh D x) (hf : f ∈ V) (hfn : ZFSet.IsFunc ZFSet.omega T.K f)
    (hfj : ∀ n ∈ ZFSet.omega, apply f n ∉ J) :
    ∃ x ∈ T.K, x ∉ J ∧ ∀ B ∈ T.B, x ∈ B → Often fun m ↦ apply f m ∈ B := by
  by_cases he : ∃ x ∈ T.X, ∀ B ∈ T.B, x ∈ B → Often fun m ↦ apply f m ∈ B
  · obtain ⟨x, hx, hx'⟩ := he
    exact ⟨x, h.x_sub hx, fun hj ↦ (ZFSet.mem_sdiff.mp (h.rem ▸ hJ hj)).2 hx, hx'⟩
  obtain ⟨n, hn, hu⟩ := not_often (P := fun m ↦ apply f m ∈ T.X)
    fun ho ↦ he (cluster_of_often h hf ho)
  let D := ran f ∩ T.R
  have hD : D ∈ V := inter_mem (ran_mem hf) h.r_mem
  have hd : D ⊆ T.R \ J := by
    intro y hy
    obtain ⟨hr, hR⟩ := ZFSet.mem_inter.mp hy
    obtain ⟨m, hm⟩ := mem_ran.mp hr
    exact ZFSet.mem_sdiff.mpr ⟨hR, (apply_eq_of_mem (isFunction_of_isFunc hfn) hm) ▸
      hfj m (ZFSet.pair_mem_prod.mp (hfn.1 hm)).1⟩
  have hc : IsCountableIn V D := isCountableIn_of_subset hD (ran_mem hf)
    (fun _ hy ↦ (ZFSet.mem_inter.mp hy).1) (isCountableIn_ran_of_isFunc_omega hf hfn)
  have hg : T.closure D ⊆ T.R := by
    rw [h.rem]
    intro y hy
    obtain ⟨hy', hy''⟩ := mem_closure.mp hy
    exact ZFSet.mem_sdiff.mpr ⟨hy', fun h' ↦ he ⟨y, h', cluster_of_adh h hfn h' hy''⟩⟩
  obtain ⟨x, hx, hh⟩ := cluster_of_compact h.k_mem h.b_mem h.compact hf hfn
  refine ⟨x, hx, fun hj ↦ hs D hD hc hd hg _ hj ?_, fun _ hb hxb k hk ↦ hh k hk _ hb hxb⟩
  intro B hB hxb
  obtain ⟨m, hm, hnm, hy⟩ := hh n hn B hB hxb
  have hr : apply f m ∈ T.R := by
    rw [h.rem]
    exact ZFSet.mem_sdiff.mpr ⟨apply_mem_codomain hfn hm,
      fun h' ↦ ZFSet.mem_asymm hnm (hu m hm h')⟩
  exact ⟨_, ZFSet.mem_inter.mpr ⟨apply_mem_ran_of_isFunc hfn hm, hr⟩, hy⟩

end TopologyByExample.Forcing.Tracked.Space
