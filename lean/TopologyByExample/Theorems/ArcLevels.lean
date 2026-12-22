/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesAtlasBase

/-!
# Covering dimension from a basis of components of height strips

Split the space into the points of rational and irrational height. In either subspace,
shrink a prescribed open height strip around a point by choosing endpoints in the other
set of heights. The new strip has clopen trace. Its component containing the point is
open by local connectedness and closed relative to the strip, so it too has clopen trace.
The basis hypothesis makes these traces a basis in the subspace. The union of the two
zero-dimensional subspaces therefore has covering dimension at most one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set TopologicalSpace

namespace TopologyByExample.DendriteTheory

variable {X : Type*}

private theorem clopen_component_trace [TopologicalSpace X] [LocallyConnectedSpace X]
    {S U : Set X} {x : X} (ho : IsOpen U) (hx : x ∈ U)
    (hc : IsClosed ((Subtype.val : S → X) ⁻¹' U)) :
    IsClopen ((Subtype.val : S → X) ⁻¹' connectedComponentIn U x) := by
  refine ⟨?_, ho.connectedComponentIn.preimage continuous_subtypeVal⟩
  have hs := subset_inter (subset_closure (s := connectedComponentIn U x))
    (connectedComponentIn_subset U x)
  have hp : IsPreconnected (closure (connectedComponentIn U x) ∩ U) :=
    isPreconnected_connectedComponentIn.subset_closure hs inter_subset_left
  have he := hs.antisymm (hp.subset_connectedComponentIn
    (hs (mem_connectedComponentIn hx)) inter_subset_right)
  rw [he, preimage_inter]
  exact (isClosed_closure.preimage continuous_subtypeVal).inter hc

private theorem zeroDimensional_preimage [TopologicalSpace X] [LocallyConnectedSpace X]
    (h : X → ℝ) (hh : Continuous h)
    (basis : ∀ (x : X) (U : Set X), IsOpen U → x ∈ U → ∃ ε : ℝ, 0 < ε ∧
      connectedComponentIn {y | h x - ε < h y ∧ h y < h x + ε} x ⊆ U)
    (S : Set ℝ) (hd : Dense Sᶜ) : ZeroDimensionalSpace (h ⁻¹' S) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x W hxW hw ↦ ?_
  obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp hw
  obtain ⟨ε, hε, hsub⟩ := basis x.val U hu hxW
  obtain ⟨a, ha, h₁, h₂⟩ := hd.exists_between (sub_lt_self (h x.val) hε)
  obtain ⟨b, hb, h₃, h₄⟩ := hd.exists_between (lt_add_of_pos_right (h x.val) hε)
  let V := h ⁻¹' Ioo a b
  have hx : x.val ∈ V := ⟨h₂, h₃⟩
  have hv : V ⊆ {y | h x.val - ε < h y ∧ h y < h x.val + ε} :=
    fun _ hy ↦ ⟨h₁.trans hy.1, hy.2.trans h₄⟩
  have hc : IsClosed ((Subtype.val : (h ⁻¹' S) → X) ⁻¹' V) := by
    have he : (Subtype.val : (h ⁻¹' S) → X) ⁻¹' V = Subtype.val ⁻¹' (h ⁻¹' Icc a b) := by
      ext y
      constructor
      · exact fun hy ↦ ⟨hy.1.le, hy.2.le⟩
      intro hy
      have hys : h y.val ∈ S := y.property
      exact ⟨lt_of_le_of_ne hy.1 fun e ↦ ha (e.symm ▸ hys),
        lt_of_le_of_ne hy.2 fun e ↦ hb (e ▸ hys)⟩
    rw [he]
    exact (isClosed_Icc.preimage hh).preimage continuous_subtypeVal
  exact ⟨_, clopen_component_trace (isOpen_Ioo.preimage hh) hx hc, mem_connectedComponentIn hx,
    fun _ hy ↦ hsub (connectedComponentIn_mono x.val hv hy)⟩

/-- If components of arbitrarily narrow height strips give a neighbourhood basis, then
a second-countable locally connected metric space has covering dimension at most one. -/
public theorem dimAtMostOne_of_level_basis [MetricSpace X] [SecondCountableTopology X]
    [LocallyConnectedSpace X] (h : X → ℝ) (hh : Continuous h)
    (basis : ∀ (x : X) (U : Set X), IsOpen U → x ∈ U → ∃ ε : ℝ, 0 < ε ∧
      connectedComponentIn {y | h x - ε < h y ∧ h y < h x + ε} x ⊆ U) :
    DimAtMostOneSpace X := by
  let Q : Set ℝ := range ((↑) : ℚ → ℝ)
  have hq : Dense Q := Rat.denseRange_cast
  have hi : Dense Qᶜ := dense_irrational
  have := zeroDimensional_preimage h hh basis Q hi
  have := zeroDimensional_preimage h hh basis Qᶜ (by rwa [compl_compl])
  exact PolishSpaces.dimAtMostOne_of_union_two_zeroDimensional (h ⁻¹' Q) (h ⁻¹' Qᶜ)
    (by rw [preimage_compl, union_compl_self])

end TopologyByExample.DendriteTheory
