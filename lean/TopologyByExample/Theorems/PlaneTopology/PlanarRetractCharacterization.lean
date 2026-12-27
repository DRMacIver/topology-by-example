/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractFrontier
public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractFixed
import Mathlib.Analysis.Convex.Contractible
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Characterising the compact retracts of the plane

A compact planar set admits a retraction from the plane precisely when
it is connected, locally connected and has connected complement. One
may always choose a monotone retraction. This also characterises the
extension property for maps from closed subsets of normal spaces.

The fixed-point theorem for compact retracts of finite-dimensional
spaces now applies to every locally connected full planar continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {K : Set ℂ}

/-- A compact retract of the plane is connected, locally connected and
has connected complement. -/
theorem isConnected_and_isPreconnected_compl_of_retract (hk : IsCompact K)
    (p : C(ℂ, K)) (hp : ∀ x : K, p x = x) :
    IsConnected K ∧ IsPreconnected Kᶜ ∧ LocallyConnectedSpace K := by
  have := contractibleSpace_of_retract (ContinuousMap.subtypeVal K) p hp
  have := (IsQuotientMap.of_inverse (f := (Subtype.val : K → ℂ))
    continuous_subtypeVal p.continuous hp).locallyPathConnectedSpace
  exact ⟨isConnected_iff_connectedSpace.mpr inferInstance,
    (isConnected_compl_of_contractibleSpace hk).isPreconnected, inferInstance⟩

/-- Monotone retracts of the plane among its compact subsets. -/
theorem exists_monotoneRetraction_iff (hk : IsCompact K) :
    (∃ r : ℂ → ℂ, IsMonotoneRetraction r K) ↔
      IsConnected K ∧ IsPreconnected Kᶜ ∧ LocallyConnectedSpace K := by
  constructor
  · rintro ⟨r, hr⟩
    obtain ⟨p, hp⟩ := hr.exists_continuousMap
    exact isConnected_and_isPreconnected_compl_of_retract hk p hp
  · rintro ⟨hc, hu, _⟩
    exact exists_monotoneRetraction_of_isPreconnected_compl hk hc hu

/-- Given any retraction onto a compact subset of the plane, there is
also one with connected fibres. -/
theorem exists_monotoneRetraction_of_retract (hk : IsCompact K)
    (p : C(ℂ, K)) (hp : ∀ x : K, p x = x) : ∃ r : ℂ → ℂ, IsMonotoneRetraction r K :=
  (exists_monotoneRetraction_iff hk).mpr (isConnected_and_isPreconnected_compl_of_retract hk p hp)

/-- The absolute extension property among compact subsets of the plane. -/
theorem tietzeExtension_iff_of_isCompact (hk : IsCompact K) :
    TietzeExtension.{0, 0} K ↔ IsConnected K ∧ IsPreconnected Kᶜ ∧ LocallyConnectedSpace K := by
  constructor
  · intro _
    obtain ⟨p, hp⟩ :=
      (ContinuousMap.id K).exists_extension' hk.isClosed.isClosedEmbedding_subtypeVal
    exact isConnected_and_isPreconnected_compl_of_retract hk p (congrFun hp)
  · rintro ⟨hc, hu, _⟩
    exact tietzeExtension_of_isPreconnected_compl hk hc hu

/-- Every locally connected full planar continuum has the fixed-point
property. -/
theorem fixedPointProperty_of_isPreconnected_compl
    (hk : IsCompact K) (hc : IsConnected K) (hu : IsPreconnected Kᶜ)
    [LocallyConnectedSpace K] : FixedPointProperty K := by
  have := isCompact_iff_compactSpace.mp hk
  obtain ⟨_, hr⟩ := exists_monotoneRetraction_of_isPreconnected_compl hk hc hu
  obtain ⟨p, hp⟩ := hr.exists_continuousMap
  exact fixedPointProperty_of_compact_retract (ContinuousMap.subtypeVal K) p hp

end TopologyByExample
