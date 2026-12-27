/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.Theorems.Banach.Selection.Tail
import TopologyByExample.Theorems.Banach.Selection.CompactNormal
import TopologyByExample.Spaces.OmegaOnePlusOne
import Mathlib.Topology.Order.T5

/-!
# TBE-OP-1836. Approximate selections without an exact selection

On the first uncountable ordinal the decreasing tail field has constant
approximate selections of every positive accuracy. A continuous
selection would be eventually constant, which the tail condition and
the lower bounds on the total mass rule out.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologyByExample.Banach.TailSelection
open scoped lp

namespace TopologyByExample.OpenProblems.Resolved.TailSelections

/-- TBE-OP-1836 fails for the target ℝ × ℓ¹(ω₁). -/
theorem op1836 : ¬ QagtPartQ2.GutevCwnBanachLscApproxSelectionsImplySelection := by
  intro h
  have : CollectionwiseNormalSpace OmegaOne :=
    collectionwiseNormalSpace_of_countablyCompact_normal
  have hc : IsCollectionwiseNormal OmegaOne := by
    intro ι F hcl hd
    obtain ⟨U, ho, hu, hp⟩ := CollectionwiseNormalSpace.disjoint_open_expansion F hcl hd
    exact ⟨U, fun i ↦ ⟨ho i, hu i⟩, hp⟩
  have hcv (i : OmegaOne) : QagtPartQ2.IsRealConvex (field i) :=
    fun _ hp _ hq _ ht hu ↦ convex_field i hp hq ht (sub_nonneg.mpr hu)
      (by rw [add_comm, sub_add_cancel])
  have ha (ε : ℝ) (hε : 0 < ε) :
      ∃ g : OmegaOne → ℝ × ℓ¹(OmegaOne, ℝ), Continuous g ∧
        ∀ i, ∃ y ∈ field i, dist (g i) y < ε := by
    obtain ⟨p, hp⟩ := exists_constant_approximation (ι := OmegaOne) hε
    exact ⟨fun _ ↦ p, continuous_const, hp⟩
  obtain ⟨g, hg, hm⟩ := h OmegaOne _ inferInstance hc inferInstance field
    (lowerHemicontinuous_iff_isOpen_inter_nonempty.mp
      (lowerHemicontinuous_field OmegaOne.isOpen_Iic))
    (fun i ↦ ⟨nonempty_field i, isClosed_field i, hcv i⟩) ha
  obtain ⟨i, hi⟩ := OmegaOnePlusOne.exists_forall_ge_apply_eq hg
  exact not_eventually_constant hm i hi

end TopologyByExample.OpenProblems.Resolved.TailSelections
