/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04

/-!
# A semiregular space that is not well-filtered

The space has a lower point `lo n` and an upper point `up n` for each `n : ℕ`; call
`{lo n, up n}` the `n`-th column. A set `U` is open if, whenever it contains a lower point `lo n`,
it contains `up n` and all but finitely many whole columns. So each `up n` is an open point, and
the smallest neighbourhoods of `lo n` are the unions of the `n`-th column with cofinitely many
other columns.

The singletons `{up n}` and the unions of cofinitely many columns are regular open and form a
base, so the space is semiregular. The union `tail n` of the columns with index at least `n` is
open, hence saturated, and compact. These sets decrease to the empty set, which is open, and none
of them is empty. So the space is not well-filtered, which answers TBE-OP-8613.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8613

/-- The underlying set: a lower and an upper point for each natural number. -/
structure Space where
  /-- The index of the column of the point. -/
  index : ℕ
  /-- Whether the point is the upper point of its column. -/
  isUpper : Bool

/-- The lower point of the `n`-th column. -/
abbrev lo (n : ℕ) : Space := ⟨n, false⟩

/-- The upper point of the `n`-th column. -/
abbrev up (n : ℕ) : Space := ⟨n, true⟩

/-- The indices `m` whose whole column `{lo m, up m}` lies in `U`. -/
def columns (U : Set Space) : Set ℕ := {m | lo m ∈ U ∧ up m ∈ U}

/-- A set is open if, whenever it contains a lower point `lo n`, it contains `up n` and all but
finitely many whole columns. -/
instance : TopologicalSpace Space where
  IsOpen U := ∀ n, lo n ∈ U → up n ∈ U ∧ (columns U)ᶜ.Finite
  isOpen_univ := fun _ _ ↦ ⟨trivial, finite_empty.subset fun _ hm ↦ hm ⟨trivial, trivial⟩⟩
  isOpen_inter := fun U V hU hV n hn ↦ ⟨⟨(hU n hn.1).1, (hV n hn.2).1⟩,
    ((hU n hn.1).2.union (hV n hn.2).2).subset fun m hm ↦ by
      by_contra hcon
      simp only [mem_union, mem_compl_iff, not_or, not_not] at hcon
      exact hm ⟨⟨hcon.1.1, hcon.2.1⟩, ⟨hcon.1.2, hcon.2.2⟩⟩⟩
  isOpen_sUnion := fun S hS n ⟨U, hUS, hnU⟩ ↦ ⟨⟨U, hUS, (hS U hUS n hnU).1⟩,
    (hS U hUS n hnU).2.subset fun _ hm hmU ↦ hm ⟨⟨U, hUS, hmU.1⟩, ⟨U, hUS, hmU.2⟩⟩⟩

/-- The definition of the topology. -/
theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ ∀ n, lo n ∈ U → up n ∈ U ∧ (columns U)ᶜ.Finite :=
  Iff.rfl

/-- Each upper point is open. -/
theorem isOpen_singleton_up (n : ℕ) : IsOpen ({up n} : Set Space) :=
  isOpen_iff.2 fun _ hm ↦ absurd (congrArg Space.isUpper hm) Bool.false_ne_true

/-- An upper point in the closure of a set belongs to the set. -/
theorem mem_of_up_mem_closure {S : Set Space} {n : ℕ} (h : up n ∈ closure S) : up n ∈ S := by
  obtain ⟨x, hx, hxS⟩ := mem_closure_iff.1 h _ (isOpen_singleton_up n) rfl
  obtain rfl : x = up n := hx
  exact hxS

/-- An open set containing a point contains the upper point of its column. -/
theorem up_mem_of_mem {W : Set Space} (hW : IsOpen W) {x : Space} (hx : x ∈ W) :
    up x.index ∈ W := by
  obtain ⟨m, b⟩ := x
  cases b
  · exact (isOpen_iff.1 hW m hx).1
  · exact hx

/-- The singleton of an upper point is regular open. -/
theorem interior_closure_singleton_up (n : ℕ) :
    interior (closure ({up n} : Set Space)) = {up n} := by
  refine subset_antisymm (fun x hx ↦ ?_) (interior_maximal subset_closure (isOpen_singleton_up n))
  have key : ∀ y ∈ interior (closure ({up n} : Set Space)), y.index = n := fun y hy ↦
    congrArg Space.index
      (mem_of_up_mem_closure (interior_subset (up_mem_of_mem isOpen_interior hy)))
  obtain ⟨m, b⟩ := x
  obtain rfl : m = n := key _ hx
  cases b
  · exfalso
    have hfin := (isOpen_iff.1 isOpen_interior m hx).2
    obtain ⟨k, hk⟩ := (hfin.union (finite_singleton m)).infinite_compl.nonempty
    simp only [mem_compl_iff, mem_union, mem_singleton_iff, not_or, not_not] at hk
    exact hk.2 (key _ hk.1.1)
  · rfl

/-- The union of the columns contained in `U`. -/
def core (U : Set Space) : Set Space := {x | x.index ∈ columns U}

/-- The union of the columns contained in `U` is a subset of `U`. -/
theorem core_subset (U : Set Space) : core U ⊆ U := by
  rintro ⟨m, b⟩ hx
  cases b
  · exact hx.1
  · exact hx.2

