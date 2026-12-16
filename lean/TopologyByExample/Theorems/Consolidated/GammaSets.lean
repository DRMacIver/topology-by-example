/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Order.Interval.Set.Infinite
public import Mathlib.SetTheory.Cardinal.Aleph
public import TopologyByExample.Theorems.SetTheoretic.Bundle01

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.GammaSets`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: GammaSets/SparseTower.lean
section _Consolidated_001

/-!
# Sparse towers of length `ω₁` under CH

Orenshtein and Tsaban build `γ`-sets `T ∪ [ℕ]^{<ω}` from an *unbounded tower* `T`: an almost
decreasing family `x_α` (`α < 𝔟`) of infinite subsets of `ℕ` whose increasing enumerations are
unbounded. What their proof uses of unboundedness is the folklore consequence (their Lemma 3.1)
that for every partition of `ℕ` into finite intervals `(m n, m (n + 1))` and every `α`, some later
`x_β` misses infinitely many of the intervals. Here we build, under the hypothesis `𝔠 ≤ #ι` for an
`ω₁`-like well order `ι`, a tower with exactly this property (`IsSparseTower`), by a transfinite
recursion that meets each interval partition directly instead of going through the bounding
number. Under CH the order type `ω₁` is such an index (`exists_omegaOneLike`).

## Main results

* `exists_sparse_subset`: an infinite set has an infinite subset with infinite complement in it
  which misses infinitely many intervals of each of countably many interval partitions.
* `exists_omegaOneLike`: a well order of cardinality `ℵ₁` all of whose initial segments are
  countable and in which every countable set is bounded.
* `exists_isSparseTower`: the tower.

## References

* T. Orenshtein and B. Tsaban, *Linear σ-additivity and some applications*, Trans. Amer. Math.
  Soc. 363 (2011), 3621–3637 (arXiv:0906.5136), Lemmas 3.1 and 3.3. The direct construction of
  the sparse tower is our own variant of their Lemma 3.3.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function Cardinal Ordinal

namespace TopologyByExample.SparseTower

/-- The set `x` contains no point of the open interval `(a, b)`. -/
def MissesInterval (x : Set ℕ) (a b : ℕ) : Prop := ∀ k ∈ x, ¬ (a < k ∧ k < b)

/-- Missing an interval passes to subsets. -/
theorem MissesInterval.mono {x y : Set ℕ} {a b : ℕ} (h : MissesInterval x a b) (hyx : y ⊆ x) :
    MissesInterval y a b := fun k hk => h k (hyx hk)

/-- An infinite set `a` has an infinite subset `x`, with `a \ x` infinite, that misses infinitely
many of the intervals `(m n, m (n + 1))` for each strictly increasing `m` in a countable set. -/
theorem exists_sparse_subset {a : Set ℕ} (ha : a.Infinite) {M : Set (ℕ → ℕ)}
    (hM : M.Countable) : ∃ x ⊆ a, x.Infinite ∧ (a \ x).Infinite ∧
      ∀ m ∈ M, StrictMono m → {n | MissesInterval x (m n) (m (n + 1))}.Infinite := by
  classical
  obtain ⟨e, he⟩ := (hM.insert id).exists_eq_range (insert_nonempty _ _)
  let B : ℕ → ℕ → ℕ := fun t q => (Finset.range (t + 1)).sup fun s => e s (q + 2)
  choose nxt hnxt_mem hnxt_gt using fun b : ℕ => ha.exists_gt b
  let p : ℕ → ℕ := fun t => Nat.rec (nxt 0) (fun t q => nxt (q + B t q)) t
  have hpsucc : ∀ t, p (t + 1) = nxt (p t + B t (p t)) := fun _ => rfl
  have hpa : ∀ t, p t ∈ a := by
    intro t
    cases t
    · exact hnxt_mem _
    · rw [hpsucc]
      exact hnxt_mem _
  have hpgt : ∀ t, p t + B t (p t) < p (t + 1) := fun t => hpsucc t ▸ hnxt_gt _
  have hmono : StrictMono p := strictMono_nat_of_lt_succ fun t => by
    have := hpgt t
    omega
  have hsparse : ∀ m ∈ M, StrictMono m →
      {n | MissesInterval (range p) (m n) (m (n + 1))}.Infinite := by
    intro m hm hsm
    obtain ⟨s, hs⟩ : ∃ s, e s = m := by
      rw [← mem_range, ← he]
      exact mem_insert_of_mem _ hm
    have hinj : InjOn (fun t => p t + 1) (Ici s) := fun t _ u _ h =>
      hmono.injective (by simpa using h)
    refine Set.Infinite.mono ?_ ((Ici_infinite s).image hinj)
    rintro _ ⟨t, ht, rfl⟩ _ ⟨u, rfl⟩ ⟨h1, h2⟩
    have hle : e s (p t + 2) ≤ B t (p t) :=
      Finset.le_sup (f := fun s => e s (p t + 2)) (Finset.mem_range.2 (by simp at ht; omega))
    rw [hs] at hle
    have h1' : m (p t + 1) < p u := h1
    have h2' : p u < m (p t + 2) := h2
    rcases le_or_gt u t with hut | hut
    · have := hmono.monotone hut
      have := hsm.id_le (p t + 1)
      simp only [id] at this
      omega
    · have := hmono.monotone (show t + 1 ≤ u by omega)
      have := hpgt t
      omega
  obtain ⟨x, hxp, hxinf, hxdiff⟩ := exists_infinite_subset_infinite_sdiff
    (infinite_range_of_injective hmono.injective)
  refine ⟨x, hxp.trans (range_subset_iff.2 hpa), hxinf, hxdiff.mono ?_, fun m hm hsm => ?_⟩
  · exact sdiff_subset_sdiff_left (range_subset_iff.2 hpa)
  · refine (hsparse m hm hsm).mono ?_
    intro n hn
    exact MissesInterval.mono hn hxp

