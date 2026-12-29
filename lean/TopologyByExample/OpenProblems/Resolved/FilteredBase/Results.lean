/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilteredBase.FourMaps
public import TopologyByExample.OpenProblems.Resolved.FilteredBase.Preservation
public import TopologyByExample.OpenProblems.Resolved.MobiProductBounds
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Point-countable bases characterize MOBI₁ and MOBI₂

For either separation requirement, the fourth generation already
gives the entire class. The characterizations also imply preservation
under perfect maps to spaces having the same separation property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.FilteredBase

open Opit1MobiOrderedCpMauldin

/-- TBE-OP-0802. Every T₁ space with a point-countable base lies in MOBI₁. -/
theorem op0802 : Mobi1AllPointCountableBase :=
  fun _ _ _ h ↦ ⟨3, four_t1 h⟩

/-- TBE-OP-0615. The characterization with Hausdorff intermediate spaces. -/
theorem op0615 : Mobi2AllHausdorffPointCountableBase :=
  fun _ _ _ h ↦ ⟨3, four_t2 h⟩

/-- TBE-OP-2217. A uniform upper bound for the first separation class. -/
theorem op2217 : Mobi1BoundedGeneration := by
  refine ⟨3, fun X _ h ↦ ?_⟩
  obtain ⟨_, hb⟩ := of_t1 h
  exact four_t1 hb

/-- TBE-OP-1812. A uniform upper bound for the second separation class. -/
theorem op1812 : Mobi2BoundedGeneration := by
  refine ⟨3, fun X _ h ↦ ?_⟩
  obtain ⟨_, hb⟩ := of_t2 h
  exact four_t2 hb

/-- TBE-OP-2219. The Hausdorff part of MOBI₁ is MOBI₂. -/
theorem op2219 : Mobi1HausdorffInMobi2 :=
  fun X _ hX h ↦ op0615 X hX (of_t1 h).2

/-- TBE-OP-0803. Perfect maps preserve the first class for T₁ targets. -/
theorem op0803 : Mobi1InvariantUnderPerfectMaps := by
  intro X Y _ _ hx hy f hf _
  obtain ⟨_, hb⟩ := of_t1 hx
  exact op0802 Y hy (ProfilePerfectBase.perfect hf hb)

/-- TBE-OP-0616. Perfect maps preserve the second class for Hausdorff targets. -/
theorem op0616 : Mobi2InvariantUnderPerfectMaps := by
  intro X Y _ _ hx hy f hf
  obtain ⟨_, hb⟩ := of_t2 hx
  exact op0615 Y hy (ProfilePerfectBase.perfect hf hb)

/-- By the existing equivalence for TBE-OP-2218, countable products preserve MOBI₁. -/
theorem countable_products_t1 : Mobi1CountablyProductive :=
  MobiProductBounds.t1_iff.mpr op2217

/-- By the existing equivalence for TBE-OP-1813, countable products preserve MOBI₂. -/
theorem countable_products_t2 : Mobi2CountablyProductive :=
  MobiProductBounds.hausdorff_iff.mpr op1812

assert_standard_axioms countable_products_t1
assert_standard_axioms countable_products_t2
assert_standard_axioms op0802
assert_standard_axioms op0615
assert_standard_axioms op2217
assert_standard_axioms op1812
assert_standard_axioms op2219
assert_standard_axioms op0803
assert_standard_axioms op0616

end TopologyByExample.OpenProblems.Resolved.FilteredBase
