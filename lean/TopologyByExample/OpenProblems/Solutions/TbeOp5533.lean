/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

/-!
# TBE-OP-5533: the homeomorphism group of the countable power of discrete ℝ is not abelian

The space `ℕ → D`, with `D` the reals carrying the discrete topology, does not have an abelian
homeomorphism group. Let `φ` be the transposition of two points `p ≠ q` of `D`, a homeomorphism
since `D` is discrete. Swapping the coordinates `0` and `1` does not commute with applying `φ`
in coordinate `0` only: applied to the constant sequence `p` in the two orders, they give
sequences differing at coordinate `1`. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5533

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

/-- TBE-OP-5533 fails: the homeomorphism group of `ℕ → WithDiscreteTopology ℝ` is not
abelian. -/
theorem disproved : ¬ FrontierMined.PartialMatchBaireMetricCHasAbelianHomeomorphismGroup := by
  classical
  let e := (WithTopology.equiv ℝ ⊥).symm
  let φ : WithDiscreteTopology ℝ ≃ₜ WithDiscreteTopology ℝ :=
    { toEquiv := Equiv.swap (e 0) (e 1)
      continuous_toFun := continuous_of_discreteTopology
      continuous_invFun := continuous_of_discreteTopology }
  exact not_abelianHomeomorphismGroup_pi (ι := ℕ) (i := 0) (j := 1) (y₀ := e 0) (by decide) φ
    (by simp [φ])

end TopologyByExample.OpenProblems.Solutions.TbeOp5533
