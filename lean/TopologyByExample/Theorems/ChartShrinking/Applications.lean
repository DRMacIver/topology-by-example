/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartShrinking.Size
public import TopologyByExample.Theorems.CoverMorePara
public import TopologyByExample.Theorems.SparseTwin044
public import TopologyByExample.Theorems.LeafBundle025

/-!
# Countably compact pieces and shrinking

For a sequential normal Hausdorff space covered by countably many
countably compact sets, an ℵ₁-sized Lindelöf cover already guarantees
shrinking. The countably compact type I case requires no sequentiality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartShrinking

variable {X : Type*} [TopologicalSpace X] [NormalSpace X] [T2Space X]

/-- A closed countably compact cover supplies both countable extent
and countable paracompactness in a normal space. -/
theorem sigma_shrinking [SequentialSpace X] (F : ℕ → Set X)
    (hf : ∀ n, IsCountablyCompact (F n)) (he : ⋃ n, F n = univ)
    (K : OmegaOne → Set X) (hk : ∀ a, IsLindelof (K a)) (hK : ∀ x, ∃ a, x ∈ K a) :
    ShrinkingSpace X := by
  have : CountablyTightSpace X := CompactHausdorff.sequential_countablyTight
  have : StronglyKCSpace X := SatA.t2_sequential_stronglyKC
  have : CountablyMetacompactSpace X := countablyMetacompactSpace_of_closed_countablyCompact_cover
    F (fun n ↦ StronglyKCSpace.out _ (hf n)) hf he
  have : CountablyParacompactSpace X := countablyParacompactSpace_of_normal_countablyMetacompact
  exact shrinking_of_tight (countableExtent_of_countable_countablyCompact_cover F hf he) K hk hK

/-- Countably compact normal Hausdorff spaces admitting an increasing
open exhaustion with Lindelöf closures have the shrinking property. -/
theorem countably_compact [CountablyCompactSpace X]
    (G : OmegaOne → Set X) (hg : ∀ a, IsOpen (G a)) (hm : Monotone G)
    (hl : ∀ a, IsLindelof (closure (G a))) (hG : ∀ x, ∃ a, x ∈ G a) :
    ShrinkingSpace X := by
  have he := countableExtent_of_countable_countablyCompact_cover (fun _ : ℕ ↦ (univ : Set X))
    (fun _ ↦ CountablyCompactSpace.isCountablyCompact_univ) (iUnion_const (ι := ℕ) _)
  exact shrinking_of_exhaustion he G hg hm hl hG

end TopologyByExample.ChartShrinking
