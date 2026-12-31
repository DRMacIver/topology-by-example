/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SourceVariants
import TopologyByExample.OpenProblems.Resolved.DisjointLimits

/-!
# Two consequences of CH for the source variants

The manifold question includes the strict inequality between the first uncountable cardinal
and the continuum. For the product question, a constant family already rules out every smaller
test cardinal at once, by the sharp threshold for powers under CH.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.VariantsCH

open SourceVariants

/-- CH contradicts the cardinal requirement of TBE-OP-11745. -/
public theorem manifold (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ ConsistentNotChManifoldWeightLtCDevelopableOrOmegaOne :=
  fun hp ↦ hp.1.ne h.symm

/-- Under CH the constant family of length `2 ^ 𝔠` from TBE-OP-3696 refutes TBE-OP-11746. -/
public theorem products (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ VaughanReduceTwoPowCInFamilyProductCountableCompactness := by
  rintro ⟨κ, hκ, ht⟩
  obtain ⟨X, t, hX, hp⟩ := DisjointLimits.op3696_of_ch h
  let I := ((2 : Cardinal.{0}) ^ 𝔠).out
  have hc : CountablyCompactSpace (I → X) :=
    ht I (fun _ ↦ X) (fun _ ↦ hX) fun J hJ ↦ (hp J).mpr (hJ.trans_lt hκ)
  exact ((hp I).mp hc).ne (mk_out _)

end TopologyByExample.OpenProblems.Resolved.VariantsCH
