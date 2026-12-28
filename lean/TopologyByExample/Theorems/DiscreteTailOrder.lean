/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DiscreteTailExtension
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Theorems.BasisMultiplicityFinite
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.FiniteHomotopyExamples
import TopologyByExample.Operators.LeafBundle001

/-!
# Directed suprema and discrete layers

A directed set of roots tests monotone convergence in a discrete tail
extension. The upper natural numbers have a point-finite base and
provide a directed set without a supremum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample

theorem DiscreteTailExtension.dSpace_base {X : Type*} [TopologicalSpace X] :
    DSpace (DiscreteTailExtension X) → DSpace X :=
  fun _ ↦ dSpace_of_retract DiscreteTailExtension.root DiscreteTailExtension.proj
    DiscreteTailExtension.embedding.continuous DiscreteTailExtension.continuous_proj
    DiscreteTailExtension.leftInverse

theorem NatUpperSpace.pointFiniteBase : HasPointFiniteBase NatUpperSpace := by
  apply HasPointFiniteBase.of_finite_closure
  intro x
  refine ((finite_Iic x.val).image NatUpperSpace.mk).subset fun y hy ↦ ?_
  exact ⟨y.val, NatUpperSpace.specLE_iff.mp hy, rfl⟩

namespace FiniteCircleEarring

open Space

theorem tHalf : THalfSpace Space := by
  rintro (_ | n | n | n)
  · refine Or.inr (isOpen_compl_iff.mp ?_)
    exact ⟨fun _ _ ↦ by simp, fun _ ↦ by simp⟩
  · refine Or.inr (isOpen_compl_iff.mp ?_)
    exact ⟨fun _ _ ↦ by simp, fun _ ↦ by simp⟩
  · refine Or.inl ⟨fun m h ↦ ?_, ?_⟩ <;> simp_all
  · refine Or.inl ⟨fun m h ↦ ?_, ?_⟩ <;> simp_all

end FiniteCircleEarring

end TopologyByExample
