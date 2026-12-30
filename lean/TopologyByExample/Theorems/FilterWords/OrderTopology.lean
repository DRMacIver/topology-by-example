/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilterWords.TwoTails

/-!
# The stars give exactly the lexicographic order topology

An interval from a left child to a right child is contained in
the corresponding two-tail star. Conversely each open ray at
a point contains all sufficiently late child cones on each side.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FilterTree.Sided

variable {L R : Type} [LinearOrder L] [LinearOrder R]

private theorem later_left {s x y : Word L R} {i j : L} (hx : x ∈ cone (ext (.inl i) s))
    (hy : y ∈ cone (ext (.inl j) s)) (h : i < j) : x < y :=
  compare_child hx hy (Sum.Lex.inl_lt_inl_iff.mpr h)

private theorem later_right {s x y : Word L R} {i j : R} (hx : x ∈ cone (ext (.inr i) s))
    (hy : y ∈ cone (ext (.inr j) s)) (h : i < j) : y < x :=
  compare_child hy hx (Sum.Lex.inr_lt_inr_iff.mpr (Sum.Lex.inr_lt_inr_iff.mpr h))

variable [NoMaxOrder L] [NoMaxOrder R]

omit [NoMaxOrder R] in
/-- A ray to the right is open in the filter tree. -/
theorem open_right (x : Word L R) : IsOpen (Ioi x) := by
  refine isOpen_iff.mpr fun s h ↦ mem_tails.mpr ⟨?_,?_⟩
  · by_cases hx : x ∈ cone s
    · obtain ⟨i | j,hi⟩ := exists_ext hx (ne_of_lt h)
      · filter_upwards [eventually_gt_atTop i] with a ha y hy
        exact later_left hi hy ha
      exact (not_lt_of_ge (right hi).le h).elim
    exact Eventually.of_forall fun _ _ hy ↦
      (outside hx (cone_subset (ext_mem_cone _ _) hy)).mp h
  refine Eventually.of_forall fun _ y hy ↦ ?_
  change x < y
  exact lt_trans h (right hy)

omit [NoMaxOrder L] in
/-- A ray to the left is open in the filter tree. -/
theorem open_left (x : Word L R) : IsOpen (Iio x) := by
  refine isOpen_iff.mpr fun s h ↦ mem_tails.mpr ⟨?_,?_⟩
  · refine Eventually.of_forall fun _ y hy ↦ ?_
    change y < x
    exact lt_trans (left hy) h
  by_cases hx : x ∈ cone s
  · obtain ⟨i | j,hi⟩ := exists_ext hx (ne_of_gt h)
    · exact (not_lt_of_ge (left hi).le h).elim
    filter_upwards [eventually_gt_atTop j] with b hb y hy
    exact later_right hi hy hb
  refine Eventually.of_forall fun _ y hy ↦ ?_
  have hm : y ∈ cone s := cone_subset (ext_mem_cone _ _) hy
  change y < x
  have h' : s < x := h
  exact lt_of_le_of_ne (le_of_not_gt fun hn ↦ not_lt_of_ge h'.le
    ((outside hx hm).mpr hn)) (fun he ↦ hx (he ▸ hm))

variable [Nonempty L] [Nonempty R]

omit [NoMaxOrder L] [NoMaxOrder R] in
/-- Every star contains an interval between children on opposite sides. -/
theorem interval_in_star (s : Word L R) {A : Set (L ⊕ R)} (ha : A ∈ tails L R) :
    ∃ a : L, ∃ b : R, Ioo (ext (.inl a) s) (ext (.inr b) s) ⊆ star s A := by
  obtain ⟨a,hl⟩ := eventually_atTop.mp (mem_tails.mp ha).1
  obtain ⟨b,hr⟩ := eventually_atTop.mp (mem_tails.mp ha).2
  refine ⟨a,b,fun x hx ↦ ?_⟩
  have hm : x ∈ cone s := by
    by_contra hn
    have hs := (outside hn (ext_mem_cone (.inr b) s)).mpr hx.2
    exact hx.1.not_ge ((outside hn (ext_mem_cone (.inl a) s)).mp hs).le
  rcases eq_or_ne x s with rfl | hn
  · exact centre _ _
  obtain ⟨i | j,hi⟩ := exists_ext hm hn
  · have h : a ≤ i := le_of_not_gt fun h ↦
      hx.1.not_ge (later_left hi (self_mem_cone _) h).le
    exact Or.inr (mem_iUnion₂.mpr ⟨_,hl i h,hi⟩)
  have h : b ≤ j := le_of_not_gt fun h ↦
    hx.2.not_ge (later_right hi (self_mem_cone _) h).le
  exact Or.inr (mem_iUnion₂.mpr ⟨_,hr j h,hi⟩)

/-- The lexicographic order with a terminator induces the tree topology. -/
theorem order_topology : OrderTopology (Word L R) := by
  refine ⟨le_antisymm (le_generateFrom ?_) ?_⟩
  · rintro _ ⟨x,rfl | rfl⟩
    · exact open_right x
    exact open_left x
  have ho (a b : Word L R) : IsOpen[Preorder.topology (Word L R)] (Ioo a b) := by
    let : TopologicalSpace (Word L R) := Preorder.topology _
    have : OrderTopology (Word L R) := ⟨rfl⟩
    exact isOpen_Ioo
  intro U hu
  refine (@isOpen_iff_forall_mem_open _ (Preorder.topology (Word L R)) U).mpr fun x hx ↦ ?_
  obtain ⟨a,b,h⟩ := interval_in_star x (allowed_mem hu hx)
  exact ⟨_,h.trans (star_subset hx Subset.rfl),ho _ _,
    left (self_mem_cone _),right (self_mem_cone _)⟩

/-- In particular this asymmetric filter tree is linearly orderable. -/
theorem orderable : ∃ o : LinearOrder (Word L R), @OrderTopology _ _ o.toPreorder :=
  ⟨order,order_topology⟩

end TopologyByExample.FilterTree.Sided
