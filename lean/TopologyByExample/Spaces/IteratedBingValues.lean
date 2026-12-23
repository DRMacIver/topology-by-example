/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IteratedBing
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.Metacompactness
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Baire.Lemmas

/-!
# Further properties of the iterated coordinate space

A countable set of points of one level leaves a coordinate unused, so countable sets are closed.
The initial levels are closed with empty interior, so the space is meagre in itself. Recording a
neighbourhood of a point in one coordinate at each level gives point-finite refinements of open
covers.

## Main results

* `TopologyByExample.IteratedBing.countableSetsClosed`
* `TopologyByExample.IteratedBing.isMeagre_univ`
* `TopologyByExample.IteratedBing.not_extremallyDisconnected`
* `TopologyByExample.IteratedBing.metacompactSpace`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.IteratedBing

private theorem isOpen_iff' {U : Set Space} : IsOpen U ↔ ∀ n x, (⟨n, x⟩ : Space) ∈ U →
    ∃ D : Finset (Coord n), ∀ y, Matches x D y → (⟨n + 1, y⟩ : Space) ∈ U := Iff.rfl

private theorem exists_matches {n : ℕ} (x : Level n) (D : Finset (Coord n)) :
    ∃ y : Finset (Coord n), Matches x D y ∧ ∀ q ∈ y, x ∈ q.2 := by
  classical
  exact ⟨D.filter fun q ↦ x ∈ q.2, fun q hq ↦ by simp [hq], fun q hq ↦ (Finset.mem_filter.mp hq).2⟩

private theorem infinite_level : ∀ n, Infinite (Level n)
  | 0 => inferInstanceAs (Infinite ℝ)
  | _ + 1 => inferInstanceAs (Infinite (Finset (ℕ × Set _)))

private theorem exists_coord {n : ℕ} (x : Level n) {C : Set (Coord n)} (hC : C.Countable) :
    ∃ q : Coord n, q ∉ C ∧ x ∈ q.2 := by
  by_contra! h
  have : Infinite (Level n) := infinite_level n
  have hT : {S : Set (Level n) | x ∈ S}.Countable :=
    (hC.preimage (Prod.mk_right_injective 0)).mono fun S hS ↦ by
      by_contra hn
      exact h (0, S) hn hS
  have hall : (univ : Set (Set (Level n))).Countable := by
    refine (hT.union (hT.image fun S ↦ S \ {x})).mono fun S _ ↦ ?_
    by_cases hx : x ∈ S
    · exact .inl hx
    · exact .inr ⟨insert x S, mem_insert x S, insert_sdiff_self_of_notMem hx⟩
  have h1 := Cardinal.mk_le_aleph0_iff.mpr (countable_univ_iff.mp hall)
  rw [Cardinal.mk_set] at h1
  exact ((Cardinal.aleph0_le_mk (Level n)).trans_lt (Cardinal.cantor _)).not_ge h1

/-- Countable sets are closed. -/
instance countableSetsClosed : CountableSetsClosed Space where
  out A hA := by
    refine ⟨isOpen_iff'.mpr fun n x _ ↦ ?_⟩
    let C : Set (Coord n) := ⋃ p ∈ A, {q | ∃ y : Finset (Coord n), p = ⟨n + 1, y⟩ ∧ q ∈ y}
    have hC : C.Countable := by
      refine hA.biUnion fun p _ ↦ ?_
      by_cases h : ∃ y : Finset (Coord n), p = ⟨n + 1, y⟩
      · obtain ⟨y, rfl⟩ := h
        refine y.countable_toSet.mono ?_
        rintro q ⟨z, hz, hq⟩
        cases hz
        exact hq
      · refine countable_empty.mono fun q hq ↦ ?_
        obtain ⟨y, hy, -⟩ := hq
        exact h ⟨y, hy⟩
    obtain ⟨q, hq, hx⟩ := exists_coord x hC
    refine ⟨{q}, fun y hy hyA ↦ hq ?_⟩
    have hqy : q ∈ (show Finset (Coord n) from y) :=
      (hy q (Finset.mem_singleton_self _)).mpr hx
    simp only [C, mem_iUnion₂]
    exact ⟨_, hyA, y, rfl, hqy⟩

