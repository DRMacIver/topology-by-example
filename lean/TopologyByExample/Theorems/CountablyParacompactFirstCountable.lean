/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.Theorems.Paracompactness

/-!
# First countable, countably paracompact R₁ spaces are regular

Let `V n` be a decreasing neighbourhood base at `x`, and let `F` be a closed set missing `x`.
In an R₁ space every point of `⋂ n, closure (V n)` is inseparable from `x`, so the closed sets
`closure (V n) ∩ F` decrease to the empty set. Countable paracompactness gives open sets
`G n ⊇ closure (V n) ∩ F` whose closures have empty intersection. Some `closure (G n)` misses `x`,
hence some `V m` with `n ≤ m` misses `G n`, and then `closure (V m)` misses `F`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- First countable, countably paracompact R₁ spaces are regular. -/
theorem regularSpace_of_r1Space_of_firstCountableTopology_of_countablyParacompactSpace
    [R1Space X] [FirstCountableTopology X] [CountablyParacompactSpace X] : RegularSpace X := by
  refine .of_exists_mem_nhds_isClosed_subset fun x s hs ↦ ?_
  obtain ⟨V, hV⟩ := (𝓝 x).exists_antitone_basis
  let F : ℕ → Set X := fun n ↦ closure (V n) ∩ (interior s)ᶜ
  have hFc : ∀ n, IsClosed (F n) := fun n ↦ isClosed_closure.inter isOpen_interior.isClosed_compl
  have hFa : Antitone F := fun m n h ↦ inter_subset_inter_left _ (closure_mono (hV.antitone h))
  have hF : ⋂ n, F n = ∅ := by
    refine eq_empty_of_forall_notMem fun y hy ↦ ?_
    have hy' : ∀ n, y ∈ F n := mem_iInter.1 hy
    rcases specializes_or_disjoint_nhds x y with h | h
    · exact (hy' 0).2 (h.symm.mem_open isOpen_interior (mem_interior_iff_mem_nhds.2 hs))
    · obtain ⟨A, hA, B, hB, hAB⟩ := Filter.disjoint_iff.1 h
      obtain ⟨n, hn⟩ := hV.mem_iff.1 hA
      obtain ⟨z, hzB, hzV⟩ := mem_closure_iff_nhds.1 (hy' n).1 B hB
      exact disjoint_left.1 hAB (hn hzV) hzB
  obtain ⟨G, hGo, hFG, -, hG⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty hFc hFa hF
  have hx : ∃ n, x ∉ closure (G n) := by
    by_contra! h
    exact (hG ▸ mem_iInter.2 h : x ∈ (∅ : Set X))
  obtain ⟨n, hn⟩ := hx
  obtain ⟨k, hk⟩ := hV.mem_iff.1 (isClosed_closure.isOpen_compl.mem_nhds hn)
  refine ⟨closure (V (max n k)), mem_of_superset (hV.mem _) subset_closure, isClosed_closure,
    fun y hy ↦ by_contra fun hys ↦ ?_⟩
  have hyG : y ∈ G n := hFG n ⟨closure_mono (hV.antitone (le_max_left n k)) hy,
    fun h ↦ hys (interior_subset h)⟩
  obtain ⟨z, hzG, hzV⟩ := mem_closure_iff_nhds.1 hy (G n) ((hGo n).mem_nhds hyG)
  exact hk (hV.antitone (le_max_right n k) hzV) (subset_closure hzG)

end TopologyByExample