/-! ### An `ω₁`-like well order -/

/-- A linear order is `ω₁`-like if every initial segment is countable and every countable set has
a strict upper bound. -/
structure IsOmegaOneLike (ι : Type*) [LinearOrder ι] : Prop where
  /-- Initial segments are countable. -/
  countable_Iio (i : ι) : (Iio i).Countable
  /-- Countable sets are bounded. -/
  exists_gt (S : Set ι) : S.Countable → ∃ i, ∀ s ∈ S, s < i

/-- There is an `ω₁`-like well order of cardinality `ℵ₁`. -/
theorem exists_omegaOneLike : ∃ (ι : Type) (_ : LinearOrder ι) (_ : WellFoundedLT ι),
    IsOmegaOneLike ι ∧ #ι = ℵ₁ := by
  let ι := (ℵ₁ : Cardinal.{0}).ord.ToType
  have hcard : #ι = ℵ₁ := mk_ord_toType _
  have hIio : ∀ i : ι, (Iio i).Countable := fun i => by
    have h := mk_Iio_lt i (by rw [hcard, type_toType])
    rw [hcard, lt_aleph_one_iff] at h
    exact countable_coe_iff.1 (mk_le_aleph0_iff.1 h)
  refine ⟨ι, inferInstance, inferInstance, ⟨hIio, fun S hS => ?_⟩, hcard⟩
  have hU : (⋃ s ∈ S, Iic s).Countable := hS.biUnion fun s _ => by
    rw [← insert_Iio]
    exact (hIio s).insert s
  obtain ⟨i, hi⟩ : ∃ i, i ∉ ⋃ s ∈ S, Iic s := by
    by_contra! h
    have hc : Countable ι := countable_univ_iff.1 (hU.mono fun i _ => h i)
    have := mk_le_aleph0_iff.2 hc
    rw [hcard] at this
    exact absurd this (not_le.2 aleph0_lt_aleph_one)
  exact ⟨i, fun s hs => not_le.1 fun his => hi (mem_biUnion hs his)⟩

/-! ### Sparse towers -/

/-- A *sparse tower*: an almost decreasing injective family of infinite subsets of `ℕ` such that
after every index and for every interval partition there is a member missing infinitely many of
the intervals. -/
structure IsSparseTower {ι : Type*} [LinearOrder ι] (x : ι → Set ℕ) : Prop where
  /-- Every member is infinite. -/
  infinite (i : ι) : (x i).Infinite
  /-- The family is almost decreasing. -/
  almostSubset_of_le ⦃i j : ι⦄ : i ≤ j → x j ⊆* x i
  /-- Distinct indices give distinct sets. -/
  injective : Injective x
  /-- Later members miss infinitely many intervals of any given interval partition. -/
  exists_sparse (i : ι) (m : ℕ → ℕ) : StrictMono m →
    ∃ j, i < j ∧ {n | MissesInterval (x j) (m n) (m (n + 1))}.Infinite

/-- The requirements on the member of the tower chosen after the family `F` of earlier members,
meeting the interval partitions in `M`. -/
def StepSpec (F : Set (Set ℕ)) (M : Set (ℕ → ℕ)) (y : Set ℕ) : Prop :=
  y.Infinite ∧ (∀ A ∈ F, y ⊆* A ∧ (A \ y).Infinite) ∧
    ∀ m ∈ M, StrictMono m → {n | MissesInterval y (m n) (m (n + 1))}.Infinite

