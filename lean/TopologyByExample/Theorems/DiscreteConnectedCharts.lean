/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.PseudoProperties
public import Mathlib.Topology.Connected.LocallyConnected
import Mathlib.Topology.GDelta.MetrizableSpace
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Theorems.DiscreteCoversPerfect
import TopologyByExample.Theorems.WeaklySigmaDiscreteNormal

/-!
# Connected neighbourhoods in σ-discrete spaces

A preconnected pseudometrizable σ-discrete space has trivial Kolmogorov quotient.
In the presence of local connectedness we can apply this fact to open neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A preconnected pseudometrizable σ-discrete space has no distinguishable points. -/
theorem SigmaDiscreteSpace.inseparable [SigmaDiscreteSpace X] [PseudoMetrizableSpace X]
    [PreconnectedSpace X] (x y : X) : Inseparable x y := by
  have : PseudoMetrizableSpace (SeparationQuotient X) :=
    KolmogorovQuotient.isInducing_mkSection.pseudoMetrizableSpace
  have : SigmaDiscreteSpace (SeparationQuotient X) := SigmaDiscreteSpace.of_injective
    KolmogorovQuotient.continuous_mkSection KolmogorovQuotient.mkSection_injective
  have := KolmogorovQuotient.preconnectedSpace_iff.mpr ‹PreconnectedSpace X›
  have := GDeltaSpace.of_perfectlyNormal (X := SeparationQuotient X)
  have := SigmaDiscreteSpace.sigmaClosedDiscrete (X := SeparationQuotient X)
  have := SigmaClosedDiscreteSpace.weaklySigmaDiscrete (X := SeparationQuotient X)
  have := WeaklySigmaDiscreteSpace.ultranormal (X := SeparationQuotient X)
  apply SeparationQuotient.mk_eq_mk.mp
  by_contra hne
  obtain ⟨U, hu, hx, hy⟩ := UltranormalSpace.out _ _
    isClosed_singleton isClosed_singleton (disjoint_singleton.mpr hne)
  have he := hu.eq_univ ⟨_, hx (mem_singleton _)⟩
  exact hy (mem_singleton _) (he.symm ▸ mem_univ _)

/-- Connected open pseudometrizable neighbourhoods in a σ-discrete space are
indiscrete, so a basis of such neighbourhoods induces a partition topology. -/
theorem SigmaDiscreteSpace.partitionTopology_of_locallyPseudoMetrizable
    [SigmaDiscreteSpace X] [LocallyConnectedSpace X] [LocallyPseudoMetrizableSpace X] :
    PartitionTopologySpace X where
  closed U ho := by
    refine isClosed_of_closure_subset fun x hx ↦ ?_
    obtain ⟨B, hb, hB⟩ := LocallyPseudoMetrizableSpace.out x
    obtain ⟨V, hv, hvo, hxv, hvc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp inferInstance x _ hb
    have : SigmaDiscreteSpace V :=
      SigmaDiscreteSpace.of_injective continuous_subtypeVal Subtype.val_injective
    have : PseudoMetrizableSpace V := (IsEmbedding.inclusion hv).isInducing.pseudoMetrizableSpace
    have := isPreconnected_iff_preconnectedSpace.mp hvc.isPreconnected
    obtain ⟨y, hy, hyu⟩ := mem_closure_iff.mp hx V hvo hxv
    exact (inseparable (⟨x, hxv⟩ : V) ⟨y, hy⟩).mem_open_iff
      (ho.preimage continuous_subtypeVal) |>.mpr hyu

end TopologyByExample
