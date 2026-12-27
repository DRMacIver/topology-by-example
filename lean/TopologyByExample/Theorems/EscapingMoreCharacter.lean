/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EscapingMoreComplete

/-!
# Countable pseudocharacter in pseudocompact spaces

A countable family of neighbourhoods detecting a point of countable
pseudocharacter also detects convergence of ultrafilters.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenClusters

open Set Topology Filter
open scoped Filter

variable {Y : Type*} [TopologicalSpace Y] [CompletelyRegularSpace Y] [PseudocompactSpace Y]

theorem first_countable (hg : ∀ x : Y, IsGδ ({x} : Set Y)) : FirstCountableTopology Y := by
  constructor
  intro x
  obtain ⟨V, ho, he⟩ := (hg x).eq_iInter_nat
  have hx (n : ℕ) : x ∈ V n := mem_iInter.mp (he ▸ mem_singleton x) n
  choose C hc hf hs using fun n ↦ exists_mem_nhds_isClosed_subset
    ((ho n).mem_nhds (hx n))
  let W (n : ℕ) := interior (C n)
  have hw (n : ℕ) : W n ∈ 𝓝 x := interior_mem_nhds.mpr (hc n)
  have key (y : Y) (hy : ∀ n, y ∈ closure (W n)) : y = x := by
    rw [← mem_singleton_iff, he]
    exact mem_iInter.mpr fun n ↦ hs n (closure_minimal interior_subset (hf n) (hy n))
  refine isCountablyGenerated_of_seq ⟨W, le_antisymm
    (le_iInf fun n ↦ le_principal_iff.mpr (hw n)) ?_⟩
  rw [le_iff_ultrafilter]
  intro q hq
  have hm (n) : W n ∈ q := le_principal_iff.mp (hq.trans (iInf_le _ n))
  obtain ⟨y, hy⟩ := convergence (fun _ ↦ isOpen_interior) hm
    fun _ _ h k ↦ (key _ h).trans (key _ k).symm
  have he' := key y fun n ↦ mem_closure_iff_nhds.mpr fun O hu ↦
    nonempty_of_mem (inter_mem (hy hu) (hm n))
  exact he' ▸ hy

end TopologyByExample.OpenClusters
