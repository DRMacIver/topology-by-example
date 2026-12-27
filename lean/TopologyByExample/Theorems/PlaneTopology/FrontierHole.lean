/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierInversion
public import TopologyByExample.Theorems.PlaneTopology.FrontierProper
public import TauCetiPlane.Topology.FilledHull

/-!
# Completed inversion of a complementary domain

For a compact preconnected set and a centre lying in it, inverting the complement
and including the image of infinity gives a set without bounded complementary
components. This applies even at a cut point of the original set. In the complex
plane it is the topological step in uniformising the exterior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Metric Set TauCeti Topology

namespace TopologyByExample

variable {𝕜 : Type*} [NormedDivisionRing 𝕜] {K : Set 𝕜} {q : 𝕜}

/-- Every component of the inverted punctured set is unbounded. The puncture
may have disconnected the original set into any number of components. -/
theorem not_isBounded_connectedComponentIn_image_inv_sub [ProperSpace 𝕜]
    (hK : IsCompact K) (hc : IsPreconnected K) (hq : q ∈ K) {x : 𝕜}
    (hx : x ∈ (fun z : 𝕜 ↦ (z - q)⁻¹) '' (K \ {q})) :
    ¬ IsBounded (connectedComponentIn ((fun z : 𝕜 ↦ (z - q)⁻¹) '' (K \ {q})) x) := by
  have hcl : IsClosed ((fun z : 𝕜 ↦ (z - q)⁻¹) '' (K \ {q})) := by
    have hopen := TauCeti.isOpen_insert_zero_image_inv_sub (q := q) hK.isClosed.isOpen_compl
      (by rw [compl_compl]; exact hK.isBounded)
    simpa only [compl_insert_zero_image_inv_sub, compl_compl] using hopen.isClosed_compl
  have : PreconnectedSpace K := isPreconnected_iff_preconnectedSpace.mp hc
  let e := (inversionHomeomorph (S := K \ {q}) (q := q) (fun h ↦ h.2 rfl)).symm
  have hi := isOpenEmbedding_inclusion_sdiff_closed (S := K) (isClosed_singleton (x := q))
  have hmiss : ¬ Function.Surjective (Set.inclusion (sdiff_subset : K \ {q} ⊆ K) ∘ e) := by
    intro hs
    obtain ⟨y, hy⟩ := hs ⟨q, hq⟩
    exact (e y).property.2 (congrArg Subtype.val hy)
  intro hb
  exact not_isCompact_connectedComponentIn_of_isOpenEmbedding hcl
    (hi.comp e.isOpenEmbedding) hmiss hx
      (isCompact_of_isClosed_isBounded hcl.connectedComponentIn hb)

/-- Invert a complement about a point of the compact preconnected set and add
the image of infinity. The resulting set has no holes. -/
theorem filledHull_insert_zero_image_inv_sub_compl_subset [ProperSpace 𝕜]
    (hK : IsCompact K) (hc : IsPreconnected K) (hq : q ∈ K) :
    filledHull (insert 0 ((fun z : 𝕜 ↦ (z - q)⁻¹) '' Kᶜ)) ⊆
      insert 0 ((fun z : 𝕜 ↦ (z - q)⁻¹) '' Kᶜ) := by
  intro x hx
  by_contra h
  rw [mem_filledHull_iff, compl_insert_zero_image_inv_sub, compl_compl] at hx
  exact not_isBounded_connectedComponentIn_image_inv_sub hK hc hq
    (by rwa [← compl_compl K, ← compl_insert_zero_image_inv_sub]) hx

/-- Inverting a preconnected unbounded set that omits the centre, and
including the image of infinity, gives a connected set. -/
theorem isConnected_insert_zero_image_inv_sub {U : Set 𝕜}
    (hc : IsPreconnected U) (hu : ¬ IsBounded U) (hq : q ∉ U) :
    IsConnected (insert 0 ((fun z : 𝕜 ↦ (z - q)⁻¹) '' U)) := by
  have hi := hc.image (fun z : 𝕜 ↦ (z - q)⁻¹)
    ((continuousOn_id.sub continuousOn_const).inv₀
      fun _ h ↦ sub_ne_zero.mpr (ne_of_mem_of_not_mem h hq))
  refine ⟨insert_nonempty .., hi.subset_closure (subset_insert ..) ?_⟩
  rw [TauCeti.closure_image_inv_sub hu]
  exact insert_subset_insert (image_mono subset_closure)

end TopologyByExample
