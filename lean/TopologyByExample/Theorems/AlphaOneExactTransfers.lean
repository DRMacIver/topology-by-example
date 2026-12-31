/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneExactSeparation
public import TopologyByExample.Theorems.AlphaOneExactSaturation
public import TopologyByExample.Theorems.AlphaOneCoverTests
public import TopologyByExample.Theorems.ClosedCompactSaturations
public import TopologyByExample.Theorems.RelativeClosedPoints
import all TopologyByExample.Theorems.AlphaTypeOneTests
import TopologyByExample.Theorems.NodecCompact
import TopologyByExample.Theorems.PairVectors
import TopologyByExample.Theorems.QuasiSoberCompactOpenBasis
import TopologyByExample.Theorems.SparseTwin051
import TopologyByExample.Theorems.TinyBundle057

/-!
# Compact closures and transfers to one-point compactifications

The same compact-closure condition applies to compact Hausdorff domain
tests, coherence and well-filteredness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OnePointTests

open CompactTests Alpha

variable {X : Type*} [TopologicalSpace X]

/-- The three transfers supplied by compact closures. -/
structure ClosureTransfers (X : Type*) [TopologicalSpace X] : Prop where
  /-- Preserve the coincidence test. -/
  two : KTwoHausdorff X → KTwoHausdorff (OnePoint X)
  /-- Preserve compactness of binary intersections of compact saturated sets. -/
  coherent : CoherentSpace X → CoherentSpace (OnePoint X)
  /-- Preserve the filtered family test. -/
  filtered : WellFilteredSpace X → WellFilteredSpace (OnePoint X)

/-- Transfer all three properties via the common compact-closure hypothesis. -/
theorem transfers (h : ∀ C : Set X, IsCompact C → IsCompact (closure C)) :
    ClosureTransfers X :=
  ⟨fun _ ↦ two_of_closure h, fun _ ↦ coherent_of_closure h, fun _ ↦ filtered_of_closure h⟩

/-- A compact set is covered by finitely many open sets with compact closures. -/
theorem relative [LocallyRelativelyCompactSpace X] : ClosureTransfers X := by
  refine transfers fun _ hk ↦ ?_
  obtain ⟨_, -, hs, hc⟩ := SatJ.exists_open_compact_closure hk
  exact hc.of_isClosed_subset isClosed_closure (closure_mono hs)

/-- Compact saturations are closed in the presence of compact generation. -/
theorem generated [R0Space X] [CoherentSpace X] [WellFilteredSpace X]
    [CompactlyGeneratedSpace X] : CoherentSpace (OnePoint X) ∧ WellFilteredSpace (OnePoint X) := by
  have h := transfers (X := X) fun _ ↦
    isCompact_closure_of_r0_coherent_wellFiltered_compactlyGenerated
  exact ⟨h.coherent inferInstance, h.filtered inferInstance⟩

/-- The conditions are automatic in a KC space. -/
theorem kc [KCSpace X] : CoherentSpace (OnePoint X) ∧ WellFilteredSpace (OnePoint X) := by
  have h := transfers (X := X) fun _ hk ↦ (KCSpace.isClosed_of_isCompact _ hk).closure_eq.symm ▸ hk
  exact ⟨h.coherent coherentSpace_of_kcSpace, h.filtered wellFilteredSpace_of_kcSpace⟩

/-- The same conclusion holds for preregular spaces. -/
theorem preregular [R1Space X] : CoherentSpace (OnePoint X) ∧ WellFilteredSpace (OnePoint X) := by
  have h := transfers (X := X) fun _ hk ↦ hk.closure
  have := quasiSober_of_r1 (X := X)
  exact ⟨h.coherent R1Space.coherentSpace, h.filtered SatF.wellFilteredSpace_of_quasiSober⟩

section CountablyParacompact

variable [CountablyParacompactSpace X]

/-- Countable paracompactness reduces the hypothesis to closed countably compact sets. -/
theorem countable (h : ∀ F : Set X, IsClosed F → IsCountablyCompact F → IsCompact F) :
    ClosureTransfers X :=
  transfers fun _ hk ↦ h _ isClosed_closure
    (CountablyParacompactSpace.countablyCompact_closure hk)

/-- Use a sequence of open refinements finite at each point at some stage. -/
theorem submeta [SubmetacompactSpace X] : ClosureTransfers X :=
  countable fun _ ↦ compact_of_submeta

/-- Use a point-countable open refinement. -/
theorem metaLindelof [MetaLindelofSpace X] : ClosureTransfers X :=
  countable fun _ ↦ compact_of_meta

/-- Use finite discrete kernels on closed countably compact subsets. -/
theorem vanDouwen (h : VanDouwenDSpace X) : ClosureTransfers X :=
  countable fun _ ↦ h.compact_of_countablyCompact

/-- Use compactness of countably compact σ-discrete spaces. -/
theorem sigma [SigmaDiscreteSpace X] : ClosureTransfers X :=
  countable fun _ _ ↦ compact_sigma

/-- Use compactness of countably compact Δ-spaces. -/
theorem delta (h : DeltaSetSpace X) : ClosureTransfers X :=
  countable fun _ _ ↦ compact_delta h

/-- Use Chaber's theorem on compact closures. -/
theorem diagonal_test (h : IsGδ (diagonal X)) : ClosureTransfers X :=
  countable fun _ _ ↦ compact_diagonal h

/-- Apply compactness of countably compact nodec spaces. -/
theorem nodec (h : NodecSpace X) : ClosureTransfers X := by
  refine countable fun F _ hf ↦ ?_
  have := isCountablyCompact_iff_countablyCompactSpace.mp hf
  exact isCompact_iff_compactSpace.mpr (h.of_isEmbedding IsEmbedding.subtypeVal).compact

end CountablyParacompact

section ClosedPoints

open CollectionwiseHausdorffSpace

variable [CollectionwiseHausdorffSpace X]

/-- Countably compact closures supplied by closed specialisations. -/
theorem closed_points (h : ClosureCriteria X) : ClosureTransfers X :=
  transfers fun _ ↦ h.compactClosure_of_compact

/-- Submetacompactness supplies compact point closures. -/
theorem closed_submeta [T0Space X] [SubmetacompactSpace X] : ClosureTransfers X :=
  closed_points .submeta

/-- Countable metacompactness and a point-countable refinement suffice. -/
theorem closed_meta [T0Space X] [CountablyMetacompactSpace X] [MetaLindelofSpace X] :
    ClosureTransfers X :=
  closed_points .metaLindelof

/-- D-spaces have closed specialisations. -/
theorem closed_vanDouwen (h : VanDouwenDSpace X) : ClosureTransfers X :=
  closed_points (.dSpace h)

end ClosedPoints

end TopologyByExample.OnePointTests