/-- The space is a countable union of nowhere dense sets. -/
theorem isMeagre_univ : IsMeagre (univ : Set Space) := by
  have h : (univ : Set Space) = ⋃ n, {p | p.level ≤ n} := by
    ext p
    simp only [mem_univ, mem_iUnion, true_iff]
    exact ⟨p.level, le_refl p.level⟩
  rw [h]
  refine isMeagre_iUnion fun n ↦ IsNowhereDense.isMeagre ?_
  have hc : IsClosed {p : Space | p.level ≤ n} := by
    refine ⟨isOpen_iff'.mpr fun m x hx ↦ ⟨∅, fun y _ ↦ ?_⟩⟩
    have hx : ¬ m ≤ n := hx
    change ¬ m + 1 ≤ n
    lia
  refine hc.isNowhereDense_iff.mpr (eq_empty_iff_forall_notMem.mpr ?_)
  suffices ∀ k m x, (⟨m, x⟩ : Space) ∈ interior {p : Space | p.level ≤ n} → n < m + k → False by
    rintro ⟨m, x⟩ hx
    exact this (n + 1) m x hx (by lia)
  intro k
  induction k with
  | zero =>
    intro m x hx hk
    have : m ≤ n := interior_subset hx
    lia
  | succ k ih =>
    intro m x hx hk
    obtain ⟨D, hD⟩ := isOpen_iff'.mp isOpen_interior m x hx
    obtain ⟨y, hy, -⟩ := exists_matches x D
    exact ih (m + 1) y (hD y hy) (by lia)

private def parity : (n : ℕ) → Set (Level n)
  | 0 => ∅
  | 1 => {y | Even (Finset.card (α := Coord 0) y)}
  | n + 2 => {y | (0, parity (n + 1)) ∈ (show Finset (Coord (n + 1)) from y)}

/-- Two disjoint open sets have the points of the bottom level as common limits. -/
theorem not_extremallyDisconnected : ¬ ExtremallyDisconnected Space := by
  intro h
  let U : Set Space := {p | p.level ≠ 0 ∧ p.point ∈ parity p.level}
  let V : Set Space := {p | p.level ≠ 0 ∧ p.point ∉ parity p.level}
  have hU : IsOpen U := by
    refine isOpen_iff'.mpr fun n x hx ↦ ?_
    obtain _ | n := n
    · exact absurd rfl hx.1
    · exact ⟨{(0, parity (n + 1))}, fun y hy ↦ ⟨Nat.succ_ne_zero _,
        (hy _ (Finset.mem_singleton_self _)).mpr hx.2⟩⟩
  have hV : IsOpen V := by
    refine isOpen_iff'.mpr fun n x hx ↦ ?_
    obtain _ | n := n
    · exact absurd rfl hx.1
    · exact ⟨{(0, parity (n + 1))}, fun y hy ↦ ⟨Nat.succ_ne_zero _,
        fun hm ↦ hx.2 ((hy _ (Finset.mem_singleton_self _)).mp hm)⟩⟩
  have hd : Disjoint U V := disjoint_left.mpr fun p hp hq ↦ hq.2 hp.2
  have hcl := (hd.closure_left hV).closure_right (h.open_closure U hU)
  classical
  have key : ∀ D : Finset (Coord 0), ∃ y z : Finset (Coord 0),
      Matches (n := 0) (0 : ℝ) D y ∧
      Matches (n := 0) (0 : ℝ) D z ∧ Even y.card ∧ ¬ Even z.card := by
    intro D
    obtain ⟨y, hy, -⟩ := exists_matches (n := 0) (0 : ℝ) D
    obtain ⟨q, hq, -⟩ := exists_coord (n := 0) (0 : ℝ) (D ∪ y).countable_toSet
    simp only [Finset.coe_union, mem_union, Finset.mem_coe, not_or] at hq
    have hy' : Matches (n := 0) (0 : ℝ) D (insert q y) := fun r hr ↦ by
      have : r ≠ q := fun h ↦ hq.1 (h ▸ hr)
      rw [Finset.mem_insert, or_iff_right this]
      exact hy r hr
    have hc : (insert q y).card = y.card + 1 := Finset.card_insert_of_notMem hq.2
    by_cases he : Even y.card
    · exact ⟨y, _, hy, hy', he, by rw [hc]; simpa [Nat.even_add_one] using he⟩
    · exact ⟨_, y, hy', hy, by rw [hc]; simpa [Nat.even_add_one] using he, he⟩
  refine disjoint_left.mp hcl (?_ : bottom 0 ∈ _) ?_
  · refine mem_closure_iff.mpr fun O hO h0 ↦ ?_
    obtain ⟨D, hD⟩ := isOpen_iff'.mp hO 0 _ h0
    obtain ⟨y, z, hy, hz, he, ho⟩ := key D
    exact ⟨_, hD y hy, one_ne_zero, he⟩
  · refine mem_closure_iff.mpr fun O hO h0 ↦ ?_
    obtain ⟨D, hD⟩ := isOpen_iff'.mp hO 0 _ h0
    obtain ⟨y, z, hy, hz, he, ho⟩ := key D
    exact ⟨_, hD z hz, one_ne_zero, ho⟩

