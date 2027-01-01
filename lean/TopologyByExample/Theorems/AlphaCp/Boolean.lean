/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCp.Transfer
public import TopologyByExample.Theorems.AlphaPerturbations
import TopologyByExample.Theorems.CpBoolMetrizable
import TopologyByExample.Theorems.CpTransfers
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.CompleteProperties
import all TopologyByExample.Theorems.AlphaReflection

/-!
# Boolean-valued functions and ultrametrizable targets

For any domain, all nontrivial ultrametrizable targets have the same
α-profile. The upper two properties coincide and so do the lower
three. For the first coincidence use the group structure on two
points, even when the actual target admits no such structure.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.PointwiseFunctionSpace

open Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Each α-property of a pointwise function space with nontrivial T₁
target passes to the space of Boolean-valued functions. -/
theorem alpha_bool [T1Space Y] [Nontrivial Y] {k : Kind}
    [Space k (PointwiseFunctionSpace X Y)] : Space k (PointwiseFunctionSpace X Bool) := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  let j : C(Bool, Y) := ⟨fun i ↦ if i then a else b, continuous_of_discreteTopology⟩
  have hi : Injective j := by
    intro i k h
    cases i <;> cases k
    · rfl
    · exact (hab h.symm).elim
    · exact (hab h).elim
    · rfl
  exact of_embedding (isClosedEmbedding_postcomp j
    (.of_continuous_injective_isClosedMap j.continuous hi
      (fun s _ ↦ ((Set.toFinite s).image _).isClosed))).isEmbedding

/-- The first gap in any pointwise function space is invisible to
Boolean-valued functions. -/
theorem one_bool_of_half [T1Space Y] [Nontrivial Y]
    [Space .half (PointwiseFunctionSpace X Y)] :
    Space .one (PointwiseFunctionSpace X Bool) := by
  have : AdmitsTopologicalGroupStructure (PointwiseFunctionSpace X Bool) :=
    admitsGroup PolishSpaces.bool_admitsTopologicalGroupStructure
  exact one_of_group (alpha_bool (Y := Y))

/-- For any nontrivial ultrametrizable target, the entire profile
depends just on the Boolean-valued functions. -/
theorem alpha_ultra [Nontrivial Y] (hy : UltrametrizableSpace Y) (k : Kind) :
    Space k (PointwiseFunctionSpace X Y) ↔ Space k (PointwiseFunctionSpace X Bool) := by
  have : T1Space Y := by
    obtain ⟨m, he, -⟩ := hy.out
    cases he
    let := m
    infer_instance
  refine ⟨fun _ ↦ alpha_bool (Y := Y), fun h ↦ ?_⟩
  have : Space .four (PointwiseFunctionSpace X Bool) := h.weaken (by cases k <;> decide)
  cases k
  · exact one_to_ultra hy h
  · exact one_half (one_to_ultra hy (one_bool_of_half (Y := Bool)))
  · exact two_to_ultra (Y := Bool) hy
  · exact two_three (two_to_ultra (Y := Bool) hy)
  · exact three_four (two_three (two_to_ultra (Y := Bool) hy))

/-- In the Boolean-valued space there is no gap among the lower three
properties. -/
theorem two_bool_of_four [Space .four (PointwiseFunctionSpace X Bool)] :
    Space .two (PointwiseFunctionSpace X Bool) :=
  two_to_ultra (Y := Bool) ultrametrizable_of_discrete

end TopologyByExample.PointwiseFunctionSpace
