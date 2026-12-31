/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AnnularExtension.Parametric.Conjugate
import TopologyByExample.Theorems.AnnularExtension.Conjugate
import Mathlib.Tactic.Linarith

/-!
# Uniform contractions for a compact family of annuli

Use one pair of radial maps throughout the family. The conjugated map
and hence the composite contraction have continuous evaluations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Metric Function

namespace TopologyByExample.FixedPointIndex.CollarFill.Family

variable {T : Type*} [TopologicalSpace T] [T2Space T] [CompactSpace T]
    {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [ProperSpace V]
    {h : T → OpenPartialHomeomorph V V}

/-- A continuously varying choice of the homeomorphisms nesting the annuli. -/
theorem contractions (hh : Family h) :
    ∃ k : T → V ≃ₜ V, (∀ t, Shrink (h t) (k t)) ∧
      Continuous fun p : T × V ↦ k p.1 p.2 := by
  let A : Set V := band 2 (49 / 5)
  have hs (t : T) : A ⊆ (h t).source := narrow_sub.trans (hh.broad_sub t)
  have hf (x : V) (hx : x ∉ A) : shell x = x := by
    apply shell_fixed
    by_cases hl : ‖x‖ ≤ 2
    · exact Or.inl hl
    · exact Or.inr (le_of_not_ge fun hu ↦ hx ⟨(not_le.mp hl).le, hu⟩)
  choose g hg hi using fun t ↦ exists_conjugate (compact_band _ _) (hs t) hf
  refine ⟨fun t ↦ (g t).trans core, fun t ↦ ⟨?_, ?_⟩,
    core.continuous.comp (hh.continuous_conjugate hg hi)⟩
  · intro y hy
    change ‖core (g t y)‖ ≤ _
    rcases le_total (19 / 10) ‖y‖ with hl | hl
    · exact contract_outer (hh.small t) hl hy (hg t)
    have hn : y ∉ h t '' A := by
      rintro ⟨x, hx, rfl⟩
      have hb := broad_bounds (narrow_sub hx)
      linarith [((hh.small t).bounds hb.1 hb.2).1, hx.1]
    rw [hi t y hn, core_norm (by linarith)]
    linarith [norm_nonneg y]
  · intro x hx hx'
    change core (g t (h t x)) = _
    rw [hg _ _ ((hh.small t).mem (by linarith) (by linarith)), shell_smul hx (by linarith)]

end TopologyByExample.FixedPointIndex.CollarFill.Family
