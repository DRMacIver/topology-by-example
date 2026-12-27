/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseCubeModel
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.PairLoops

/-!
# A free coordinate detects essential loops in sparse products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.SparseCube

namespace Model

variable {X D Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [AddGroup Y]
    [IsTopologicalAddGroup Y] (M : Model X D Y)

/-- Every neighbourhood of the origin contains a retract copy of
the factor, with any prescribed point of the factor going to the origin. -/
theorem factor_retract [Infinite D] {x : X} (hx : M.f x = 0)
    {U : Set X} (hu : U ∈ 𝓝 x) (y : Y) :
    ∃ (i : C(Y, X)) (r : C(X, Y)), LeftInverse r i ∧ i y = x ∧ range i ⊆ U := by
  classical
  obtain ⟨W, hw, ho, h⟩ := mem_nhds_iff.mp hu
  obtain ⟨F, hf⟩ := M.control ho h
  obtain ⟨d, hd⟩ := F.finite_toSet.exists_notMem
  let u (v : Y) (j : D) := if j = d then v - y else 0
  have he (v) : (support (u v)).Finite :=
    (finite_singleton d).subset fun j hj ↦
      by_contra fun hn ↦ hj (ite_eq_right hn)
  choose i hi using fun v ↦ M.finite _ (he v)
  have hc : Continuous i := by
    apply M.embedding.isInducing.continuous_iff.mpr
    rw [show M.f ∘ i = u from funext hi]
    apply continuous_pi
    intro j
    by_cases hj : j = d
    · simp only [u, ite_eq_left hj]
      exact continuous_id.sub continuous_const
    simp only [u, ite_eq_right hj]
    exact continuous_const
  refine ⟨⟨i, hc⟩, ⟨fun z ↦ M.f z d + y, (M.eval d).add continuous_const⟩, ?_, ?_, ?_⟩
  · intro v
    change M.f (i v) d + y = v
    simp [hi, u]
  · change i y = x
    apply M.embedding.injective
    rw [hi, hx]
    ext j
    simp [u]
  rintro _ ⟨v, rfl⟩
  apply hw
  apply hf
  intro j hj
  change M.f (i v) j = M.f x j
  rw [hi, hx]
  exact ite_eq_right (show j ≠ d from fun he ↦ hd (he ▸ hj))

include M in
/-- For an infinite product, semilocal simple connectivity at zero
already forces a path connected factor to be simply connected. -/
theorem simple_factor [Infinite D] [PathConnectedSpace Y]
    (h : LocalHomotopy.SemiSimple X) : SimplyConnectedSpace Y := by
  obtain ⟨x, hx⟩ := M.origin
  obtain ⟨U, hu, hc⟩ := h x
  refine simply_connected_iff_loops_nullhomotopic.mpr ⟨inferInstance, fun y p ↦ ?_⟩
  obtain ⟨i, r, hir, hi, hr⟩ := M.factor_retract hx hu y
  rw [← hi] at hc
  exact LocalHomotopy.contract_section i r hir y U hc p (fun _ ↦ hr (mem_range_self _))

end Model

end TopologyByExample.SparseCube
