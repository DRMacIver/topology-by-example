/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaMatrices
import all TopologyByExample.Spaces.AlphaMatrices
import TopologyByExample.Theorems.InfiniteThinning
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Four separations of the sequence amalgamation properties

Use either finiteness or absence from a free ultrafilter as the notion of
smallness within rows, then make the same choice independently for the set
of exceptional rows. The four bounding ideals yield four different examples.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Function Filter

namespace TopologyByExample.Alpha.Matrix

/-- The chosen ultrafilter on a row. -/
def along (n : ℕ) : Ultrafilter D := (hyperfilter ℕ).map (Prod.mk n)

/-- Two possible tests of smallness. -/
def low {X : Type} (u : Ultrafilter X) (b : Bool) (S : Set X) : Prop :=
  match b with
  | true => S ∉ u
  | false => S.Finite

/-- The ideal obtained by testing first within rows, then on the row indices. -/
def allowed (a b : Bool) (S : Set D) : Prop :=
  low (hyperfilter ℕ) a {n | ¬low (along n) b (row n ∩ S)}

variable {a b : Bool} {X : Type} {u : Ultrafilter X}

private theorem low_mono {S T : Set X} (h : S ⊆ T) (hT : low u b T) : low u b S := by
  cases b
  · exact Set.Finite.subset hT h
  · exact fun hm ↦ hT (mem_of_superset hm h)

private theorem low_union {S T : Set X} (hs : low u b S) (ht : low u b T) :
    low u b (S ∪ T) := by
  cases b
  · exact Set.Finite.union hs ht
  · change S ∪ T ∉ u
    rw [← Ultrafilter.compl_mem_iff_notMem, compl_union]
    exact inter_mem (Ultrafilter.compl_mem_iff_notMem.mpr hs)
      (Ultrafilter.compl_mem_iff_notMem.mpr ht)

private theorem low_empty : low u b ∅ := by
  cases b
  · exact finite_empty
  · exact u.empty_notMem

private theorem low_fin {S : Set ℕ} (h : S.Finite) : low (hyperfilter ℕ) b S := by
  cases b
  · exact h
  · exact Ultrafilter.compl_mem_iff_notMem.mp (hyperfilter_le_cofinite h.compl_mem_cofinite)

private theorem low_univ : ¬low (hyperfilter ℕ) b univ := by
  cases b
  · exact infinite_univ
  · exact fun h ↦ h univ_mem

private theorem allowed_mono {S T : Set D} (h : S ⊆ T) (hT : allowed a b T) :
    allowed a b S :=
  by
    refine low_mono ?_ hT
    exact fun _ hn hm ↦ hn (low_mono (inter_subset_inter Subset.rfl h) hm)

private theorem allowed_union {S T : Set D} (hs : allowed a b S) (ht : allowed a b T) :
    allowed a b (S ∪ T) := by
  refine low_mono ?_ (low_union hs ht)
  intro n hn
  by_contra h
  simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h
  exact hn (by rw [inter_union_distrib_left]; exact low_union h.1 h.2)

private theorem allowed_row (n : ℕ) : allowed a b (row n) := by
  refine low_mono ?_ (low_fin (finite_singleton n))
  intro i hi
  by_contra hn
  apply hi
  have he : row i ∩ row n = ∅ := eq_empty_of_forall_notMem fun x hx ↦
    hn ((show x.1 = i from hx.1).symm.trans hx.2)
  rw [he]
  exact low_empty

private theorem forced {A : Set D} {i : ℕ} (h : (row i \ A).Finite) :
    ¬low (along i) true (row i ∩ A) := by
  intro hn
  apply hn
  change Prod.mk i ⁻¹' (row i ∩ A) ∈ hyperfilter ℕ
  apply hyperfilter_le_cofinite
  rw [mem_cofinite]
  apply (h.preimage (Prod.mk_right_injective i).injOn).subset
  intro n hn
  exact ⟨rfl, fun ha ↦ hn ⟨rfl, ha⟩⟩

private theorem dichotomy {A B : Set D} (hd : Disjoint A B) :
    allowed true true A ∨ allowed true true B := by
  by_contra! h
  have hA : {n | ¬low (along n) true (row n ∩ A)} ∈ hyperfilter ℕ := not_not.mp h.1
  have hB : {n | ¬low (along n) true (row n ∩ B)} ∈ hyperfilter ℕ := not_not.mp h.2
  obtain ⟨n, hn, hm⟩ := Ultrafilter.nonempty_of_mem (inter_mem hA hB)
  have ha : row n ∩ A ∈ along n := not_not.mp hn
  have hb : row n ∩ B ∈ along n := not_not.mp hm
  obtain ⟨x, hx, hy⟩ := Ultrafilter.nonempty_of_mem (inter_mem ha hb)
  exact disjoint_left.mp hd hx.2 hy.2

