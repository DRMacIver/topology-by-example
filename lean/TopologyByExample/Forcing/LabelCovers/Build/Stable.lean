/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Build.Test

/-!
# The countable algebra of stable codes

A stable code reads a bounded initial segment of each sufficiently long string.
Increasing its bound leaves the code unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Build

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T U s k l : ZFSet.{u}}

theorem node_dom (hs : s ∈ rndBinSeqs) : dom s ∈ ZFSet.omega := by
  obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp hs
  rwa [dom_eq_of_isFunc hf]

theorem prefix_level (hs : s ∈ rndBinSeqs) (hk : k ∈ ZFSet.omega) (hle : k ⊆ dom s) :
    restrict s k ∈ rndLevel k := by
  obtain ⟨n, _, hf⟩ := mem_finSeqs.mp hs
  rw [dom_eq_of_isFunc hf] at hle
  exact (mem_rndLevel hk).mpr (isFunc_restrict_of_subset hf hle)

theorem prefix_mem (hs : s ∈ rndBinSeqs) (hk : k ∈ ZFSet.omega) (hle : k ⊆ dom s) :
    restrict s k ∈ rndBinSeqs :=
  (ZFSet.mem_sep.mp (prefix_level hs hk hle)).1

theorem prefix_dom (hs : s ∈ rndBinSeqs) (hk : k ∈ ZFSet.omega) (hle : k ⊆ dom s) :
    dom (restrict s k) = k :=
  (ZFSet.mem_sep.mp (prefix_level hs hk hle)).2

/-- The initial segment of length `k` determines membership on all levels from `k` on. -/
def Reads (k T : ZFSet.{u}) : Prop :=
  ∀ s ∈ rndBinSeqs, k ⊆ dom s → (s ∈ T ↔ restrict s k ∈ T)

theorem Reads.raise (h : Reads k T) (hl : l ∈ ZFSet.omega) (hkl : k ⊆ l) : Reads l T := by
  intro s hs hle
  rw [h _ hs (fun _ hx ↦ hle (hkl hx)), h _ (prefix_mem hs hl hle) (by
    rw [prefix_dom hs hl hle]; exact hkl), restrict_restrict_of_subset hkl]

theorem common_length (hk : k ∈ ZFSet.omega) (hl : l ∈ ZFSet.omega) :
    ∃ r ∈ ZFSet.omega, k ⊆ r ∧ l ⊆ r := by
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hl
  exact ⟨_, zfNat_mem_omega (max i j), zfNat_subset_iff.mpr (le_max_left _ _),
    zfNat_subset_iff.mpr (le_max_right _ _)⟩

/-- All stable codes in the model. -/
def blocks (V : Set ZFSet.{u}) [TransitiveModel V] :=
  ZFSet.sep (fun T ↦ ∃ k ∈ ZFSet.omega, Reads k T) (powersetIn V rndBinSeqs)

theorem blocks_mem : blocks V ∈ V := by
  have hb : rndBinSeqs ∈ V := rndBinSeqs_mem
  exact sep_mem_of_definable (by unfold Reads; zfdef) (powersetIn_mem hb)

theorem mem_blocks :
    T ∈ blocks V ↔ (T ∈ V ∧ T ⊆ rndBinSeqs) ∧ ∃ k ∈ ZFSet.omega, Reads k T := by
  rw [blocks, ZFSet.mem_sep, mem_powersetIn rndBinSeqs_mem]

theorem blocks_union (ht : T ∈ blocks V) (hu : U ∈ blocks V) : T ∪ U ∈ blocks V := by
  obtain ⟨⟨hm, hs⟩, k, hk, h⟩ := mem_blocks.mp ht
  obtain ⟨⟨hn, ht'⟩, l, hl, h'⟩ := mem_blocks.mp hu
  obtain ⟨r, hr, hak, hal⟩ := common_length hk hl
  refine mem_blocks.mpr ⟨⟨union_mem hm hn, fun _ hx ↦
    (ZFSet.mem_union.mp hx).elim (fun h ↦ hs h) (fun h ↦ ht' h)⟩, r, hr, fun s h0 h1 ↦ ?_⟩
  rw [ZFSet.mem_union, ZFSet.mem_union, h.raise hr hak _ h0 h1, h'.raise hr hal _ h0 h1]

theorem blocks_diff (ht : T ∈ blocks V) (hu : U ∈ blocks V) : T \ U ∈ blocks V := by
  obtain ⟨⟨hm, hs⟩, k, hk, h⟩ := mem_blocks.mp ht
  obtain ⟨⟨hn, -⟩, l, hl, h'⟩ := mem_blocks.mp hu
  obtain ⟨r, hr, hak, hal⟩ := common_length hk hl
  refine mem_blocks.mpr ⟨⟨sdiff_mem hm hn, fun _ hx ↦ hs (ZFSet.mem_sdiff.mp hx).1⟩,
    r, hr, fun s h0 h1 ↦ ?_⟩
  rw [ZFSet.mem_sdiff, ZFSet.mem_sdiff, h.raise hr hak _ h0 h1, h'.raise hr hal _ h0 h1]

end TopologyByExample.Forcing.LabelCovers.Build