open scoped Classical in
/-- A set meeting `StepSpec F M`, if there is one. -/
noncomputable def step (F : Set (Set ℕ)) (M : Set (ℕ → ℕ)) : Set ℕ :=
  if h : ∃ y, StepSpec F M y then h.choose else ∅

/-- If an infinite set is almost contained in every member of `F` and `M` is countable, then
`step F M` meets `StepSpec F M`. -/
theorem step_spec {F : Set (Set ℕ)} {M : Set (ℕ → ℕ)} {a : Set ℕ} (ha : a.Infinite)
    (haF : ∀ A ∈ F, a ⊆* A) (hM : M.Countable) : StepSpec F M (step F M) := by
  have hex : ∃ y, StepSpec F M y := by
    obtain ⟨y, hya, hy, hdiff, hsp⟩ := exists_sparse_subset ha hM
    exact ⟨y, hy, fun A hA => ⟨(almostSubset_of_subset hya).trans (haF A hA),
      (haF A hA).infinite_sdiff hdiff⟩, hsp⟩
  simp only [step, hex, ↓reduceDIte]
  exact hex.choose_spec

/-- Under `𝔠 ≤ #ι`, an `ω₁`-like well order indexes a sparse tower. -/
theorem exists_isSparseTower {ι : Type} [LinearOrder ι] [WellFoundedLT ι]
    (hι : IsOmegaOneLike ι) (hc : 𝔠 ≤ #ι) : ∃ x : ι → Set ℕ, IsSparseTower x := by
  have hnn : #(ℕ → ℕ) = 𝔠 := by
    rw [← power_def, mk_nat, aleph0_power_aleph0]
  obtain ⟨f⟩ := (le_def (ℕ → ℕ) ι).1 (hnn ▸ hc)
  let μ : ι → (ℕ → ℕ) := invFun f
  have hμ : Surjective μ := invFun_surjective f.injective
  let x : ι → Set ℕ := wellFounded_lt.fix fun i IH =>
    step {A | ∃ j, ∃ h : j < i, IH j h = A} (μ '' Iic i)
  have hx : ∀ i, x i = step (x '' Iio i) (μ '' Iic i) := by
    intro i
    simp only [x]
    rw [WellFounded.fix_eq]
    congr 1
    ext A
    simp only [mem_ofPred_eq, mem_image, mem_Iio]
    constructor <;> rintro ⟨p, hp, rfl⟩ <;> exact ⟨p, hp, rfl⟩
  have hspec : ∀ i, StepSpec (x '' Iio i) (μ '' Iic i) (x i) := by
    intro i
    induction i using WellFoundedLT.induction with
    | _ i IH =>
    have hdec : ∀ j j' : Iio i, j ≤ j' → x j' ⊆* x j := by
      intro j j' hjj'
      rcases (show (j : ι) ≤ j' from hjj').eq_or_lt with h | h
      · rw [h]
      · exact ((IH j' j'.property).2.1 _ (mem_image_of_mem _ h)).1
    have : Countable (Iio i) := (hι.countable_Iio i).to_subtype
    obtain ⟨a, ha, haT⟩ := exists_infinite_forall_almostSubset (T := fun j : Iio i => x j)
      (fun j => (IH j j.property).1) fun j j' h => hdec j j' h
    rw [hx i]
    refine step_spec ha ?_ ?_
    · rintro _ ⟨j, hj, rfl⟩
      exact haT ⟨j, hj⟩
    · refine Countable.image ?_ _
      rw [← insert_Iio]
      exact (hι.countable_Iio i).insert i
  refine ⟨x, ⟨fun i => (hspec i).1, fun i j hij => ?_, fun i j hij => ?_, fun i m hm => ?_⟩⟩
  · rcases hij.eq_or_lt with rfl | h
    · exact AlmostSubset.rfl
    · exact ((hspec j).2.1 _ (mem_image_of_mem _ h)).1
  · by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · have := ((hspec j).2.1 _ (mem_image_of_mem _ h)).2
      rw [hij] at this
      simp at this
    · have := ((hspec i).2.1 _ (mem_image_of_mem _ h)).2
      rw [hij] at this
      simp at this
  · obtain ⟨k, rfl⟩ := hμ m
    obtain ⟨j, hj⟩ := hι.exists_gt {i, k} ((countable_singleton k).insert i)
    exact ⟨j, hj i (by simp), (hspec j).2.2 _ (mem_image_of_mem _
      (mem_Iic.2 (hj k (by simp)).le)) hm⟩

end TopologyByExample.SparseTower

end
end _Consolidated_001
