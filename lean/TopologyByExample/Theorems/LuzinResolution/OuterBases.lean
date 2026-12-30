/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactOuterCharacter
public import TopologyByExample.Theorems.Separation
import Mathlib.Topology.Separation.GDelta

/-!
# Countable outer bases in subspaces

A compact Gδ in a regular countably compact space has
countable outer character. In a countably compact perfectly
normal Hausdorff space this applies to every compact subset,
even after passing to an arbitrary subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Countable compactness controls the outer character of a compact Gδ. -/
theorem outer_basis [RegularSpace Y] [CountablyCompactSpace Y] {K : Set Y}
    (hk : IsCompact K) (hg : IsGδ K) : (𝓝ˢ K).IsCountablyGenerated := by
  obtain ⟨U, ho, he⟩ := isGδ_iff_eq_iInter_nat.mp hg
  have hh (n : ℕ) : U n ∈ 𝓝ˢ K :=
    (ho n).mem_nhdsSet.mpr (he.symm ▸ iInter_subset U n)
  choose V hv hs hc using fun n ↦ hk.exists_isOpen_closure_subset (hh n)
  let W (n : ℕ) := ⋂ i ∈ Iic n, closure (V i)
  have hw (n) : W n ∈ 𝓝ˢ K := (biInter_mem (finite_Iic n)).mpr fun i _ ↦
    mem_of_superset ((hv i).mem_nhdsSet.mpr (hs i)) subset_closure
  have hb : (𝓝ˢ K).HasBasis (fun _ : ℕ ↦ True) W := by
    refine ⟨fun S ↦ ⟨fun hS ↦ ?_, fun ⟨n, _, hn⟩ ↦ mem_of_superset (hw n) hn⟩⟩
    obtain ⟨O, hO, hK, hsub⟩ := mem_nhdsSet_iff_exists.mp hS
    by_contra hn
    have h (n : ℕ) : ¬ W n ⊆ O := fun hs ↦ hn ⟨n, trivial, hs.trans hsub⟩
    choose x hx ho using fun n ↦ not_subset.mp (h n)
    obtain ⟨p, _, hp⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt x
      (Eventually.of_forall fun _ ↦ mem_univ _)
    have hu (i : ℕ) : p ∈ U i := by
      apply hc
      by_contra hp'
      obtain ⟨n, hn, hi⟩ := ((mapClusterPt_iff_frequently.mp hp _
        (isClosed_closure.isOpen_compl.mem_nhds hp')).and_eventually (eventually_ge_atTop i)).exists
      exact hn (mem_iInter₂.mp (hx n) i hi)
    have hp' : p ∈ K := he.symm ▸ mem_iInter.mpr hu
    obtain ⟨n, hn⟩ := (mapClusterPt_iff_frequently.mp hp _ (hO.mem_nhds (hK hp'))).exists
    exact ho n hn
  exact hb.isCountablyGenerated

/-- Every subspace has countable type, without enlarging its compact sets. -/
theorem subspace_countable_type [CountablyCompactSpace Y] [PerfectlyNormalSpace Y]
    [T2Space Y] {f : X → Y} (hf : IsEmbedding f) : CountableTypeSpace X := by
  intro K hk
  refine ⟨K, Subset.rfl, hk, ?_⟩
  rw [hf.isInducing.nhdsSet_eq_comap]
  have hc := hk.image hf.continuous
  have := outer_basis hc hc.isClosed.isGδ
  infer_instance

end TopologyByExample.LuzinResolution
