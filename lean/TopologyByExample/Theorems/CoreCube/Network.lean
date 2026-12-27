/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.BaseNetwork

/-!
# A k-network for the entire space

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

namespace Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

/-- The two attached spaces are closed, so compact tests on them require
only their own k-networks. -/
theorem network [SecondCountableTopology A.B] [CountableKNetwork S] [CountableKNetwork T] :
    CountableKNetwork (Space A S T) := by
  obtain ⟨B, hc, hb⟩ := base_network (A := A) (S := S) (T := T)
  obtain ⟨L, hl, hL⟩ := CountableKNetwork.pseudobase (X := S)
  obtain ⟨R, hr, hR⟩ := CountableKNetwork.pseudobase (X := T)
  let join (P : Set S) (Q : Set T) : Set (Space A S T) := left '' P ∪ right '' Q
  apply CountableKNetwork.of_pseudobase (hc.image2 (hl.image2 hr join) (· ∪ ·))
  intro K hk U hu hku
  obtain ⟨V, hv, hvu, hvb, hvr⟩ := hb K hk U hu hku
  obtain ⟨P, hp, hkp, hpu⟩ := hL _ (closed_left.isCompact_preimage hk) _
    (open_iff.mp hu).first (preimage_mono hku)
  obtain ⟨Q, hq, hkq, hqu⟩ := hR _ (closed_right.isCompact_preimage hk) _
    (open_iff.mp hu).second (preimage_mono hku)
  refine ⟨_, ⟨V, hv, _, ⟨P, hp, Q, hq, rfl⟩, rfl⟩, ?_,
    union_subset hvu (union_subset (image_subset_iff.mpr hpu) (image_subset_iff.mpr hqu))⟩
  rintro (b | ⟨r, i⟩ | s | t) hx
  · exact .inl (hvb b hx)
  · exact .inl (hvr r i hx)
  · exact .inr (.inl ⟨s, hkp hx, rfl⟩)
  · exact .inr (.inr ⟨t, hkq hx, rfl⟩)

end Space

end TopologyByExample.CoreCube
