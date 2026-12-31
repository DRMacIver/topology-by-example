/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle025
public import TopologyByExample.Theorems.PseudoRelative

/-!
# Closed subspaces and convergence in the one-point compactification

Compactness of closed ω-bounded subspaces tests countable tightness.
Compactness of closed countably compact subspaces suffices to transfer
sequentiality and pseudoradiality as well.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

/-- For a countably tight space, it suffices to test compactness on
closed subsets containing the compact closures of all their countable subsets. -/
theorem tight_onePoint_iff [CountablyTightSpace X] :
    CountablyTightSpace (OnePoint X) ↔
      ∀ F : Set X, IsClosed F →
        (∀ C ⊆ F, C.Countable → IsCompact (closure C)) → IsCompact F := by
  rw [countablyTightSpace_onePoint_iff]
  constructor
  · exact fun h F hf hc ↦ hf.closure_eq ▸ h F hc
  intro h S hs
  apply h _ isClosed_closure
  intro C hc hct
  have := hct.to_subtype
  choose D hd hdc hcl using fun x : C ↦ CountablyTightSpace.out S x.val (hc x.property)
  have hk := hs (⋃ x, D x) (iUnion_subset hd) (countable_iUnion hdc)
  refine hk.of_isClosed_subset isClosed_closure (closure_minimal ?_ isClosed_closure)
  exact fun x hx ↦ closure_mono (subset_iUnion D (⟨x, hx⟩ : C)) (hcl ⟨x, hx⟩)

/-- A sequence without a cluster point converges to the added point. -/
private theorem tends_to_infty {u : ℕ → X} (hn : ∀ x, ¬MapClusterPt x atTop u) :
    Tendsto (fun n ↦ (u n : OnePoint X)) atTop (𝓝 ∞) := by
  refine tendsto_coe_infty.comp (hasBasis_coclosedCompact.tendsto_right_iff.mpr ?_)
  intro K hk
  by_contra h
  have hf : ∃ᶠ n in atTop, u n ∈ K := h
  obtain ⟨x, -, hx⟩ := hk.2.exists_mapClusterPt_of_frequently hf
  exact hn x hx

/-- A sequentially closed set with closed ordinary trace is closed once
every closed countably compact subset of the ground space is compact. -/
private theorem closed_of_trace
    (hc : ∀ F : Set X, IsClosed F → IsCountablyCompact F → IsCompact F)
    {A : Set (OnePoint X)} (ha : IsSeqClosed A)
    (hf : IsClosed (((↑) : X → OnePoint X) ⁻¹' A)) : IsClosed A := by
  by_cases hi : ∞ ∈ A
  · exact (isClosed_iff_of_mem hi).mpr hf
  refine (isClosed_iff_of_notMem hi).mpr ⟨hf, hc _ hf ?_⟩
  rw [isCountablyCompact_iff_seq_clusterPt]
  intro u hu
  by_contra! hn
  have ht := tends_to_infty (u := u) fun x hx ↦ hn x (hf.mem_of_mapClusterPt hx hu) hx
  obtain ⟨N, hN⟩ := eventually_atTop.mp hu
  exact hi (ha (fun n ↦ hN (n + N) (Nat.le_add_left _ _)) (ht.comp (tendsto_add_atTop_nat N)))

/-- A common test for countable tightness, sequentiality and pseudoradiality. -/
theorem countable_onePoint_test
    (hc : ∀ F : Set X, IsClosed F → IsCountablyCompact F → IsCompact F) :
    (CountablyTightSpace X → CountablyTightSpace (OnePoint X)) ∧
    (SequentialSpace X → SequentialSpace (OnePoint X)) ∧
    (RadialMore.Pseudo X → RadialMore.Pseudo (OnePoint X)) := by
  refine ⟨fun _ ↦ tight_onePoint_iff.mpr ?_, ?_, ?_⟩
  · intro F hf hb
    apply hc _ hf
    rw [isCountablyCompact_iff_seq_clusterPt]
    intro u hu
    have hk := hb (range u ∩ F) inter_subset_right ((countable_range u).mono inter_subset_left)
    obtain ⟨x, hx, h⟩ := hk.isCountablyCompact.seq_clusterPt u
      (hu.mono fun n hn ↦ subset_closure ⟨mem_range_self n, hn⟩)
    exact ⟨x, closure_minimal inter_subset_right hf hx, h⟩
  · intro h
    exact ⟨fun A ha ↦ closed_of_trace hc ha
      (ha.preimage OnePoint.continuous_coe.seqContinuous).isClosed⟩
  intro h
  refine ⟨fun A ha ↦ closed_of_trace hc ?_ (h.out _ (ha.preimage OnePoint.continuous_coe))⟩
  exact fun _ _ hu ht ↦ ha.mem hu ht

end TopologyByExample.Alpha
