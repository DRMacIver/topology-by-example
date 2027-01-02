/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Preservation.Relations
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Recovering a sequence of subsets from its membership relation

Agreement on subsets of `I × X` keeps functions from `I` to the power
set of `X`. No bound on the size of that power set is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M N : Set ZFSet.{u}} [TransitiveZF M] [TransitiveZF N] {I X f : ZFSet.{u}}

/-- Recover an individual graph. Reading off its sections gives unique witnesses. -/
theorem function_powerset_mem_of_relations (h : M ⊆ N) (hi : I ∈ M) (hx : X ∈ M)
    (he : powersetIn N (ZFSet.prod I X) = powersetIn M (ZFSet.prod I X))
    (hf : f ∈ N) (hu : ZFSet.IsFunc I (powersetIn N X) f) : f ∈ M := by
  let R := ZFSet.pairSep (fun i x ↦ x ∈ apply f i) I X
  have hR : R ∈ M := by
    have hp := prod_mem hi hx
    have hr : R ∈ powersetIn N (ZFSet.prod I X) := by
      refine (mem_powersetIn (h hp)).mpr ⟨pairSep_mem (by zfdef) (h hi) (h hx), ?_⟩
      intro z hz
      obtain ⟨i, hi, x, hx, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩
    exact TransitiveModel.trans (powersetIn_mem hp) (he ▸ hr)
  obtain ⟨g, hg, hv, hs⟩ := exists_graph_of_definable hi (powersetIn_mem hx)
    (P := fun i U ↦ U = ZFSet.sep (fun x ↦ ZFSet.pair i x ∈ R) X)
    (by zfdef) (fun i hii ↦ by
      have hm := trans hi hii
      exact ⟨_, (mem_powersetIn hx).mpr
        ⟨sep_mem_of_definable (by zfdef) hx, ZFSet.sep_subset⟩, rfl⟩)
    (fun _ _ _ _ _ _ a b ↦ a.trans b.symm)
  suffices g = f from this ▸ hg
  refine isFunc_ext hv hu fun i hii ↦ ?_
  rw [hs _ hii]
  have sub := ((mem_powersetIn (h hx)).mp (apply_mem_codomain hu hii)).2
  ext x
  rw [ZFSet.mem_sep]
  unfold R
  rw [pair_mem_pairSep]
  exact ⟨fun k ↦ k.2.2.2, fun k ↦ ⟨sub k, hii, sub k, k⟩⟩

theorem funsIn_powerset_eq_of_relations (h : M ⊆ N) (hi : I ∈ M) (hx : X ∈ M)
    (he : powersetIn N (ZFSet.prod I X) = powersetIn M (ZFSet.prod I X))
    (hp : powersetIn N X = powersetIn M X) :
    funsIn N I (powersetIn N X) = funsIn M I (powersetIn M X) := by
  ext f
  rw [mem_funsIn (h hi) (powersetIn_mem (h hx)), mem_funsIn hi (powersetIn_mem hx)]
  exact ⟨fun ⟨hf, hu⟩ ↦ ⟨function_powerset_mem_of_relations h hi hx he hf hu, hp ▸ hu⟩,
    fun ⟨hf, hu⟩ ↦ ⟨h hf, hp.symm ▸ hu⟩⟩

end TopologyByExample.Forcing
