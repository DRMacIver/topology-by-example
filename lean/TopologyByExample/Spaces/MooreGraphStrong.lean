/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise

/-!
# A strong development gives a compatible metric

At each point of a discrete family choose a stage at which all the
cover members meeting the chosen neighbourhood avoid the other sets.
Comparing two stages proves disjointness of the expansions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs

open Set Topology TopologicalSpace

/-- Decreasing open neighbourhoods for which the stars of the chosen
neighbourhoods themselves refine arbitrary neighbourhoods. -/
structure Strong (X : Type) [TopologicalSpace X] where
  /-- The open neighbourhood assigned at a stage. -/
  G : ℕ → X → Set X
  /-- Each member is open. -/
  isOpen (n : ℕ) (x : X) : IsOpen (G n x)
  /-- Each member contains its centre. -/
  mem (n : ℕ) (x : X) : x ∈ G n x
  /-- Neighbourhoods decrease with the stage. -/
  anti (x : X) : Antitone fun n ↦ G n x
  /-- Every neighbourhood contains an entire star of a chosen member. -/
  refines (x : X) (U : Set X) : U ∈ 𝓝 x →
    ∃ n, ∀ y, (G n x ∩ G n y).Nonempty → G n y ⊆ U

namespace Strong

variable {X : Type} [TopologicalSpace X] (B : Strong X)

include B

theorem developable : Develop.Developable X := by
  refine ⟨B.G, fun n x ↦ ⟨B.isOpen n x, B.mem n x⟩, fun x U hu ↦ ?_⟩
  obtain ⟨n, hn⟩ := B.refines x U hu
  exact ⟨n, fun y hy ↦ hn y ⟨x, B.mem n x, hy⟩⟩

theorem collectionwiseNormal : CollectionwiseNormalSpace X := by
  refine ⟨fun S _ hd ↦ ?_⟩
  have exists_stage (i : S) (p : i.val) :
      ∃ n, ∀ j : S, ∀ q : j.val, (B.G n p.val ∩ B.G n q.val).Nonempty → i = j := by
    obtain ⟨U, hu, hp, hh⟩ := hd p.val
    obtain ⟨n, hn⟩ := B.refines p.val U (hu.mem_nhds hp)
    exact ⟨n, fun j q h ↦ hh i j ⟨_, hp, p.property⟩
      ⟨_, hn q.val h (B.mem _ _), q.property⟩⟩
  choose n hn using exists_stage
  let U (i : S) := ⋃ p : i.val, B.G (n i p) p.val
  refine ⟨U, fun _ ↦ isOpen_iUnion fun _ ↦ B.isOpen _ _, ?_, ?_⟩
  · exact fun i p hp ↦ mem_iUnion.mpr ⟨⟨p, hp⟩, B.mem _ _⟩
  intro i j hij
  refine disjoint_left.mpr fun z hz hw ↦ ?_
  obtain ⟨p, hp⟩ := mem_iUnion.mp hz
  obtain ⟨q, hq⟩ := mem_iUnion.mp hw
  rcases le_total (n i p) (n j q) with h | h
  · exact hij (hn i p j q ⟨z, hp, B.anti _ h hq⟩)
  exact hij.symm (hn j q i p ⟨z, hq, B.anti _ h hp⟩)

/-- Bing's criterion applied to the strong development. -/
theorem metrizable [T1Space X] : MetrizableSpace X := by
  have := B.collectionwiseNormal
  have := B.developable
  exact metrizable_of_collectionwise_developable

end Strong

end TopologyByExample.MooreGraphs
