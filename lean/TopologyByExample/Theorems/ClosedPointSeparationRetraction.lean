/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableClosedPointSeparation
public import TopologyByExample.Theorems.ClosedPointSequentialCore
public import TopologyByExample.Theorems.CoreCompactConnectedCharts
public import TopologyByExample.Theorems.LocalProperties
import all TopologyByExample.Theorems.CurveTestsPoints
import TopologyByExample.Theorems.QuotientCoverTests
import TopologyByExample.Theorems.QuotientPseudoNormal
import TopologyByExample.Theorems.QuotientCoverProperties
import TopologyByExample.Theorems.LocalActionsLongRay
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ClosedPointCompactness
import TopologyByExample.Theorems.ClosedPointNetwork
import all TopologyByExample.Theorems.ClosedPointCurves
import TopologyByExample.Theorems.QuotientImplicationsMore
import TopologyByExample.Operators.KolmogorovQuotient
import Mathlib.Tactic.TypeStar

/-!
# Retractions under countable separation at closed points

Sequentiality makes the closed specialisation map continuous on the
Kolmogorov quotient. A second argument uses closed compact neighbourhoods
and separation of pairs of closed points. The Hausdorff retract then
detects path connectedness and common specialisations. Normality of
the quotient gives a retraction without any sequentiality assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace SeparationQuotient

namespace TopologyByExample.CountableClosedPointSeparation

open ClosedPointRetraction KolmogorovQuotient

variable {X : Type*} [TopologicalSpace X]

/-- On a sequential quotient the choice of closed specialisations is continuous. -/
theorem retraction [SequentialSpace X] (h : CountableClosedPointSeparation X)
    (hc : CompactPointClosures X) :
    Nonempty (ClosedPointRetraction (SeparationQuotient X)) := by
  have := sequentialSpace_iff.mpr (inferInstance : SequentialSpace X)
  have hp := (CompactPointClosures.quotient_iff.mpr hc).points
  choose r hr hr' using fun x ↦ hp x
  have hcont : Continuous r := CurveTests.Separates.continuous h
    continuous_id (fun x _ ↦ hp x) fun x ↦ ⟨hr x, hr' x⟩
  refine ⟨⟨fun x ↦ ⟨r x, hr x⟩, hcont.subtype_mk _, hr', ⟨fun p q hpq ↦ ?_⟩⟩⟩
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ :=
    CurveTests.Separates.pair h p.property q.property (fun e ↦ hpq (Subtype.ext e))
  exact ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' V, hu.preimage continuous_subtypeVal,
    hv.preimage continuous_subtypeVal, hx rfl, hy rfl, hd.preimage _⟩

/-- Pull compact neighbourhoods of closed points back through the retraction. -/
theorem relative [SequentialSpace X] (h : CountableClosedPointSeparation X)
    (hc : CompactPointClosures X) (hl : WeaklyLocallyCompactSpace X ∨ CoreCompactSpace X) :
    LocallyRelativelyCompactSpace X := by
  obtain ⟨r⟩ := h.retraction hc
  apply KolmogorovQuotient.locallyRelativelyCompactSpace_iff.mp
  exact r.relative (hl.imp weaklyLocallyCompactSpace_iff.mpr QuotientCoverTests.coreCompact_iff.mpr)

