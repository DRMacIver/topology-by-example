/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorColouring.Powers

/-!
# Thinning almost disjoint families along a chain

Assign each row and each column the index of its first piece. A row loses
its earlier columns. Every column belongs to at most one earlier row.
The equal-index part can be treated separately inside each piece.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PointCountable

open Set
open Cardinal CantorColouring

variable {X L : Type} {R : X → Set X}

/-- Distinct rows have only finitely many common entries. -/
def AlmostDisjointRows (R : X → Set X) : Prop :=
  ∀ ⦃x y⦄, x ≠ y → (R x ∩ R y).Finite

/-- On the indicated square, deleting countably many entries per row
can leave just finitely many per column. -/
def Trimmable (R : X → Set X) (S : Set X) : Prop :=
  ∃ T : X → Set X, (∀ x ∈ S, (T x).Countable) ∧
    ∀ b ∈ S, {x ∈ S | b ∈ R x ∧ b ∉ T x}.Finite

theorem small (hr : AlmostDisjointRows R) (hc : #X ≤ ℵ₁) :
    Trimmable R univ := by
  obtain ⟨f⟩ : Nonempty (X ↪ Idx ℵ₁) := (hc.trans_eq (mk_idx _).symm)
  let T x := ⋃ y ∈ f ⁻¹' Iio (f x), R x ∩ R y
  refine ⟨T, fun x _ ↦ ?_, fun b _ ↦ Set.Subsingleton.finite ?_⟩
  · have hi : (f ⁻¹' Iio (f x)).Countable :=
      (le_aleph0_iff_set_countable.mp (lt_aleph_one_iff.mp (mk_before _))).preimage
        f.injective
    apply hi.biUnion
    intro y hy
    have h : f y < f x := hy
    exact (hr (fun he ↦ h.ne (congrArg f he.symm))).countable
  intro x hx y hy
  rcases lt_trichotomy (f x) (f y) with h | h | h
  · exact (hy.2.2 (mem_iUnion₂.mpr ⟨x, h, hy.2.1, hx.2.1⟩)).elim
  · exact f.injective h
  · exact (hx.2.2 (mem_iUnion₂.mpr ⟨y, h, hx.2.1, hy.2.1⟩)).elim

/-- A cut small enough on outside rows and closed under common entries
of distinct inside rows. -/
structure Cut (R : X → Set X) (M : Set X) : Prop where
  outside : ∀ x ∉ M, (R x ∩ M).Countable
  inside : ∀ x ∈ M, ∀ y ∈ M, x ≠ y → R x ∩ R y ⊆ M

theorem empty_cut : Cut R ∅ := by
  constructor
  · simp
  · simp

variable [LinearOrder L] [WellFoundedLT L]

theorem of_chain (P : L → Set X) (hc : ∀ x, ∃ i, x ∈ P i)
    (h : ∀ i, Cut R (⋃ j < i, P j)) (ht : ∀ i, Trimmable R (P i)) :
    Trimmable R univ := by
  let r x := wellFounded_lt.min {i | x ∈ P i} (hc x)
  have hx (x) : x ∈ P (r x) := wellFounded_lt.min_mem {i | x ∈ P i} (hc x)
  let B i := ⋃ j < i, P j
  have hb (i) (x) : x ∈ B i ↔ r x < i := by
    constructor
    · intro hu
      obtain ⟨j, hj, he⟩ := mem_iUnion₂.mp hu
      have ha : r x ≤ j := le_of_not_gt (wellFounded_lt.not_lt_min {i | x ∈ P i} he)
      exact ha.trans_lt hj
    · exact fun he ↦ mem_iUnion₂.mpr ⟨r x, he, hx x⟩
  have ho (x) : x ∉ B (r x) := fun he ↦ lt_irrefl _ ((hb _ _).mp he)
  choose T hT hfin using ht
  refine ⟨fun x ↦ T (r x) x ∪ (R x ∩ B (r x)),
    fun x _ ↦ (hT _ _ (hx x)).union ((h _).outside x (ho x)), fun b _ ↦ ?_⟩
  have he : {x ∈ B (r b) | b ∈ R x}.Subsingleton := by
    intro x hxb y hyb
    by_contra hne
    exact ho b ((h _).inside x hxb.1 y hyb.1 hne ⟨hxb.2, hyb.2⟩)
  refine (he.finite.union (hfin _ _ (hx b))).subset ?_
  rintro x ⟨_, hxb, hne⟩
  rcases lt_trichotomy (r x) (r b) with hl | hl | hl
  · exact .inl ⟨(hb _ _).mpr hl, hxb⟩
  · exact .inr ⟨hl ▸ hx x, hxb, fun ht ↦ hne (.inl (hl.symm ▸ ht))⟩
  · exact (hne (.inr ⟨hxb, (hb _ _).mpr hl⟩)).elim

end TopologyByExample.PointCountable
