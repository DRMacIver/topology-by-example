/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.Resolved.ConstantOnSequences
import TopologyByExample.Theorems.CompleteProperties

/-!
# Open images of powers of the line and discreteness

There is a nondiscrete Tychonoff space `X` for which `C_p(X)` is an open continuous image of a
power of the real line: the points of `X` are the injective sequences in a set larger than the
continuum, which are isolated, and one further point whose basic neighbourhoods contain
the sequences on which a given real function is constant. So six questions of Tkachuk have
negative answers, in ZFC. For the questions about dense subspaces of `C_p(X)` we take the whole
space.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.OpenImages

open TkachukCpOpenProblems ConstantOnSequences

private theorem isCechComplete_real : IsCechComplete ℝ :=
  have : CechCompleteSpace ℝ := .of_weaklyLocallyCompact
  ⟨inferInstance, CechCompleteSpace.isGδ_range isDenseEmbedding_stoneCechUnit⟩

/-- **TBE-OP-1891**, negative answer. -/
theorem op1891 : ¬ CpOpenImageOfRealPowerImpliesDiscrete := fun h ↦
  not_discreteTopology (h Space Coord inferInstance
    ⟨toCp, continuous_toCp, isOpenMap_toCp, surjective_toCp⟩)

/-- **TBE-OP-2304**, negative answer. -/
theorem op2304 : ¬ CpOpenImageOfCompleteMetricProductImpliesDiscrete := fun h ↦
  not_discreteTopology (h Space Coord (fun _ ↦ ℝ) inferInstance (fun _ ↦ inferInstance)
    ⟨toCp, continuous_toCp, isOpenMap_toCp, surjective_toCp⟩)

/-- **TBE-OP-2305**, negative answer. -/
theorem op2305 : ¬ CpOpenImageOfPolishProductImpliesDiscrete := fun h ↦
  not_discreteTopology (h Space Coord (fun _ ↦ ℝ) inferInstance (fun _ ↦ inferInstance)
    ⟨toCp, continuous_toCp, isOpenMap_toCp, surjective_toCp⟩)

/-- **TBE-OP-2759**, negative answer. -/
theorem op2759 : ¬ CpOpenImageOfCechCompleteProductImpliesDiscrete := fun h ↦
  not_discreteTopology (h Space Coord (fun _ ↦ ℝ) inferInstance (fun _ ↦ isCechComplete_real)
    ⟨toCp, continuous_toCp, isOpenMap_toCp, surjective_toCp⟩)

/-- The map onto the whole function space, as a dense subspace of itself. -/
private theorem exists_onto_univ : ∃ f : (Coord → ℝ) → (univ : Set (CpSpace Space)),
    Continuous f ∧ IsOpenMap f ∧ Function.Surjective f :=
  ⟨fun p ↦ ⟨toCp p, mem_univ _⟩, continuous_toCp.subtype_mk _,
    (Homeomorph.Set.univ _).symm.isOpenMap.comp isOpenMap_toCp,
    (Homeomorph.Set.univ _).symm.surjective.comp surjective_toCp⟩

/-- **TBE-OP-2764**, negative answer. -/
theorem op2764 : ¬ DenseCpOpenImageOfRealPowerImpliesDiscrete := fun h ↦
  not_discreteTopology (h Space Coord univ inferInstance dense_univ exists_onto_univ)

/-- **TBE-OP-3210**, negative answer. -/
theorem op3210 : ¬ DenseCpOpenImageOfPolishProductImpliesDiscrete := fun h ↦
  not_discreteTopology (h Space Coord (fun _ ↦ ℝ) univ inferInstance dense_univ
    (fun _ ↦ inferInstance) exists_onto_univ)

end TopologyByExample.OpenProblems.Resolved.OpenImages

end
