/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Compact
import Mathlib.Data.Set.Finite.Lemmas

/-!
# Branches through a system of binary cubes

Surjectivity of all bonding projections gives the finite intersection property for any
prescribed initial word. Closedness and compactness then give a coherent branch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {b a x H D : ZFSet.{u}}

theorem closed_cube (V : Set ZFSet.{u}) [TransitiveModel V] (b : ZFSet.{u}) :
    Closed V b (powersetIn V b) := ⟨fun _ hx ↦ hx, fun _ hx _ ↦ hx⟩

theorem Closed.of_projected (h : Closed V a D) (ha : a ∈ V) (hb : b ∈ V) (hab : a ⊆ b)
    (hx : x ∈ V) (hh : ∀ U ∈ basic V b, Hits x U → ∃ y, Hits y U ∧ y ∩ a ∈ D) :
    x ∩ a ∈ D := by
  refine h.2 _ ((mem_powersetIn ha).mpr ⟨inter_mem hx ha, zfInter_subset_right⟩) ?_
  intro U hU hu
  have ht := basic_support ha hU
  obtain ⟨y, hy, he⟩ := hh U (basic_mono ha hb hab hU) ((inter_hits ht).mp hu)
  exact ⟨_, he, (inter_hits ht).mpr hy⟩

/-- Any node at an earlier level extends to a branch at the limit. -/
theorem branchExists (hb : b ∈ V) (ho : b.IsOrdinal) (hH : H ∈ V)
    (hc : ∀ a ∈ b, Closed V a (apply H a))
    (hd : ∀ a ∈ b, ∀ c ∈ b, a ⊆ c → ∀ x ∈ apply H c, x ∩ a ∈ apply H a)
    (hu : ∀ a ∈ b, ∀ c ∈ b, a ⊆ c → ∀ x ∈ apply H a, ∃ y ∈ apply H c, y ∩ a = x)
    (ha : a ∈ b) (hx : x ∈ apply H a) :
    ∃ y ∈ powersetIn V b, y ∩ a = x ∧ ∀ c ∈ b, y ∩ c ∈ apply H c := by
  have haV := trans hb ha
  have hxV := trans (apply_mem hH haV) hx
  have hxa := ((mem_powersetIn haV).mp ((hc a ha).1 hx)).2
  let R (i y : ZFSet.{u}) := y ∩ a = x ∧ y ∩ i ∈ apply H i
  have hr : Definable2 V R := by unfold R; zfdef
  obtain ⟨y, hy, he⟩ := (closed_cube V b).clusterFor hb (powersetIn_mem hb) hb hr
    fun S hS hsub ↦ by
      obtain ⟨c, hc', hmax⟩ := Set.exists_max_image (insert a S) ZFSet.rank (hS.insert a)
        ⟨a, .inl rfl⟩
      have ht (d) (hd : d ∈ insert a S) : d ∈ b := hd.elim (· ▸ ha) (hsub d)
      have hcb := ht c hc'
      have hle (d) (hd : d ∈ insert a S) : d ⊆ c := by
        rcases (ho.mem (ht d hd)).mem_trichotomous (ho.mem hcb) with hm | rfl | hm
        · exact (ho.mem hcb).isTransitive _ hm
        · exact fun _ h ↦ h
        exact ((hmax d hd).not_gt (ZFSet.rank_lt_of_mem hm)).elim
      obtain ⟨z, hz, hz'⟩ := hu a ha c hcb (hle a (.inl rfl)) x hx
      obtain ⟨hzV, hzc⟩ := (mem_powersetIn (trans hb hcb)).mp ((hc c hcb).1 hz)
      exact ⟨z, (mem_powersetIn hb).mpr ⟨hzV, fun _ h ↦ ho.isTransitive c hcb (hzc h)⟩,
        fun i hi ↦ ⟨hz', hd i (hsub i hi) c hcb (hle i (.inr hi)) z hz⟩⟩
  refine ⟨y, hy, ?_, ?_⟩
  · ext i
    by_cases hi : i ∈ a
    · have hs := singleton_mem_finSubsetsIn hb (ho.isTransitive a ha hi)
      obtain ⟨z, _, hz, hzx, _⟩ := he _ (hood_mem hb hs) hits_self a ha
      rw [← hzx, ZFSet.mem_inter, ZFSet.mem_inter]
      exact and_congr (hits_hood.mp hz i (ZFSet.mem_singleton.mpr rfl)).symm Iff.rfl
    exact iff_of_false (fun h ↦ hi (ZFSet.mem_inter.mp h).2) (fun h ↦ hi (hxa h))
  intro c hcb
  refine (hc c hcb).of_projected (trans hb hcb) hb (ho.isTransitive c hcb)
    (trans (powersetIn_mem hb) hy) ?_
  intro U hU hu
  obtain ⟨z, _, hz, _, h'⟩ := he U hU hu c hcb
  exact ⟨z, hz, h'⟩

end TopologyByExample.Forcing.SplittingLimit