/-- The part at level `n` of the recorded neighbourhood of `x` in `U`. -/
private def cone (x : Space) (U : Set Space) : (n : ℕ) → Set (Level n)
  | 0 => {y | (⟨0, y⟩ : Space) = x}
  | n + 1 => {y | (⟨n + 1, y⟩ : Space) = x ∨ ((cone x U n).Nonempty ∧
      (0, cone x U n) ∈ (show Finset (Coord n) from y) ∧ (⟨n + 1, y⟩ : Space) ∈ U)}

private theorem cone_subset {x : Space} {U : Set Space} (hx : x ∈ U) :
    ∀ n, ∀ y ∈ cone x U n, (⟨n, y⟩ : Space) ∈ U
  | 0, _, hy => (show (⟨0, _⟩ : Space) = x from hy) ▸ hx
  | _ + 1, _, hy => hy.elim (fun h ↦ h ▸ hx) fun h ↦ h.2.2

private theorem level_le {x : Space} {U : Set Space} :
    ∀ n, (cone x U n).Nonempty → x.level ≤ n
  | 0, ⟨_, hy⟩ => (show (⟨0, _⟩ : Space) = x from hy) ▸ le_rfl
  | n + 1, ⟨_, hy⟩ => hy.elim (fun h ↦ h ▸ le_rfl) fun h ↦ (level_le n h.1).trans n.le_succ

private theorem mem_cone_self (x : Space) (U : Set Space) : x.point ∈ cone x U x.level := by
  obtain ⟨_ | n, y⟩ := x
  · exact rfl
  · exact Or.inl rfl

private theorem cone_isOpen {x : Space} {U : Set Space} (hU : IsOpen U) (hx : x ∈ U) :
    IsOpen {p : Space | p.point ∈ cone x U p.level} := by
  classical
  refine isOpen_iff'.mpr fun n w hw ↦ ?_
  obtain ⟨D, hD⟩ := isOpen_iff'.mp hU n w (cone_subset hx n w hw)
  refine ⟨insert (0, cone x U n) D, fun y hy ↦ Or.inr ⟨⟨w, hw⟩, ?_, ?_⟩⟩
  · exact (hy _ (Finset.mem_insert_self _ _)).mpr hw
  · exact hD y fun q hq ↦ hy q (Finset.mem_insert_of_mem hq)

