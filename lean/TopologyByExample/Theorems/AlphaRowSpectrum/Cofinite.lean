/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRowSpectrum.Basic
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# The cofinite ideal and the first two supports

A cofinite witness on a set of labels reduces the entire selection
problem on their union to the sets with finite sections. This lets
the half property at a support control disjoint families in the
first ideal there.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter

namespace TopologyByExample.Alpha.RowSpectrum

variable {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → Set X} {L : Set ℕ}

/-- All the properties hold on any set with finite sections. -/
theorem BaseOne.selects (h : BaseOne x s) {D : Set X} (hf : ∀ i, (s i ∩ D).Finite) (k : Kind) :
    SelectsOn k x D := by
  refine SelectsOn.weaken (k := .one) ?_ (by cases k <;> decide)
  intro t ht hd _
  obtain ⟨A, ha, he⟩ := h _ ht fun n i ↦ (hf i).subset (inter_subset_inter Subset.rfl (hd n))
  exact ht.solution ha he

/-- The first and second properties on a support give ordinary
cofinite and infinite capture on its labels. -/
theorem test_rows (hs : Rows x s) (hL : L.Nonempty) {k : Kind} (h : L ∈ success x s k)
    (hk : k = .one ∨ k = .two) :
    ∃ A, Converges x A ∧
      ∀ i ∈ L, (k = .one → (s i \ A).Finite) ∧ (k = .two → (s i ∩ A).Infinite) := by
  obtain ⟨e, he⟩ := (to_countable L).exists_eq_range hL
  have hb (n) : s (e n) ⊆ block s L := row_subset (he.symm.subset (mem_range_self n))
  obtain ⟨A, -, -, -, ha, hc⟩ := h _ (hs.reindex e) hb (by rintro rfl; simp at hk)
  refine ⟨A, ha, fun i hi ↦ ?_⟩
  obtain ⟨n, rfl⟩ := he.subset hi
  constructor <;> rintro rfl <;> exact hc n

/-- On a disjoint system with the row-finite hypothesis, the first
ideal of successful supports is exactly the cofinite-capture ideal. -/
theorem first_iff (hs : Rows x s) (hd : Pairwise (Disjoint on s)) (hb : BaseOne x s) :
    L ∈ success x s .one ↔ L ∈ rowIdeal .cofinite x s := by
  constructor
  · intro h
    rcases L.eq_empty_or_nonempty with rfl | hn
    · exact rowIdeal.finite hs finite_empty
    obtain ⟨A, ha, hc⟩ := test_rows hs hn h (.inl rfl)
    exact ⟨A, ha, fun i hi ↦ (hc i hi).1 rfl⟩
  rintro ⟨A, ha, hc⟩
  have hf (i) : (s i ∩ (block s L \ A)).Finite := by
    by_cases hi : i ∈ L
    · exact (show (s i \ A).Finite from hc i hi).subset fun _ h ↦ ⟨h.1, h.2.2⟩
    apply finite_empty.subset
    rintro a ⟨hm, hn, -⟩
    obtain ⟨j, hj, hp⟩ := mem_iUnion₂.mp hn
    exact (disjoint_left.mp (hd (show i ≠ j from fun e ↦ hi (e.symm ▸ hj))) hm hp).elim
  exact ((ha.selectsOn .one).union (hb.selects hf .one)).mono fun _ h ↦
    or_iff_not_imp_left.mpr fun hn ↦ ⟨h, hn⟩

/-- Half selection implies the local disjoint subunion condition. -/
theorem subunions (hs : Rows x s) (hd : Pairwise (Disjoint on s)) (hb : BaseOne x s)
    (hL : L ∈ success x s .half) : SubunionsOn (success x s .one) L := by
  classical
  intro a ha hm had
  by_cases hf : {i | a i = ∅}.Infinite
  · refine ⟨_, hf, (law hs _).finite (finite_empty.subset ?_)⟩
    intro z hz
    obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp hz
    exact (show a i = ∅ from hi) ▸ h
  have hi := infinite_univ.sdiff (not_infinite.mp hf)
  obtain ⟨r, hr, he⟩ := extraction_of_frequently_atTop (Nat.frequently_atTop_iff_infinite.mpr hi)
  choose A hc hh using fun i ↦ (first_iff hs hd hb).mp (hm (r i))
  let t i := block s (a (r i)) ∩ A i
  have hfin (i j) (hj : j ∈ a (r i)) : (s j \ t i).Finite :=
    (show (s j \ A i).Finite from hh i j hj).subset fun _ h ↦
      ⟨h.1, fun hm ↦ h.2 ⟨row_subset hj h.1, hm⟩⟩
  have ht (i) : (t i).Infinite := by
    obtain ⟨j, hj⟩ := ne_empty_iff_nonempty.mp (show a (r i) ≠ ∅ from (he i).2)
    exact fun h ↦ (hs j).2.1 (Finite.of_sdiff (hfin i j hj) h)
  have hd' : Pairwise (Disjoint on t) := fun _ _ h ↦
    (disjoint_block hd (had (hr.injective.ne h))).mono inter_subset_left inter_subset_left
  have hc' (i) : (t i).Countable :=
    ((to_countable _).biUnion fun j _ ↦ (hs j).1).mono inter_subset_left
  obtain ⟨B, -, -, -, hB, hcap⟩ := hL t (fun i ↦ ⟨hc' i, ht i, (hc i).subset inter_subset_right⟩)
    (fun i ↦ inter_subset_left.trans (block_mono (ha _))) (fun _ ↦ hd')
  refine ⟨r '' {i | (t i \ B).Finite}, Set.Infinite.image hr.injective.injOn hcap,
    (first_iff hs hd hb).mpr ⟨B, hB, fun j hj ↦ ?_⟩⟩
  obtain ⟨_, ⟨i, hi, rfl⟩, hm⟩ := mem_iUnion₂.mp hj
  exact ((hfin i j hm).union hi).subset fun _ h ↦
    or_iff_not_imp_left.mpr fun hn ↦ ⟨by_contra fun he ↦ hn ⟨h.1, he⟩, h.2⟩

end TopologyByExample.Alpha.RowSpectrum
