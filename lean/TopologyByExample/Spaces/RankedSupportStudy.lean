/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSupportBands
public import TopologyByExample.Spaces.RankedSupportExamples
public import TopologyByExample.Theorems.SparseCubeClosedCover

/-!
# Countably closed covers and the ranked support examples

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.RankedSupports

open Cardinal Cardinals

/-- The Boolean ring of admitted supports is Lindelöf, has no identity,
and fails the D-property. -/
theorem ideal_properties :
    IsTopologicalRing RankedIdeal.ring ∧ (∀ x : RankedIdeal.ring, x * x = x) ∧
    (¬∃ e : RankedIdeal.ring, ∀ x : RankedIdeal.ring, e * x = x) ∧
    LindelofSpace RankedIdeal.Space ∧ ¬VanDouwenDSpace RankedIdeal.Space :=
  ⟨RankedIdeal.topologicalRing, RankedIdeal.idempotent, RankedIdeal.no_identity,
    RankedIdeal.lindelof, RankedIdeal.not_vanDouwenDSpace⟩

namespace Mixed

variable {J : Type} [Countable J] (k : J → Bool)

/-- Every separable subspace has a countable base. -/
theorem second (A : Set (Mixed k)) [SeparableSpace A] : SecondCountableTopology A :=
  (model k).second A

/-- An increasing open family along a countably closed order has a member
covering the whole product if it covers above each condition. -/
theorem closed_cover {P : Type*} [Preorder P] (h : SparseCube.ChainBounds P)
    {U : P → Set (Mixed k)} (hm : Monotone U) (ho : ∀ p, IsOpen (U p))
    (hd : ∀ p x, ∃ q ≥ p, x ∈ U q) : ∃ q, U q = Set.univ := by
  have := lindelof k
  exact SparseCube.Model.closed_cover (truncates k) h hm ho hd

variable [Nonempty J]

/-- Local π-character is maximal at every point. -/
theorem local_pi (x : Mixed k) : localPiCharacter (Mixed k) x = 𝔠 :=
  (model k).local_pi (index_card k) x

end Mixed

/-- The original ranked support space is proximal. -/
theorem proximal : ProximalSpace Space :=
  (ProximalSpace.invariant single).mp (Mixed.proximal _)

/-- The original space also has a rational factor. -/
theorem rational_factor :
    ∃ Z : Type, ∃ _ : TopologicalSpace Z, Nonempty Z ∧ T2Space Z ∧ Nonempty (Space ≃ₜ ℚ × Z) := by
  obtain ⟨Z, t, h, hs, ⟨e⟩⟩ := Mixed.rational_factor (fun _ : Unit ↦ false)
  exact ⟨Z, t, h, hs, ⟨single.symm.trans e⟩⟩

end TopologyByExample.RankedSupports
