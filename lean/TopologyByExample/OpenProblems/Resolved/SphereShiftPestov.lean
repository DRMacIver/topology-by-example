/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.OpenProblems.Resolved.Opit2Ch38To55Part02
import TopologyByExample.Theorems.UrysohnSphere.Shift

/-!
# Pestov's Question 10 on one-parameter subgroups of the isometry group

Use the model and uniform isometry group of Lucas Wiman's solution to Pestov's
Question 11. Every uniform neighbourhood of the identity contains an isometry
without a square root. The value at time one of any one-parameter subgroup
has a square root given by its value at time one half.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.SphereShiftPestov

open TbeOp3576

/-- Every uniform neighbourhood of the identity contains an isometry outside every
one-parameter subgroup. This disproves Pestov's Question 10. -/
theorem disproved : ¬ Opit2Ch38To55.PestovUrysohnSphereIsometryOneParameterCover := by
  intro H
  obtain ⟨V, hV, h₁, he⟩ := H UU isUrysohnSphere_UU IsoG isoE inferInstance (fun _ ↦ rfl)
    (fun _ _ _ ↦ rfl) isOpen_iff_isoG
  obtain ⟨ε, hε, hball⟩ := (isOpen_iff_isoG V).mp hV 1 h₁
  have h : Urysohn.Sphere UU := isUrysohnSphere_UU
  obtain ⟨σ, hv, hn⟩ := h.not_all_squares isoE (fun _ _ _ ↦ rfl) hε hball
  obtain ⟨γ, -, hγ, hσ⟩ := he σ hv
  exact hn ⟨γ (1 / 2), by rw [← hγ, add_halves, hσ]⟩

end TopologyByExample.OpenProblems.Solutions.SphereShiftPestov
