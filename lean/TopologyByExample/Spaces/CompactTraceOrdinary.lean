/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactTraceGamma
public import TopologyByExample.Spaces.CompactTraceTests
public import TopologyByExample.Spaces.OrdinalPatchCriteria

/-!
# Ordinary ordinal remainders

The ordinary specialisation captures every locally compact Hausdorff
space with a dense discrete copy of the integers and remainder ω₁.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CompactTraces

open Set Topology TopologicalSpace OrdinalPatches OrdinalPatches.System

/-- All initial segments, without refining the order topology. -/
def usual : System := isolate univ isClosed_univ

theorem usual_carrier : usual.Carrier univ := carrier_isolate _

theorem usual_ordinary : usual.Ordinary :=
  usual_carrier.ordinary_iff.mpr (by simp)

theorem usual_catches : usual.Catches :=
  usual_carrier.catches_iff.mpr (by simp)

theorem OrdinalData.countably_paracompact (M : OrdinalData) (h : M.patches.Ordinary) :
    CountablyParacompactSpace M.Space :=
  ((presentation M.data).along (M.patches.homeo h)).countably_paracompact

theorem OrdinalData.normal (M : OrdinalData) (h : M.patches.Ordinary) :
    NormalSpace M.Space :=
  ((presentation M.data).along (M.patches.homeo h)).normal

variable {Y : Type} [TopologicalSpace Y]

theorem remainder [LocallyCompactSpace Y] [T2Space Y] (P : System)
    (R : Presentation P.Space Y) :
    ∃ M : OrdinalData, M.patches = P ∧ Nonempty (M.Space ≃ₜ Y) := by
  have hc (i : P.base) : IsCompact i.val := by
    obtain ⟨U, p, rfl⟩ := i
    exact P.piece_compact p
  obtain ⟨A, e, _, _⟩ := R.reconstruction P.basis hc
  exact ⟨⟨P,A⟩, rfl, ⟨e⟩⟩

theorem ordinary_remainder [LocallyCompactSpace Y] [T2Space Y] (R : Presentation OmegaOne Y) :
    ∃ M : OrdinalData, M.patches = usual ∧ Nonempty (M.Space ≃ₜ Y) :=
  remainder usual (R.along (usual.homeo usual_ordinary).symm)

theorem normal_test (M : OrdinalData) (h : M.Hitting) :
    NormalSpace M.Space ↔ M.patches.Ordinary :=
  ⟨fun hn ↦ by_contra fun ho ↦ M.not_normal h ho hn, M.normal⟩

theorem countably_paracompact_test (M : OrdinalData) (h : M.Hitting) :
    CountablyParacompactSpace M.Space ↔ M.patches.Ordinary :=
  ⟨fun hn ↦ by_contra fun ho ↦ M.not_countably_paracompact h ho hn, M.countably_paracompact⟩

end TopologyByExample.CompactTraces
