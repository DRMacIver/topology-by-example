/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractPeano
public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractSmallHull
import TopologyByExample.Theorems.PlaneTopology.FrontierFilling
import TauCetiPlane.Topology.LocallyConnected
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Analysis.LocallyConvex.WithSeminorms

/-!
# Neighbourhoods without holes

In a compact locally connected subset of a proper real normed space with
finitely many complementary components, each point has arbitrarily small
compact connected locally connected neighbourhoods with no bounded
complementary components. Fill a small Peano neighbourhood while
avoiding a representative of each complementary component.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Filter Metric Set TauCeti Topology

namespace TopologyByExample

/-- Full Peano neighbourhoods inside a locally connected compactum
with finitely many complementary domains. The ambient neighbourhood is
arbitrary, and the resulting neighbourhood is relative to the compactum. -/
theorem exists_full_compact_connected_nhds {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] [ProperSpace E] {K : Set E} (hk : IsCompact K)
    [LocallyConnectedSpace K] [Finite (ConnectedComponents ↥(Kᶜ))]
    (x : K) {U : Set E} (hu : U ∈ 𝓝 x.val) :
    ∃ A ⊆ K, A ⊆ U ∧ (Subtype.val : K → E) ⁻¹' A ∈ 𝓝 x ∧
      IsCompact A ∧ IsConnected A ∧ LocallyConnectedSpace A ∧ filledHull A = A := by
  have := isCompact_iff_compactSpace.mp hk
  obtain ⟨V, hv, hvk⟩ := exists_nhds_filledHull_subset x.property
  obtain ⟨r, hr, hru⟩ := nhds_basis_closedBall.mem_iff.mp hu
  let W := V ∩ closedBall x.val r
  have hw : W ∈ 𝓝 x.val := inter_mem hv (closedBall_mem_nhds _ hr)
  obtain ⟨B, hb, hbw, hbk, hbc, hbl⟩ :=
    exists_compact_connected_locallyConnected_nhds
      (x := x) (continuous_subtypeVal.continuousAt.preimage_mem_nhds hw)
  let S := (Subtype.val : K → E) '' B
  have hsk : IsCompact S := hbk.image continuous_subtypeVal
  have hsc : IsConnected S := hbc.image _ continuous_subtypeVal.continuousOn
  have hsl : LocallyConnectedSpace S :=
    locallyConnectedSpace_image_of_isCompact hbk continuous_subtypeVal.continuousOn
  have hsw : S ⊆ W := image_subset_iff.mpr hbw
  have hsK : S ⊆ K := by
    rintro _ ⟨y, _, rfl⟩
    exact y.property
  have hnk : filledHull S ⊆ K := hvk S hsK (hsw.trans inter_subset_left)
  have hnu : filledHull S ⊆ U :=
    (filledHull_mono (hsw.trans inter_subset_right)).trans
      ((filledHull_closedBall_of_nonneg x.val hr.le).le.trans hru)
  have hn : (Subtype.val : K → E) ⁻¹' filledHull S ∈ 𝓝 x :=
    mem_of_superset hb fun _ hy ↦ subset_filledHull (mem_image_of_mem _ hy)
  exact ⟨_, hnk, hnu, hn, isCompact_of_isClosed_isBounded hsk.isClosed.isClosed_filledHull
    (isBounded_filledHull.mpr hsk.isBounded),
    ⟨hsc.nonempty.mono subset_filledHull,
      isPreconnected_filledHull hsk.isClosed hsc.isPreconnected⟩,
    locallyConnectedSpace_filledHull hsk.isClosed, filledHull_idempotent _⟩

end TopologyByExample
