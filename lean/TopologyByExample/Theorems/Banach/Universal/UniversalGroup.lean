/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Universal.HolderAction
public import TopologyByExample.Theorems.Banach.Universal.HolderHomeomorph
public import TopologyByExample.Theorems.Banach.Universal.InvariantMetric

/-!
# The universal Polish group of homeomorphisms of the Hilbert cube

Every second countable Hausdorff group embeds into the homeomorphism
group of the Hilbert cube with the compact-open topology. We use
a compatible right invariant metric and the induced action on a
Hilbert cube of Hölder functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample.Banach

attribute [local instance] homeomorphTopology

/-- **Uspenskij's universality theorem.** The compact-open homeomorphism
group of the Hilbert cube contains every second countable Hausdorff
topological group as a topological subgroup. -/
theorem exists_isEmbedding_homeomorph_hilbertCube (G : Type*) [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G] [SecondCountableTopology G] :
    ∃ e : G →* ((ℕ → unitInterval) ≃ₜ (ℕ → unitInterval)), IsEmbedding e := by
  obtain ⟨m, rfl, hb, hd⟩ := exists_rightInvariantMetric G
  let e := holderCube.homeomorph (G × ℕ)
  exact ⟨holderCube.representation hd e, holderCube.isEmbedding_representation hd e hb⟩

/-- The compact-open homeomorphism group of the Hilbert cube is Polish. -/
theorem polishSpace_homeomorph_hilbertCube :
    PolishSpace ((ℕ → unitInterval) ≃ₜ (ℕ → unitInterval)) :=
  polishSpace_homeomorph _

end TopologyByExample.Banach
