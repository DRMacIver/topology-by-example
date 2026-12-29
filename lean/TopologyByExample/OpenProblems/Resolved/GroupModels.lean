/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.Theorems.AlphaHitting
import all TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Theorems.UniverseProperties.DistributivityBounds

/-!
# Ramsey diagonals in α₂ groups in the Laver model

Translate the rows to converge to the identity. Dow's implication then supplies a
convergent set containing almost all of every translated row. Number its points
and thin the indices so that each entry strictly above the diagonal is either the
identity or has number at least its row index. Translating back gives the desired
Ramsey convergence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.GroupModels

open Filter Set Topology Alpha RecentProgress2

variable {X : Type} [TopologicalSpace X]

private theorem converges_range {x : X} {f : ℕ → X} (hf : Tendsto f atTop (𝓝 x)) :
    Converges x (range f) := by
  intro U hu
  have hfin : (f ⁻¹' U)ᶜ.Finite := mem_cofinite.mp (by
    rw [Nat.cofinite_eq_atTop]
    exact hf hu)
  exact (hfin.image f).subset (by rintro _ ⟨⟨k, rfl⟩, hk⟩; exact ⟨k, hk, rfl⟩)

/-- The sequence formulation of α₂ gives the convergent-set formulation. -/
theorem two_of_alpha2 (h : IsAlpha2Space X) : Space .two X := by
  constructor
  intro x s hs _
  have rows (n : ℕ) : ∃ f : ℕ → X, (∀ k, f k ∈ s n) ∧
      Tendsto f atTop (𝓝 x) ∧ (range f).Infinite := by
    let e := (hs n).2.1.natEmbedding _
    let f (k : ℕ) := (e k).val
    have hf : Function.Injective f := Subtype.val_injective.comp e.injective
    have hm (k) : f k ∈ s n := (e k).property
    refine ⟨f, hm, ?_, infinite_range_of_injective hf⟩
    rw [← Nat.cofinite_eq_atTop]
    intro U hu
    exact mem_cofinite.mpr ((((hs n).2.2 U hu).preimage hf.injOn).subset fun k hk ↦ ⟨hm k, hk⟩)
  choose f hf ht using rows
  obtain ⟨t, htx, hi⟩ := h x f ht
  let A := (⋃ n, s n) ∩ range t
  have hall (n) : (s n ∩ A).Infinite := by
    refine (hi n).mono ?_
    rintro _ ⟨⟨k, rfl⟩, hk⟩
    exact ⟨hf n k, mem_iUnion.mpr ⟨n, hf n k⟩, hk⟩
  exact ⟨A, inter_subset_left, (countable_range _).mono inter_subset_right,
    (hall 0).mono inter_subset_right, fun U hu ↦
      (converges_range htx U hu).subset (sdiff_subset_sdiff inter_subset_right Subset.rfl), hall⟩

private theorem tails (h : Space .one X) {x : X} {s : ℕ → ℕ → X}
    (hs : ∀ n, Tendsto (s n) atTop (𝓝 x)) :
    ∃ A : Set X, A.Countable ∧ Converges x A ∧ ∀ n, (range (s n) \ A).Finite := by
  by_cases he : ∃ i, (range (s i)).Infinite
  · obtain ⟨i, hi⟩ := he
    let S (n) := range (s n) ∪ range (s i)
    have hS (n) : (S n).Countable ∧ (S n).Infinite ∧ Converges x (S n) := by
      refine ⟨(countable_range _).union (countable_range _), hi.mono subset_union_right, ?_⟩
      intro U hu
      unfold S
      rw [union_sdiff_distrib]
      exact (converges_range (hs n) U hu).union (converges_range (hs i) U hu)
    obtain ⟨A, -, hc, -, hA, hcap⟩ := h.out x S hS (by simp)
    exact ⟨A, hc, hA, fun n ↦ (hcap n).subset (sdiff_subset_sdiff subset_union_left Subset.rfl)⟩
  exact ⟨∅, countable_empty, fun _ _ ↦ finite_empty.subset sdiff_subset, fun n ↦
    (not_infinite.mp fun hn ↦ he ⟨n, hn⟩).subset sdiff_subset⟩

