/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.Spaces.OmegaOnePlusOne

/-!
# Homogeneous products with the first uncountable ordinal and its endpoint

As noted in issue 46, the two models of the closed ordinal interval are
homeomorphic. This preserves the possible second factors, even though the
first factors have different Lean universes.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.OmegaOneHomogeneousFactor

private theorem transfer {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (h : IsHomogeneousSpace X) : IsHomogeneousSpace Y := by
  intro y z
  obtain ⟨f, hf⟩ := h (e.symm y) (e.symm z)
  exact ⟨e.symm.trans (f.trans e), by simp [hf]⟩

/-- TBE-OP-1368 and TBE-OP-0408 have the same possible compact Hausdorff factors. -/
theorem iff_interval :
    RecentProgress3Part1.OmegaOnePlusOneFactorOfHomogeneousCompact ↔
      QagtPartQ1.ArhangelskiiOmegaOnePlusOneHomogeneousProduct := by
  let e := OmegaOnePlusOne.homeomorphIic
  constructor
  · rintro ⟨Y, t, hY, hc, ht, hh⟩
    exact ⟨Y, t, hY, hc, ht, transfer (e.prodCongr (Homeomorph.refl Y)) hh⟩
  · rintro ⟨Y, t, hY, hc, ht, hh⟩
    exact ⟨Y, t, hY, hc, ht, transfer (e.symm.prodCongr (Homeomorph.refl Y)) hh⟩

end TopologyByExample.OpenProblems.Resolved.OmegaOneHomogeneousFactor
