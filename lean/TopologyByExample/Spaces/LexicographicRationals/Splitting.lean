/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LexicographicRationals.Basic

/-!
# Splitting cylinders with no countable subcover

If the cylinders with no countable subcover inside one such cylinder all
lie along a single branch, a neighbourhood of that branch leaves only
countably many offshoots to cover. Each offshoot, by choice of the branch,
has a countable subcover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.LexicographicRationals

/-- A string and a countable length specifying a cylinder. -/
structure Node where
  /-- A representative of the cylinder. -/
  centre : Space
  /-- The length of the fixed initial segment. -/
  height : Index

/-- Agreement of prefixes on their common parts suffices for a common branch. -/
theorem Node.glue {ι : Type} (p : ι → Node)
    (h : ∀ j k i, i < (p j).height → i < (p k).height →
      (p j).centre i = (p k).centre i) :
    ∃ x, ∀ j, x ∈ cylinder (p j).centre (p j).height := by
  classical
  let f (i : Index) := if hi : ∃ j, i < (p j).height then (p hi.choose).centre i else 0
  refine ⟨toLex f, fun j i hi ↦ ?_⟩
  change f i = _
  have hex : ∃ j, i < (p j).height := ⟨j, hi⟩
  exact (dite_eq_left hex).trans (h _ _ _ hex.choose_spec hi)

private theorem offshoot (x : Space) (i : Index) (t : ℚ≥0) :
    ∃ p : Node, i < p.height ∧
      cylinder p.centre p.height = {z ∈ cylinder x i | z i = t} := by
  obtain ⟨b, hb, hmin⟩ := wellFounded_lt.has_min (Ioi i) (exists_gt i)
  let y : Space := toLex fun j ↦ if j = i then t else x j
  refine ⟨⟨y, b⟩, hb, ?_⟩
  ext z
  change (∀ j < b, z j = y j) ↔ (∀ j < i, z j = x j) ∧ z i = t
  constructor
  · exact fun h ↦ ⟨fun j hj ↦ by simpa [y, hj.ne] using h j (lt_trans hj hb),
      by simpa [y] using h i hb⟩
  rintro ⟨h, ht⟩ j hj
  rcases lt_trichotomy j i with hji | rfl | hij
  · simpa [y, hji.ne] using h j hji
  · simpa [y] using ht
  · exact (hmin _ hij hj).elim

variable {ι : Type} {U : ι → Set Space}

/-- A subset coverable by countably many of the given sets. -/
def Small (U : ι → Set Space) (S : Set Space) : Prop :=
  ∃ C : Set ι, C.Countable ∧ S ⊆ ⋃ i ∈ C, U i

/-- Countable coverability passes to subsets. -/
theorem Small.mono {S T : Set Space} (h : Small U T) (hs : S ⊆ T) : Small U S :=
  h.imp fun _ hc ↦ ⟨hc.1, hs.trans hc.2⟩

/-- Each individual member is countably covered. -/
theorem small_member (U : ι → Set Space) (i : ι) : Small U (U i) :=
  ⟨{i}, countable_singleton _, fun _ hx ↦ mem_iUnion₂.mpr ⟨i, rfl, hx⟩⟩

private theorem small_union {J : Type} [Countable J] (i : ι) (S : J → Set Space)
    (h : ∀ j, Small U (S j)) : Small U (U i ∪ ⋃ j, S j) := by
  choose C hc hs using h
  refine ⟨insert i (⋃ j, C j), (countable_iUnion hc).insert _, fun x hx ↦ mem_iUnion₂.mpr ?_⟩
  rcases hx with h' | h'
  · exact ⟨i, Or.inl rfl, h'⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp h'
  obtain ⟨k, hk, hx⟩ := mem_iUnion₂.mp (hs j hj)
  exact ⟨k, Or.inr (mem_iUnion.mpr ⟨j, hk⟩), hx⟩

/-- A cylinder with no countable subcover. -/
def Bad (U : ι → Set Space) (p : Node) : Prop :=
  ¬ Small U (cylinder p.centre p.height)

private def below (U : ι → Set Space) (p : Node) : Set Node :=
  {q | p.height ≤ q.height ∧ q.centre ∈ cylinder p.centre p.height ∧ Bad U q}

