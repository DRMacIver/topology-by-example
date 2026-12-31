/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaScatteredHalf
public import TopologyByExample.Theorems.AlphaScatteredTrace
public import TopologyByExample.Theorems.AlphaScatteredLocal
import TopologyByExample.Theorems.Subspaces.Selection
import TopologyByExample.Theorems.Subspaces.Saturation
import TopologyByExample.Theorems.LindelofRelative
import TopologyByExample.Theorems.TinyBundle026
import TopologyByExample.Theorems.CoreCompactFan
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Local countability of the nonisolated subspace

Each covering hypothesis passes to the closed T₁ subspace of
nonisolated points. The weak base and fan tightness tests can then
be used in the original space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.RadialMore.Weak

open CoverGames CardinalCharacteristics

variable {X : Type*} [TopologicalSpace X] [Weak X] [WeaklySigmaDiscreteSpace X]

/-- Apply the compact trace argument in the closed subspace. -/
theorem local_half_k_menger (ht : THalfSpace X) (h : Wins .compact .fin .sequence X) :
    LocallyCountableSpace {x : X | ¬IsOpen ({x} : Set X)} := by
  apply local_half ht
  intro S hs hw ht hd
  have := countable_layers_of_k_menger (h.of_closedEmbedding hs.isClosedEmbedding_subtypeVal)
  exact LocallyCountableSpace.of_countable

/-- Pull the relatively compact pieces back to the closed subspace. -/
theorem local_half_sigma [SigmaRelative X] (ht : THalfSpace X) :
    LocallyCountableSpace {x : X | ¬IsOpen ({x} : Set X)} := by
  apply local_half ht
  intro S hs hw ht hd
  have : SigmaRelative S := SigmaRelative.preimage hs.isClosedEmbedding_subtypeVal.isProperMap
  have := countable_layers_of_sigma (X := S)
  exact LocallyCountableSpace.of_countable

/-- The neighbourhoods can be counted inside the closed subspace. -/
theorem local_half_compact [WeaklyLocallyCompactSpace X] (ht : THalfSpace X) :
    LocallyCountableSpace {x : X | ¬IsOpen ({x} : Set X)} := by
  apply local_half ht
  intro S hs hw ht hd
  have := hs.weaklyLocallyCompactSpace
  constructor
  intro x
  obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds x
  exact ⟨K, hn, compact_layers_of_local K hk⟩

/-- Core-compactness supplies countable neighbourhoods by interpolation. -/
theorem local_half_core [CoreCompactSpace X] (ht : THalfSpace X) :
    LocallyCountableSpace {x : X | ¬IsOpen ({x} : Set X)} := by
  apply local_half ht
  intro S hs hw ht hd
  have : CoreCompactSpace S := Subspaces.coreCompact IsEmbedding.subtypeVal
    hs.isClosedEmbedding_subtypeVal.isClosed_range.isLocallyClosed
  exact locally_countable_layers_of_core

/-- In the core-compact case the weak base already supplies countable
tightness, which implies countable fan tightness. -/
theorem first_half_core [CoreCompactSpace X] (ht : THalfSpace X) :
    FirstCountableTopology X := by
  have : SequentialSpace X := RadialMore.sequential
  have : CountablyTightSpace X := CompactHausdorff.sequential_countablyTight
  exact (of_nonisolated (local_half_core ht)).1 CoreCompactSpace.fanTightness

/-- Use the bounding number to count the closed subspace. -/
theorem local_half_extent (ht : THalfSpace X)
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
    (hb : ¬ boundingNumber = aleph 1) :
    LocallyCountableSpace {x : X | ¬IsOpen ({x} : Set X)} := by
  apply local_half ht
  intro S hs hw ht hd
  have := countable_layers_of_extent
    (countableExtent_of_isClosedEmbedding hs.isClosedEmbedding_subtypeVal he) hb
  exact LocallyCountableSpace.of_countable

end TopologyByExample.RadialMore.Weak
