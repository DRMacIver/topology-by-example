/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Bases
public import Mathlib.SetTheory.Cardinal.Order
public import Mathlib.Order.WellFounded
public import Mathlib.Data.Nat.Pairing

/-!
# Quasi-developments with a unique member at a point

Group the sets in one level by their first containing member of a second
level. At suitable levels all sets through a point have the same parent.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces

open Set TopologicalSpace

variable {X : Type} [TopologicalSpace X]

/-- A sequence of open families with arbitrarily small nonempty stars at every point. -/
def QuasiDevelopable (X : Type) [TopologicalSpace X] : Prop :=
  ∃ G : ℕ → Set (Set X), (∀ n, ∀ U ∈ G n, IsOpen U) ∧
    ∀ x : X, ∀ U, IsOpen U → x ∈ U →
      ∃ n, (∃ V ∈ G n, x ∈ V) ∧ ∀ V ∈ G n, x ∈ V → V ⊆ U

/-- Each point has arbitrarily small neighbourhoods which are the only members
of their levels through that point. -/
def UniqueLevels (D : ℕ → Set (Set X)) : Prop :=
  (∀ n, ∀ U ∈ D n, IsOpen U) ∧
    ∀ x : X, ∀ U, IsOpen U → x ∈ U →
      ∃ n, ∃ V ∈ D n, x ∈ V ∧ V ⊆ U ∧ ∀ W ∈ D n, x ∈ W → W = V

theorem UniqueLevels.quasi {D : ℕ → Set (Set X)} (h : UniqueLevels D) :
    QuasiDevelopable X := by
  refine ⟨D, h.1, fun x U hu hx ↦ ?_⟩
  obtain ⟨n, V, hv, hp, hs, he⟩ := h.2 x U hu hx
  exact ⟨n, ⟨V, hv, hp⟩, fun W hw h' ↦ (he W hw h').symm ▸ hs⟩

private def first (C : Set (Set X)) (W V : Set X) : Prop :=
  V ∈ C ∧ W ⊆ V ∧ ∀ U ∈ C, W ⊆ U → embeddingToCardinal V ≤ embeddingToCardinal U

private def group (C D : Set (Set X)) (V : Set X) : Set X :=
  ⋃₀ {W ∈ D | first C W V}

private theorem group_open {C D : Set (Set X)} (h : ∀ W ∈ D, IsOpen W) (V : Set X) :
    IsOpen (group C D V) :=
  isOpen_sUnion fun W hw ↦ h W hw.1

theorem QuasiDevelopable.unique {X : Type} [TopologicalSpace X] (h : QuasiDevelopable X) :
    ∃ D : ℕ → Set (Set X), UniqueLevels D := by
  obtain ⟨G, ho, hs⟩ := h
  refine ⟨fun n ↦ range (group (G (Nat.unpair n).1) (G (Nat.unpair n).2)),
    ?_, fun x U hu hx ↦ ?_⟩
  · rintro n _ ⟨V, rfl⟩
    exact group_open (ho _) _
  obtain ⟨n, ⟨V, hv, hp⟩, hn⟩ := hs x U hu hx
  let A := {W ∈ G n | x ∈ W}
  obtain ⟨_, ⟨W, hw, rfl⟩, he⟩ :=
    wellFounded_lt.has_min (embeddingToCardinal '' A)
      ((show A.Nonempty from ⟨V, hv, hp⟩).image _)
  obtain ⟨m, ⟨L, hl, hq⟩, hm⟩ := hs x W (ho _ _ hw.1) hw.2
  refine ⟨Nat.pair n m, group (G n) (G m) W, ?_⟩
  simp only [Nat.unpair_pair]
  refine ⟨mem_range_self _, ?_, ?_, ?_⟩
  · refine mem_sUnion.mpr ⟨L, ⟨hl, hw.1, hm L hl hq, ?_⟩, hq⟩
    exact fun Z hz hZ ↦ le_of_not_gt (he _ (mem_image_of_mem _ (show Z ∈ A from ⟨hz, hZ hq⟩)))
  · rintro y ⟨Z, hz, hy⟩
    exact hn W hw.1 hw.2 (hz.2.2.1 hy)
  rintro _ ⟨T, rfl⟩ ⟨Z, hz, hx'⟩
  have ht : T ∈ A := ⟨hz.2.1, hz.2.2.1 hx'⟩
  have htw : embeddingToCardinal T ≤ embeddingToCardinal W :=
    hz.2.2.2 W hw.1 (hm Z hz.1 hx')
  have hwt : embeddingToCardinal W ≤ embeddingToCardinal T :=
    le_of_not_gt (he _ (mem_image_of_mem _ ht))
  rw [embeddingToCardinal.injective (htw.antisymm hwt)]

end TopologyByExample.MooreTraces