private theorem local_retraction [LocallyRelativelyCompactSpace X] [T0Space X]
    (h : CurveTests.Separates X) : Nonempty (ClosedPointRetraction X) := by
  have hc : CompactPointClosures X := isCompact_closure_singleton_of_locallyRelativelyCompact
  refine of_shrinking hc.closed fun p hp U hu hx ↦ ?_
  obtain ⟨K, hk, hpk, hcomp⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure p
  have hf := hcomp.inter_right hu.isClosed_compl
  have hs : SeparatedNhds {p} (closure K ∩ Uᶜ) := by
    rw [separatedNhds_iff_disjoint, hf.disjoint_nhdsSet_right]
    intro z hz
    obtain ⟨q, hq, hzq⟩ := hc.points z
    have hne : p ≠ q := fun he ↦ hz.2 (hzq.mem_open hu (he ▸ hx))
    obtain ⟨A, B, ha, hb, hpa, hqb, hd⟩ := h.pair hp hq hne
    rw [nhdsSet_singleton]
    exact Filter.disjoint_of_disjoint_of_mem hd (ha.mem_nhds (hpa rfl)) (hb.mem_nhds
      (hzq.mem_open hb (hqb rfl)))
  obtain ⟨V, W, hv, hw, hpv, hf', hd⟩ := hs
  refine ⟨V ∩ K, hv.inter hk, ⟨hpv rfl, hpk⟩, fun x hcl ↦ by_contra fun hn ↦ ?_⟩
  exact disjoint_left.mp (hd.closure_left hw) (closure_mono inter_subset_left hcl)
    (hf' ⟨closure_mono inter_subset_right hcl, hn⟩)

variable [LocallyRelativelyCompactSpace X]

/-- Separate a closed point from the compact part of the set to be avoided
inside a closed compact neighbourhood. -/
theorem retraction_of_local (h : CountableClosedPointSeparation X) :
    Nonempty (ClosedPointRetraction (SeparationQuotient X)) := by
  have := KolmogorovQuotient.locallyRelativelyCompactSpace_iff.mpr
    (inferInstance : LocallyRelativelyCompactSpace X)
  exact local_retraction h

private theorem weak : WeaklyLocallyCompactSpace (SeparationQuotient X) := by
  apply weaklyLocallyCompactSpace_iff.mpr
  constructor
  intro x
  obtain ⟨K, hk, -, hcomp⟩ := locallyRelativelyCompactSpace_iff_closed.mp
    (inferInstance : LocallyRelativelyCompactSpace X) x
  exact ⟨K, hcomp, hk⟩

variable [PreconnectedSpace X]

/-- A connected locally countable Hausdorff retract with compact neighbourhoods
has just one point when it is nonempty. -/
theorem ultra_of_locallyCountable [LocallyCountableSpace X] (h : CountableClosedPointSeparation X) :
    UltraconnectedSpace X := by
  obtain ⟨r⟩ := h.retraction_of_local
  let Y := Points (SeparationQuotient X)
  have := KolmogorovQuotient.preconnectedSpace_iff.mpr (inferInstance : PreconnectedSpace X)
  have := weak (X := X)
  have : PreconnectedSpace Y := r.preconnected
  have : T2Space Y := r.t2
  have : WeaklyLocallyCompactSpace Y := r.weaklyLocallyCompact
  have : LocallyCountableSpace (SeparationQuotient X) :=
    LocallyCountableSpace.of_embedding isEmbedding_mkSection
  have : LocallyCountableSpace Y := LocallyCountableSpace.of_embedding IsEmbedding.subtypeVal
  have : CompletelyRegularSpace Y := r.completelyRegular
  have : ZeroDimensionalSpace Y := zeroDimensional_of_locallyCountable_completelyRegular
  have eq (p q : Y) : p = q := by
    by_contra hn
    obtain ⟨A, ha, hp, hs⟩ := exists_isClopen_mem_of_isOpen
      (isClosed_singleton (x := q)).isOpen_compl (show p ∈ ({q} : Set Y)ᶜ from hn)
    exact hs (ha.eq_univ ⟨p, hp⟩ ▸ mem_univ q) rfl
  apply KolmogorovQuotient.ultraconnectedSpace_iff.mp
  refine ⟨fun x y ↦ ⟨(r.r x).val, (r.specializes x).mem_closure, ?_⟩⟩
  rw [eq (r.r x) (r.r y)]
  exact (r.specializes y).mem_closure

/-- The closed-point retract has locally metrisable charts. Its paths pull
back, up to homotopy, to the original space. -/
theorem path [LocallyConnectedSpace X] [SigmaLocallyFiniteNetwork X]
    (h : CountableClosedPointSeparation X) : PathPreconnectedSpace X := by
  obtain ⟨r⟩ := h.retraction_of_local
  let Y := Points (SeparationQuotient X)
  have := KolmogorovQuotient.preconnectedSpace_iff.mpr (inferInstance : PreconnectedSpace X)
  have := locallyConnectedSpace_iff.mpr (inferInstance : LocallyConnectedSpace X)
  have := weak (X := X)
  have : T2Space Y := r.t2
  have : PreconnectedSpace Y := r.preconnected
  have : LocallyConnectedSpace Y := r.locallyConnected
  have : WeaklyLocallyCompactSpace Y := r.weaklyLocallyCompact
  have : CoreCompactSpace Y := coreCompactSpace_of_locallyCompactSpace
  have : SigmaLocallyFiniteNetwork (SeparationQuotient X) :=
    SigmaLocallyFiniteNetwork.of_isInducing isInducing_mkSection
  have : SigmaLocallyFiniteNetwork Y :=
    SigmaLocallyFiniteNetwork.of_isInducing IsEmbedding.subtypeVal.isInducing
  have : LocallyPseudoMetrizableSpace Y :=
    QuotientImplications.locallyPseudoMetrizableSpace_of_coreCompact_network
  have : LocallyPathConnectedSpace Y :=
    CoreCompactSpace.locallyPathConnected_of_locallyPseudoMetrizable
  have hy : PathPreconnectedSpace Y := pathPreconnectedSpace_of_locallyPathConnectedSpace
  apply KolmogorovQuotient.pathPreconnectedSpace_iff.mp
  obtain ⟨H⟩ := r.homotopyEquiv.left_inv
  refine ⟨fun x y ↦ ⟨(H.evalAt x).symm.trans ?_⟩⟩
  exact (((hy.joined (r.r x) (r.r y)).somePath.map continuous_subtypeVal).trans (H.evalAt y))

end TopologyByExample.CountableClosedPointSeparation

namespace TopologyByExample.CompactPointClosures

open KolmogorovQuotient

variable {X : Type*} [TopologicalSpace X] [NormalSpace X] (hc : CompactPointClosures X)
include hc

/-- Normality descends to the quotient, where we can shrink around closed points. -/
theorem relative_of_normal (hl : WeaklyLocallyCompactSpace X ∨ CoreCompactSpace X) :
    LocallyRelativelyCompactSpace X := by
  have := KolmogorovQuotient.normalSpace_iff.mpr (inferInstance : NormalSpace X)
  have := PseudonormalSpace.of_normal (X := SeparationQuotient X)
  obtain ⟨r⟩ := ClosedPointRetraction.of_pseudonormal (quotient_iff.mpr hc).closed
  apply KolmogorovQuotient.locallyRelativelyCompactSpace_iff.mp
  exact r.relative (hl.imp weaklyLocallyCompactSpace_iff.mpr QuotientCoverTests.coreCompact_iff.mpr)

/-- The quotient is a pseudonormal D-space with the same network property. -/
theorem subparacompact_of_normal [SigmaLocallyFiniteNetwork X] : SubparacompactSpace X := by
  have := KolmogorovQuotient.normalSpace_iff.mpr (inferInstance : NormalSpace X)
  have := PseudonormalSpace.of_normal (X := SeparationQuotient X)
  have := sigmaLocallyFiniteNetwork_iff.mpr (inferInstance : SigmaLocallyFiniteNetwork X)
  exact subparacompactSpace_iff.mp (ClosedPointRetraction.subparacompact_network
    (quotient_iff.mpr hc).vanDouwen_of_network)

end TopologyByExample.CompactPointClosures
