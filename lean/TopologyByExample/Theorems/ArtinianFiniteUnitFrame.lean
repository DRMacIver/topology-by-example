/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedMoreEnds
public import TopologyByExample.Theorems.ArtinianFiniteUnitFibreActions
import Mathlib.Tactic.TypeStar

/-!
# Markings of finite spaces with a prescribed pair of closed points

The two closed points share a generisation. Keeping both obstructs
collectionwise Hausdorffness. One further closed point controls the
D-space condition independently. Two spare isolated points can be
thickened to ensure nontrivial point stabilizers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.MarkedFibres

/-- A choice of isolated and closed points, with a point of neither
kind. When cuts are required there is one of each kind. -/
structure Frame (X : Type*) [TopologicalSpace X] (C : Prop) where
  /-- An isolated point, a cut point when required. -/
  a : X
  /-- A second isolated point. -/
  u : X
  /-- A third isolated point. -/
  v : X
  /-- A closed point, a cut point when required. -/
  b : X
  /-- Another closed specialization of the same point. -/
  c : X
  /-- A third closed point. -/
  t : X
  /-- A point neither isolated nor closed. -/
  w : X
  /-- A common generisation of the first two closed points. -/
  r : X
  /-- The isolated points. -/
  opened : IsOpen ({a} : Set X) ∧ IsOpen ({u} : Set X) ∧ IsOpen ({v} : Set X)
  /-- The closed points. -/
  closed : IsClosed ({b} : Set X) ∧ IsClosed ({c} : Set X) ∧ IsClosed ({t} : Set X)
  /-- The two kinds of points are disjoint. -/
  separate : ∀ x : X, IsOpen ({x} : Set X) → ¬IsClosed ({x} : Set X)
  /-- The isolated points are distinct. -/
  distinct_open : u ≠ a ∧ v ≠ a ∧ u ≠ v
  /-- The closed points are distinct. -/
  distinct_closed : c ≠ b ∧ t ≠ b ∧ t ≠ c
  /-- The intermediate point. -/
  middle : ¬IsOpen ({w} : Set X) ∧ ¬IsClosed ({w} : Set X)
  /-- The common generisation. -/
  above : r ⤳ b ∧ r ⤳ c
  /-- No other cuts occur when none are prescribed. -/
  cuts : HasCutPoint X → C
  /-- Both selected points are cut points in the other case. -/
  cut_at : C → PreconnectedSpace X ∧ ¬ IsPreconnected ({a}ᶜ : Set X) ∧
    ¬ IsPreconnected ({b}ᶜ : Set X)

/-- Admissible choices of isolated and closed points, collectionwise
Hausdorffness, D-space, stabilizers and cuts, respectively. -/
structure Choices (A B H D S C : Prop) : Prop where
  /-- Marking every closed point includes both sharing a generisation. -/
  all : D → B ∧ ¬H
  /-- To violate separation at least one closed point is necessary. -/
  few : ¬H → B
  /-- With only one unmarked point the construction keeps the pair. -/
  single : ¬S → A ∧ B ∧ ¬H
  /-- A cut point can only be retained at an endpoint. -/
  cut : C → A ∨ B

namespace Frame

variable {X : Type*} [TopologicalSpace X] {A B H D S C : Prop}
  (F : Frame X C)

/-- The points to be replaced by singleton fibres. -/
def keep (A B H D S : Prop) (x : X) : Prop :=
  (S ∧ (x = F.w ∨ (A ∧ x = F.a) ∨ (B ∧ x = F.b) ∨ (¬H ∧ x = F.c) ∨
    (D ∧ IsClosed ({x} : Set X)))) ∨ (¬S ∧ (D → x ≠ F.w) ∧ (¬D → x ≠ F.t))

/-- The first isolated point is the only one needed when omitting two points. -/
theorem open_mark (h : Choices A B H D S C) {x : X} (hx : IsOpen ({x} : Set X)) :
    F.keep A B H D S x ↔ A ∧ (S → x = F.a) := by
  have hc := F.separate x hx
  have hw := F.middle.1
  have hb := F.closed
  have hs := h.single
  unfold keep
  grind

