/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.OpenProblems.RecentProgress2

/-!
# Perfect ordered spaces and Dowker fields

Two formulations of the Bennett–Lutzer embedding problem agree, as do two
formulations of Shakhmatov's question on Dowker topological fields.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.OrderedSpacesAndDowkerFields

/-- Both formulations ask for the same perfect ordered space and embedding. -/
theorem bennettLutzer :
    Opit1MobiOrderedCpMauldin.BennettLutzerPerfectGoDenseInPerfectLots ↔
      GeneralAndOrdered.BennettLutzerPerfectGOInPerfectLOTS := by
  constructor
  · intro h X t hX hp
    obtain ⟨L, u, f, hl, hpl, hf⟩ := h X hX hp
    exact ⟨L, u, hl, hpl, f, hf⟩
  · intro h X t hX hp
    obtain ⟨L, u, hl, hpl, f, hf⟩ := h X hX hp
    exact ⟨L, u, f, hl, hpl, hf⟩

/-- Inversion is continuous on the nonzero set iff its restriction is continuous. -/
theorem shakhmatov :
    EncyclopediaAndHandbook.TopologicalFieldDowkerSpace ↔
      RecentProgress2.ShakhmatovDowkerTopologicalField := by
  constructor
  · rintro ⟨K, i, t, ⟨⟨ha, hn, hm⟩, hi⟩, hh, hd⟩
    exact ⟨K, i, t, ⟨hh, ha, hn, hm, continuousOn_iff_continuous_domRestrict.mpr hi⟩, hd⟩
  · rintro ⟨K, i, t, ⟨hh, ha, hn, hm, hi⟩, hd⟩
    exact ⟨K, i, t, ⟨⟨ha, hn, hm⟩, hi.domRestrict⟩, hh, hd⟩

end TopologyByExample.OpenProblems.Resolved.OrderedSpacesAndDowkerFields