/-- The double ultrafilter bound separates α₁.₅ from α₁. -/
def half : Plan where
  yes := .half
  no := .one
  small := allowed true true
  mono := allowed_mono
  union := allowed_union
  rows := allowed_row
  thin s hs := by
    obtain ⟨I, _, J, _, hi, hj, hd⟩ :=
      InfiniteThinning.exists_disjoint_infinite_subsets (infinite_univ (α := ℕ))
    have dis : Disjoint (⋃ i ∈ I, s i) (⋃ j ∈ J, s j) := by
      apply disjoint_left.mpr
      intro x hx hy
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
      obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp hy
      have hn : i ≠ j := fun he ↦ disjoint_left.mp hd hi (he.symm ▸ hj)
      exact disjoint_left.mp (hs.2 rfl hn) hxi hxj
    obtain ⟨K, hk, h⟩ : ∃ K : Set ℕ, K.Infinite ∧ allowed true true (⋃ i ∈ K, s i) :=
      (dichotomy dis).elim (fun h ↦ ⟨I, hi, h⟩) (fun h ↦ ⟨J, hj, h⟩)
    obtain ⟨j, hj⟩ := hk.nonempty
    refine ⟨_, iUnion₂_subset fun i _ ↦ subset_iUnion s i,
      (hs.1 j).mono (subset_iUnion₂ (s := fun i _ ↦ s i) j hj), h, ?_⟩
    apply hk.mono
    intro i hi
    have he : s i ⊆ ⋃ j ∈ K, s j := fun _ hx ↦ mem_iUnion₂.mpr ⟨i, hi, hx⟩
    change (s i \ _).Finite
    rw [sdiff_eq_empty.mpr he]
    exact finite_empty
  block A ha h := low_univ (low_mono (fun n _ ↦ forced (h n)) ha)

/-- The double finiteness bound separates α₄ from α₃. -/
def four : Plan where
  yes := .four
  no := .three
  small := allowed false false
  mono := allowed_mono
  union := allowed_union
  rows := allowed_row
  thin s hs := by
    obtain ⟨f, hi, hf⟩ := choose_distinct s hs.1
    have hu : range f ⊆ ⋃ i, s i := by
      rintro _ ⟨i, rfl⟩
      exact mem_iUnion.mpr ⟨i, hf i⟩
    by_cases h : ∃ n, (row n ∩ range f).Infinite
    · obtain ⟨n, hn⟩ := h
      refine ⟨_, inter_subset_right.trans hu, hn,
        allowed_mono inter_subset_left (allowed_row n), ?_⟩
      intro he
      apply hn
      apply (Set.Finite.image f he).subset
      rintro _ ⟨hx, i, rfl⟩
      exact ⟨i, ⟨f i, hf i, hx, mem_range_self i⟩, rfl⟩
    · refine ⟨_, hu, infinite_range_of_injective hi, ?_, ?_⟩
      · exact low_mono (fun n hn ↦ False.elim (h ⟨n, hn⟩)) low_empty
      · exact infinite_univ.mono fun i _ ↦ ⟨_, hf i, mem_range_self i⟩
  block _ ha h := h ha


private def sparse (S : Set D) := ∀ n, (row n ∩ S).Finite

private def tails (s : ℕ → Set D) : Set D :=
  {x | ∃ i ≤ x.1, sparse (s i) ∧ x ∈ s i}

private theorem tails_subset (s : ℕ → Set D) : tails s ⊆ ⋃ i, s i := by
  rintro x ⟨i, _, _, hx⟩
  exact mem_iUnion.mpr ⟨i, hx⟩

private theorem tails_sparse (s : ℕ → Set D) : sparse (tails s) := by
  intro n
  have hf : {i ∈ Iic n | sparse (s i)}.Finite := (finite_Iic _).subset fun _ h ↦ h.1
  apply (hf.biUnion (fun i hi ↦ hi.2 n)).subset
  rintro x ⟨he, i, hi, hs, hx⟩
  exact mem_iUnion₂.mpr ⟨i, ⟨hi.trans_eq (show x.1 = n from he), hs⟩, he, hx⟩