/-- Marking all closed points, just the selected pair, or fewer. -/
theorem closed_mark (h : Choices A B H D S C) {x : X} (hx : IsClosed ({x} : Set X)) :
    F.keep A B H D S x ↔ D ∨ (B ∧ x = F.b) ∨ (¬H ∧ x = F.c) ∨ (¬S ∧ x ≠ F.t) := by
  have ha := F.separate _ F.opened.1
  have hw := F.middle.2
  have hs := h.single
  have ht := F.distinct_closed
  unfold keep
  grind

/-- The first isolated point is kept exactly when an isolated point is requested. -/
theorem mark_a (h : Choices A B H D S C) : F.keep A B H D S F.a ↔ A := by
  rw [F.open_mark h F.opened.1, and_iff_left (fun _ ↦ rfl)]

/-- The first closed point is kept exactly when a closed point is requested. -/
theorem mark_b (h : Choices A B H D S C) : F.keep A B H D S F.b ↔ B := by
  rw [F.closed_mark h F.closed.1]
  have h₁ := h.all
  have h₂ := h.few
  have h₃ := h.single
  grind

/-- The third closed point records the D-space choice. -/
theorem mark_t (h : Choices A B H D S C) : F.keep A B H D S F.t ↔ D := by
  rw [F.closed_mark h F.closed.2.2]
  have ht := F.distinct_closed
  grind

/-- At least one point is kept, regardless of the requested endpoints. -/
theorem marked (h : Choices A B H D S C) : ∃ x, F.keep A B H D S x := by
  by_cases hs : S
  · exact ⟨F.w, Or.inl ⟨hs, Or.inl rfl⟩⟩
  exact ⟨F.b, (F.mark_b h).mpr (h.single hs).2.1⟩

/-- The omitted points include a pair exactly when all stabilizers
are required to be nontrivial. -/
theorem omitted (h : Choices A B H D S C) :
    ∃ x, ¬ F.keep A B H D S x ∧
      (S ↔ ∃ z, z ≠ x ∧ ¬ F.keep A B H D S z) := by
  by_cases hs : S
  · refine ⟨F.u, ?_, iff_of_true hs ⟨F.v, F.distinct_open.2.2.symm, ?_⟩⟩
    · exact fun hu ↦ F.distinct_open.1 (((F.open_mark h F.opened.2.1).mp hu).2 hs)
    exact fun hv ↦ F.distinct_open.2.1 (((F.open_mark h F.opened.2.2).mp hv).2 hs)
  by_cases hd : D
  · refine ⟨F.w, ?_, iff_of_false hs ?_⟩
    · simp [keep, hs, hd]
    rintro ⟨z, hz, hn⟩
    exact hn (Or.inr ⟨hs, fun _ ↦ hz, fun h ↦ (h hd).elim⟩)
  refine ⟨F.t, mt (F.mark_t h).mp hd, iff_of_false hs ?_⟩
  rintro ⟨z, hz, hn⟩
  exact hn (Or.inr ⟨hs, fun h ↦ (hd h).elim, fun _ ↦ hz⟩)

include F in
/-- The three closed points and one isolated point give the size bound. -/
theorem four [Finite X] : 4 ≤ Cardinal.mk X := by
  have h₁ := F.separate _ F.opened.1
  have h₂ := F.closed
  have h₃ := F.distinct_closed
  have hab : F.a ∉ ({F.b, F.c, F.t} : Set X) := by
    simp only [mem_insert_iff, mem_singleton_iff]
    grind
  have hbc : F.b ∉ ({F.c, F.t} : Set X) := by
    simp only [mem_insert_iff, mem_singleton_iff]
    grind
  have h := ncard_le_ncard (subset_univ ({F.a, F.b, F.c, F.t} : Set X))
  rw [ncard_insert_of_notMem hab, ncard_insert_of_notMem hbc,
    ncard_pair h₃.2.2.symm, ncard_univ] at h
  rw [← Nat.cast_card]
  exact_mod_cast h

end Frame

end TopologyByExample.MarkedFibres
