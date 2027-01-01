/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.Game

/-!
# A rich array exactly at the prescribed rank

A column codes a finite set of triples (n,a,r). The first coordinate
is a label. The second indexes an available ordinal, and the third
is a finite offset. In each round use the ordinal chosen by the
adversary, together with decreasing offsets for the finite set of
labels. This realizes an entire play in a single column.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Cardinal
open scoped Ordinal

namespace TopologyByExample.Alpha.Overlap

open TopologyByExample.Alpha.Matrix

private abbrev Record := Finset (ℕ × ℕ × ℕ)

private def encode := (Countable.exists_injective_nat (Record × ℕ)).choose

private theorem injective_encode : Injective encode :=
  (Countable.exists_injective_nat (Record × ℕ)).choose_spec

private def cell (i : ℕ) (B : Record) (k : ℕ) : D := (i, encode (B, k))

private def tag (z : D) : Record := (invFun encode z.2).1

private theorem tag_cell (i : ℕ) (B : Record) (k : ℕ) :
    tag (cell i B k) = B := by
  simp only [tag, cell, leftInverse_invFun injective_encode (B, k)]

variable {δ : Scale} (e : ℕ → Iio δ.bound)

private def value (p : ℕ × ℕ) : Ordinal.{0} := ω * (e p.1).val + p.2

private theorem value_lt (p : ℕ × ℕ) {β : Ordinal.{0}} (hp : (e p.1).val < β) :
    value e p < ω * β :=
  Ordinal.lt_mul_iff.mpr ⟨_, hp, _, Ordinal.natCast_lt_omega0 p.2, rfl⟩

/-- At label n only finitely many pairs are allowed, and their
value must beat every earlier entry of the record. -/
private def blocks (n : ℕ) : Set D :=
  {z | z.1 ≤ n ∧ ∃ p : ℕ × ℕ, p.1 ≤ n ∧ p.2 ≤ n ∧ (n, p) ∈ tag z ∧
    ∀ q ∈ tag z, q.1 < n → value e p < value e q.2}

private theorem blocks_subset (n : ℕ) : blocks e n ⊆ ⋃ i ∈ Iic n, row i :=
  fun z hz ↦ mem_iUnion₂.mpr ⟨z.1, hz.1, rfl⟩

private theorem blocks_infinite (n : ℕ) : (blocks e n).Infinite := by
  let B : Record := {(n, 0, 0)}
  have hi : Injective (cell 0 B) :=
    fun _ _ h ↦ (Prod.mk.inj (injective_encode (Prod.mk.inj h).2)).2
  apply (infinite_range_of_injective hi).mono
  rintro _ ⟨k, rfl⟩
  refine ⟨Nat.zero_le n, (0, 0), Nat.zero_le _, Nat.zero_le _, ?_, ?_⟩
  · simp [tag_cell, B]
  simp [tag_cell, B]

private theorem blocks_ranked : Ranked (ω * δ.bound) (blocks e) := by
  have ex (n) (z) (hz : z ∈ blocks e n) :
      ∃ p : ℕ × ℕ, p.1 ≤ n ∧ p.2 ≤ n ∧ (n, p) ∈ tag z ∧
        ∀ q ∈ tag z, q.1 < n → value e p < value e q.2 := hz.2
  choose! p hp using ex
  refine ⟨fun z n ↦ value e (p n z), fun n ↦ ?_,
    fun n z _ ↦ value_lt e _ (e _).property, ?_⟩
  · refine (((finite_Iic n).prod (finite_Iic n)).image (value e)).subset ?_
    rintro _ ⟨z, hz, rfl⟩
    exact mem_image_of_mem _ ⟨(hp n z hz).1, (hp n z hz).2.1⟩
  intro z i j hi hj hij
  exact (hp j z hj).2.2.2 _ (hp i z hi).2.2.1 hij

private def offset (F : Finset ℕ) (n : ℕ) := (F.filter (n < ·)).card

private theorem offset_strict {F : Finset ℕ} {i j : ℕ} (hj : j ∈ F) (h : i < j) :
    offset F j < offset F i := by
  apply Finset.card_lt_card
  refine ⟨fun k hk ↦ ?_, fun hh ↦ ?_⟩
  · obtain ⟨hf, hi⟩ := Finset.mem_filter.mp hk
    exact Finset.mem_filter.mpr ⟨hf, h.trans hi⟩
  exact (lt_irrefl j) (Finset.mem_filter.mp (hh (Finset.mem_filter.mpr ⟨hj, h⟩))).2

