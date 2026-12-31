/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaScatteredNearby
public import TopologyByExample.Theorems.AlphaScatteredHistory
public import TopologyByExample.Theorems.THalfClosedPoints
import TopologyByExample.Theorems.Subspaces.LocallyClosed
import TopologyByExample.Theorems.Subspaces.Selection

/-!
# Fan tightness on T₁⁄₂ spaces with closed initial segments

The nonisolated points form a closed T₁ subspace. Countability results
for closed subspaces therefore give local bases in the original space,
even though there may be uncountably many isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RadialMore.Weak

open CoverGames

variable {X : Type*} [TopologicalSpace X] [Weak X] [WeaklySigmaDiscreteSpace X]

/-- Apply a local countability test to the closed T₁ subspace of
nonisolated points. -/
theorem local_half (h : THalfSpace X)
    (test : ∀ S : Set X, IsClosed S → Weak S → T1Space S →
      WeaklySigmaDiscreteSpace S → LocallyCountableSpace S) :
    LocallyCountableSpace {x : X | ¬IsOpen ({x} : Set X)} := by
  let D := {x : X | ¬IsOpen ({x} : Set X)}
  have hd : IsClosed D := by
    apply isOpen_compl_iff.mp
    refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ⟨{x}, singleton_subset_iff.mpr hx, ?_, rfl⟩
    exact not_not.mp hx
  refine test D hd (Subspaces.weaklyFirstCountable IsEmbedding.subtypeVal
    hd.isClosedEmbedding_subtypeVal.isClosed_range.isLocallyClosed) ?_
    (WeaklySigmaDiscreteSpace.of_injective continuous_subtypeVal Subtype.val_injective)
  constructor
  intro x
  have he : ({x} : Set D) = Subtype.val ⁻¹' {x.val} := by
    ext y
    exact Subtype.ext_iff
  rw [he]
  exact ((h x.val).resolve_left x.property).preimage continuous_subtypeVal

/-- If already on a closed T₁ subspace every point has countable
fan tightness, apply the successive game argument there. -/
theorem first_half_of_history [hf : FanTightness .fin X] (ht : THalfSpace X)
    (h : Wins .point .one .history X) : FirstCountableTopology X := by
  refine (of_nonisolated (local_half ht ?_)).1 hf
  intro S hs hw ht hd
  have : FanTightness .fin S := hf.of_isEmbedding IsEmbedding.subtypeVal
  have := countable_of_fan_rothberger (h.of_closedEmbedding hs.isClosedEmbedding_subtypeVal)
  exact LocallyCountableSpace.of_countable

end TopologyByExample.RadialMore.Weak
