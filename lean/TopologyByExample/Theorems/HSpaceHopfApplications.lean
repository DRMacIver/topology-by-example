/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.HSpaceHopfEuler
public import TopologyByExample.Theorems.CompactClosureTorsion
public import TopologyByExample.Theorems.CompactClosuresAndCuts
public import TopologyByExample.Theorems.EscapeTorsion
public import TopologyByExample.Theorems.SymmetricOrderTwoLifts
import all TopologyByExample.Theorems.PeanoRecognitionLocal

/-!
# Covering criteria for vanishing Euler characteristic

Use uniform order bounds from finite covering dimension or the
order-two refinement over compact supports in dimension at most one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.HSpaceEuler

open CWComplexes CWComplexes.Hopf.Split CoverSheetColour TailDimension

variable {X : Type*} [TopologicalSpace X] [PathPreconnectedSpace X]
  [AdmitsHSpaceStructure X] (hs : LocalHomotopy.SemiContractible X)
  (hn : ¬ RationallyAcyclicSpace X)

include hs hn

section FiniteDimension

variable [FiniteDimensionalSpace X]

/-- A bound on the order over each compact second countable image follows
from countable metacompactness and the meta-Lindelöf property. -/
theorem countably_metacompact [MetaLindelofSpace X] [CountablyMetacompactSpace X] :
    EulerCharacteristicZeroSpace X := by
  obtain ⟨d, hd⟩ := FiniteDimensionalSpace.out (X := X)
  exact hSpace_euler_of_supports hs hn (b := (d + 1) * (d + 2) - 1)
    (.of_images fun _ _ _ _ _ hf ↦ Escape.compact_image hd hf)

/-- Compact point closures also suffice under the meta-Lindelöf hypothesis. -/
theorem points [MetaLindelofSpace X] (hp : ∀ x : X, IsCompact (closure {x})) :
    EulerCharacteristicZeroSpace X := by
  obtain ⟨d, hd⟩ := FiniteDimensionalSpace.out (X := X)
  exact hSpace_euler_of_supports hs hn (b := (d + 1) * (d + 2) - 1)
    (.of_images fun _ _ _ _ _ hf ↦ Escape.compact_image_of_compact_points hp hd hf)

/-- Compact closures of simplex images give the bound by the dimension
of the ambient space. -/
theorem closures (hc : CyclicChains.CompactSimplexClosures X) :
    EulerCharacteristicZeroSpace X := by
  obtain ⟨d, hd⟩ := FiniteDimensionalSpace.out (X := X)
  exact hSpace_euler_of_supports hs hn (.of_closures hd hc)

/-- Countable paracompactness and submetacompactness make simplex
closures compact. -/
theorem paracompact_submeta [CountablyParacompactSpace X] [SubmetacompactSpace X] :
    EulerCharacteristicZeroSpace X :=
  closures hs hn fun _ t ↦ CountablyParacompactSpace.compactClosure_of_submeta
    (isCompact_range t.continuous)

/-- Countable paracompactness and the D-space property make simplex
closures compact. -/
theorem paracompact_kernel [CountablyParacompactSpace X] (hd : VanDouwenDSpace X) :
    EulerCharacteristicZeroSpace X :=
  closures hs hn fun _ t ↦ CountablyParacompactSpace.compactClosure_of_dSpace hd
    (isCompact_range t.continuous)

end FiniteDimension

section OrderTwo

private theorem order_two (h : ∀ K : Set X, IsCompact K → BoundedRefinements K 1) :
    EulerCharacteristicZeroSpace X :=
  hSpace_euler_of_supports hs hn (b := 1) (.of_images fun _ _ _ _ _ hf ↦
    h _ (isCompact_range hf))

variable [DimAtMostOneSpace X]

/-- With symmetric specialization the order-two bound holds on every compact set. -/
theorem symmetric [R0Space X] : EulerCharacteristicZeroSpace X :=
  order_two hs hn refine_of_r0

/-- Submetacompactness gives the order-two bound on every compact set. -/
theorem submeta [SubmetacompactSpace X] : EulerCharacteristicZeroSpace X :=
  order_two hs hn (refine_compact isCompact_closure_singleton_of_submetacompact
    fun _ ↦ compact_of_submeta)

/-- The D-space property gives the order-two bound on every compact set. -/
theorem kernel (hd : VanDouwenDSpace X) : EulerCharacteristicZeroSpace X :=
  order_two hs hn (refine_compact (compact_singleton_of_dSpace hd)
    fun _ ↦ hd.compact_of_countablyCompact)

end OrderTwo

end TopologyByExample.HSpaceEuler
