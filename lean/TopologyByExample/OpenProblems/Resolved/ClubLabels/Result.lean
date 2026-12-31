/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ClubLabels.Profiles
public import TopologyByExample.OpenProblems.Resolved.ClubLabels.Read
public import TopologyByExample.OpenProblems.Resolved.ClubLabels.Model

/-!
# Small completely normal compacta without convergent sequences

Apply the club traces in the Cohen extension to the labelled resolutions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.ClubLabels

/-- The small zero-dimensional resolution. -/
public theorem op5858 (h : Hypothesis) :
    CompactProfiles.CompactProfile0011000000000000010010000000 := by
  obtain ⟨G, -⟩ := LabelledEfimov.scheme_of_clubs (traces h.2)
  exact LabelledEfimov.op5858 G h.1

/-- The disconnected example of positive dimension. -/
public theorem op5856 (h : Hypothesis) :
    CompactProfiles.CompactProfile0011000000000000010000000000 := by
  obtain ⟨G, -⟩ := LabelledEfimov.scheme_of_clubs (traces h.2)
  exact LabelledEfimov.op5856 G h.1

end TopologyByExample.OpenProblems.Resolved.ClubLabels