private theorem survive (he : Surjective e) {C : Set D} {i : ℕ} {α : Ordinal.{0}}
    (hα : α < δ.bound) (A : Record) (b : ℕ) (ha : ∀ p ∈ A, α ≤ (e p.2.1).val)
    (h : ∀ B : Record, A ⊆ B → (∀ p ∈ B, p ∉ A → b ≤ p.1) → cell i B 0 ∈ C) :
    ¬ Spoil (blocks e) (· ⊆ ∅) α C := by
  induction α using WellFoundedLT.induction generalizing C A b with
  | ind α ih =>
    rw [Spoil]
    rintro (hc | ⟨γ, m, hm⟩)
    · exact hc (h A Subset.rfl fun _ hp hn ↦ (hn hp).elim)
    have hg : γ.val < α := γ.property
    obtain ⟨a, ha'⟩ := he ⟨γ.val, hg.trans hα⟩
    have he' : (e a).val = γ.val := congrArg Subtype.val ha'
    obtain ⟨F, hf, ht, hs⟩ := hm (max (max i b) (max a m))
    let T := F.image fun n ↦ (n, a, offset F n)
    let c := max b (F.sup id)
    refine ih _ hg (hg.trans hα) (A ∪ T) c ?_ ?_ hs
    · intro p hp
      rcases Finset.mem_union.mp hp with hp | hp
      · exact (hg.trans_le (ha p hp)).le
      obtain ⟨n, -, rfl⟩ := Finset.mem_image.mp hp
      exact he'.ge
    intro B hb hl
    constructor
    · refine h B (Finset.subset_union_left.trans hb) fun p hp hn ↦ ?_
      by_cases h' : p ∈ T
      · obtain ⟨n, hnf, rfl⟩ := Finset.mem_image.mp h'
        exact ((le_max_right _ _).trans (le_max_left _ _)).trans (ht n hnf)
      exact (le_max_left _ _).trans (hl p hp (fun h ↦ h' ((Finset.mem_union.mp h).resolve_left hn)))
    intro n hn
    obtain ⟨h₁, h₂⟩ := max_le_iff.mp (ht n hn)
    obtain ⟨hi, -⟩ := max_le_iff.mp h₁
    obtain ⟨han, hmn⟩ := max_le_iff.mp h₂
    have ho : offset F n ≤ n := (Finset.card_filter_le _ _).trans (hf.trans hmn)
    refine ⟨hi, (a, offset F n), han, ho, ?_, ?_⟩
    · rw [tag_cell]
      exact hb (Finset.mem_union_right _ (Finset.mem_image_of_mem _ hn))
    rw [tag_cell]
    intro p hp hp'
    have hp'' : p ∈ A ∪ T := by
      by_contra hne
      have hn' : n ≤ F.sup id := Finset.le_sup (f := id) hn
      exact (hn'.trans ((le_max_right _ _).trans (hl p hp hne))).not_gt hp'
    rcases Finset.mem_union.mp hp'' with hp | hp
    · have hm : (e a).val < (e p.2.1).val := he'.trans_lt (hg.trans_le (ha p hp))
      exact (value_lt e (a, offset F n) hm).trans_le le_self_add
    obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hp
    exact add_lt_add_right (Nat.cast_lt.mpr (offset_strict hn hp')) _

/-- A rich array at rank ω · κ made of infinite sets, each contained
in a finite union of standard rows. -/
theorem rich_ranked (δ : Scale) :
    ∃ s : ℕ → Set D, Rich δ s univ ∧ Ranked (ω * δ.bound) s ∧
      (∀ n, (s n).Infinite) ∧ ∀ n, s n ⊆ ⋃ i ∈ Iic n, row i := by
  have : Countable (Iio δ.bound) := (countable_Iio_of_lt_omega_one δ.countable).to_subtype
  have : Nonempty (Iio δ.bound) := ⟨1, δ.one_lt⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (Iio δ.bound)
  refine ⟨blocks e, ?_, blocks_ranked e, blocks_infinite e, blocks_subset e⟩
  intro k α
  exact survive e he (i := k) α.property ∅ 0 (by simp) fun _ _ _ ↦ ⟨trivial, le_rfl⟩

end TopologyByExample.Alpha.Overlap