/-- In a Hausdorff α₁ group, all iterated limits admit Ramsey diagonals. -/
theorem ramsey_of_one {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [T2Space G] (h : Space .one G) : HasRamseyProperty G := by
  intro x s y hs hy
  let z (n m : ℕ) := (y n)⁻¹ * s n m
  have hz (n) : Tendsto (z n) atTop (𝓝 1) := by
    simpa only [inv_mul_cancel, z] using (hs n).const_mul (y n)⁻¹
  obtain ⟨A, hc, hA, hcap⟩ := tails h hz
  have : Countable A := hc.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat A
  let B (n : ℕ) := Subtype.val '' (e ⁻¹' Iio n)
  have hrow (n) : ∃ k, ∀ m ≥ k, z n m = 1 ∨ z n m ∈ A \ B n := by
    have hB : (B n).Finite := ((finite_Iio n).preimage he.injOn).image _
    let F := (range (z n) \ A ∪ B n) \ {1}
    have hF : F.Finite := ((hcap n).union hB).subset sdiff_subset
    obtain ⟨k, hk⟩ := tendsto_atTop'.mp (hz n) Fᶜ
      (hF.isClosed.isOpen_compl.mem_nhds fun h1 ↦ h1.2 rfl)
    refine ⟨k, fun m hm ↦ or_iff_not_imp_left.mpr fun hne ↦ ?_⟩
    exact ⟨by_contra fun ha ↦ hk m hm ⟨.inl ⟨mem_range_self m, ha⟩, hne⟩,
      fun hb ↦ hk m hm ⟨.inr hb, hne⟩⟩
  choose k hk using hrow
  obtain ⟨I, -, hi, hgap⟩ := exists_sparse_subset (infinite_univ : (univ : Set ℕ).Infinite) k
  refine ⟨I, hi, fun U hu ↦ ?_⟩
  have hmul : (fun p : G × G ↦ p.1 * p.2) ⁻¹' U ∈ 𝓝 (x, 1) :=
    continuous_mul.continuousAt.preimage_mem_nhds (by simpa only [mul_one] using hu)
  obtain ⟨V, hv, W, hw, hsub⟩ := mem_nhds_prod_iff.mp hmul
  obtain ⟨l, hl⟩ := tendsto_atTop'.mp hy V hv
  obtain ⟨b, hb⟩ := (((hA W hw).preimage Subtype.val_injective.injOn).image e).bddAbove
  refine ⟨max l b, fun n hn m hm hlt hnm ↦ ?_⟩
  have hzw : z n m ∈ W := by
    rcases hk n m (hgap n hn m hm hnm) with heq | ⟨ha, hnot⟩
    · exact heq.symm ▸ mem_of_mem_nhds hw
    by_contra hnw
    have hle : e ⟨z n m, ha⟩ ≤ b := hb ⟨⟨_, ha⟩, ⟨ha, hnw⟩, rfl⟩
    exact hnot ⟨⟨_, ha⟩, hle.trans_lt ((le_max_right _ _).trans_lt hlt), rfl⟩
  have hmem : y n * z n m ∈ U := hsub (mk_mem_prod (hl n ((le_max_left _ _).trans hlt.le)) hzw)
  simpa only [z, mul_inv_cancel_left] using hmem

/-- TBE-OP-2856 holds in the Laver model. -/
theorem ramsey (hp : LaverPrinciples) : ShakhmatovAlpha2GroupHasRamseyProperty :=
  fun _ _ _ _ _ h ↦ ramsey_of_one (one_of_two_of_laver hp (two_of_alpha2 h))

/-- TBE-OP-3965 is its restriction to precompact groups. -/
theorem bounded_ramsey (hp : LaverPrinciples) :
    ShakhmatovTotallyBoundedAlpha2GroupHasRamseyProperty :=
  fun G _ _ hg ht _ ↦ ramsey hp G hg ht

end TopologyByExample.OpenProblems.Resolved.GroupModels
