/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CWFixedCategoryCompact
public import TopologyByExample.Theorems.CWFixedCategoryEscape
import TopologyByExample.Theorems.TinyBundle062
import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Fixed points and compact neighbourhoods in hemicompact spaces

In an R₁ hemicompact k-space a compact exhaustion can be used
to test for compact neighbourhoods. With local path connectedness,
the fixed-point property forces the points having such neighbourhoods
to be dense, so the space is Baire. In the homogeneous Hausdorff case local
compactness follows, and then compactness.
Countable fan tightness alone gives a compact neighbourhood at
every point of a hemicompact k-space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

open CompactTests

variable {X : Type*} [TopologicalSpace X]

/-- Take finite initial unions of a cofinal sequence of compact sets. -/
theorem CompactTests.Hemicompact.exists_absorbing_sequence (h : Hemicompact X) :
    ∃ F : ℕ → Set X, (∀ n, IsCompact (F n)) ∧
      ∀ K : Set X, IsCompact K → ∀ᶠ n in atTop, K ⊆ F n := by
  obtain ⟨A, hc, ha⟩ := h.out
  refine ⟨fun n ↦ ⋃ i ∈ Iic n, A i, fun n ↦
    (finite_Iic n).isCompact_biUnion (fun i _ ↦ hc i), fun K hK ↦ ?_⟩
  obtain ⟨m, hm⟩ := ha K hK
  filter_upwards [eventually_ge_atTop m] with n hn
  exact fun z hz ↦ mem_iUnion₂.mpr ⟨m, hn, hm hz⟩

/-- Countable fan tightness forces compact neighbourhoods in every
hemicompact k-space, without separation assumptions. -/
theorem FanTightness.weaklyLocallyCompact_of_hemicompact [CompactlyCoherentSpace X]
    [h : Hemicompact X] (hf : FanTightness .fin X) : WeaklyLocallyCompactSpace X := by
  obtain ⟨F, hc, ha⟩ := h.exists_absorbing_sequence
  constructor
  intro x
  obtain ⟨U, hu, hs⟩ := hf.exists_nhds_eventually_subset_of_absorbs_compact ha x
  obtain ⟨n, hn⟩ := hs.exists
  exact ⟨F n, hc n, mem_of_superset hu hn⟩

namespace FixedPointProperty

variable [LocallyPathConnectedSpace X] [FixedPointProperty X]

/-- A locally path connected R₁ space with the fixed-point property whose topology
is determined by an increasing sequence of compact subspaces has a dense set
of points with compact neighbourhoods. -/
theorem dense_compact_nhds_of_r1_kOmega [R1Space X] (h : KOmega false X) :
    Dense {x : X | ∃ K ∈ 𝓝 x, IsCompact K} := by
  have hq : KOmega false (SeparationQuotient X) :=
    omega_quotient SeparationQuotient.isQuotientMap_mk h
  have := t2_k1h (X := SeparationQuotient X)
  have := SatA.omega_normal (omega_strong hq)
  have : CompletelyRegularSpace X := SeparationQuotient.isInducing_mk.completelyRegularSpace
  have := omega_one h
  obtain ⟨F, hc, ha⟩ := (SatA.regular_omega_hemicompact h).exists_absorbing_sequence
  have hcl (K : Set X) (hk : IsCompact K) : ∀ᶠ n in atTop, K ⊆ closure (F n) :=
    (ha K hk).mono fun _ hs ↦ hs.trans subset_closure
  refine (dense_iUnion_interior_of_absorbs_compact (fun _ ↦ isClosed_closure) hcl).mono ?_
  intro x hx
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  exact ⟨_, mem_interior_iff_mem_nhds.mp hn, (hc n).closure⟩

/-- In a locally path connected R₁ space with an increasing compact testing
sequence the fixed-point property implies the Baire property. -/
theorem baireSpace_of_r1_kOmega [R1Space X] (h : KOmega false X) : BaireSpace X :=
  baireSpace_of_dense_compact_nhds (dense_compact_nhds_of_r1_kOmega h)

/-- A locally path connected Hausdorff kω-space with the fixed-point
property is Baire. -/
theorem baireSpace_of_kOmega (h : KOmega true X) : BaireSpace X := by
  have := SatA.omega_t2 h
  exact baireSpace_of_r1_kOmega (omega_weaken h)

/-- The fixed-point property implies the Baire property in locally path
connected R₁ hemicompact k-spaces. -/
theorem baireSpace_of_hemicompact [CompactlyCoherentSpace X] [R1Space X]
    [Hemicompact X] : BaireSpace X :=
  baireSpace_of_r1_kOmega one_hemi_omega

/-- A homogeneous locally path connected Hausdorff kω-space with
the fixed-point property is compact. -/
theorem compactSpace_of_homogeneous_kOmega [HomogeneousSpace X] (h : KOmega true X) :
    CompactSpace X := by
  have := SatA.omega_t2 h
  have := omega_hemi (omega_weaken h)
  have := hemi_sigma (X := X)
  have := baireSpace_of_kOmega h
  have := PolishSpaces.homogeneous_sigmaCompact_t2_baire_locallyCompact (X := X)
  exact compactSpace_of_sigmaCompact

/-- If a locally path connected Hausdorff kω-space also has countable fan
tightness, the fixed-point property forces compactness. -/
theorem compactSpace_of_fanTightness_kOmega (h : KOmega true X)
    (hf : FanTightness .fin X) : CompactSpace X := by
  have := SatA.omega_t2 h
  have := omega_one (omega_weaken h)
  have := omega_hemi (omega_weaken h)
  have := hemi_sigma (X := X)
  have := hf.weaklyLocallyCompact_of_hemicompact
  exact compactSpace_of_sigmaCompact

end FixedPointProperty

end TopologyByExample
