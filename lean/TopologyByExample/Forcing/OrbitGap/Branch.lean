/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitGap.Traces
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Reading the tower on a new branch

A set meeting every infinite ground subset of the integers infinitely often preserves
all the strict differences between rows. This applies to any branch in the extension
with old nodes, whether or not the branch existed before forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitGap

open TransitiveModel OrbitTree OrbitStacks

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]
  {X B b c A : ZFSet.{u}}

local notation "W" => aleph1In V

private theorem strict (hA : A ∈ V) (hB : B ∈ V) (hω : B ⊆ ZFSet.omega)
    (hc : ∀ p ∈ V, IsInfiniteSubOmega p → IsInfiniteSubOmega (p ∩ c))
    (h : ¬ AlmostSubset B A) : ¬ AlmostSubset (B ∩ c) (A ∩ c) := by
  have hdiff : IsInfiniteSubOmega (B \ A) := by
    refine ⟨fun _ hn ↦ hω (ZFSet.mem_sdiff.mp hn).1, fun k hk ↦ ?_⟩
    by_contra! hn
    exact h ⟨k, hk, fun m hm hkm ↦ by_contra fun ha ↦
      hn _ (ZFSet.mem_sdiff.mpr ⟨hm, ha⟩) hkm⟩
  rintro ⟨m, hm, hh⟩
  obtain ⟨n, hn, hl⟩ := (hc _ (sdiff_mem hB hA) hdiff).2 m hm
  obtain ⟨hn', hnc⟩ := ZFSet.mem_inter.mp hn
  obtain ⟨hnB, hnA⟩ := ZFSet.mem_sdiff.mp hn'
  exact hnA (ZFSet.mem_inter.mp (hh _ (ZFSet.mem_inter.mpr ⟨hnB, hnc⟩) hl)).1

/-- A branch with old nodes gives a strictly increasing tower of the restricted rows. -/
theorem exists_tower (hsub : V ⊆ N) (ho : aleph1In N = W) (hX : X ∈ V)
    (hst : Stacks V X B) (hB : B ∈ V) (hb : b ∈ N) (ht : ∀ ξ ∈ W, node b ξ ∈ X)
    (hc : c ∈ N) (hi : ∀ p ∈ V, IsInfiniteSubOmega p → IsInfiniteSubOmega (p ∩ c)) :
    ∃ A ∈ N, IsIncOmega1TowerIn N A ∧ Rows V X B b c A := by
  have hm (ξ) (hξ : ξ ∈ W) := apply_mem hB (trans hX (ht ξ hξ))
  have hω := omega_mem (M := N)
  have hbn := hsub hB
  obtain ⟨A, hA, hf, he⟩ := exists_selector_of_definable (hsub aleph1In_mem) (powersetIn_mem hω)
    (P := fun ξ y ↦ y = apply B (node b ξ) ∩ c) (by unfold node; zfdef) fun ξ hξ ↦
      ⟨_, (mem_powersetIn hω).mpr ⟨inter_mem (hsub (hm ξ hξ)) hc,
        fun _ hn ↦ (hst.inf hξ (ht _ hξ)).1 (ZFSet.mem_inter.mp hn).1⟩, rfl⟩
  refine ⟨A, hA, ?_, hX, hB, hst, ht, he⟩
  unfold IsIncOmega1TowerIn
  rw [ho]
  refine ⟨hf, fun ξ hξ ↦ ?_, fun ξ hξ η hη hl ↦ ?_⟩
  · rw [he ξ hξ]
    exact hi _ (hm ξ hξ) (hst.inf hξ (ht _ hξ))
  rw [he _ hξ, he _ hη]
  obtain ⟨⟨k, hk, h⟩, hn⟩ := hst.inc hl hη (ht _ hξ) (ht _ hη)
  refine ⟨⟨k, hk, fun n hn hkn ↦ ?_⟩, strict (hm _ hξ) (hm _ hη) (hst.inf hη (ht _ hη)).1 hi hn⟩
  obtain ⟨h₁, h₂⟩ := ZFSet.mem_inter.mp hn
  exact ZFSet.mem_inter.mpr ⟨h _ h₁ hkn, h₂⟩

end TopologyByExample.Forcing.OrbitGap
