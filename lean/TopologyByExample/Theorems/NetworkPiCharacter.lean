/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.OrbitInteriors
import Mathlib.Tactic.TypeStar

/-!
# Countable character on a dense set

Away from the boundaries of the network closures, their interiors give local bases
by semiregularity. Countable tightness then gives countable local π-bases everywhere.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.NetworkPiCharacter

variable {X : Type*} [TopologicalSpace X]

/-- In a semiregular Baire space with a σ-locally finite network, the points
with countable neighbourhood bases are dense. -/
theorem dense [BaireSpace X] [SemiregularSpace X] [SigmaLocallyFiniteNetwork X] :
    Dense {x : X | (𝓝 x).IsCountablyGenerated} := by
  obtain ⟨N, hn, hf⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  refine (OrbitInteriors.dense_off_boundaries_of_closures hf).mono fun x hx ↦ ?_
  have hc : {A ∈ ⋃ n, N n | x ∈ A}.Countable := by
    refine (countable_iUnion fun n ↦ ((hf n).point_finite x).countable.image
      (fun A : N n ↦ (A : Set X))).mono ?_
    rintro A ⟨ha, hxa⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp ha
    exact mem_iUnion.mpr ⟨n, ⟨A, hn⟩, hxa, rfl⟩
  refine HasCountableBasis.isCountablyGenerated (s := fun A ↦ interior (closure A))
    (p := fun A ↦ A ∈ ⋃ n, N n ∧ x ∈ A) ⟨⟨fun U ↦ ⟨fun hu ↦ ?_, ?_⟩⟩, hc⟩
  · obtain ⟨V, hv, hxv, hvu⟩ := SemiregularSpace.isTopologicalBasis.mem_nhds_iff.mp hu
    have hr : IsRegularOpen V := hv
    obtain ⟨A, ha, hxa, hav⟩ := hn x V hr.isOpen hxv
    exact ⟨A, ⟨ha, hxa⟩, (interior_mono (closure_mono hav)).trans
      ((isRegularOpen_iff.mp hr).subset.trans hvu)⟩
  · rintro ⟨A, ⟨ha, hxa⟩, hsub⟩
    exact mem_of_superset (isOpen_interior.mem_nhds (hx A ha (subset_closure hxa))) hsub

/-- A dense set of points of countable character suffices for countable π-character
in any countably tight space. -/
theorem of_dense [CountablyTightSpace X] (hd : Dense {x : X | (𝓝 x).IsCountablyGenerated}) :
    CountablePiCharacter X := by
  constructor
  intro x
  obtain ⟨C, hsub, hc, hx⟩ := CountablyTightSpace.out _ _ (hd x)
  have : Countable C := hc.to_subtype
  have hb (y : C) : ∃ u : ℕ → Set X, (𝓝 (y : X)).HasAntitoneBasis u := by
    have : (𝓝 (y : X)).IsCountablyGenerated := hsub y.property
    exact exists_antitone_basis _
  choose u hu using hb
  refine ⟨⋃ y : C, range (fun n ↦ interior (u y n)), ⟨?_, ?_⟩,
    countable_iUnion fun _ ↦ countable_range _⟩
  · intro U hU
    obtain ⟨y, n, rfl⟩ := mem_iUnion.mp hU
    exact ⟨isOpen_interior, y, mem_interior_iff_mem_nhds.mpr ((hu y).mem n)⟩
  intro V hv hxv
  obtain ⟨y, hy, hyc⟩ := mem_closure_iff.mp hx V hv hxv
  obtain ⟨n, hn⟩ := (hu ⟨y, hyc⟩).mem_iff.mp (hv.mem_nhds hy)
  exact ⟨_, mem_iUnion.mpr ⟨⟨y, hyc⟩, n, rfl⟩, interior_subset.trans hn⟩

/-- Countable tightness extends the dense-set result to countable π-character everywhere. -/
theorem countablePiCharacter [BaireSpace X] [SemiregularSpace X] [SigmaLocallyFiniteNetwork X]
    [CountablyTightSpace X] : CountablePiCharacter X :=
  of_dense dense

end TopologyByExample.NetworkPiCharacter
