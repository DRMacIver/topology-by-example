/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractCharacterization
public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractLocal
public import TopologyByExample.Theorems.PlaneTopology.FullPlaneDomains
import Mathlib.Analysis.Convex.Contractible
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Local contractibility of full planar continua

A monotone retraction of the plane preserves arbitrarily small open
neighbourhoods without holes at each point of the retract. Each such
neighbourhood is homeomorphic to the plane, so its trace on the
retract is contractible.

Together with exterior uniformisation this yields a basis of
contractible open neighbourhoods on every locally connected full
planar continuum, including singletons. The imported theorems give
global contractibility, the absolute extension property, the
fixed-point property, and the corresponding obstructions from holes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

variable {K : Set ℂ}

/-- A monotone retract of the plane has a neighbourhood basis of open
contractible sets. No compactness assumption is needed here. -/
theorem IsMonotoneRetraction.localContractible_plane {r : ℂ → ℂ}
    (hr : IsMonotoneRetraction r K) : LocalHomotopy.LocalContractible K := by
  apply hr.localContractible_of_invariant_basis
  intro x hx U hu
  obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp hu
  obtain ⟨V, hxV, ho, hc, hb, hf, hm⟩ := hr.exists_invariant_domain
    (by rw [Complex.rank_real_complex]; exact Cardinal.one_lt_two) hx hε
  obtain ⟨e⟩ := homeomorph_complex_of_open_full ho hc hf.le
  exact ⟨V, hb.trans hsub, hxV, ho, e.contractibleSpace, hm⟩

/-- A locally connected full planar continuum has a basis of open
contractible neighbourhoods. -/
theorem localContractible_of_isPreconnected_compl
    (hk : IsCompact K) (hc : IsConnected K) (hu : IsPreconnected Kᶜ)
    [LocallyConnectedSpace K] : LocalHomotopy.LocalContractible K := by
  obtain ⟨_, hr⟩ := exists_monotoneRetraction_of_isPreconnected_compl hk hc hu
  exact hr.localContractible_plane

/-- A locally connected full planar continuum is strongly locally
contractible in the sense of Mathlib. -/
theorem stronglyLocallyContractibleSpace_of_isPreconnected_compl
    (hk : IsCompact K) (hc : IsConnected K) (hu : IsPreconnected Kᶜ)
    [LocallyConnectedSpace K] : StronglyLocallyContractibleSpace K :=
  (localContractible_of_isPreconnected_compl hk hc hu).stronglyLocallyContractibleSpace

end TopologyByExample
