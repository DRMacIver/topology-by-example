/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IntervalTracks
public import TopologyByExample.Spaces.LinkedTracksSequences

/-!
# Convergent sets on linked interval tracks

Apply the convergence lemmas for linked tracks over anticompact branches.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.IntervalTracks

open Space

/-- No infinite set converges to a vertex. -/
theorem finite_at_vertex {t : Track} {b : Branch} {A : Set Space}
    (h : Alpha.Converges (vertex t b) A) : A.Finite := by
  have : AnticompactSpace Branch := SingleUltrafilter.anticompactSpace_hyperfilter
  exact LinkedTracks.finite_at_vertex family h

/-- At a root or a link one can use the least neighbourhood. -/
theorem alphaOne : Alpha.Space .one Space := by
  have : AnticompactSpace Branch := SingleUltrafilter.anticompactSpace_hyperfilter
  exact LinkedTracks.alphaOne family

end TopologyByExample.IntervalTracks
