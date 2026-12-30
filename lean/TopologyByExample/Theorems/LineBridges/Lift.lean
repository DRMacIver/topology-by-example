/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Turn
public import Mathlib.Topology.Order.IntermediateValue

/-!
# Local monotonicity of an injective path

Every parameter has a closed interval neighbourhood mapping into
one chart. The coordinate expression is a continuous injection
and is therefore either strictly increasing or strictly decreasing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Pattern

open scoped unitInterval

variable {J : Type} (P : Pattern J) {p : I → P.Space}

/-- Read the path in a chart centred at its current value. The coordinate
vanishes at this parameter and is strictly monotone on a neighbourhood. -/
theorem local_lift (hp : Continuous p) (hi : Injective p) (t : I) :
    ∃ V ∈ 𝓝 t, ∃ f : I → ℝ, f t = 0 ∧ ContinuousOn f V ∧
      (∀ u ∈ V, p u = P.turn (p t) (f u)) ∧ (StrictMonoOn f V ∨ StrictAntiOn f V) := by
  obtain ⟨S, h0, he⟩ := P.open_turn (p t)
  let z : S := ⟨0, h0⟩
  have : Nonempty S := ⟨z⟩
  let e := he.toOpenPartialHomeomorph _
  have hz : e z = p t := P.turn_zero (p t)
  have hm : p t ∈ e.target := hz ▸ e.map_source (mem_univ z)
  obtain ⟨a, b, ht, hv, hs⟩ := exists_Icc_mem_subset_of_mem_nhds
    ((e.open_target.preimage hp).mem_nhds hm)
  let f (u : I) : ℝ := e.symm (p u)
  have heq (u : I) (hu : u ∈ Icc a b) : p u = P.turn (p t) (f u) := (e.right_inv (hs hu)).symm
  have hc : ContinuousOn f (Icc a b) :=
    continuous_subtypeVal.comp_continuousOn (e.symm.continuousOn.comp hp.continuousOn hs)
  have hin : InjOn f (Icc a b) := by
    intro u hu v hv h
    apply hi
    rw [heq u hu, heq v hv, h]
  refine ⟨_, hv, f, ?_, hc, heq, hc.strictMonoOn_of_injOn_Icc' (ht.1.trans ht.2) hin⟩
  have h : e.symm (p t) = z := by rw [← hz]; exact e.left_inv (mem_univ z)
  exact congrArg Subtype.val h

end Pattern

end TopologyByExample.LineBridges
