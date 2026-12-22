/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianOrbitIdeals
import TopologyByExample.Theorems.ArtinianHomotopy
import TopologyByExample.Theorems.LeafBundle001
import TopologyByExample.Theorems.TriageBatch4Theorems

/-!
# Noncompact components fixed by an abelian action

A noncompact normal Artinian space has a noncompact ultraconnected
component. If there are no isolated points, every component is invariant
under an abelian homeomorphism group. Coherence, countable compactness
and countability of the group then force a fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ArtinianSpace

variable {X : Type*} [TopologicalSpace X] [ArtinianSpace X]

private theorem noncompact_component (hn : ¬CompactSpace X) :
    ∃ p : X, ¬IsCompact (connectedComponent p) := by
  obtain ⟨F, hf, -, hc⟩ := finite_cofinal (univ : Set X)
  have := hf.to_subtype
  have he : ⋃ t : F, connectedComponent t.val = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨t, ht⟩ := hc x (mem_univ x)
    exact mem_iUnion.mpr ⟨t, ht.mem_closed isClosed_connectedComponent mem_connectedComponent⟩
  by_contra! h
  exact hn (isCompact_univ_iff.mp (he ▸ isCompact_iUnion fun t : F ↦ h t.val))

/-- A noncompact component is invariant under every homeomorphism,
whereas a fixed-point-free homeomorphism would have to move it. -/
theorem normal_fixed_of_no_isolated [NormalSpace X] [CountablyCompactSpace X]
    [CoherentSpace X] [AbelianHomeomorphismGroup X] [CountableHomeomorphismGroup X]
    (hn : ¬CompactSpace X) (ho : ¬HasIsolatedPoint X) :
    HomeomorphismFixedPointProperty X := by
  have := alexandrov (X := X)
  have : PSpace X := alexandrov_pSpace
  obtain ⟨p, hp⟩ := noncompact_component hn
  have := PSpace.ultraconnected_connectedComponent p
  have hc : IsClopen (connectedComponent p) :=
    ⟨isClosed_connectedComponent, isOpen_connectedComponent⟩
  have hu := (isConnected_connectedComponent (x := p)).nonempty
  constructor
  intro e
  by_contra! he
  obtain ⟨x, hx, hex⟩ := returns_to_open ho e hc.isOpen hu
  have hi := (isPreconnected_connectedComponent.image e e.continuous.continuousOn).subset_isClopen
    hc ⟨e x, mem_image_of_mem e hx, hex⟩
  refine moves_noncompact hu hp ?_ hc.isOpen he (fun _ h ↦ hi (mem_image_of_mem e h))
  exact fun _ hz ↦ (mem_nhdsKer_singleton.mp (hz mem_connectedComponent)).mem_closed
    hc.isClosed mem_connectedComponent

end TopologyByExample.ArtinianSpace
