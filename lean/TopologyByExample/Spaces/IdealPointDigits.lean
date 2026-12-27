/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointFibres
public import TopologyByExample.Spaces.IdealPointHeights

/-!
# A countable grid for coding prefixes by finite supports

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked.Tree

open RankedSupports Copies

/-- Cells at level i code the first i marks. The same limit rank works
for every set with only finitely many cells per level. -/
structure Grid where
  /-- All the cells, with no repetitions. -/
  cell : ℕ × ℕ × ℕ → Index
  /-- The three coordinates can be recovered. -/
  inj : Injective cell
  /-- The support records the middle coordinate. -/
  eqn : ∀ p, supp (cell p).val = initial p.2.1
  /-- Rank reserved for a potential limit. -/
  level : OmegaOne
  /-- Every cell is available at that rank. -/
  bound : ∀ p, rank (cell p).val < level

theorem grid : Nonempty Grid := by
  obtain ⟨r, hr, h⟩ := make_rows fun p : ℕ × ℕ × ℕ ↦ p.2.1
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable
    (countable_range fun p ↦ rank (r p).val)
  exact ⟨r, hr, h, succ a, fun p ↦ (ha (mem_range_self p)).trans_lt (lt_succ _)⟩

namespace Grid

variable (G : Grid)

/-- Use a disjoint copy of the grid for each natural number. -/
def key (n : ℕ) (p : ℕ × ℕ) : Label := (G.cell (n, p)).val

theorem key_inj (n : ℕ) : Injective (G.key n) :=
  fun _ _ h ↦ congrArg Prod.snd (G.inj (Subtype.ext h))

theorem omitted (b : Index) (n i : ℕ) : ∃ j : ℕ, G.key n (i, j + 1) ∉ supp b.val := by
  by_contra! h
  let g (j : ℕ) := G.cell (n, i, j + 1)
  have hg : Injective g := fun _ _ he ↦ Nat.succ.inj (congrArg (fun p ↦ p.2.2) (G.inj he))
  have hs : family.Small (range g) :=
    ⟨b.val, b.property, by rintro _ ⟨j, rfl⟩; exact h j⟩
  apply infinite_range_of_injective hg
  refine (orthogonal_fibre (initial i) _ hs).subset fun d hd ↦ ⟨?_, hd⟩
  obtain ⟨j, rfl⟩ := hd
  exact G.eqn _

end Grid

/-- The code includes a fixed tag, even for the empty prefix. -/
def stripOf (f : ℕ → ℕ) (K : Set ℕ) : Set (ℕ × ℕ) :=
  insert (0, 0) {p | p.1 ∈ K ∧ p.2 ≤ f p.1 + 1}

theorem strip_finite (f : ℕ → ℕ) {K : Set ℕ} (hk : K.Finite) :
    (stripOf f K).Finite := by
  have h := hk.biUnion fun i _ ↦ (finite_Iic (f i + 1)).image fun j ↦ (i, j)
  apply (h.insert (0, 0)).subset
  rintro p (he | hp)
  · exact Or.inl he
  exact Or.inr (mem_iUnion₂.mpr ⟨p.1, hp.1, p.2, hp.2, rfl⟩)

/-- Index by a finite set to make countability immediate. -/
def digits (f : ℕ → ℕ) (k : ℕ) := (strip_finite f (finite_Iio k)).toFinset

theorem mem_digits {f : ℕ → ℕ} {k : ℕ} {p : ℕ × ℕ} :
    p ∈ digits f k ↔ p = (0, 0) ∨ p.1 < k ∧ p.2 ≤ f p.1 + 1 :=
  Set.Finite.mem_toFinset _

end Ranked.Tree

end TopologyByExample.IdealPoint
