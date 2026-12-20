/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoherentLimits

/-!
# Coherence of products of locally compact well-filtered spaces

Local compactness of the square makes the upper-bound relations closed.
Thus in a coherent well-filtered space with this local compactness property,
any two limits of one ultrafilter admit a common generalisation among its
limits. Coordinatewise choices give the corresponding property in a product.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Filter Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Directedness of ultrafilter limit sets passes to binary products. -/
theorem DirectedUltrafilterLimits.prod (hx : DirectedUltrafilterLimits X)
    (hy : DirectedUltrafilterLimits Y) : DirectedUltrafilterLimits (X × Y) := by
  intro f p q hp hq
  obtain ⟨x, hfx, hpx, hqx⟩ := hx (f.map Prod.fst) p.1 q.1
    ((continuous_fst.tendsto p).mono_left hp) ((continuous_fst.tendsto q).mono_left hq)
  obtain ⟨y, hfy, hpy, hqy⟩ := hy (f.map Prod.snd) p.2 q.2
    ((continuous_snd.tendsto p).mono_left hp) ((continuous_snd.tendsto q).mono_left hq)
  have ht : Tendsto Prod.fst f.toFilter (𝓝 x) := hfx
  have hu : Tendsto Prod.snd f.toFilter (𝓝 y) := hfy
  refine ⟨(x, y), tendsto_id'.mp (ht.prodMk_nhds hu), ?_, ?_⟩
  · exact specLE_iff_specializes.mpr
      ((specLE_iff_specializes.mp hpx).prod (specLE_iff_specializes.mp hpy))
  · exact specLE_iff_specializes.mpr
      ((specLE_iff_specializes.mp hqx).prod (specLE_iff_specializes.mp hqy))

/-- On a locally compact well-filtered coherent space, the set of limits of
any ultrafilter is directed in the specialisation preorder when nonempty. -/
theorem directedUltrafilterLimits_of_locallyCompact_wellFiltered
    [LocallyCompactSpace X] [WellFilteredSpace X] [CoherentSpace X] :
    DirectedUltrafilterLimits X :=
  directedUltrafilterLimits_iff.mpr ⟨inferInstance,
    fun _ hc ↦ isClosed_preimage_upperPairs continuous_id hc⟩

/-- The product of two locally compact well-filtered coherent spaces is coherent. -/
theorem coherentSpace_prod_of_locallyCompact_wellFiltered
    [LocallyCompactSpace X] [WellFilteredSpace X] [CoherentSpace X]
    [LocallyCompactSpace Y] [WellFilteredSpace Y] [CoherentSpace Y] :
    CoherentSpace (X × Y) :=
  (DirectedUltrafilterLimits.prod directedUltrafilterLimits_of_locallyCompact_wellFiltered
    directedUltrafilterLimits_of_locallyCompact_wellFiltered).coherentSpace

end TopologyByExample
