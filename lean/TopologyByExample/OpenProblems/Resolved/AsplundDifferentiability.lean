/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.Theorems.Banach.Asplund.SmoothBump

/-!
# Differentiable bumps in TBE-OP-0796

The error bound in the question agrees with the Fréchet derivative
criterion. The implication from the existence of a bump to the Asplund
property holds without separability. Thus the question is equivalent
to the converse alone.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologyByExample.Banach
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.OpenProblems.Resolved.DifferentiableBumps

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The error estimate in TBE-OP-0796 gives precisely a differentiable bump. -/
theorem hasFrechetBump_iff : HasFrechetBump E ↔ HasDifferentiableBump E := by
  constructor
  · rintro ⟨f, h0, hR, hf⟩
    refine ⟨f, fun x ↦ ?_, h0, hR⟩
    obtain ⟨L, hL⟩ := hf x
    have hd : HasFDerivAt f L x := hasFDerivAt_iff_error_bound.mpr (by
      simpa only [Real.norm_eq_abs] using hL)
    exact hd.differentiableAt
  · rintro ⟨f, hf, h0, hR⟩
    refine ⟨f, h0, hR, fun x ↦ ⟨fderiv ℝ f x, ?_⟩⟩
    simpa only [Real.norm_eq_abs] using hasFDerivAt_iff_error_bound.mp (hf x).hasFDerivAt

/-- The backward direction of TBE-OP-0796 for every real Banach space. -/
theorem op0796_backward [CompleteSpace E] (h : HasFrechetBump E) : IsAsplundSpace E :=
  (hasFrechetBump_iff.mp h).isAsplund

/-- TBE-OP-0796 is equivalent to asking for the existence of bumps on Asplund spaces. -/
theorem op0796_iff_forward : AsplundIffFrechetBumpFunction ↔
    ∀ (V : Type) [NormedAddCommGroup V] [NormedSpace ℝ V],
      CompleteSpace V → IsAsplundSpace V → HasFrechetBump V :=
  ⟨fun h V _ _ hc ↦ (h V hc).mp, fun h V _ _ hc ↦ ⟨h V hc, op0796_backward⟩⟩

/-- Both conditions of TBE-OP-0796 hold in spaces with smooth bump families. -/
theorem op0796_of_hasContDiffBump [CompleteSpace E] [HasContDiffBump E] :
    IsAsplundSpace E ∧ HasFrechetBump E :=
  let h := hasFrechetBump_iff.mpr (hasDifferentiableBump_of_hasContDiffBump E)
  ⟨op0796_backward h, h⟩

/-- In particular, both conditions of TBE-OP-0796 hold in every real Hilbert space. -/
theorem op0796_of_hilbert (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    [CompleteSpace H] : IsAsplundSpace H ∧ HasFrechetBump H :=
  op0796_of_hasContDiffBump

end TopologyByExample.OpenProblems.Resolved.DifferentiableBumps
