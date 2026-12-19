/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DimensionOneTorsion
public import TopologyByExample.Theorems.FiniteClosedSpecialisations
public import TopologyByExample.Theorems.DimensionOneCompactSupports
public import TopologyByExample.Theorems.TwoShrinkings
import all TopologyByExample.Theorems.PeanoRecognitionLocal
import TopologyByExample.Theorems.CountablyParacompactRelative

/-!
# Local control of paths and torsion in dimension one

Compact point closures and compactness of closed countably compact sets
give order-two refinements on the supports of the periodic comparison.
The local charts may come from simple connectivity of neighbourhoods,
semilocal contractibility, or local path connectedness combined with
semilocal simple connectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.TailDimension

open CWComplexes

variable {X : Type*} [TopologicalSpace X] [DimAtMostOneSpace X]

/-- Refine a neighbourhood assignment on any compact set with multiplicity
at most two throughout the space. -/
theorem refine_compact (hp : ∀ x : X, IsCompact (closure ({x} : Set X)))
    (hc : ∀ H : Set X, IsClosed H → IsCountablyCompact H → IsCompact H)
    (K : Set X) (hk : IsCompact K) : CoverSheetColour.BoundedRefinements K 1 := by
  classical
  exact boundedRefinements hk fun _ hd hf he ↦ bounded_core_of_compact_points hp hc hd hf he hk

/-- Pull local charts back to order-two covers of the compact supports. -/
theorem torsionFree (hp : ∀ x : X, IsCompact (closure ({x} : Set X)))
    (hc : ∀ {H : Set X}, IsClosed H → IsCountablyCompact H → IsCompact H)
    (hs : SemilocallySimple X) : TorsionFreeFundamentalGroupSpace X :=
  CyclicChains.torsionFree_dimOne_of_refinements hs (refine_compact hp fun _ ↦ hc)

section

variable [CountablyMetacompactSpace X] [MetaLindelofSpace X]

/-- Local path connectedness and torsion in countably metacompact meta-Lindelöf spaces. -/
theorem meta_path [LocallyPathConnectedSpace X] (h : LocalHomotopy.SemiSimple X) :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree isCompact_closure_singleton_of_meta_countablyMetacompact
    compact_of_meta (PolishSpaces.trivial_paths h)

/-- Simply connected neighbourhoods and torsion in countably metacompact meta-Lindelöf spaces. -/
theorem meta_weak (h : LocalHomotopy.WeakLocalSimple X) :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree isCompact_closure_singleton_of_meta_countablyMetacompact
    compact_of_meta (SemilocallySimple.of_weak h)

/-- Semilocal contractibility and torsion in countably metacompact meta-Lindelöf spaces. -/
theorem meta_contract (h : LocalHomotopy.SemiContractible X) :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree isCompact_closure_singleton_of_meta_countablyMetacompact
    compact_of_meta (SemilocallySimple.of_semiContractible h)

end

section

variable [SubmetacompactSpace X]

/-- Local path connectedness and torsion in submetacompact spaces. -/
theorem submeta_path [LocallyPathConnectedSpace X] (h : LocalHomotopy.SemiSimple X) :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree isCompact_closure_singleton_of_submetacompact
    compact_of_submeta (PolishSpaces.trivial_paths h)

/-- Simply connected neighbourhoods and torsion in submetacompact spaces. -/
theorem submeta_weak (h : LocalHomotopy.WeakLocalSimple X) :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree isCompact_closure_singleton_of_submetacompact
    compact_of_submeta (SemilocallySimple.of_weak h)

/-- Semilocal contractibility and torsion in submetacompact spaces. -/
theorem submeta_contract (h : LocalHomotopy.SemiContractible X) :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree isCompact_closure_singleton_of_submetacompact
    compact_of_submeta (SemilocallySimple.of_semiContractible h)

end

section

variable (hd : VanDouwenDSpace X)

include hd

/-- Local path connectedness and torsion in D-spaces. -/
theorem kernel_path [LocallyPathConnectedSpace X] (h : LocalHomotopy.SemiSimple X) :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree (compact_singleton_of_dSpace hd)
    hd.compact_of_countablyCompact (PolishSpaces.trivial_paths h)

/-- Simply connected neighbourhoods and torsion in D-spaces. -/
theorem kernel_weak (h : LocalHomotopy.WeakLocalSimple X) :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree (compact_singleton_of_dSpace hd)
    hd.compact_of_countablyCompact (SemilocallySimple.of_weak h)

/-- Semilocal contractibility and torsion in D-spaces. -/
theorem kernel_contract (h : LocalHomotopy.SemiContractible X) :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree (compact_singleton_of_dSpace hd)
    hd.compact_of_countablyCompact (SemilocallySimple.of_semiContractible h)

end

end TopologyByExample.TailDimension
