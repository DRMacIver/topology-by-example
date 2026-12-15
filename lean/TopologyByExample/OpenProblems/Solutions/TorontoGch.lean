/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Theorems.TorontoTraces

/-!
# The negative side of three Toronto space questions under GCH

Under GCH, the traces of the neighbourhoods of a nonisolated point on the isolated points
force any two nonisolated points of a Toronto space to have intersecting neighbourhoods.
In a Hausdorff space this yields discreteness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TorontoGch

open Opit1SetTheoretic

/-- Under GCH there are no nondiscrete Hausdorff Toronto spaces, of any size. -/
theorem op0359 (h : Cardinals.GCH.{0}) : ¬ StepransAnyNonDiscreteHausdorffTorontoSpace := by
  rintro ⟨X, t, h₂, hn, he⟩
  let : TorontoSpace X := ⟨fun s ⟨e⟩ ↦
    (he s (Cardinal.mk_congr e.symm)).map Homeomorph.symm⟩
  exact hn (TorontoTraces.discrete h)

/-- The particular case of Hausdorff Toronto spaces of size ℵ₁. -/
theorem op0035 (h : Cardinals.GCH.{0}) : ¬ StepransTorontoSpaceAlephOne := by
  rintro ⟨X, t, h₂, hn, hk, he⟩
  exact op0359 h ⟨X, t, h₂, hn, fun s e ↦ he s (e.trans hk)⟩

/-- The regular T₁ version also fails under GCH. -/
theorem op1260 (h : Cardinals.GCH.{0}) : ¬ StepransRegularTorontoSpaceAlephOne := by
  rintro ⟨X, t, hr, ht, hn, hk, he⟩
  exact op0035 h ⟨X, t, inferInstance, hn, hk, he⟩

end TopologyByExample.OpenProblems.Solutions.TorontoGch
