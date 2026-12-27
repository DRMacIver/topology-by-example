/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle070
public import TopologyByExample.Theorems.Consolidated.AsphericalCW
public import TopologyByExample.Theorems.PromotedHurewiczAcyclicProof
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart02

/-!
# Whitehead's union theorem without connectedness

The path-class cover based at x need only cover the component of x.
It is simply connected, so the homological proof of Whitehead's union
theorem applies separately at every point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.AsphericalUnion

open AsphericalCW FinitePoset.EdgePath

variable {X : Type} [TopologicalSpace X] {U V : Set X}

/-- Whitehead's union theorem for a locally path-connected semilocally
simply connected space, with no global connectedness assumption. -/
theorem asphericalSpace_of_semilocal [LocallyPathConnectedSpace X] (hs : Semilocal X)
    (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    [AsphericalSpace U] [AsphericalSpace V] [AsphericalSpace (U ∩ V : Set X)]
    (iU : PiOneInjective U) (iV : PiOneInjective V) (iUV : PiOneInjective (U ∩ V)) :
    AsphericalSpace X where
  out x n hn := by
    have hp := PathCover.covering hs x
    have hsc := PathCover.simplyConnected_of_covering hp
    have ha := acyclicSpace_coveringSpace hU hV hUV iU iV iUV hp
    have := (hurewiczAcyclic _ ha hsc).out (⟨x, .refl x⟩ : PathCover x) n hn
    exact (CWComplexes.coveringHomotopyGroupEquiv hp ⟨x, .refl x⟩ hn).symm.injective.subsingleton

/-- For the topology of upper sets the principal open sets supply the
local hypotheses of Whitehead's theorem. -/
theorem asphericalSpace_of_upper [PartialOrder X] [Topology.IsUpperSet X]
    (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    [AsphericalSpace U] [AsphericalSpace V] [AsphericalSpace (U ∩ V : Set X)]
    (iU : PiOneInjective U) (iV : PiOneInjective V) (iUV : PiOneInjective (U ∩ V)) :
    AsphericalSpace X := by
  refine asphericalSpace_of_semilocal (fun x ↦ ?_) hU hV hUV iU iV iUV
  refine ⟨Ici x, (isOpen_Ici' x).mem_nhds self_mem_Ici, fun _ _ p q hp hq ↦ ?_⟩
  exact Path.Homotopic.Quotient.eq.mpr (homotopic_of_range_subset_Ici x p q
    (range_subset_iff.mpr hp) (range_subset_iff.mpr hq))

end TopologyByExample.AsphericalUnion
