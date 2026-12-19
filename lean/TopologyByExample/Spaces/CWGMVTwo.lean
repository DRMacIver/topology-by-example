/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWGDegreeTwo
public import TopologyByExample.Spaces.CWGMV
public import TopologyByExample.Spaces.CWGTwoFrames

/-!
# Integral homology of the octonion automorphism group in low degrees

The transition map between the two trivializations projects to a map
of absolute degree two. Its image gives precisely the relation on the
degree-five generator carried by the southern piece.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWGTwo

open CWGBundle

private def fibreSphere : five.H ≃ₜ EuclSphere 3 :=
  KHomeo.trans (sphereHomeo finrank_V3)

theorem fourth_stabilizer : Subsingleton (SingularHomology ℤ H 4) :=
  CWGMV.fourth_zero five finrank_V5 fibreSphere

theorem fifth_stabilizer :
    Function.Bijective (singularHomologyMap ℤ (CWGMV.project five) 5) :=
  CWGMV.project_bijective five finrank_V5 fibreSphere

/-- The integral fifth homology of G₂ contains a class of order two. -/
theorem fifth_order_two : ∃ x : SingularHomology ℤ G 5, x ≠ 0 ∧ (2 : ℕ) • x = 0 :=
  letI : MulAction six.H S5 := (show MulAction H S5 from inferInstance)
  letI : ContinuousSMul six.H S5 := (show ContinuousSMul H S5 from inferInstance)
  CWGMV.order_two six five finrank_V6 finrank_V5 fibreSphere transition_degree

theorem fifth_torsion : ¬TorsionFreeHomologySpace G := by
  obtain ⟨x, hx, hx2⟩ := fifth_order_two
  exact fun ht ↦ hx (ht.out 5 x 2 (by decide) hx2)

end TopologyByExample.CWGTwo
