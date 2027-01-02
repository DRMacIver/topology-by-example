/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Covers

/-!
# Countable scales of opens between two approximations

Between a set K way below U and the open U we can interpolate a
scale of opens indexed in reverse order by any countable linear order.
This will supply the levels in the converse of the covering theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame

variable {X I : Type*} [TopologicalSpace X] [LinearOrder I] {K U : Set X}

/-- A finite initial part of a scale, with arbitrary values elsewhere. -/
private structure Chart (K U : Set X) (I : Type*) [LinearOrder I] where
  domain : Finset I
  val : I → Set X
  valid : ∀ i ∈ domain, IsOpen (val i) ∧ WayBelowOpen K (val i) ∧ WayBelowOpen (val i) U
  dec : ∀ i ∈ domain, ∀ j ∈ domain, i < j → WayBelowOpen (val j) (val i)

namespace Chart

private theorem hole (p : Chart K U I) (hu : IsOpen U) (hk : WayBelowOpen K U) (a : I) :
    ∃ B, IsOpen B ∧ B ⊆ U ∧ WayBelowOpen K B ∧
      (∀ i ∈ p.domain, i < a → B ⊆ p.val i) ∧
      ∀ i ∈ p.domain, a < i → WayBelowOpen (p.val i) B := by
  let low := p.domain.filter (· < a)
  by_cases he : low.Nonempty
  · let m := low.max' he
    have hm := Finset.mem_filter.mp (low.max'_mem he)
    refine ⟨p.val m, (p.valid _ hm.1).1, (p.valid _ hm.1).2.2.1,
      (p.valid _ hm.1).2.1, ?_, fun i hi h ↦ p.dec _ hm.1 _ hi (hm.2.trans h)⟩
    intro i hi h
    have him : i ≤ m := low.le_max' _ (Finset.mem_filter.mpr ⟨hi, h⟩)
    rcases him.eq_or_lt with rfl | hl
    · exact Subset.rfl
    exact (p.dec i hi _ hm.1 hl).1
  exact ⟨U, hu, Subset.rfl, hk, fun i hi h ↦ (he ⟨i, Finset.mem_filter.mpr ⟨hi, h⟩⟩).elim,
    fun _ hi _ ↦ (p.valid _ hi).2.2⟩

variable [CoreCompactSpace X]

private theorem fill (p : Chart K U I) (hu : IsOpen U) (hk : WayBelowOpen K U) (a : I) :
    ∃ W, IsOpen W ∧ WayBelowOpen K W ∧ WayBelowOpen W U ∧
      (∀ i ∈ p.domain, i < a → WayBelowOpen W (p.val i)) ∧
      ∀ i ∈ p.domain, a < i → WayBelowOpen (p.val i) W := by
  obtain ⟨B, hb, hbu, hkb, hlo, hhi⟩ := p.hole hu hk a
  let high := p.domain.filter (a < ·)
  have ex : ∃ A, K ⊆ A ∧ WayBelowOpen A B ∧ ∀ i ∈ p.domain, a < i → p.val i ⊆ A := by
    by_cases he : high.Nonempty
    · let m := high.min' he
      have hm := Finset.mem_filter.mp (high.min'_mem he)
      refine ⟨p.val m, (p.valid _ hm.1).2.1.1, hhi _ hm.1 hm.2, ?_⟩
      intro i hi h
      have hmi : m ≤ i := high.min'_le _ (Finset.mem_filter.mpr ⟨hi, h⟩)
      rcases hmi.eq_or_lt with rfl | hl
      · exact Subset.rfl
      exact (p.dec _ hm.1 _ hi hl).1
    exact ⟨K, Subset.rfl, hkb, fun i hi h ↦ (he ⟨i, Finset.mem_filter.mpr ⟨hi, h⟩⟩).elim⟩
  obtain ⟨A, hka, hab, ha⟩ := ex
  obtain ⟨W, hw, haw, hwb⟩ := CoreCompactSpace.interpolate hb hab
  exact ⟨W, hw, WayBelowOpen.mono hka haw Subset.rfl, WayBelowOpen.mono Subset.rfl hwb hbu,
    fun i hi h ↦ WayBelowOpen.mono Subset.rfl hwb (hlo i hi h),
    fun i hi h ↦ WayBelowOpen.mono (ha i hi h) haw Subset.rfl⟩

private theorem extend (p : Chart K U I) (hu : IsOpen U) (hk : WayBelowOpen K U) (a : I) :
    ∃ q : Chart K U I, a ∈ q.domain ∧ p.domain ⊆ q.domain ∧
      ∀ i ∈ p.domain, q.val i = p.val i := by
  by_cases h : a ∈ p.domain
  · exact ⟨p, h, Finset.Subset.refl _, fun _ _ ↦ rfl⟩
  obtain ⟨W, hw, hkw, hwu, hl, hr⟩ := p.fill hu hk a
  let f i := if i = a then W else p.val i
  have ha : f a = W := ite_eq_left rfl
  have he (i) (hi : i ∈ p.domain) : f i = p.val i :=
    ite_eq_right (show i ≠ a from fun e ↦ h (e ▸ hi))
  refine ⟨⟨insert a p.domain, f, ?_, ?_⟩, Finset.mem_insert_self _ _,
    Finset.subset_insert _ _, he⟩
  · intro i hi
    rcases Finset.mem_insert.mp hi with rfl | hi
    · rw [ha]
      exact ⟨hw, hkw, hwu⟩
    rw [he i hi]
    exact p.valid i hi
  intro i hi j hj hij
  rcases Finset.mem_insert.mp hi with rfl | hI <;>
    rcases Finset.mem_insert.mp hj with rfl | hJ
  · exact (lt_irrefl _ hij).elim
  · rw [ha, he j hJ]
    exact hr j hJ hij
  · rw [ha, he i hI]
    exact hl i hI hij
  rw [he i hI, he j hJ]
  exact p.dec _ hI _ hJ hij

end Chart

/-- A scale in which each higher level is way below every lower one. -/
theorem scale [CoreCompactSpace X] (I : Type*) [LinearOrder I] [Countable I] [Nonempty I]
    (hu : IsOpen U) (hk : WayBelowOpen K U) :
    ∃ f : I → Set X, (∀ i, IsOpen (f i) ∧ WayBelowOpen K (f i) ∧ WayBelowOpen (f i) U) ∧
      ∀ i j, i < j → WayBelowOpen (f j) (f i) := by
  obtain ⟨r, hr⟩ := exists_surjective_nat I
  choose e he hs hg using fun (n : ℕ) (p : Chart K U I) ↦ p.extend hu hk (r n)
  let empty : Chart K U I :=
    ⟨∅, fun _ ↦ ∅, fun _ h ↦ (Finset.notMem_empty _ h).elim,
      fun _ h ↦ (Finset.notMem_empty _ h).elim⟩
  let P : ℕ → Chart K U I := Nat.rec empty e
  have hm : Monotone fun n ↦ (P n).domain := monotone_nat_of_le_succ fun n ↦ hs n _
  choose t ht using hr
  have mem (i) : i ∈ (P (t i + 1)).domain := by
    have h := he (t i) (P (t i))
    rw [ht i] at h
    exact h
  let f i := (P (t i + 1)).val i
  have same (i) (n : ℕ) (h : t i + 1 ≤ n) : (P n).val i = f i := by
    induction n, h using Nat.le_induction with
    | base => rfl
    | succ n h ih => exact (hg n (P n) i (hm h (mem i))).trans ih
  refine ⟨f, fun i ↦ (P (t i + 1)).valid i (mem i), fun i j hij ↦ ?_⟩
  let n := max (t i + 1) (t j + 1)
  have hi : t i + 1 ≤ n := le_max_left _ _
  have hj : t j + 1 ≤ n := le_max_right _ _
  rw [← same i n hi, ← same j n hj]
  exact (P n).dec _ (hm hi (mem i)) _ (hm hj (mem j)) hij

end TopologyByExample.ScottGame
