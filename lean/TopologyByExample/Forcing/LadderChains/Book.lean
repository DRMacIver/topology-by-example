/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Schedule
import TopologyByExample.Forcing.FarRelationRows.Components

/-!
# Interleaving two lists of names

Use one coordinate of each entry to designate the limit stages
for single point families. The other coordinate still lists every
small name arbitrarily late, both at those stages and at pairs
beginning at other limit stages.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LadderChains

open TransitiveModel ProperIteration CompactPoints.Cells PointProduct.Single FarRelationRows
open PartitionForcing (small_pair small_empty omega_small)

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- A cofinal list for both kinds of point stages. -/
theorem exists_book (hg : GCHIn V) :
    ∃ b ∈ V, ∃ I ∈ V, (∀ i ∈ I, IsLimitOrdinal i) ∧ ListsNamesOn V b (· ∈ I) ∧
      PairBookOn V b (fun i ↦ IsLimitOrdinal i ∧ i ∉ I) := by
  obtain ⟨c, hc, h⟩ := exists_pairBook hg
  have h2 := aleph2In_mem (M := V)
  obtain ⟨b, hb, -, -, he⟩ := mkFuncIn_mem h2 (F := fun i ↦ snd (apply c i))
    (fun _ hi ↦ snd_mem (apply_mem hc (trans h2 hi)))
    (definable_snd.app (.var 1) (.apply (.const hc) (.var 0)))
  let I := ZFSet.sep (fun i ↦ ∅ = fst (apply c i)) (limits (aleph2In V))
  have hd : Definable1 V fun i ↦ ∅ = fst (apply c i) :=
    definable_fst.app (.const (empty_mem _)) (.apply (.const hc) (.var 0))
  have hI : I ∈ V := sep_mem_of_definable hd (limits_mem h2)
  refine ⟨b, hb, I, hI, fun _ hi ↦ (ZFSet.mem_sep.mp (ZFSet.sep_subset hi)).2,
    fun x hx α hα ↦ ?_, fun x hx α hα ↦ ?_⟩
  · obtain ⟨β, hβ, hle, hl, hv, -⟩ := h _ (small_pair small_empty hx) α hα
    refine ⟨β, hβ, hle, ZFSet.mem_sep.mpr ⟨ZFSet.mem_sep.mpr ⟨hβ, hl⟩, ?_⟩, ?_⟩
    · rw [hv, fst_pair]
    rw [he _ hβ, hv, snd_pair]
  · obtain ⟨β, hβ, hle, hl, hv, hw⟩ := h _ (small_pair omega_small hx) α hα
    refine ⟨β, hβ, hle, ⟨hl, fun hi ↦ ?_⟩, ?_, ?_⟩
    · have := (ZFSet.mem_sep.mp hi).2
      rw [hv, fst_pair] at this
      exact ZFSet.notMem_empty _ (this.symm ▸ ZFSet.omega_zero)
    · rw [he _ hβ, hv, snd_pair]
    rw [he _ (isLimitOrdinal_aleph2In.2.2 _ hβ), hw, snd_pair]

end TopologyByExample.Forcing.LadderChains
