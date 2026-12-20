/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.Theorems.Katowice

/-!
# The homogeneous product problem for βℕ

The two models of βℕ give homeomorphic products with any fixed second factor.
Conjugating the witnessing homeomorphisms transfers homogeneity in either direction.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.BetaNatHomogeneousFactor

private theorem transfer {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (h : IsHomogeneousSpace X) : IsHomogeneousSpace Y := by
  intro y z
  obtain ⟨f, hf⟩ := h (e.symm y) (e.symm z)
  exact ⟨e.symm.trans (f.trans e), by simp [hf]⟩

/-- TBE-OP-0413 and TBE-OP-0282 ask for the same compact Hausdorff factor. -/
theorem iff_stoneCech :
    RecentProgress3Part1.BetaNatFactorOfHomogeneousCompact ↔
      QagtPartQ1.ArhangelskiiBetaNatHomogeneousProduct := by
  let e := PaperOmegaStar.ultrafilterStoneCech ℕ
  constructor
  · rintro ⟨Y, t, hY, hc, ht, hh⟩
    exact ⟨Y, t, hY, hc, ht, transfer (e.prodCongr (Homeomorph.refl Y)) hh⟩
  · rintro ⟨Y, t, hY, hc, ht, hh⟩
    exact ⟨Y, t, hY, hc, ht, transfer (e.symm.prodCongr (Homeomorph.refl Y)) hh⟩

end TopologyByExample.OpenProblems.Resolved.BetaNatHomogeneousFactor
