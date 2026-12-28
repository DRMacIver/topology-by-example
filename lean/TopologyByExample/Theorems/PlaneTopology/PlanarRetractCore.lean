/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.Frontier
public import TopologyByExample.Theorems.PlaneTopology.ExteriorRetraction
public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractInvariant
public import Mathlib.Topology.TietzeExtension
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Complex.Basic

/-!
# A monotone retraction onto a full planar continuum

Every locally connected compact connected subset of the plane with
connected complement admits a retraction from the plane with connected
fibres. Outside the continuum the retraction follows the rays of the
exterior uniformisation to their landing points. For a singleton the
constant map suffices.

As consequences these continua are contractible and have the Tietze
extension property for maps from closed subsets of normal spaces. In
particular they are absolute retracts for normal spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Metric Set Topology

namespace TopologyByExample

universe u v

/-- A monotone retraction preserves the Tietze extension property. -/
theorem IsMonotoneRetraction.tietzeExtension {X : Type v} [TopologicalSpace X]
    [TietzeExtension.{u, v} X] {K : Set X} {r : X → X}
    (hr : IsMonotoneRetraction r K) : TietzeExtension.{u, v} K := by
  obtain ⟨p, hp⟩ := hr.exists_continuousMap
  exact TietzeExtension.of_retract (ContinuousMap.subtypeVal K) p (ContinuousMap.ext hp)

variable {K : Set ℂ}

/-- A locally connected full planar continuum is a monotone retract of
the plane. The connectedness hypothesis includes nonemptiness. -/
theorem exists_monotoneRetraction_of_isPreconnected_compl
    (hk : IsCompact K) (hc : IsConnected K) (hu : IsPreconnected Kᶜ)
    [LocallyConnectedSpace K] : ∃ r : ℂ → ℂ, IsMonotoneRetraction r K := by
  rcases K.subsingleton_or_nontrivial with hs | hn
  · obtain ⟨x, hx⟩ := hc.nonempty
    exact ⟨fun _ ↦ x, IsMonotoneRetraction.of_join continuous_const (fun _ ↦ hx)
      (fun _ hy ↦ hs hx hy) (fun _ _ ↦
        ⟨univ, isPreconnected_univ, mem_univ _, mem_univ _, fun _ _ ↦ rfl⟩)⟩
  obtain ⟨F, hf, -, hb, ht, hm⟩ :=
    exists_continuous_exterior_uniformization hk hc.isPreconnected hu hn
  have hS : MapsTo F (sphere 0 1) K := by
    rw [mapsTo_iff_image_subset, hm]
    exact hk.isClosed.frontier_subset
  obtain ⟨r, hr, -⟩ := exists_monotoneRetraction_of_exterior hk.isClosed hf hb ht hS
  exact ⟨r, hr⟩

/-- Every locally connected full planar continuum is contractible. -/
theorem contractibleSpace_of_isPreconnected_compl
    (hk : IsCompact K) (hc : IsConnected K) (hu : IsPreconnected Kᶜ)
    [LocallyConnectedSpace K] : ContractibleSpace K := by
  obtain ⟨_, hr⟩ := exists_monotoneRetraction_of_isPreconnected_compl hk hc hu
  exact hr.contractibleSpace

/-- A continuous map from a closed subspace of a normal space into a
locally connected full planar continuum extends to the entire space. -/
theorem tietzeExtension_of_isPreconnected_compl
    (hk : IsCompact K) (hc : IsConnected K) (hu : IsPreconnected Kᶜ)
    [LocallyConnectedSpace K] : TietzeExtension.{u, 0} K := by
  have : TietzeExtension.{u, 0} ℂ :=
    TietzeExtension.of_homeo Complex.equivRealProdCLM.toHomeomorph
  obtain ⟨_, hr⟩ := exists_monotoneRetraction_of_isPreconnected_compl hk hc hu
  exact hr.tietzeExtension

/-- Every closed embedding of a locally connected full planar continuum
in a normal space admits a continuous left inverse. -/
theorem exists_retraction_of_isPreconnected_compl
    (hk : IsCompact K) (hc : IsConnected K) (hu : IsPreconnected Kᶜ)
    [LocallyConnectedSpace K] {X : Type u} [TopologicalSpace X] [NormalSpace X]
    {e : K → X} (he : IsClosedEmbedding e) : ∃ p : C(X, K), Function.LeftInverse p e := by
  have := tietzeExtension_of_isPreconnected_compl.{u} hk hc hu
  obtain ⟨p, hp⟩ := (ContinuousMap.id K).exists_extension' he
  exact ⟨p, congrFun hp⟩

end TopologyByExample
