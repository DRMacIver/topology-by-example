/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneCoverClosed
public import TopologyByExample.Theorems.AlphaOneCoverFan
public import TopologyByExample.Theorems.AlphaTypeOneNodec
import all TopologyByExample.Theorems.AlphaTypeOneTests

/-!
# Applying the closed countably compact test

The same compactness hypothesis on closed subspaces gives five kinds
of preservation results. Radiality and fan tightness use extra hypotheses
to ensure selection at the added point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.Alpha

/-- Consequences for one-point compactification of compactness of every
closed countably compact subspace. -/
structure CoverTransfers (X : Type*) [TopologicalSpace X] : Prop where
  /-- Countable tightness transfers. -/
  tight : CountablyTightSpace X → CountablyTightSpace (OnePoint X)
  /-- Sequentiality transfers. -/
  sequential : SequentialSpace X → SequentialSpace (OnePoint X)
  /-- Pseudoradiality transfers. -/
  pseudo : RadialMore.Pseudo X → RadialMore.Pseudo (OnePoint X)
  /-- Countable paracompactness or normality with R₀ gives radiality at infinity. -/
  radial : (CountablyParacompactSpace X ∨ NormalSpace X ∧ R0Space X) →
    RadialSpace X → RadialSpace (OnePoint X)
  /-- With the fourth α-property we can thin any family to individual points at infinity. -/
  fan : ∀ r : CoverGames.Size, (CountablyParacompactSpace X ∨ NormalSpace X ∧ R0Space X) →
    Space .four (OnePoint X) → FanTightness r X → FanTightness r (OnePoint X)

variable {X : Type*} [TopologicalSpace X]

/-- Apply the countable tests, and use the Fréchet selection argument for
the remaining two conclusions. -/
theorem cover_transfers
    (hc : ∀ F : Set X, IsClosed F → IsCountablyCompact F → IsCompact F) :
    CoverTransfers X := by
  obtain ⟨ht, hs, hp⟩ := countable_onePoint_test hc
  exact ⟨ht, hs, hp, fun h ↦ radial_onePoint_of_escape fun _ ↦ escape_onePoint h hc,
    fun _ h ↦ fan_onePoint_of_escape fun _ ↦ escape_onePoint h hc⟩

/-- Countably compact subsets of closed submetacompact subspaces suffice. -/
theorem transfers_submeta [SubmetacompactSpace X] : CoverTransfers X :=
  cover_transfers fun _ ↦ compact_of_submeta

/-- Use point-countable refinements on closed subspaces. -/
theorem transfers_meta [MetaLindelofSpace X] : CoverTransfers X :=
  cover_transfers fun _ ↦ compact_of_meta

/-- Use finite discrete kernels on closed countably compact subspaces. -/
theorem transfers_d (h : VanDouwenDSpace X) : CoverTransfers X :=
  cover_transfers fun _ ↦ h.compact_of_countablyCompact

/-- Use the countable cover by discrete subspaces. -/
theorem transfers_sigma [SigmaDiscreteSpace X] : CoverTransfers X :=
  cover_transfers fun _ _ ↦ compact_sigma

/-- Use compactness of countably compact Δ-spaces. -/
theorem transfers_delta (h : DeltaSetSpace X) : CoverTransfers X :=
  cover_transfers fun _ _ ↦ compact_delta h

/-- Apply Chaber's theorem on each closed countably compact subspace. -/
theorem transfers_diagonal (h : IsGδ (diagonal X)) : CoverTransfers X :=
  cover_transfers fun _ _ ↦ compact_diagonal h

/-- Closed countably compact nodec subspaces are compact. -/
theorem transfers_nodec (h : NodecSpace X) : CoverTransfers X := by
  apply cover_transfers
  intro F _ hf
  have := isCountablyCompact_iff_countablyCompactSpace.mp hf
  exact isCompact_iff_compactSpace.mpr (h.of_isEmbedding IsEmbedding.subtypeVal).compact

/-- Strong KC on the compactification closes up countably compact subsets. -/
theorem transfers_strongKC [StronglyKCSpace (OnePoint X)] : CoverTransfers X := by
  apply cover_transfers
  intro F _ hf
  exact (isClosed_image_coe.mp
    (StronglyKCSpace.out _ (hf.image OnePoint.continuous_coe))).2

/-- Closed subspaces of a Lindelöf space are Lindelöf. -/
theorem transfers_lindelof [LindelofSpace X] : CoverTransfers X :=
  cover_transfers fun _ hf h ↦ hf.isLindelof.isCompact h

end TopologyByExample.Alpha
