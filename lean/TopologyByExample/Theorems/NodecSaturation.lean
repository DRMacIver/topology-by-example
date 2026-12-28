/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiRegularSaturation
public import TopologyByExample.Theorems.NodecPart
public import Mathlib.Topology.Sober

/-!
# Generic points from singleton saturations

In a nodec space an irreducible closed set without generic points
would have to have nonempty interior and consist of closed points.
The saturation condition rules this out.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X]

/-- If every singleton saturation has nonempty interior, a nodec space
is quasi-sober. -/
theorem quasiSober_of_saturations (h : NodecSpace X)
    (hs : ∀ x : X, (interior (saturation ({x} : Set X))).Nonempty) : QuasiSober X := by
  constructor
  intro F hi hc
  by_contra! hn
  have small (x : X) (hx : x ∈ F) : IsNowhereDense ({x} : Set X) := by
    refine Set.not_nonempty_iff_eq_empty.mp fun ⟨z, hz⟩ ↦ ?_
    have hsub := closure_minimal (singleton_subset_iff.mpr hx) hc
    apply hn x
    refine isGenericPoint_def.mpr (Subset.antisymm hsub ?_)
    exact (subset_closure_inter_of_isPreirreducible_of_isOpen hi.2 isOpen_interior
      ⟨z, hsub (interior_subset hz), hz⟩).trans
        (closure_minimal (fun _ hw ↦ interior_subset hw.2) isClosed_closure)
  have closed (x : X) (hx : x ∈ F) := h _ (small x hx)
  rcases (interior F).eq_empty_or_nonempty with he | ⟨x, hx⟩
  · obtain ⟨x, hx⟩ := hi.1
    have ho := (h _ ((hc.isNowhereDense_iff.mpr he).mono
      (sdiff_subset (t := {x})))).isOpen_compl
    apply hn x
    refine isGenericPoint_def.mpr (Subset.antisymm
      (closure_minimal (singleton_subset_iff.mpr hx) hc) fun y hy ↦ ?_)
    refine mem_closure_iff.mpr fun U hu hyu ↦ ?_
    obtain ⟨z, hz, hzu, hm⟩ := hi.2 U _ hu ho ⟨y, hy, hyu⟩ ⟨x, hx, fun h ↦ h.2 rfl⟩
    exact ⟨z, hzu, by_contra fun he ↦ hm ⟨hz, he⟩⟩
  have hsx : saturation ({x} : Set X) ⊆ closure {x} := by
    intro y hy
    have hyf : y ∈ F :=
      interior_subset (hy _ ⟨isOpen_interior, singleton_subset_iff.mpr hx⟩)
    obtain ⟨w, hw, hxy⟩ := mem_saturation_iff.mp hy
    rw [mem_singleton_iff] at hw
    subst w
    exact subset_closure (show y = x from Eq.symm ((closed y hyf).closure_subset hxy))
  exact ((hs x).mono (interior_mono hsx)).ne_empty (small x (interior_subset hx))

/-- A first countable almost P-space that is nodec is quasi-sober. -/
theorem quasiSober_of_firstCountable [FirstCountableTopology X] (h : NodecSpace X)
    (ha : AlmostPSpace X) : QuasiSober X :=
  h.quasiSober_of_saturations ha.interior_saturation

/-- A nodec almost P-space with a σ-locally finite π-base is quasi-sober. -/
theorem quasiSober_of_piBase (h : NodecSpace X) (ha : AlmostPSpace X)
    (hb : SigmaLocallyFinitePiBase X) : QuasiSober X :=
  h.quasiSober_of_saturations (hb.almostP_iff.mp ha)

end TopologyByExample.NodecSpace
