/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierDisc
public import TopologyByExample.Theorems.PlaneTopology.FrontierExterior
public import TopologyByExample.Theorems.PlaneTopology.FrontierUniformization
public import TopologyByExample.Theorems.PlaneTopology.FrontierFilling
public import TopologyByExample.Theorems.PlaneTopology.FrontierInfinity
import TauCetiPlane.Analysis.Normed.Module.FilledHull
import TauCetiPlane.Analysis.Complex.Conformal.SimplyConnected
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Torhorst's theorem

The frontier of every complementary domain of a locally connected planar
continuum is locally connected. In bounded domains we extend a conformal
parametrisation from the unit disc. For an unbounded domain with compact
complement containing at least two points, we extend a conformal
parametrisation from the exterior of the disc.

In particular, for a full planar continuum, local connectedness is equivalent
to local connectedness of its frontier.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Metric Set TauCeti

namespace TopologyByExample

variable {U K : Set ℂ}

/-- A bounded planar domain with preconnected, locally connected complement
has locally connected boundary. -/
theorem locallyConnectedSpace_frontier_of_bounded_domain
    (ho : IsOpen U) (hu : IsPreconnected U) (hb : IsBounded U)
    (hc : IsPreconnected Uᶜ) [LocallyConnectedSpace ↥(Uᶜ)] :
    LocallyConnectedSpace (frontier U) := by
  rcases U.eq_empty_or_nonempty with he | hn
  · rw [he, frontier_empty]
    exact isOpen_empty.locallyConnectedSpace
  have hub : ¬ IsBounded Uᶜ := fun h ↦
    NormedSpace.unbounded_univ ℝ ℂ (by rw [← union_compl_self U]; exact hb.union h)
  have hs := isSimplyConnected_of_filledHull_subset ho ⟨hn, hu⟩ (filledHull_eq_self hc hub).le
  have hp : U ≠ univ := fun he ↦ NormedSpace.unbounded_univ ℝ ℂ (he ▸ hb)
  obtain ⟨q, hq⟩ := hn
  obtain ⟨f, hd, hi, -⟩ := exists_pointed_ball_uniformization ho hs hp hq
  have hb' : IsBounded (f '' ball 0 1) := by rwa [hi.image_eq]
  have : LocallyConnectedSpace ↥((f '' ball 0 1)ᶜ) := by
    rw [hi.image_eq]
    infer_instance
  obtain ⟨F, hF, he, -⟩ :=
    exists_continuousOn_closedBall_eqOn_of_locallyConnectedSpace_compl hd hi.injOn hb'
  have h := locallyConnectedSpace_frontier_image_of_continuousOn_closedBall hd hi.injOn hF he
  rwa [hi.image_eq] at h

/-- A planar domain with compact, preconnected, locally connected complement
has locally connected boundary. -/
theorem locallyConnectedSpace_frontier_of_bounded_compl
    (ho : IsOpen U) (hu : IsPreconnected U) (hb : IsBounded Uᶜ)
    (hc : IsPreconnected Uᶜ) [LocallyConnectedSpace ↥(Uᶜ)] :
    LocallyConnectedSpace (frontier U) := by
  rcases (Uᶜ).subsingleton_or_nontrivial with hs | hn
  · have hsub : frontier U ⊆ Uᶜ := by
      rw [← frontier_compl]
      exact ho.isClosed_compl.frontier_subset
    have : Subsingleton (frontier U) := (Set.subsingleton_coe _).mpr
      fun _ hx _ hy ↦ hs (hsub hx) (hsub hy)
    infer_instance
  have hk := isCompact_of_isClosed_isBounded ho.isClosed_compl hb
  obtain ⟨φ, hd, hi, ht⟩ := exists_exterior_uniformization hk hc (by rwa [compl_compl]) hn
  obtain ⟨F, hF, he, -⟩ := exists_continuousOn_exterior_eqOn_of_locallyConnectedSpace
    hk hd hi.injOn hi.image_eq ht
  have h := locallyConnectedSpace_frontier_image_of_continuousOn_exterior hd hi.injOn ht hF he
  rwa [hi.image_eq, compl_compl] at h

/-- The domain form of Torhorst's theorem, including unbounded domains. -/
theorem locallyConnectedSpace_frontier_of_isOpen
    (ho : IsOpen U) (hu : IsPreconnected U) (hf : IsBounded (frontier U))
    (hc : IsPreconnected Uᶜ) [LocallyConnectedSpace ↥(Uᶜ)] :
    LocallyConnectedSpace (frontier U) := by
  rcases isBounded_or_isBounded_compl_of_isBounded_frontier
      (by rw [Complex.rank_real_complex]; exact Cardinal.one_lt_two) hf with hb | hb
  · exact locallyConnectedSpace_frontier_of_bounded_domain ho hu hb hc
  · exact locallyConnectedSpace_frontier_of_bounded_compl ho hu hb hc

/-- **Torhorst's theorem.** Every complementary domain of a locally
connected planar continuum has locally connected frontier. -/
theorem locallyConnectedSpace_frontier_connectedComponentIn_compl
    (hK : IsCompact K) (hc : IsPreconnected K) [LocallyConnectedSpace K] (x : ℂ) :
    LocallyConnectedSpace (frontier (connectedComponentIn Kᶜ x)) := by
  have hf : frontier (connectedComponentIn Kᶜ x) ⊆ K := by
    simpa only [compl_compl] using
      frontier_connectedComponentIn_subset_compl hK.isClosed.isOpen_compl x
  have hp : IsPreconnected (connectedComponentIn Kᶜ x)ᶜ := by
    by_cases hx : x ∈ Kᶜ
    · exact isPreconnected_compl_connectedComponentIn_compl hc hx
    · rw [connectedComponentIn_eq_empty hx, compl_empty]
      exact isPreconnected_univ
  have := locallyConnectedSpace_compl_connectedComponentIn_compl hK.isClosed x
  exact locallyConnectedSpace_frontier_of_isOpen hK.isClosed.isOpen_compl.connectedComponentIn
    isPreconnected_connectedComponentIn (hK.isBounded.subset hf) hp

/-- The boundary of a locally connected full planar continuum is locally
connected. -/
theorem locallyConnectedSpace_frontier_of_isPreconnected_compl
    (hK : IsCompact K) (hc : IsPreconnected K) (hu : IsPreconnected Kᶜ)
    [LocallyConnectedSpace K] : LocallyConnectedSpace (frontier K) := by
  have : LocallyConnectedSpace ↥(Kᶜᶜ) := by rw [compl_compl]; infer_instance
  rw [← frontier_compl]
  exact locallyConnectedSpace_frontier_of_bounded_compl hK.isClosed.isOpen_compl hu
    (by rw [compl_compl]; exact hK.isBounded) (by rwa [compl_compl])

/-- For a full planar continuum, local connectedness and local connectedness
of the boundary are equivalent. -/
theorem locallyConnectedSpace_iff_frontier_of_isPreconnected_compl
    (hK : IsCompact K) (hc : IsPreconnected K) (hu : IsPreconnected Kᶜ) :
    LocallyConnectedSpace K ↔ LocallyConnectedSpace (frontier K) :=
  ⟨fun _ ↦ locallyConnectedSpace_frontier_of_isPreconnected_compl hK hc hu,
    fun _ ↦ locallyConnectedSpace_of_frontier hK.isClosed⟩

end TopologyByExample
