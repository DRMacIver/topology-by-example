/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.PolishSpacesCompactDim
public import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
public import TopologyByExample.OpenProblems.Solutions.TbeOp5694

/-!
# TBE-OP-5693: the oscillatory punctiform graph is not locally compact

We disprove `FrontierMined.PartialMatchOscillatoryPunctiformGraphHasLocallyCompact`. The graph is
connected, Hausdorff and punctiform (every compact connected subset is a point), and it has more
than one point. A connected Hausdorff punctiform space with more than one point is nowhere locally
compact (the library's
`PolishSpaces.connected_t2_punctiform_not_nowhereLocallyCompact_subsingleton`), so no point has a
compact neighbourhood. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5693

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5693 fails: the oscillatory punctiform graph is not locally compact. -/
theorem disproved : ¬FrontierMined.PartialMatchOscillatoryPunctiformGraphHasLocallyCompact := by
  intro hlc
  unfold FrontierMined.PartialMatchOscillatoryPunctiformGraphHasLocallyCompact at hlc
  have := TbeOp5694.proved
  unfold FrontierMined.PartialMatchOscillatoryPunctiformGraphHasPunctiform at this
  refine OscillatoryGraph.not_subsingleton
    (PolishSpaces.connected_t2_punctiform_not_nowhereLocallyCompact_subsingleton ?_)
  rintro ⟨h⟩
  obtain ⟨K, hKc, hK⟩ := exists_compact_mem_nhds (OscillatoryGraph.point 0)
  have := h K hKc
  rw [← mem_interior_iff_mem_nhds, this] at hK
  exact hK

end TopologyByExample.OpenProblems.Solutions.TbeOp5693
