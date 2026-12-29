/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.GluedHeights.Family
public import TopologyByExample.OpenProblems.Resolved.CardinalInvariantsAndPartitions
import Mathlib.Tactic

/-!
# Identifying isolated points in a family of scattered spaces

Map the isolated points of each space injectively into its assigned
set of labels. In the resulting space the labels are shared, while
every other point retains its original index.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GluedHeights

open Set Filter Topology
open Cardinal hiding univ

/-- The isolated points. -/
def iso (X : Type) [TopologicalSpace X] : Set X :=
  univ \ iteratedDerivedSet (univ : Set X) 1

theorem mem_iso {X : Type} [TopologicalSpace X] {x : X} :
    x ∈ iso X ↔ IsOpen ({x} : Set X) := by
  have h := iteratedDerivedSet_succ (s := (univ : Set X)) (a := (0 : Ordinal.{0}))
  rw [zero_add, iteratedDerivedSet_zero] at h
  simp [iso, h, relDerivedSet_apply, mem_derivedSet, AccPt,
    isOpen_singleton_iff_punctured_nhds]

/-- A locally compact Hausdorff space of height α with ℵ₁ isolated points. -/
structure Example (α : Ordinal.{0}) where
  /-- The carrier. -/
  X : Type
  /-- The topology. -/
  [top : TopologicalSpace X]
  [t2 : T2Space X]
  [lc : LocallyCompactSpace X]
  size : #(iso X) = ℵ₁
  stop : iteratedDerivedSet (univ : Set X) α = ∅
  alive : ∀ β < α, (iteratedDerivedSet (univ : Set X) β).Nonempty

attribute [instance] Example.top Example.t2 Example.lc

variable {I : Type} {a : I → Ordinal.{0}}

/-- A family with labels and finite pairwise overlaps. -/
structure Diagram (P : ∀ i, Example (a i)) where
  /-- The assigned labels. -/
  label : ∀ i, iso (P i).X ↪ Labels
  overlap : Pairwise fun i j ↦ (range (label i) ∩ range (label j)).Finite

variable {P : ∀ i, Example (a i)}

namespace Diagram

theorem exists_diagram (hMA : SetTheory.MartinsAxiomKappa ℵ₁) (hi : #I ≤ Order.succ ℵ₁)
    (P : ∀ i, Example (a i)) : Nonempty (Diagram P) := by
  obtain ⟨B, hb, hf⟩ := family hMA hi
  have h (i) : Nonempty (iso (P i).X ↪ B i) :=
    (Cardinal.le_def _ _).mp ((P i).size.trans_le (hb i))
  let e (i) := (h i).some.trans (Function.Embedding.subtype _)
  refine ⟨e, fun i j hn ↦ (hf hn).subset ?_⟩
  rintro l ⟨⟨x, rfl⟩, y, he⟩
  exact ⟨((h i).some x).property, he ▸ ((h j).some y).property⟩

/-- A common set of isolated points and a disjoint union of non-isolated points. -/
inductive Point (d : Diagram P) where
  /-- An isolated point. -/
  | base (l : Labels)
  /-- A non-isolated point from the i-th piece. -/
  | upper (i : I) (x : (P i).X) (h : x ∉ iso (P i).X)

variable (d : Diagram P)

open Classical in
/-- The natural injection of the i-th piece. -/
def incl (i : I) (x : (P i).X) : d.Point :=
  if h : x ∈ iso (P i).X then .base (d.label i ⟨x, h⟩) else .upper i x h

theorem injective (i : I) : Function.Injective (d.incl i) := by
  intro x y h
  unfold incl at h
  split_ifs at h with hx hy hy
  · exact congrArg Subtype.val ((d.label i).injective (Point.base.inj h))
  · cases h
    rfl

end Diagram

end TopologyByExample.OpenProblems.Resolved.GluedHeights
