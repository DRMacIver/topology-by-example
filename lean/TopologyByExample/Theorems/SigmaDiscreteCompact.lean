/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaClosedFamilies
public import TopologyByExample.Theorems.DiscreteCovers

/-!
# Countably compact σ-discrete spaces are compact

A maximal free family of closed sets must contain a member missing
any prescribed discrete subspace. A countable cover by such subspaces
would contradict countable compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [CountablyCompactSpace X]

namespace DeltaSetSpace.FreeFamily

/-- A discrete subspace misses some member of a free maximal closed family. -/
theorem avoids_discrete (M : FreeFamily X) {D : Set X} (hd : IsDiscrete D) :
    ∃ C ∈ M.sets, Disjoint C D := by
  classical
  let U := ⋃₀ {V : Set X | IsOpen V ∧ (V ∩ D).Subsingleton}
  have ho : IsOpen U := isOpen_sUnion fun _ hv ↦ hv.1
  have hs : D ⊆ U := by
    intro x hx
    obtain ⟨V, hv, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
    exact mem_sUnion.mpr ⟨V, ⟨hv, he.symm ▸ subsingleton_singleton⟩,
      (he.symm.subset (mem_singleton x)).1⟩
  by_cases hu : Uᶜ ∈ M.sets
  · exact ⟨_, hu, disjoint_left.mpr fun _ hx hy ↦ hx (hs hy)⟩
  obtain ⟨C, hc, hdis⟩ := M.maximal _ ho.isClosed_compl hu
  have hf : (C ∩ D).Finite := by
    by_contra h
    let e := Set.Infinite.natEmbedding _ h
    let f := Subtype.val ∘ e
    have hi : Function.Injective f := Subtype.val_injective.comp e.injective
    obtain ⟨y, hy, hp⟩ := (M.closed _ hc).isCountablyCompact.seq_clusterPt f
      (Eventually.of_forall fun n ↦ (e n).property.1)
    have hy' : y ∈ U := Classical.byContradiction fun h ↦ disjoint_left.mp hdis h hy
    obtain ⟨V, ⟨hv, hs⟩, hyV⟩ := mem_sUnion.mp hy'
    have hfreq := mapClusterPt_iff_frequently.mp hp V (hv.mem_nhds hyV)
    obtain ⟨i, hi'⟩ := hfreq.exists
    obtain ⟨j, hj, hji⟩ := (hfreq.and_eventually (eventually_gt_atTop i)).exists
    exact hji.ne (hi (hs ⟨hi', (e i).property.2⟩ ⟨hj, (e j).property.2⟩))
  choose F hF hn using M.free
  refine ⟨C ∩ ⋂ x ∈ hf.toFinset, F x, M.inter _ hc _
    (M.finite_inter _ (fun x _ ↦ hF x)), disjoint_left.mpr fun x hx hd ↦ ?_⟩
  exact hn x (mem_iInter₂.mp hx.2 x (hf.mem_toFinset.mpr ⟨hx.1, hd⟩))

end DeltaSetSpace.FreeFamily

/-- Every countably compact σ-discrete space is compact. -/
theorem SigmaDiscreteSpace.compact_of_countablyCompact [SigmaDiscreteSpace X] :
    CompactSpace X := by
  by_contra hn
  obtain ⟨M⟩ := DeltaSetSpace.FreeFamily.exists_of_not_compact hn
  obtain ⟨D, he, hd⟩ := SigmaDiscreteSpace.out (X := X)
  choose C hc hs using fun n ↦ M.avoids_discrete (hd n)
  obtain ⟨x, hx⟩ := M.countable_inter C hc
  obtain ⟨n, h⟩ := mem_iUnion.mp (he.symm.subset (mem_univ x))
  exact disjoint_left.mp (hs n) (mem_iInter.mp hx n) h

end TopologyByExample
