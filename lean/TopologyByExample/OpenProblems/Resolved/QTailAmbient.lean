/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.Theorems.Consolidated.TbeOp0051
import TopologyByExample.Theorems.Consolidated.GeneralLayer030
import TopologyByExample.Theorems.HomeomorphInvariance

/-!
# A countably compact subgroup with a bad square

Place the group from the project's formalisation of Tomita's theorem inside
its compact completion, using the embedding proved for TBE-OP-0898.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Resolved.QTail

/-- The starting pair for the eventual-constant construction. -/
public theorem ambient :
    ∃ (K : Type) (_ : Group K) (_ : TopologicalSpace K) (S : Subgroup K),
      IsTopologicalGroup K ∧ T2Space K ∧ CompactSpace K ∧ CountablyCompactSpace S ∧
        ¬ CountablyCompactSpace (S × S) := by
  obtain ⟨G, _, _, _, _, hcc, hsq⟩ :=
    Tomita.exists_countablyCompact_group_not_countablyCompact_sq
  have : T2Space (Multiplicative G) := inferInstanceAs (T2Space G)
  have : CountablyCompactSpace (Multiplicative G) := hcc
  obtain ⟨K, _, _, ht, hc, h₂, i, hi, _⟩ :=
    Solutions.TbeOp0898.exists_compact_completion (Multiplicative G)
  let e : Multiplicative G ≃ₜ i.range := hi.toHomeomorph
  refine ⟨K, _, _, i.range, ht, h₂, hc, (Homeomorph.countablyCompactSpace_iff e).mp hcc, ?_⟩
  exact fun h ↦ hsq ((Homeomorph.countablyCompactSpace_iff (e.prodCongr e)).mpr h)

end TopologyByExample.OpenProblems.Resolved.QTail
