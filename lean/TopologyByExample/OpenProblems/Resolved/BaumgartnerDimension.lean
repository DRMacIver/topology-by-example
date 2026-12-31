/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
import all TopologyByExample.OpenProblems.Resolved.EuclideanDensityPremises

/-!
# Baumgartner's axiom in different finite dimensions under CH

In each positive dimension the whole space and the complement of one point
are both ℵ₁-dense under CH. Surjectivity prevents an ambient homeomorphism
from mapping the former to the latter, so the transfer has false premise.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.BaumgartnerDimension

/-- TBE-OP-2969. CH refutes the source axiom in every dimension in question. -/
theorem op2969 (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    Opit1SetTheoretic.WatsonBaEuclideanDimensionTransfer := by
  intro m n hm _ hb
  have : NeZero m := ⟨by omega⟩
  exact (EuclideanDensityPremises.noBA h (Fin m → ℝ) 0 hb).elim

end TopologyByExample.OpenProblems.Resolved.BaumgartnerDimension