private theorem tails_hit {s : ℕ → Set D} {i : ℕ} (hi : (s i).Infinite) (hs : sparse (s i)) :
    (s i ∩ tails s).Infinite := by
  apply (hi.sdiff ((finite_Iio i).biUnion fun n _ ↦ hs n)).mono
  intro x hx
  exact ⟨hx.1, i, le_of_not_gt fun h ↦
    hx.2 (mem_iUnion₂.mpr ⟨x.1, h, rfl, hx.1⟩), hs, hx.1⟩

private theorem finite_low {n : ℕ} {S : Set D} (hs : S.Finite) : S ∉ along n := by
  apply Ultrafilter.compl_mem_iff_notMem.mp
  change Prod.mk n ⁻¹' Sᶜ ∈ hyperfilter ℕ
  rw [preimage_compl]
  exact hyperfilter_le_cofinite (hs.preimage (Prod.mk_right_injective n).injOn).compl_mem_cofinite

private theorem splitSets (s : ℕ → Set D) (n : ℕ) :
    ∃ A ⊆ row n ∩ ⋃ i, s i, A ∉ along n ∧
      ∀ i, (row n ∩ s i).Infinite → (s i ∩ A).Infinite := by
  classical
  let e : ℕ × (ℕ × ℕ) ≃ ℕ :=
    (Equiv.prodCongr (Equiv.refl ℕ) Nat.pairEquiv).trans Nat.pairEquiv
  let t (i : ℕ) := if (row n ∩ s i).Infinite then row n ∩ s i else univ
  have ht (i : ℕ) : (t i).Infinite := by
    unfold t
    split_ifs with h
    · exact h
    · exact infinite_univ
  obtain ⟨f, hf, hm⟩ := choose_distinct (fun k ↦ t (e.symm k).1) (fun k ↦ ht _)
  let C (j : ℕ) := range fun p : ℕ × ℕ ↦ f (e (p.1, j, p.2))
  have hd : Disjoint (C 0) (C 1) := by
    rw [disjoint_iff_forall_ne]
    rintro _ ⟨u, rfl⟩ _ ⟨v, rfl⟩ he
    exact Nat.zero_ne_one (Prod.mk.inj (Prod.mk.inj (e.injective (hf he))).2).1
  obtain ⟨j, hj⟩ : ∃ j, C j ∉ along n := by
    by_contra! h
    obtain ⟨x, hx, hy⟩ := Ultrafilter.nonempty_of_mem (inter_mem (h 0) (h 1))
    exact disjoint_left.mp hd hx hy
  refine ⟨C j ∩ (row n ∩ ⋃ i, s i), inter_subset_right,
    fun h ↦ hj (mem_of_superset h inter_subset_left), fun i hi ↦ ?_⟩
  have inj : Injective fun k ↦ f (e (i, j, k)) :=
    fun _ _ he ↦ (Prod.mk.inj (Prod.mk.inj (e.injective (hf he))).2).2
  apply (infinite_range_of_injective inj).mono
  rintro _ ⟨k, rfl⟩
  have hx : f (e (i, j, k)) ∈ row n ∩ s i := by simpa [t, hi] using hm (e (i, j, k))
  exact ⟨hx.2, ⟨(i, k), rfl⟩, hx.1, mem_iUnion.mpr ⟨i, hx.2⟩⟩

/-- An ultrafilter test in each row and only finitely many exceptions. -/
def two : Plan where
  yes := .two
  no := .half
  small := allowed false true
  mono := allowed_mono
  union := allowed_union
  rows := allowed_row
  thin s hs := by
    choose A hA hn hh using splitSets s
    let B := tails s ∪ ⋃ n, A n
    have hit (i) : (s i ∩ B).Infinite := by
      by_cases h : sparse (s i)
      · exact (tails_hit (hs.1 i) h).mono (inter_subset_inter Subset.rfl subset_union_left)
      · unfold sparse at h
        push Not at h
        obtain ⟨n, h⟩ := h
        exact (hh n i h).mono (inter_subset_inter Subset.rfl
          ((subset_iUnion A n).trans subset_union_right))
    refine ⟨B, union_subset (tails_subset s) (iUnion_subset fun n ↦
      (hA n).trans inter_subset_right), (hit 0).mono inter_subset_right, ?_, hit⟩
    refine low_mono ?_ low_empty
    intro n h
    apply False.elim
    apply h
    refine low_mono ?_ (low_union (finite_low (n := n) (tails_sparse s n)) (hn n))
    rintro x ⟨hx, ht | ht⟩
    · exact Or.inl ⟨hx, ht⟩
    obtain ⟨m, hm⟩ := mem_iUnion.mp ht
    have he : m = n := (show x.1 = m from (hA m hm).1).symm.trans hx
    exact Or.inr (he ▸ hm)
  block _ ha h := h (Set.Finite.subset ha fun _ hi ↦ forced hi)

