/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.External

/-!
# Coding a space by a table with prescribed initial rows

The complement of the first uncountable ordinal in the second has
full cardinality. Use it to index the points off the prescribed list.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IncidenceTable

open TransitiveModel

open Set Cardinal Function Filter Topology TopologicalSpace

variable {Z : Type} {r : OmegaOne → Z} {O : OmegaOne → Set Z}

/-- A numbering of all points with the given initial sequence. -/
structure Numbering (r : OmegaOne → Z) where
  /-- Point code. -/
  p : Z → ZFSet.{0}
  /-- Different points have different codes. -/
  inj : Injective p
  /-- All codes are ordinals below the second uncountable cardinal. -/
  mem : ∀ z, p z ∈ aleph2In world
  /-- The specified rows come first. -/
  initial : ∀ a, p (r a) = idx a

/-- A numbering exists for every injection into a sufficiently small space. -/
theorem numbering (hr : Injective r) (hz : #Z ≤ Cardinal.aleph 2) :
    Nonempty (Numbering r) := by
  classical
  let A := aleph2In world \ first
  have hc : Cardinal.aleph 2 ≤ A.card := by
    have hu : aleph2In world ⊆ first ∪ A := by
      intro z h
      by_cases he : z ∈ first
      · exact ZFSet.mem_union.mpr (.inl he)
      exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sdiff.mpr ⟨h, he⟩))
    have h := (ZFSet.card_mono hu).trans ZFSet.card_union_le
    rw [card_aleph2In_univ, first, card_aleph1In_univ] at h
    exact le_of_not_gt fun hn ↦ h.not_gt (add_lt_of_lt (aleph0_le_aleph _)
      (aleph_lt_aleph.mpr (by exact one_lt_two)) hn)
  obtain ⟨g⟩ : Nonempty (Z ↪ Shrink.{0} (↥A)) := hz.trans hc
  let f (x : Z) := ((equivShrink.{0} (↥A)).symm (g x)).val
  have hf : Injective f := fun _ _ h ↦
    g.injective ((equivShrink.{0} (↥A)).symm.injective (Subtype.ext h))
  have hm (x : Z) : f x ∈ A := ((equivShrink.{0} (↥A)).symm (g x)).property
  let p (z : Z) := if z ∈ range r then idx (invFun r z) else f z
  have he (a) : p (r a) = idx a := by
    simp only [p, ite_eq_left (mem_range_self a), leftInverse_invFun hr a]
  refine ⟨p, ?_, fun z ↦ ?_, he⟩
  · intro x y h
    by_cases hx : x ∈ range r <;> by_cases hy : y ∈ range r
    · obtain ⟨a, rfl⟩ := hx
      obtain ⟨b, rfl⟩ := hy
      rw [he, he] at h
      exact congrArg r (idx_inj h)
    · rw [show p y = f y from ite_eq_right hy, show p x = _ from ite_eq_left hx] at h
      exact ((ZFSet.mem_sdiff.mp (hm y)).2 (h ▸ idx_mem _)).elim
    · rw [show p x = f x from ite_eq_right hx, show p y = _ from ite_eq_left hy] at h
      exact ((ZFSet.mem_sdiff.mp (hm x)).2 (h.symm ▸ idx_mem _)).elim
    exact hf ((ite_eq_right hx).symm.trans (h.trans (ite_eq_right hy)))
  unfold p
  split
  · exact isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In (idx_mem _)
  exact (ZFSet.mem_sdiff.mp (hm z)).1

namespace Numbering

variable (s : Numbering r)

/-- The set of point codes. -/
def points := ZFSet.range s.p

/-- The table of basic memberships. -/
def table (O : OmegaOne → Set Z) :=
  ZFSet.range fun t : {t : Z × OmegaOne // t.1 ∈ O t.2} ↦ ZFSet.pair (s.p t.val.1) (idx t.val.2)

/-- Read a coded membership. -/
theorem read (O : OmegaOne → Set Z) (z : Z) (i : OmegaOne) :
    At (s.table O) (s.p z) (idx i) ↔ z ∈ O i := by
  unfold At table
  rw [ZFSet.mem_range]
  refine ⟨?_, fun h ↦ ⟨⟨(z, i), h⟩, rfl⟩⟩
  rintro ⟨⟨⟨w, j⟩, h⟩, he⟩
  obtain ⟨hw, hj⟩ := ZFSet.pair_inj.mp he
  change w ∈ O j at h
  rwa [← s.inj hw, ← idx_inj hj]

/-- The point codes contain the first ordinal. -/
theorem lower : first ⊆ s.points := by
  intro x hx
  obtain ⟨a, rfl⟩ := of_idx hx
  exact ZFSet.mem_range.mpr ⟨_, s.initial a⟩

/-- The point codes are bounded by the second ordinal. -/
theorem upper : s.points ⊆ aleph2In world := by
  intro x hx
  obtain ⟨a, rfl⟩ := ZFSet.mem_range.mp hx
  exact s.mem a

/-- Containment of basic sets implies containment of the columns. -/
theorem sub {i j : OmegaOne} (h : O i ⊆ O j) : Sub s.points (s.table O) (idx i) (idx j) := by
  intro x hx hh
  obtain ⟨a, rfl⟩ := ZFSet.mem_range.mp hx
  exact (s.read _ _ _).mpr (h ((s.read _ _ _).mp hh))

end Numbering

end TopologyByExample.Forcing.IncidenceTable
