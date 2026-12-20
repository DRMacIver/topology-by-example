/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
import all TopologyByExample.Theorems.HighLeverageImplications

/-!
# Perfect fundamental groups from vanishing first homology

Pass to the path component of each basepoint and use the degree-one
Hurewicz isomorphism there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

/-- Every fundamental group of a space with trivial first homology is perfect. -/
theorem mem_commutator_of_trivialFirstHomology {X : Type*} [TopologicalSpace X]
    [TrivialFirstHomologySpace X] (x : X) (g : FundamentalGroup X x) :
    g ∈ commutator (FundamentalGroup X x) := by
  have : Subsingleton (SingularHomology ℤ X 1) := TrivialFirstHomologySpace.out
  have : Subsingleton (SingularHomology ℤ (pathComponent x) 1) :=
    (HighLeverage.singularH1Incl_injective x).subsingleton
  have : Subsingleton (Multiplicative (SingularHomology ℤ (pathComponent x) 1)) :=
    Equiv.subsingleton Multiplicative.toAdd
  rw [← Group.Abelianization.ker_of, MonoidHom.mem_ker]
  exact (HighLeverage.hurewiczH1At x).injective.subsingleton.elim _ _

end TopologyByExample