/-- The columns contained in the union of the columns contained in `U` are those contained in
`U`. -/
theorem columns_core (U : Set Space) : columns (core U) = columns U := by
  ext m
  exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, h⟩⟩

/-- If `U` contains all but finitely many columns, the union of the columns it contains is
open. -/
theorem isOpen_core {U : Set Space} (hfin : (columns U)ᶜ.Finite) : IsOpen (core U) :=
  isOpen_iff.2 fun _ hn ↦ ⟨hn, by rwa [columns_core]⟩

/-- If `U` contains all but finitely many columns, the union of the columns it contains is
regular open. -/
theorem interior_closure_core {U : Set Space} (hfin : (columns U)ᶜ.Finite) :
    interior (closure (core U)) = core U :=
  subset_antisymm
    (fun _ hx ↦ mem_of_up_mem_closure (interior_subset (up_mem_of_mem isOpen_interior hx)))
    (interior_maximal subset_closure (isOpen_core hfin))

/-- The regular open sets form a base. -/
theorem semiregularSpace : SemiregularSpace Space := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) fun a u ha hu ↦ ?_⟩
  · have h : interior (closure s) = s := hs
    rw [← h]
    exact isOpen_interior
  · obtain ⟨m, b⟩ := a
    cases b
    · have h := isOpen_iff.1 hu m ha
      exact ⟨core u, interior_closure_core h.2, ⟨ha, h.1⟩, core_subset u⟩
    · exact ⟨{up m}, interior_closure_singleton_up m, rfl, singleton_subset_iff.2 ha⟩

/-- The union of the columns with index at least `n`. -/
def tail (n : ℕ) : Set Space := {x | n ≤ x.index}

/-- Membership in the union of the columns with index at least `n`. -/
theorem mem_tail {n : ℕ} {x : Space} : x ∈ tail n ↔ n ≤ x.index :=
  Iff.rfl

/-- The columns contained in `tail n` are those with index at least `n`. -/
theorem columns_tail (n : ℕ) : columns (tail n) = Ici n := by
  ext m
  exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, h⟩⟩

/-- The union of the columns with index at least `n` is open. -/
theorem isOpen_tail (n : ℕ) : IsOpen (tail n) := by
  refine isOpen_iff.2 fun _ hm ↦ ⟨hm, ?_⟩
  rw [columns_tail]
  exact (finite_Iio n).subset fun _ hk ↦ mem_Iio.2 (not_le.1 hk)

/-- The union of the columns with index at least `n` is compact: an open set containing `lo n`
leaves only finitely many points uncovered. -/
theorem isCompact_tail (n : ℕ) : IsCompact (tail n) := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hUo hU ↦ ?_
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hU (mem_tail.2 le_rfl : lo n ∈ tail n))
  have hc := (isOpen_iff.1 (hUo i₀) n hi₀).2
  have hfin : (tail n \ U i₀).Finite := by
    refine ((hc.image lo).union (hc.image up)).subset ?_
    rintro ⟨m, b⟩ ⟨-, hx⟩
    have hm : m ∈ (columns (U i₀))ᶜ := fun hcol ↦ hx (by cases b; exacts [hcol.1, hcol.2])
    cases b
    · exact Or.inl ⟨m, hm, rfl⟩
    · exact Or.inr ⟨m, hm, rfl⟩
  obtain ⟨t, ht⟩ := hfin.isCompact.elim_finite_subcover U hUo (sdiff_subset.trans hU)
  refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
  by_cases hx₀ : x ∈ U i₀
  · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hx₀⟩
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht ⟨hx, hx₀⟩)
    exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem hi, hxi⟩

/-- The sets `tail n` are compact, saturated and nonempty, and decrease to the empty set, so
the space is not well-filtered. -/
theorem not_wellFilteredSpace : ¬WellFilteredSpace Space := by
  intro h
  have hdir : DirectedOn (· ⊇ ·) (range tail) := by
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
    exact ⟨tail (max a b), mem_range_self _,
      fun _ hx ↦ mem_tail.2 ((le_max_left a b).trans (mem_tail.1 hx)),
      fun _ hx ↦ mem_tail.2 ((le_max_right a b).trans (mem_tail.1 hx))⟩
  have hcs : ∀ K ∈ range tail, IsCompact K ∧ IsSaturated K := by
    rintro _ ⟨n, rfl⟩
    exact ⟨isCompact_tail n, IsOpen.isSaturated (isOpen_tail n)⟩
  have hint : ⋂₀ range tail ⊆ (∅ : Set Space) := fun x hx ↦
    absurd (mem_tail.1 (hx (tail (x.index + 1)) (mem_range_self _)))
      (Nat.not_succ_le_self x.index)
  obtain ⟨K, ⟨n, rfl⟩, hK⟩ := h.exists_subset_of_sInter_subset (range tail)
    (range_nonempty tail) hdir hcs ∅ isOpen_empty hint
  exact hK (mem_tail.2 le_rfl : lo n ∈ tail n)

/-- TBE-OP-8613. There is a semiregular space that is not well-filtered. -/
theorem op8613 : FrontierMined.Curated100Frontier8613 :=
  ⟨Space, inferInstance, semiregularSpace, not_wellFilteredSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8613
