/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaWRegularTrace
public import TopologyByExample.Theorems.Paracompactness

/-!
# Regularity of countably paracompact R₁ W-spaces

The countable neighbourhood test produces decreasing sets converging
to the point. Countable paracompactness rules out the possibility
that all their closures meet the closed set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WSpace

variable {X : Type*} [TopologicalSpace X] [WSpace X] [CountablyParacompactSpace X]

/-- Pointwise separation from a closed set suffices in a countably
paracompact W-space. -/
theorem separate_countably_paracompact {F : Set X} {x : X} (hf : IsClosed F)
    (h : ∀ y ∈ F, SeparatedNhds {x} {y}) : SeparatedNhds {x} F := by
  by_contra hn
  obtain ⟨B, hB, he, hb⟩ := shrinking_obstruction hn
  let A n := closure (B n) ∩ F
  have hc (n : ℕ) : IsClosed (A n) := isClosed_closure.inter hf
  have hm : Antitone A := fun _ _ h ↦ inter_subset_inter_left _ (closure_mono (hB h))
  have hi : ⋂ n, A n = ∅ := by
    refine eq_empty_of_forall_notMem fun y hy ↦ ?_
    obtain ⟨U, V, hu, hv, hx, hyv, huv⟩ := h _ (mem_iInter.mp hy 0).2
    obtain ⟨n, hs⟩ := hb U (hu.mem_nhds (hx rfl))
    exact disjoint_left.mp (huv.closure_left hv) (closure_mono hs (mem_iInter.mp hy n).1)
      (hyv rfl)
  obtain ⟨G, hg, hs, -, hi⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty hc hm hi
  obtain ⟨n, hn⟩ : ∃ n, x ∉ closure (G n) := by
    by_contra! hh
    exact (show x ∉ ⋂ n, closure (G n) by rw [hi]; exact notMem_empty _) (mem_iInter.mpr hh)
  obtain ⟨k, hk⟩ := hb _ (isClosed_closure.isOpen_compl.mem_nhds hn)
  obtain ⟨y, hy⟩ := he (max n k)
  have hyG := hs n (hm (le_max_left n k) hy)
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hy.1 _ (hg n) hyG
  exact hk (hB (le_max_right n k) hz') (subset_closure hz)

/-- Countably paracompact preregular W-spaces are regular. -/
theorem regular_countably_paracompact [R1Space X] : RegularSpace X := by
  constructor
  intro F x hf hx
  have h (y : X) (hy : y ∈ F) : SeparatedNhds {x} {y} := by
    have hd := disjoint_singleton_left.mpr hx
    exact (SeparatedNhds.of_isCompact_isCompact_isClosed isCompact_singleton
      isCompact_singleton.closure isClosed_closure
        (hd.mono_right (closure_minimal (singleton_subset_iff.mpr hy) hf))).mono
      Subset.rfl subset_closure
  simpa only [nhdsSet_singleton] using
    (separate_countably_paracompact hf h).disjoint_nhdsSet.symm

end TopologyByExample.WSpace