private theorem no_common_branch (ho : ∀ i, IsOpen (U i)) (hc : univ ⊆ ⋃ i, U i)
    {p : Node} (hp : Bad U p) (x : Space)
    (hx : ∀ q ∈ below U p, x ∈ cylinder q.centre q.height) : False := by
  have hxp := hx p ⟨le_rfl, fun _ _ ↦ rfl, hp⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_univ x))
  obtain ⟨a, ha⟩ := exists_cylinder ((ho i).mem_nhds hi)
  let J := {v : Iio a × ℚ≥0 // p.height ≤ v.1.val ∧ v.2 ≠ x v.1.val}
  let S (v : J) := {z ∈ cylinder x v.val.1.val | z v.val.1.val = v.val.2}
  have hs (v : J) : Small U (S v) := by
    obtain ⟨q, hq, he⟩ := offshoot x v.val.1.val v.val.2
    change Small U {z ∈ cylinder x v.val.1.val | z v.val.1.val = v.val.2}
    rw [← he]
    by_contra h
    have hq' : q.centre ∈ cylinder q.centre q.height := fun _ _ ↦ rfl
    rw [he] at hq'
    have hxb := hx q ⟨v.property.1.trans hq.le,
      fun j hj ↦ (hq'.1 j (hj.trans_le v.property.1)).trans (hxp _ hj), h⟩
    rw [he] at hxb
    exact v.property.2 hxb.2.symm
  refine hp ((small_union i S hs).mono fun y hy ↦ ?_)
  by_cases hya : y ∈ cylinder x a
  · exact Or.inl (ha hya)
  obtain ⟨j, hj, hmin⟩ := wellFounded_lt.has_min {j | j < a ∧ y j ≠ x j} (by
    by_contra hn
    exact hya fun j hj ↦ by_contra fun h ↦ hn ⟨j, hj, h⟩)
  have hjp : p.height ≤ j := le_of_not_gt fun h ↦ hj.2 ((hy _ h).trans (hxp _ h).symm)
  let v : J := ⟨(⟨j, hj.1⟩, y j), hjp, hj.2⟩
  exact Or.inr (mem_iUnion.mpr ⟨v, fun k hk ↦ by_contra
    (fun h ↦ hmin k ⟨hk.trans hj.1, h⟩ hk), rfl⟩)

/-- Every bad cylinder has a bad extension for which the strings branching to
the left at some newly fixed coordinate also have no countable subcover. -/
theorem split_bad (ho : ∀ i, IsOpen (U i)) (hc : univ ⊆ ⋃ i, U i)
    {p : Node} (hp : Bad U p) :
    ∃ (q : Node) (i : Index), Bad U q ∧ p.height ≤ i ∧ i < q.height ∧
      q.centre ∈ cylinder p.centre p.height ∧ ¬ Small U (left q.centre i) := by
  have incompatible : ∃ q r : below U p, ∃ j, j < q.val.height ∧ j < r.val.height ∧
      q.val.centre j ≠ r.val.centre j := by
    by_contra! h
    obtain ⟨x, hx⟩ := Node.glue (fun q : below U p ↦ q.val) h
    exact no_common_branch ho hc hp x fun q hq ↦ hx ⟨q, hq⟩
  obtain ⟨q, r, hqr⟩ := incompatible
  obtain ⟨i, hi, hmin⟩ := wellFounded_lt.has_min
    {j | j < q.val.height ∧ j < r.val.height ∧ q.val.centre j ≠ r.val.centre j} hqr
  have he (j) (hj : j < i) : q.val.centre j = r.val.centre j :=
    by_contra fun h ↦ hmin _ ⟨hj.trans hi.1, hj.trans hi.2.1, h⟩ hj
  have hp' : p.height ≤ i := le_of_not_gt fun h ↦ hi.2.2
    ((q.property.2.1 i h).trans (r.property.2.1 i h).symm)
  rcases hi.2.2.lt_or_gt with h | h
  · refine ⟨r.val, i, r.property.2.2, hp', hi.2.1, r.property.2.1, fun hs ↦
      q.property.2.2 (hs.mono fun y hy ↦ ?_)⟩
    exact ⟨fun j hj ↦ (hy _ (hj.trans hi.1)).trans (he _ hj), (hy _ hi.1).trans_lt h⟩
  · refine ⟨q.val, i, q.property.2.2, hp', hi.1, q.property.2.1, fun hs ↦
      r.property.2.2 (hs.mono fun y hy ↦ ?_)⟩
    exact ⟨fun j hj ↦ (hy _ (hj.trans hi.2.1)).trans (he _ hj).symm,
      (hy _ hi.2.1).trans_lt h⟩

end TopologyByExample.LexicographicRationals
