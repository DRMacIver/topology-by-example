/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Ends
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Disjoint open families over compact subspaces

Start with a finite open cover and keep the indexing throughout.
On a compact set with small relative frontiers one can cover all
but finitely many points by a pairwise disjoint partial shrinking.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Layers

open Bands

variable {Y : Type} [TopologicalSpace Y] {m : ℕ} {U : Fin m → Set Y}

/-- A pairwise disjoint open family subordinate to a given cover. -/
structure Layer (U : Fin m → Set Y) where
  /-- Open pieces. -/
  piece : Fin m → Set Y
  /-- Each piece is open in the ambient space. -/
  opened : ∀ i, IsOpen (piece i)
  /-- Pieces refine the corresponding cover members. -/
  refines : ∀ i, piece i ⊆ U i
  /-- At most one piece contains a given point. -/
  separate : ∀ {i j y}, y ∈ piece i → y ∈ piece j → i = j

/-- Coverage on a prescribed set. -/
def Layer.Covers (L : Layer U) (S : Set Y) := ∀ y ∈ S, ∃ i, y ∈ L.piece i

theorem Layer.order (L : Layer U) (y : Y) :
    {i | y ∈ L.piece i}.ncard ≤ 1 :=
  ncard_le_one_iff_subsingleton.mpr (fun _ h _ h' ↦ L.separate h h')

/-- Remove the closures of all earlier open sets. -/
def prune (V : Fin m → Set Y) (ho : ∀ i, IsOpen (V i)) (hr : ∀ i, V i ⊆ U i) :
    Layer U where
  piece i := V i \ ⋃ j ∈ Iio i, closure (V j)
  opened i := (ho i).sdiff ((finite_Iio _).isClosed_biUnion (fun _ _ ↦ isClosed_closure))
  refines i := sdiff_subset.trans (hr i)
  separate := by
    intro i j y hi hj
    rcases lt_trichotomy i j with hl | he | hl
    · exact (hj.2 (mem_biUnion (show i ∈ Iio j from hl) (subset_closure hi.1))).elim
    · exact he
    exact (hi.2 (mem_biUnion (show j ∈ Iio i from hl) (subset_closure hj.1))).elim

theorem prune_covers {A E : Set Y} (V : Fin m → Set Y) (ho : ∀ i, IsOpen (V i))
    (hr : ∀ i, V i ⊆ U i) (hc : ∀ y ∈ A, ∃ i, y ∈ V i)
    (hb : ∀ i, closure (V i) ∩ A ⊆ V i ∪ E) :
    (prune V ho hr).Covers (A \ E) := by
  rintro y ⟨hy, he⟩
  obtain ⟨i, hi, hmin⟩ := wellFounded_lt.has_min {i | y ∈ V i} (hc y hy)
  refine ⟨i, hi, ?_⟩
  intro hm
  obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp hm
  exact hmin j ((hb j ⟨hj', hy⟩).resolve_right he) hj

theorem partial_cover {A D : Set Y} (ha : IsCompact A) (hd : SmallFrontiers A D)
    (ho : ∀ i, IsOpen (U i)) (hc : (⋃ i, U i) = univ) :
    ∃ (L : Layer U) (E : Set Y), E.Finite ∧ E ⊆ D ∧ L.Covers (A \ E) := by
  classical
  choose tag ht using fun x : A ↦ mem_iUnion.mp
    (show x.val ∈ ⋃ i, U i by rw [hc]; exact mem_univ _)
  choose V E hv hm hs hf he hb using fun x : A ↦
    hd x x.property (U (tag x)) ((ho _).mem_nhds (ht x))
  obtain ⟨F, hF⟩ := ha.elim_finite_subcover V hv (fun y hy ↦
    mem_iUnion.mpr ⟨⟨y, hy⟩, hm _⟩)
  let B := ⋃ x ∈ (F : Set A), E x
  let J (i : Fin m) := {x : A | x ∈ F ∧ tag x = i}
  have hj (i) : (J i).Finite := F.finite_toSet.subset (fun _ h ↦ h.1)
  let W (i : Fin m) := ⋃ x ∈ J i, V x
  have hw (i) : IsOpen (W i) := isOpen_biUnion fun x _ ↦ hv x
  have hr (i) : W i ⊆ U i := by
    refine iUnion₂_subset fun x hx ↦ ?_
    rw [← hx.2]
    exact (hs x).trans inter_subset_left
  refine ⟨prune W hw hr, B, F.finite_toSet.biUnion (fun x _ ↦ hf x),
    iUnion₂_subset (fun x _ ↦ he x), prune_covers W hw hr ?_ ?_⟩
  · intro y hy
    obtain ⟨x, hx, hx'⟩ := mem_iUnion₂.mp (hF hy)
    exact ⟨tag x, mem_biUnion (show x ∈ J (tag x) from ⟨hx, rfl⟩) hx'⟩
  intro i y hy
  have hy' : y ∈ ⋃ x ∈ J i, closure (V x) := by
    apply closure_minimal _ ((hj i).isClosed_biUnion (fun _ _ ↦ isClosed_closure)) hy.1
    exact iUnion₂_mono fun _ _ ↦ subset_closure
  obtain ⟨x, hx, hx'⟩ := mem_iUnion₂.mp hy'
  exact (hb x ⟨hx', hy.2⟩).imp (fun h ↦ mem_biUnion hx h)
    (fun h ↦ mem_biUnion (show x ∈ (F : Set A) from hx.1) h)

end Layers

end TopologyByExample.HalfLineBridges
