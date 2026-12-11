/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
import TopologyByExample.OpenProblems.Solutions.TbeOp3216.Linear
import TopologyByExample.OpenProblems.Solutions.Sweep29HTwoHomogeneous
import TopologyByExample.Theorems.OpenProblemTheorems
import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# Consequences of function-space and homogeneity counterexamples

One connected nonhomogeneous open subspace in a connected CDH metrizable space answers
three catalogue questions. A separate pair compares linear and uniform equivalence of
pointwise function spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology TopologicalSpace TopologyByExample TopologyByExample.OpenProblems
namespace TopologyByExample.OpenProblems.Solutions.HomogeneityImplications

/-- A uniform obstruction to the square also rules out a linear homeomorphism. -/
public theorem pol_pair (h : ¬ Opit1MobiOrderedCpMauldin.CpSquareUniformHomeoCompactMetrizable) :
    ¬ CpTheoryAndFunctionSpaces.CpSquareLinearHomeoCompactMetrizable :=
  fun hh ↦ h fun X _ hSep hI hc hm ↦ Solutions.TbeOp3216.areUEquivalent_of_areLEquivalent
    (hh X hSep hI hc hm)

/-- A connected nonhomogeneous open subset refutes heredity of CDH for open subspaces. -/
public theorem cdh_open
    (h : ¬ Opit1GeneralContinuaAlgCp.FitzpatrickZhouOpenConnectedInCdhMetricHomogeneous) :
    ¬ CompactaAndHomogeneity.FitzpatrickZhouOpenSubsetCdhMetric := by
  intro hopen
  apply h
  intro X _ hm _ hd U hU hc
  let : ConnectedSpace U := isConnected_iff_connectedSpace.mp hc
  have h := hopen X hm hd U hU hc.nonempty
  let : SeparableSpace U := h.1
  let : CountableDenseHomogeneousSpace U := ⟨h.2⟩
  let : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  let : SecondCountableTopology U := UniformSpace.secondCountable_of_separable U
  let : OpenOrbitsSpace U := OpenProblemTheorems.openOrbitsSpace_of_secondCountable_cdh
  exact (HomeoGroups.openOrbits_connected_homogeneous (X := U)).out

/-- A connected nonhomogeneous open subset also rules out strong local homogeneity. -/
public theorem slh_open
    (h : ¬ Opit1GeneralContinuaAlgCp.FitzpatrickZhouOpenConnectedInCdhMetricHomogeneous) :
    ¬ CompactaAndHomogeneity.FitzpatrickZhouConnectedCdhMetricSlh := by
  intro hslh
  apply h
  intro X _ hm hc hd U hU hcU x y
  obtain ⟨B, hB, hs⟩ := hslh X hm hc hd
  let : StronglyLocallyHomogeneousSpace X := ⟨fun z W hW hzW ↦ by
    obtain ⟨V, hV, hz, hVW⟩ := hB.exists_subset_of_mem_open hzW hW
    exact ⟨V, hB.isOpen hV, hz, hVW, hs V hV⟩⟩
  obtain ⟨g, hxy, hfix⟩ := Solutions.Sweep29HTwoHomogeneous.exists_supported_of_isPreconnected
    Solutions.Sweep29HTwoHomogeneous.localBump_of_stronglyLocallyHomogeneous hU
    hcU.isPreconnected x.property y.property
  have hg (z : X) : z ∈ U ↔ g z ∈ U := by
    constructor
    · intro hz
      by_contra hn
      exact hn ((g.injective (hfix (g z) hn)).symm ▸ hz)
    · contrapose
      intro hz
      simpa [hfix z hz] using hz
  exact ⟨g.subtype hg, Subtype.ext hxy⟩

end TopologyByExample.OpenProblems.Solutions.HomogeneityImplications