private theorem exists_cone_diff {x x' : Space} {U U' : Set Space} (hU : IsOpen U) (hx : x ∈ U)
    (hl : x.level = x'.level) (hne : x ≠ x') (k : ℕ) :
    ∃ w ∈ cone x U (x.level + k), w ∉ cone x' U' (x.level + k) := by
  classical
  induction k with
  | zero =>
    refine ⟨x.point, mem_cone_self x U, ?_⟩
    obtain ⟨m, y⟩ := x
    obtain ⟨m', y'⟩ := x'
    obtain rfl : m = m' := hl
    obtain _ | m := m
    · exact hne
    · rintro (h | h)
      · exact hne h
      · exact absurd (level_le _ h.1) (by simp)
  | succ k ih =>
    obtain ⟨w, hw, hw'⟩ := ih
    obtain ⟨D, hD⟩ := isOpen_iff'.mp hU _ w (cone_subset hx _ w hw)
    obtain ⟨y, hy, hyw⟩ := exists_matches w (insert (0, cone x U (x.level + k)) D)
    refine ⟨y, Or.inr ⟨⟨w, hw⟩, (hy _ (Finset.mem_insert_self _ _)).mpr hw,
      hD y fun q hq ↦ hy q (Finset.mem_insert_of_mem hq)⟩, ?_⟩
    rintro (h | h)
    · have := congrArg Space.level h
      change x.level + k + 1 = _ at this
      lia
    · exact hw' (hyw _ h.2.1)

/-- Every open cover has a point-finite open refinement. -/
instance metacompactSpace : MetacompactSpace Space where
  pointFinite_refinement 𝒰 hU hc := by
    have hch : ∀ x : Space, ∃ u ∈ 𝒰, x ∈ u := fun x ↦ mem_sUnion.mp (hc ▸ mem_univ x)
    choose u hu hxu using hch
    let v : Space → Set Space := fun x ↦ {p | p.point ∈ cone x (u x) p.level}
    refine ⟨range v, ?_, ?_, ?_, ?_⟩
    · rintro _ ⟨x, rfl⟩
      exact cone_isOpen (hU _ (hu x)) (hxu x)
    · exact eq_univ_of_forall fun x ↦ ⟨v x, mem_range_self x, mem_cone_self x _⟩
    · intro z
      have hfin : {x | z ∈ v x}.Finite := by
        obtain ⟨_ | n, z⟩ := z
        · exact (finite_singleton _).subset fun x (hx : (⟨0, z⟩ : Space) = x) ↦ hx.symm
        · let T : Set (Set (Level n)) := {S | ((0, S) : Coord n) ∈ (show Finset (Coord n) from z)}
          have hT : T.Finite :=
            (Finset.finite_toSet (show Finset (Coord n) from z)).preimage
              (Prod.mk_right_injective 0).injOn
          let f : Space → ℕ × Set (Level n) := fun x ↦ (x.level, cone x (u x) n)
          have hf : {x | f x ∈ Iic n ×ˢ T ∧ x.level ≤ n}.Finite := by
            refine Finite.of_finite_image (((finite_Iic n).prod hT).subset
              (image_subset_iff.mpr fun x hx ↦ hx.1)) ?_
            intro x hx x' hx' he
            by_contra hne
            have hl : x.level = x'.level := congrArg Prod.fst he
            have hs : cone x (u x) n = cone x' (u x') n := congrArg Prod.snd he
            obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le hx.2
            have key : ∃ w ∈ cone x (u x) n, w ∉ cone x' (u x') n := by
              have := exists_cone_diff (U' := u x') (hU _ (hu x)) (hxu x) hl hne k
              rwa [← hk] at this
            obtain ⟨w, hw, hw'⟩ := key
            exact hw' (hs ▸ hw)
          refine (hf.insert ⟨n + 1, z⟩).subset ?_
          rintro x (hx | hx)
          · exact Or.inl hx.symm
          · exact Or.inr ⟨⟨level_le _ hx.1, hx.2.1⟩, level_le _ hx.1⟩
      refine Finite.of_finite_image (f := Subtype.val) ((hfin.image v).subset ?_)
        Subtype.val_injective.injOn
      rintro _ ⟨⟨_, x, rfl⟩, hx, rfl⟩
      exact ⟨x, hx, rfl⟩
    · rintro _ ⟨x, rfl⟩
      exact ⟨u x, hu x, fun p hp ↦ cone_subset (hxu x) _ _ hp⟩

end TopologyByExample.IteratedBing
