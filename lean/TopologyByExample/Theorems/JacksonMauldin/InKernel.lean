/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.JacksonMauldin.WellFounded
public import TopologyByExample.Theorems.JacksonMauldin.Dimension

/-!
# A Cantor manifold through each well-founded code

The compact body of a section embeds into the whole family. This
gives the upper dimension bound. For a well-founded code the body
is itself a two-dimensional Cantor manifold through the chosen tip.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.JacksonMauldin

open DescriptiveSetTheory
open PolishSpaces

private def includePlane (z : Cantor) (p : Plane) : carrier := by
  classical
  exact if h : p ∈ fibre z then ⟨(z, p), h⟩ else marker z

private theorem includePlane_eq {z : Cantor} {p : Plane} (hp : p ∈ fibre z) :
    (includePlane z p).val = (z, p) := by
  simp [includePlane, hp]

private theorem includePlane_cont (z : Cantor) : ContinuousOn (includePlane z) (body z) := by
  apply IsEmbedding.subtypeVal.continuousOn_iff.mpr
  exact (continuous_const.prodMk continuous_id).continuousOn.congr
    (fun _ hp ↦ includePlane_eq (body_fibre z hp))

private theorem includePlane_inj (z : Cantor) : InjOn (includePlane z) (body z) := by
  intro p hp q hq he
  have h := congrArg Subtype.val he
  rw [includePlane_eq (body_fibre z hp), includePlane_eq (body_fibre z hq)] at h
  exact congrArg Prod.snd h

theorem body_upper (z : Cantor) : CoveringDimLe (body z) 2 := by
  have : CompactSpace (body z) := isCompact_iff_compactSpace.mp (body_compact z)
  exact coveringDimLe_of_isClosedEmbedding
    ((includePlane_cont z).domRestrict.isClosedEmbedding (includePlane_inj z).injective)
    carrier_upper

/-- The planar body over a well-founded tree is a Cantor manifold. -/
theorem body_manifold {z : Cantor} (hz : z ∈ good) : Manifold (body z) where
  compact := body_compact z
  upper := body_upper z
  lower := body_lower z
  uncut _ hs _ hdim := body_connected hz hs (dim_zero_totally_disconnected hdim)

/-- A well-founded code gives a point in the two-dimensional kernel. -/
theorem marker_in {z : Cantor} (hz : z ∈ good) : marker z ∈ kernel carrier := by
  refine ⟨_, (body_manifold hz).image (includePlane_cont z) (includePlane_inj z),
    tip, tip_body z, ?_⟩
  exact Subtype.ext (includePlane_eq (tip_mem z))

/-- The unconditional band in every section gives the sharp dimension lower bound. -/
theorem carrier_lower : ¬CoveringDimLe carrier 1 := by
  intro h
  let z : Cantor := fun _ ↦ false
  have : CompactSpace (body z) := isCompact_iff_compactSpace.mp (body_compact z)
  exact body_lower z (coveringDimLe_of_isClosedEmbedding
    ((includePlane_cont z).domRestrict.isClosedEmbedding (includePlane_inj z).injective) h)

end TopologyByExample.JacksonMauldin