private theorem frequently {s : ℕ → Set D} (hs : {i | sparse (s i)}.Finite) :
    ∃ K : Set ℕ, K ∉ hyperfilter ℕ ∧
      {i | ∃ n ∈ K, (row n ∩ s i).Infinite}.Infinite := by
  classical
  let H := {i | sparse (s i)}ᶜ
  have hi : H.Infinite := by
    apply (infinite_univ.sdiff hs).mono
    exact fun _ h ↦ h.2
  have ex (i : H) : ∃ n, (row n ∩ s i).Infinite := by
    by_contra! h
    exact i.property (show sparse (s i) from h)
  choose g hg using ex
  by_cases h : (range g).Finite
  · exact ⟨range g, low_fin (b := true) h,
      hi.mono fun i h ↦ ⟨_, mem_range_self (⟨i, h⟩ : H), hg _⟩⟩
  obtain ⟨K, hk, hinf, hn⟩ := InfiniteThinning.exists_infinite_subset_notMem h (hyperfilter ℕ)
  refine ⟨K, hn, fun hf ↦ hinf ?_⟩
  apply (Set.Finite.image g (hf.preimage (Subtype.val_injective.injOn))).subset
  intro n hnk
  obtain ⟨i, rfl⟩ := hk hnk
  exact ⟨i, ⟨_, hnk, hg i⟩, rfl⟩

/-- Finite intersections with all rows outside an ultrafilter-small set of exceptions. -/
def three : Plan where
  yes := .three
  no := .two
  small := allowed true false
  mono := allowed_mono
  union := allowed_union
  rows := allowed_row
  thin s hs := by
    by_cases h : {i | sparse (s i)}.Infinite
    · obtain ⟨j, hj⟩ := h.nonempty
      refine ⟨_, tails_subset s, (tails_hit (hs.1 j) hj).mono inter_subset_right,
        low_mono ?_ low_empty, ?_⟩
      · exact fun i hi ↦ False.elim (hi (tails_sparse s i))
      · apply h.mono
        exact fun i hi ↦ tails_hit (hs.1 i) hi
    obtain ⟨K, hk, hi⟩ := frequently (not_infinite.mp h)
    let A := {x : D | x.1 ∈ K} ∩ ⋃ i, s i
    have hit : {i | (s i ∩ A).Infinite}.Infinite := by
      apply hi.mono
      rintro i ⟨n, hn, h⟩
      apply h.mono
      intro x hx
      exact ⟨hx.2, show x.1 ∈ K from (show x.1 = n from hx.1).symm ▸ hn, mem_iUnion.mpr ⟨i, hx.2⟩⟩
    obtain ⟨i, hi⟩ := hit.nonempty
    refine ⟨A, inter_subset_right, (show (s i ∩ A).Infinite from hi).mono inter_subset_right,
      ?_, hit⟩
    refine low_mono ?_ (show low (hyperfilter ℕ) true K from hk)
    intro n hn
    obtain ⟨x, hx, hm⟩ := (show (row n ∩ A).Infinite from hn).nonempty
    exact (show x.1 = n from hx) ▸ (show x.1 ∈ K from hm.1)
  block A ha h := low_univ (low_mono (fun i _ ↦ h i) ha)

/-- Both conclusions of the matrix construction under the continuum hypothesis. -/
theorem separates (p : Plan) (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Space p.yes (Point p) ∧ ¬Space p.no (Point p) :=
  ⟨positive p h, negative p h⟩

/-- The positive property for the half construction. -/
theorem half_yes (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Space .half (Point half) := positive half h

/-- Failure of the next stronger property for the half construction. -/
theorem half_no (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬Space .one (Point half) := negative half h

/-- The positive property for the two construction. -/
theorem two_yes (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Space .two (Point two) := positive two h

/-- Failure of the next stronger property for the two construction. -/
theorem two_no (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬Space .half (Point two) := negative two h

/-- The positive property for the three construction. -/
theorem three_yes (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Space .three (Point three) := positive three h

/-- Failure of the next stronger property for the three construction. -/
theorem three_no (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬Space .two (Point three) := negative three h

/-- The positive property for the four construction. -/
theorem four_yes (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Space .four (Point four) := positive four h

/-- Failure of the next stronger property for the four construction. -/
theorem four_no (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬Space .three (Point four) := negative four h

end TopologyByExample.Alpha.Matrix
