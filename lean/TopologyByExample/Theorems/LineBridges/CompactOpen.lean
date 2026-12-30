/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Extension

/-!
# The compact-open homeomorphism group is discrete

Evaluation at the first bridge in a dense row detects the
identity through a single open neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

/-- A point with discrete orbit and trivial stabilizer detects the
compact-open topology. It suffices that this point be isolated in its orbit. -/
theorem discrete_test {X : Type*} [TopologicalSpace X] (x : X) {U : Set X}
    (ho : IsOpen U) (hx : x ∈ U)
    (h : ∀ e : X ≃ₜ X, e x ∈ U → e = Homeomorph.refl X) :
    @DiscreteTopology (X ≃ₜ X) (compactOpenHomeoTopology X) := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  rw [discreteTopology_iff_isOpen_singleton]
  intro f
  have he : {f} = {g : X ≃ₜ X | MapsTo g {x} (f.symm ⁻¹' U)} := by
    ext g
    constructor
    · intro hg y hy
      change g = f at hg
      change y = x at hy
      subst g y
      change f.symm (f x) ∈ U
      rwa [f.symm_apply_apply]
    intro hg
    have hk := h (g.trans f.symm) (hg (mem_singleton x))
    exact Homeomorph.ext fun y ↦ f.symm_apply_eq.mp
      (show f.symm (g y) = y from DFunLike.congr_fun hk y)
  rw [he]
  exact (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton
    (ho.preimage f.symm.continuous)).preimage continuous_induced_dom

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] [T2Space Y] (D : Rows Y I)

theorem discrete_group {i : I} (hi : D.DenseRow i) :
    @DiscreteTopology (D.Space ≃ₜ D.Space) (compactOpenHomeoTopology D.Space) := by
  refine discrete_test (D.joint (i, 0)) (D.cross_open (i, 0)).isOpen_range
    ⟨0, D.cross_zero _⟩ ?_
  intro e h
  obtain ⟨j, hj⟩ := D.map_start e i
  have he := (D.walk e hj 0).2
  rw [he] at h
  obtain ⟨t, ht⟩ := h
  have hv := D.new_point (i, 0) t
  rw [ht] at hv
  have hji : j = i := congrArg Prod.fst (D.joint_injective (hv.resolve_left (by
    rintro ⟨y, hy⟩
    exact D.apart _ _ hy)))
  subst j
  exact D.determines hi e hj

theorem compact_open {i : I} (hi : D.DenseRow i) : CompactOpenHomeoGroup D.Space := by
  let : TopologicalSpace (D.Space ≃ₜ D.Space) := compactOpenHomeoTopology D.Space
  have := D.discrete_group hi
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

end Rows

end TopologyByExample.LineBridges
