/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Thinning.Chain

/-!
# Blocks covering small families

Instead of indexing the blocks by finite products of regular cardinals, it
suffices to keep their number and the fact that every small family is in
one block. Cutting the blocks by a long enough chain preserves both bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

open Cardinal Set

namespace TopologyByExample.Forcing.Thinning

variable {X : Type u} {κ b d : Cardinal.{u}} {Y : Set X} {B : Set (Set X)}

/-- A family of at most `d` blocks inside `Y`, covering every subset of size below `b`. -/
structure Covers (b d : Cardinal.{u}) (Y : Set X) (B : Set (Set X)) : Prop where
  /-- The blocks are subsets of the domain. -/
  sub : ∀ A ∈ B, A ⊆ Y
  /-- The bound on their number. -/
  size : #B ≤ d
  /-- Every small subset lies wholly inside some block. -/
  contains : ∀ s ⊆ Y, #s < b → ∃ A ∈ B, s ⊆ A

/-- The old blocks intersected with each stage of a chain. -/
def cuts (B : Set (Set X)) (c : κ.ord.ToType → Set X) : Set (Set X) :=
  ⋃ A : B, range fun i ↦ A.val ∩ c i

/-- Cutting a cover by a chain between its two bounds gives a cover on the
union with the same bounds. -/
theorem Covers.cuts (h : Covers b d Y B) {c : κ.ord.ToType → Set X} (hκ : κ.IsRegular)
    (hl : b ≤ κ) (hu : κ ≤ d) (hc : ∀ i, c i ⊆ Y) (hm : ∀ i, before c i ⊆ c i) :
    Covers b d (⋃ i, c i) (cuts B c) := by
  constructor
  · intro A hA
    obtain ⟨a, ha⟩ := mem_iUnion.mp hA
    obtain ⟨i, rfl⟩ := ha
    exact inter_subset_right.trans (subset_iUnion c i)
  · exact Size.indexed (hκ.aleph0_le.trans hu) h.size fun _ ↦
      mk_range_le.trans ((mk_ord_toType κ).le.trans hu)
  · intro s hs hsize
    obtain ⟨a, ha, has⟩ := h.contains s (hs.trans (iUnion_subset hc)) hsize
    obtain ⟨i, hi⟩ := subset_before hκ hs (hsize.trans_le hl)
    exact ⟨a ∩ c i, mem_iUnion.mpr ⟨⟨a, ha⟩, i, rfl⟩, subset_inter has (hi.trans (hm i))⟩

/-- Moving to a wider interval weakens the requirements. -/
theorem Covers.widen {b' d' : Cardinal.{u}} (h : Covers b d Y B) (hl : b' ≤ b) (hu : d ≤ d') :
    Covers b' d' Y B :=
  ⟨h.sub, h.size.trans hu, fun s hs hsmall ↦ h.contains s hs (hsmall.trans_le hl)⟩

/-- A long enough increasing union preserves closure under countable operations. -/
theorem ClosedUnder.iUnion {ops : Set ((ℕ → X) → X)} {c : κ.ord.ToType → Set X}
    (hκ : κ.IsRegular) (hu : ℵ₀ < κ) (hc : ∀ i, ClosedUnder ops (c i))
    (hm : ∀ i, before c i ⊆ c i) : ClosedUnder ops (⋃ i, c i) := by
  intro f hf a ha
  have hsmall : #(range a) < κ := by
    have h := mk_range_le_lift (f := a)
    rw [lift_uzero, mk_nat, lift_aleph0] at h
    exact h.trans_lt hu
  obtain ⟨i, hi⟩ := subset_before hκ (range_subset_iff.mpr ha) hsmall
  exact mem_iUnion.mpr ⟨i, hc i f hf a fun j ↦ hm i (hi ⟨j, rfl⟩)⟩

variable {n : ℕ} {p : Targets.{u} n}

/-- For each remaining coordinate, small subsets of each block have a bound
in that block. Coordinates numbered `m` and above have already been treated. -/
def BlockBounds (h : Heights p) (R : Fin n → X → X → Prop) (m : ℕ)
    (B : Set (Set X)) : Prop :=
  ∀ j, j.val < m → ∀ A ∈ B, Bounds (R j) (h.hi j) A A

/-- Bounds inside each intersection of a block and a stage yield bounds in
every block of the new cover. -/
theorem blockBounds_cuts {h : Heights p} {R : Fin n → X → X → Prop} {m : ℕ}
    {c : κ.ord.ToType → Set X} (hc : ∀ i j, j.val < m → ∀ A ∈ B,
      Bounds (R j) (h.hi j) (A ∩ c i) (A ∩ c i)) :
    BlockBounds h R m (cuts B c) := by
  intro j hj A hA
  obtain ⟨a, ha⟩ := mem_iUnion.mp hA
  obtain ⟨i, rfl⟩ := ha
  exact hc i j hj a.val a.property

end TopologyByExample.Forcing.Thinning
