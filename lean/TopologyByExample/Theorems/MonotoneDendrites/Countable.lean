/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneDendrites.Cuts
public import TopologyByExample.Theorems.TreeEmbedding.Families

/-!
# Countable systems of cuts and branch points

Use a countable basis to select an interior point in every nondegenerate
arc. Branches themselves can be read off as medians of triples chosen from
a countable dense set. The comparison theorem for semilinear orders therefore
applies to the rooted sets of positions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

namespace TopologyByExample.MonotoneDendrites

variable {X : Type} [TopologicalSpace X] [DendriteC2.Tree X] {p a b x y : X}

/-- Passing to other points of the same two directions preserves separation. -/
theorem separates_sides (h : p ∈ arcHull a b) (hx : x ∈ side p a) (hy : y ∈ side p b) :
    p ∈ arcHull x y := by
  rw [arcHull_comm]
  exact separates (by rw [arcHull_comm]; exact separates h hy) hx

/-- A set meeting all nondegenerate arcs at interior points. -/
def ArcDense (A : Set X) : Prop :=
  ∀ x y, x ≠ y → ∃ z ∈ A, z ∈ arcHull x y ∧ z ≠ x ∧ z ≠ y

omit [DendriteC2.Tree X] in
/-- Every superset of an arc dense set is arc dense. -/
theorem ArcDense.mono {A B : Set X} (h : ArcDense A) (hs : A ⊆ B) : ArcDense B := by
  intro x y he
  obtain ⟨z, hz, h⟩ := h x y he
  exact ⟨z, hs hz, h⟩

/-- A countable set of cuts meets all nondegenerate open subarcs. -/
theorem exists_countable_arcDense (X : Type) [TopologicalSpace X] [DendriteC2.Tree X]
    [SecondCountableTopology X] : ∃ A : Set X, A.Countable ∧ ArcDense A := by
  obtain ⟨B, hb, -, ht⟩ := exists_countable_basis X
  have : Countable B := hb
  let P (i : B × B) (p : X) := ∀ x ∈ i.1.val, ∀ y ∈ i.2.val, p ∈ arcHull x y ∧ p ≠ x ∧ p ≠ y
  choose! f hf using fun (i : B × B) (h : ∃ p, P i p) ↦ h
  refine ⟨range f, countable_range _, fun x y hxy ↦ ?_⟩
  obtain ⟨p, hp, hx, hy⟩ := DendriteC2.exists_between hxy
  obtain ⟨U, hu, hxu, hs⟩ := ht.isOpen_iff.mp (side_open p x) x (side_self hx.symm)
  obtain ⟨V, hv, hyv, hk⟩ := ht.isOpen_iff.mp (side_open p y) y (side_self hy.symm)
  let i : B × B := (⟨U, hu⟩, ⟨V, hv⟩)
  have he : P i p := fun _ ha _ hb ↦
    ⟨separates_sides hp (hs ha) (hk hb), (side_ne (hs ha)).symm, (side_ne (hk hb)).symm⟩
  exact ⟨f i, mem_range_self _, hf i ⟨p, he⟩ _ hxu _ hyv⟩

/-- A second countable dendrite has only countably many branch points. -/
theorem branches_countable (X : Type) [TopologicalSpace X] [DendriteC2.Tree X]
    [SecondCountableTopology X] : (branches X).Countable := by
  obtain ⟨D, hd, hd'⟩ := TopologicalSpace.exists_countable_dense X
  have : Countable D := hd
  let f (i : D × D × D) := median i.1.val i.2.1.val i.2.2.val
  apply (countable_range f).mono
  rintro p ⟨u, hu, hs⟩
  have he (i : Fin 3) : ∃ z : D, z.val ∈ side p (u i) := by
    obtain ⟨z, hd, hz⟩ := hd'.exists_mem_open (side_open p (u i))
      ⟨u i, side_self (hu i)⟩
    exact ⟨⟨z, hd⟩, hz⟩
  choose z hz using he
  have hm {i j : Fin 3} (h : i ≠ j) : p ∈ arcHull (z i).val (z j).val :=
    separates_sides (hs h) (hz _) (hz _)
  exact ⟨(z 0, z 1, z 2), (eq_median (hm (by decide)) (hm (by decide)) (hm (by decide))).symm⟩

/-- The arc order on a subset of a dendrite is semilinear. -/
theorem Position.semilinear (r : X) (A : Set X) : TreeEmbedding.Semilinear (Position r A) :=
  fun _ _ _ h g ↦ Under.chain h g

end TopologyByExample.MonotoneDendrites
