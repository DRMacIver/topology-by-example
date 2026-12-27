/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.UnlinkedFrontier
public import TopologyByExample.Theorems.PlaneTopology.UnlinkedImage
import TopologyByExample.Theorems.PlaneTopology.Frontier
import TauCetiPlane.Topology.JordanCurve.Basic

/-!
# Finite Suslinianity of outer boundaries

For a full locally connected planar continuum the external angles
of disjoint subcontinua of the boundary are unlinked. It follows
that only finitely many pairwise disjoint subcontinua of the boundary
can have diameter bounded below by a given positive number.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Bornology Filter Metric Set TauCeti Topology

namespace TopologyByExample

variable {K A B : Set ℂ}

/-- Exterior angles landing in disjoint boundary continua are unlinked.
For the second set we only need preconnectedness. -/
theorem unlinkedOn_sphere_of_exterior {F : ℂ → ℂ}
    (hk : IsCompact K) (hu : IsPreconnected Kᶜ)
    (hc : ContinuousOn F {z | 1 ≤ ‖z‖}) (hb : BijOn F {z | 1 < ‖z‖} Kᶜ)
    (ht : Tendsto F (cobounded ℂ) (cobounded ℂ)) (hm : F '' sphere 0 1 = frontier K)
    (ha : A ⊆ frontier K) (hak : IsCompact A) (hac : IsConnected A)
    (hb' : B ⊆ frontier K) (hbc : IsPreconnected B) (hdis : Disjoint A B) :
    UnlinkedOn (sphere 0 1) (F ⁻¹' A) (F ⁻¹' B) := by
  rw [← closure_setOf_one_lt_norm] at hc
  rw [← frontier_setOf_one_lt_norm] at hm ⊢
  have : LocallyConnectedSpace (frontier {z : ℂ | 1 < ‖z‖}) := by
    rw [frontier_setOf_one_lt_norm]
    exact (isJordanCurve_sphere _ zero_lt_one).locallyConnectedSpace
  exact unlinkedOn_frontier_preimages isPreconnected_complex_exterior
    (by rw [frontier_setOf_one_lt_norm]; exact isBounded_sphere) hc
    (fun _ h h' ↦ isClosed_image_of_tendsto_cobounded h' (hc.mono h) ht) hk hu hb
    (mapsTo_iff_image_subset.mpr (hm.le.trans hk.isClosed.frontier_subset))
    (ha.trans hk.isClosed.frontier_subset) hak hac hb' hbc hdis

/-- The boundary of a full locally connected continuum is finitely Suslinian. -/
theorem isFinitelySuslinian_frontier (hk : IsCompact K) (hc : IsPreconnected K)
    (hu : IsPreconnected Kᶜ) [LocallyConnectedSpace K] : IsFinitelySuslinian (frontier K) := by
  rcases K.subsingleton_or_nontrivial with hs | hn
  · intro ε hε 𝒜 _ h
    apply Set.finite_empty.subset
    intro A ha
    obtain ⟨hA, -, -, hd⟩ := h A ha
    have ht := hA.trans hk.isClosed.frontier_subset
    rw [diam_subsingleton (s := A) (fun _ hx _ hy ↦ hs (ht hx) (ht hy))] at hd
    exact (hε.not_ge hd).elim
  obtain ⟨F, hf, -, hb, ht, hm⟩ := exists_continuous_exterior_uniformization hk hc hu hn
  rw [← hm]
  have hf' : ContinuousOn F (sphere 0 1) := hf.mono fun z hz ↦
    (mem_sphere_zero_iff_norm.mp hz).ge
  refine isFinitelySuslinian_image_of_unlinked (isJordanCurve_sphere _ zero_lt_one)
    hf' fun A ha hak hac B hb' _ hbc hdis ↦ ?_
  exact unlinkedOn_sphere_of_exterior hk hu hf hb ht hm (ha.trans hm.le) hak hac
    (hb'.trans hm.le) hbc.isPreconnected hdis

end TopologyByExample
