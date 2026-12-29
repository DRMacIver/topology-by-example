/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HittingPrinciples
public import TopologyByExample.Theorems.UniverseProperties.TowerTreeFamily

/-!
# Small hitting subfamilies and separated chains

Suppose that every ω-hitting family has a hitting subfamily of size at most `ℵ₁`.
Every chain under almost inclusion has an infinite pseudointersection or a coinitial
subfamily of size at most `ℵ₁`. Consequently a tower family has at most `2 ^ ℵ₁` chains.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal Set

namespace TopologyByExample

variable {C : Set (Set ℕ)}

/-- The infinite complements of members of a chain without an infinite pseudointersection
are ω-hitting unless the chain has a countable coinitial subfamily. A small hitting subfamily
of these complements also gives a small coinitial subfamily. -/
private theorem exists_small_coinitial (h : Alpha.SmallHittingSubfamilies)
    (hi : ∀ A ∈ C, A.Infinite) (hc : ∀ A ∈ C, ∀ B ∈ C, A ⊆* B ∨ B ⊆* A)
    (hp : ∀ X : Set ℕ, X.Infinite → ∃ A ∈ C, ¬ X ⊆* A) :
    ∃ S ⊆ C, #S ≤ ℵ₁ ∧ ∀ A ∈ C, ∃ B ∈ S, B ⊆* A := by
  by_contra hno
  have lower (S : Set (Set ℕ)) (hS : S ⊆ C) (hs : #S ≤ ℵ₁) :
      ∃ A ∈ C, ∀ B ∈ S, A ⊆* B := by
    by_contra! hbad
    refine hno ⟨S, hS, hs, fun A hA ↦ ?_⟩
    obtain ⟨B, hB, hn⟩ := hbad A hA
    exact ⟨B, hB, (hc A hA B (hS hB)).resolve_left hn⟩
  let H := {B : Set ℕ | B.Infinite ∧ Bᶜ ∈ C}
  have hH : Alpha.OmegaHitting H := by
    intro X hX
    choose B hB hmiss using fun n ↦ hp (X n) (hX n)
    obtain ⟨A, hA, hlow⟩ := lower (range B) (range_subset_iff.mpr hB)
      ((mk_range_le.trans_eq mk_nat).trans aleph0_lt_aleph_one.le)
    have hit (n : ℕ) : (X n ∩ Aᶜ).Infinite :=
      fun ha ↦ hmiss n (AlmostSubset.trans ha (hlow _ (mem_range_self n)))
    exact ⟨Aᶜ, ⟨(hit 0).mono inter_subset_right, by simpa using hA⟩, hit⟩
  obtain ⟨G, hG, hsize, hhit⟩ := h H (fun _ hB ↦ hB.1) hH
  obtain ⟨A, hA, hlow⟩ := lower (compl '' G) (image_subset_iff.mpr fun _ hB ↦ (hG hB).2)
    (mk_image_le.trans hsize)
  obtain ⟨B, hB, hAB⟩ := hhit A (hi A hA)
  exact hAB (by simpa only [almostSubset_iff, sdiff_compl] using hlow _ (mem_image_of_mem _ hB))

/-- Code a chain by a sequence of pairwise infinitely intersecting sets, one of which is
almost contained in each member of the chain. -/
private theorem exists_chain_code (h : Alpha.SmallHittingSubfamilies)
    (hi : ∀ A ∈ C, A.Infinite) (hc : ∀ A ∈ C, ∀ B ∈ C, A ⊆* B ∨ B ⊆* A)
    {ι : Type} [Nonempty ι] (hι : #ι = ℵ₁) :
    ∃ f : ι → Set ℕ, (∀ i j, (f i ∩ f j).Infinite) ∧ ∀ A ∈ C, ∃ i, f i ⊆* A := by
  classical
  by_cases hp : ∃ X : Set ℕ, X.Infinite ∧ ∀ A ∈ C, X ⊆* A
  · obtain ⟨X, hX, hXC⟩ := hp
    exact ⟨fun _ ↦ X, fun _ _ ↦ by simpa using hX, fun A hA ↦ ⟨Classical.arbitrary ι, hXC A hA⟩⟩
  push Not at hp
  obtain ⟨S, hS, hs, hcover⟩ := exists_small_coinitial h hi hc hp
  obtain ⟨A, hA, -⟩ := hp univ infinite_univ
  obtain ⟨B, hB, -⟩ := hcover A hA
  have : Nonempty S := ⟨⟨B, hB⟩⟩
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp (hs.trans_eq hι.symm)
  let g := Function.invFun e
  refine ⟨fun i ↦ g i, fun i j ↦ ?_, fun A hA ↦ ?_⟩
  · have h₁ := hS (g i).property
    have h₂ := hS (g j).property
    rcases hc _ h₁ _ h₂ with hle | hle
    · exact AlmostSubset.not_finite_inter (hi _ h₁) .rfl hle
    · exact AlmostSubset.not_finite_inter (hi _ h₂) hle .rfl
  · obtain ⟨B, hB, hBA⟩ := hcover A hA
    obtain ⟨i, he⟩ := Function.invFun_surjective e.injective ⟨B, hB⟩
    exact ⟨i, by simpa only [g, he] using hBA⟩

/-- A tower family with more than continuum many chains, together with small hitting
subfamilies, forces strictly more subsets of `ω₁` than reals. -/
theorem LargeTowerFamily.lt_two_pow_aleph_one (ht : LargeTowerFamily)
    (h : Alpha.SmallHittingSubfamilies) : (𝔠 : Cardinal.{0}) < 2 ^ ℵ₁ := by
  obtain ⟨𝒜, ℬ, t, hsize⟩ := ht
  let ι := (ℵ₁ : Cardinal.{0}).ord.ToType
  have hι : #ι = ℵ₁ := mk_ord_toType _
  have : Nonempty ι := mk_ne_zero_iff.mp (by rw [hι]; exact (aleph_pos 1).ne')
  choose f hpair hcover using fun c : ℬ ↦ exists_chain_code h
    (fun A hA ↦ t.infinite A (t.subset _ c.property hA)) (t.chain _ c.property) hι
  have hf : Function.Injective f := by
    intro c d he
    by_contra hcd
    obtain ⟨A, hA, B, hB, hfin⟩ := t.separated _ c.property _ d.property
      (fun heq ↦ hcd (Subtype.ext heq))
    obtain ⟨i, hi⟩ := hcover c A hA
    obtain ⟨j, hj⟩ := hcover d B hB
    rw [he] at hi
    exact AlmostSubset.not_finite_inter (hpair d i j)
      (.subset_trans inter_subset_left hi) (.subset_trans inter_subset_right hj) hfin
  refine hsize.trans_le ((mk_le_of_injective hf).trans_eq ?_)
  rw [mk_arrow, lift_id, lift_id, hι, mk_set, mk_nat, ← power_mul, aleph0_mul_aleph]

end TopologyByExample
