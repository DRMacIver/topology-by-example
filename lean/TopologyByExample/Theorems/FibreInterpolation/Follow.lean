/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibreInterpolation.Stability
public import TopologyByExample.Theorems.WhitneyVariation.Near

/-!
# Following a smaller continuum in the hyperspace

Every sufficiently nearby continuum contains a subcontinuum in a prescribed
neighbourhood of a proper subcontinuum of the original
hereditarily indecomposable continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibreInterpolation

open Set Filter Topology TopologicalSpace
open OpenProblems.Solutions.TbeOp0932

variable {X : Type*} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
  {F K : NonemptyCompacts X}

/-- Through nearby points of nearby continua one may follow any proper subcontinuum
of a hereditarily indecomposable fibre. No nesting is needed outside that fibre. -/
theorem follow (hn : HasNestedSubcontinua (F : Set X)) (hk : IsConnected (K : Set X))
    (hlt : K < F) {p : NonemptyCompacts X → Prop} (hp : ∀ᶠ L in 𝓝 K, p L) :
    ∀ᶠ G : NonemptyCompacts X in 𝓝 F, IsConnected (G : Set X) →
      ∃ L ≤ G, IsConnected (L : Set X) ∧ p L := by
  obtain ⟨w, hw, hz, hpos, hm⟩ := exists_whitney_size X
  obtain ⟨a, ha⟩ := K.nonempty
  obtain ⟨U, hu, ho, hu'⟩ := mem_nhds_iff.mp hp
  obtain ⟨V, hv, W, hw', hs⟩ := mem_nhds_prod_iff.mp (near_level hn hw hm hk hlt.le ha ho hu')
  have hit := hit_near (F := F) isOpen_interior
    ⟨a, hlt.le ha, mem_interior_iff_mem_nhds.mpr hw'⟩
  have hh : ∀ᶠ G in 𝓝 F, w K < w G := (hw.tendsto F).eventually (lt_mem_nhds (hm hlt))
  filter_upwards [hit, hh, hv] with G hg hg' hgv hgc
  obtain ⟨x, hx, hxw⟩ := hg
  obtain ⟨L, hl, hxl, hlc, he⟩ := level_inside hw hm hz hgc hx (hpos K) hg'.le
  exact ⟨L, hl, hlc, hu (hs (show (G, x) ∈ V ×ˢ W from ⟨hgv, interior_subset hxw⟩)
    L hl hxl hlc he)⟩

end TopologyByExample.FibreInterpolation
