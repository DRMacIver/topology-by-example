/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionDomain
import TopologyByExample.Theorems.CpClopenCountability

/-!
# Isolated successors and Gδ points

Every dense subset of the ordinal contains all its successors.
In the uncountable case this rules out Gδ points of the pointwise
function space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open Cardinal Order

variable {α : Ordinal.{0}}

/-- Every successor of an index is isolated in the compactified ordinal. -/
theorem isolated (i : Index α) : IsClopen ({↑(succ i)} : Set (Domain α)) := by
  simpa only [Ioc_succ_right (lt_succ i), Ioc_self, insert_empty_eq, image_singleton]
    using clopen_interval i (succ i)

theorem domain_not_separable (h : 0 < α) : ¬ SeparableSpace (Domain α) := by
  intro hs
  obtain ⟨D, hc, hd⟩ := exists_countable_dense (Domain α)
  let p (i : Index α) : Domain α := ↑(succ i)
  have hp : Function.Injective p := OnePoint.coe_injective.comp succ_injective
  have hm (i : Index α) : p i ∈ D := by
    obtain ⟨x, hx, he⟩ := hd.exists_mem_open (isolated i).isOpen (singleton_nonempty _)
    exact (show x = p i from he) ▸ hx
  have := uncountable_index h
  exact not_countable_univ ((hc.preimage hp).mono fun i _ ↦ hm i)

theorem not_gdelta (G : Type) [TopologicalSpace G] [Nontrivial G] (h : 0 < α)
    (f : Space α G) : ¬ IsGδ ({f} : Set (Space α G)) := by
  have := domain_zero α
  exact fun hg ↦ domain_not_separable h
    (PointwiseFunctionSpace.separable_of_gdelta_of_zeroDimensional hg)

end TopologyByExample.OrdinalFunction
