/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.SubOstaszewski.Space

/-!
# Catalogue statements decided by sub-Ostaszewski spaces

A sub-Ostaszewski space gives the compact S-space asked for in TBE-OP-4997. If it is countably
compact, then it is an example for TBE-OP-4864.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.SubOstaszewski

open FrontierMined

/-- TBE-OP-4997 holds if there is a sub-Ostaszewski space. -/
theorem op4997_of_exists (h : ExistsSubOstaszewskiSpace) :
    CompactHausdorffRowMUA2x001NotPerfectlyNormalAndHereditarilySeparable :=
  have ⟨X, t, hc, h2, hs, hn⟩ := h.exists_compact
  ⟨X, t, hc, hs, hn, h2⟩

/-- TBE-OP-4864 holds if there is a countably compact sub-Ostaszewski space. -/
theorem op4864_of_exists (h : ExistsCountablyCompactSubOstaszewskiSpace) :
    OtherPropsFrontier10T6AndNotCompactAndCountCompact :=
  have ⟨X, t, _, hX, _⟩ := h
  ⟨X, t, hX.perfectlyNormalSpace, hX.not_compactSpace, inferInstance⟩

end TopologyByExample.OpenProblems.SubOstaszewski
