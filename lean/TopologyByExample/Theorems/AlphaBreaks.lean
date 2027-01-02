/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Witnesses for successive failures of the α-properties

One disjoint family works against every converging set at the point.
The local obstruction at the α₄ end survives arbitrary further thinning
of an arbitrary infinite subfamily.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → Set X}

/-- Countably infinite sets converging to the same point. -/
def Rows (x : X) (s : ℕ → Set X) : Prop :=
  ∀ n, (s n).Countable ∧ (s n).Infinite ∧ Converges x (s n)

/-- One may use an arbitrary converging set as a witness. Restrict to
the support and include the first row to ensure an infinite answer. -/
theorem Rows.solution {k : Kind} (hs : Rows x s) {A : Set X}
    (ha : Converges x A) (hc : Captures s A k) :
    ∃ B ⊆ ⋃ n, s n, B.Countable ∧ B.Infinite ∧ Converges x B ∧ Captures s B k := by
  let B := (⋃ n, s n) ∩ (A ∪ s 0)
  refine ⟨B, inter_subset_left, (countable_iUnion fun i ↦ (hs i).1).mono inter_subset_left,
    (hs 0).2.1.mono (fun _ hy ↦ ⟨mem_iUnion.mpr ⟨0, hy⟩, .inr hy⟩), ?_, ?_⟩
  · intro U hu
    exact ((ha U hu).union ((hs 0).2.2 U hu)).subset fun y hy ↦
      hy.1.2.imp (fun h ↦ ⟨h, hy.2⟩) (fun h ↦ ⟨h, hy.2⟩)
  have sub (i) : s i ∩ A ⊆ s i ∩ B :=
    fun _ hy ↦ ⟨hy.1, mem_iUnion.mpr ⟨i, hy.1⟩, .inl hy.2⟩
  have diff (i) : s i \ B ⊆ s i \ A :=
    fun _ hy ↦ ⟨hy.1, fun ha ↦ hy.2 (sub i ⟨hy.1, ha⟩).2⟩
  cases k <;> simp only [Captures] at hc ⊢
  · exact fun i ↦ (hc i).subset (diff i)
  · exact hc.mono fun i hi ↦ Set.Finite.subset hi (diff i)
  · exact fun i ↦ (hc i).mono (sub i)
  · exact hc.mono fun i hi ↦ Set.Infinite.mono (sub i) hi
  · exact hc.mono fun i hi ↦ Set.Nonempty.mono (sub i) hi

private theorem failure {k : Kind} (hn : ¬Space k X) :
    ∃ (x : X) (s : ℕ → Set X), Rows x s ∧ (k = .half → Pairwise (Disjoint on s)) ∧
      ∀ A, Converges x A → ¬Captures s A k := by
  by_contra! h
  apply hn
  constructor
  intro x s hs hd
  obtain ⟨A, ha, hc⟩ := h x s hs hd
  exact Rows.solution hs ha hc

private theorem splitRows (hs : Rows x s) :
    ∃ t, Rows x t ∧ Pairwise (Disjoint on t) ∧ ∀ i, t i ⊆ s i := by
  obtain ⟨f, hf, hm⟩ := choose_distinct (fun n ↦ s (Nat.unpair n).1) fun _ ↦ (hs _).2.1
  let t (i : ℕ) := range fun k ↦ f (Nat.pair i k)
  have sub (i) : t i ⊆ s i := by
    rintro _ ⟨k, rfl⟩
    simpa only [Nat.unpair_pair] using hm (Nat.pair i k)
  refine ⟨t, fun i ↦ ⟨countable_range _, infinite_range_of_injective (fun _ _ h ↦
    (Prod.mk.inj (Nat.pairEquiv.injective (hf h))).2), fun U hu ↦
      ((hs i).2.2 U hu).subset (sdiff_subset_sdiff (sub i) Subset.rfl)⟩, ?_, sub⟩
  intro i j hij
  refine disjoint_left.mpr ?_
  rintro _ ⟨k, rfl⟩ ⟨l, he⟩
  exact hij (Prod.mk.inj (Nat.pairEquiv.injective (hf he.symm))).1

private theorem misses (hs : Rows x s)
    (hn : ∀ A, Converges x A → ¬Captures s A .one) (A : Set X) (ha : Converges x A) :
    {i | (s i \ A).Infinite}.Infinite := by
  intro hf
  let F := {i | (s i \ A).Infinite}
  apply hn (A ∪ ⋃ i ∈ F, s i)
  · intro U hu
    simp only [union_sdiff_distrib, iUnion_sdiff]
    exact (ha U hu).union (hf.biUnion fun i _ ↦ (hs i).2.2 U hu)
  intro i
  by_cases hi : i ∈ F
  · exact finite_empty.subset fun y hy ↦ (hy.2 (.inr (mem_iUnion₂.mpr ⟨i, hi, hy.1⟩))).elim
  exact (not_infinite.mp hi).subset fun _ hy ↦ ⟨hy.1, fun h ↦ hy.2 (.inl h)⟩

/-- In the first gap a disjoint family defeats every candidate on infinitely
many rows, even though infinitely many others can be captured cofinitely. -/
theorem half_not_one (h : Space .half X) (hn : ¬Space .one X) :
    ∃ (x : X) (s : ℕ → Set X), Rows x s ∧ Pairwise (Disjoint on s) ∧
      (∀ A, Converges x A → {i | (s i \ A).Infinite}.Infinite) ∧
      ∃ A, Converges x A ∧ {i | (s i \ A).Finite}.Infinite := by
  obtain ⟨x, s, hs, -, bad⟩ := failure hn
  let t (i : ℕ) := s i \ ⋃ j < i, s j
  have hd : Pairwise (Disjoint on t) := by
    intro i j hij
    exact disjoint_left.mpr fun _ hi hj ↦ (lt_or_gt_of_ne hij).elim
      (fun h ↦ hj.2 (mem_iUnion₂.mpr ⟨i, h, hi.1⟩))
      (fun h ↦ hi.2 (mem_iUnion₂.mpr ⟨j, h, hj.1⟩))
  have fail (A) (ha : Converges x A) : ¬Captures t A .one := by
    apply mt _ (bad A ha)
    intro ht n
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      refine ((ht n).union ((finite_Iio n).biUnion (t := fun i ↦ s i \ A) ih)).subset ?_
      intro y hy
      by_cases hy' : y ∈ ⋃ i < n, s i
      · obtain ⟨i, hi, hiy⟩ := mem_iUnion₂.mp hy'
        exact .inr (mem_iUnion₂.mpr ⟨i, hi, hiy, hy.2⟩)
      exact .inl ⟨⟨hy.1, hy'⟩, hy.2⟩
  let I := {i | (t i).Infinite}
  have hi : I.Infinite := by
    intro hf
    refine fail (⋃ i ∈ I, s i) ?_ ?_
    · intro U hu
      simp only [iUnion_sdiff]
      exact hf.biUnion fun i _ ↦ (hs i).2.2 _ hu
    intro i
    by_cases hi : i ∈ I
    · exact finite_empty.subset fun y hy ↦ (hy.2 (mem_iUnion₂.mpr ⟨i, hi, hy.1.1⟩)).elim
    exact (not_infinite.mp hi).subset sdiff_subset
  have : Infinite I := hi.to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ I) := nonempty_equiv_of_countable
  let r (n : ℕ) := t (e n)
  have hr : Rows x r := fun n ↦ ⟨(hs _).1.mono sdiff_subset, (e n).property,
    fun U hu ↦ ((hs _).2.2 U hu).subset (sdiff_subset_sdiff sdiff_subset Subset.rfl)⟩
  have hd' : Pairwise (Disjoint on r) := fun _ _ hne ↦
    hd ((Subtype.val_injective.comp e.injective).ne hne)
  obtain ⟨A, -, -, -, ha, hc⟩ := h.out x r hr fun _ ↦ hd'
  refine ⟨x, r, hr, hd', misses hr ?_, A, ha, hc⟩
  intro B hb hB
  apply fail B hb
  intro i
  by_cases hi : i ∈ I
  · obtain ⟨n, he⟩ := e.surjective ⟨i, hi⟩
    simpa only [r, he] using hB n
  exact (not_infinite.mp hi).subset sdiff_subset

/-- In the second gap arbitrary infinite subrows admit simultaneous infinite
capture, but no convergent set captures even infinitely many rows cofinitely. -/
theorem two_not_half (h : Space .two X) (hn : ¬Space .half X) :
    ∃ (x : X) (s : ℕ → Set X), Rows x s ∧ Pairwise (Disjoint on s) ∧
      (∀ A, Converges x A → {i | (s i \ A).Finite}.Finite) ∧
      ∀ t : ℕ → Set X, (∀ i, t i ⊆ s i) → (∀ i, (t i).Infinite) →
        ∃ A, Converges x A ∧ ∀ i, (t i ∩ A).Infinite := by
  obtain ⟨x, s, hs, hd, bad⟩ := failure hn
  refine ⟨x, s, hs, hd rfl, fun A ha ↦ not_infinite.mp (bad A ha), fun t sub hi ↦ ?_⟩
  obtain ⟨A, -, -, -, ha, hc⟩ := h.out x t (fun i ↦ ⟨(hs i).1.mono (sub i), hi i,
    fun U hu ↦ ((hs i).2.2 U hu).subset (sdiff_subset_sdiff (sub i) Subset.rfl)⟩) (by simp)
  exact ⟨A, ha, hc⟩

/-- In the third gap every converging set misses infinitely many entire rows.
Any thinning still admits infinite capture on infinitely many rows. -/
theorem three_not_two (h : Space .three X) (hn : ¬Space .two X) :
    ∃ (x : X) (s : ℕ → Set X), Rows x s ∧ Pairwise (Disjoint on s) ∧
      (∀ A, Converges x A → {i | Disjoint (s i) A}.Infinite) ∧
      ∀ t : ℕ → Set X, (∀ i, t i ⊆ s i) → (∀ i, (t i).Infinite) →
        ∃ A, Converges x A ∧ {i | (t i ∩ A).Infinite}.Infinite := by
  obtain ⟨x, s, hs, -, bad⟩ := failure hn
  obtain ⟨r, hr, hd, sub⟩ := splitRows (s := fun n ↦ s (Nat.unpair n).1)
    (x := x) (fun _ ↦ hs _)
  refine ⟨x, r, hr, hd, ?_, fun t ht hi ↦ ?_⟩
  · intro A ha hf
    apply bad A ha
    intro i fin
    have : Finite ↥(s i ∩ A) := fin.to_subtype
    have hm : {n | ¬Disjoint (r n) (s i ∩ A)}.Finite := by
      let D := {n | ¬Disjoint (r n) (s i ∩ A)}
      choose f hmem using fun n : D ↦ not_disjoint_iff_nonempty_inter.mp n.property
      have hinj : Injective f := fun n m he ↦ Subtype.ext (by_contra fun hne ↦
        disjoint_left.mp (hd hne) (hmem n).1 (he.symm ▸ (hmem m).1))
      have : Finite D := Finite.of_injective (fun n ↦ (⟨f n, (hmem n).2⟩ : ↥(s i ∩ A)))
        (fun _ _ he ↦ hinj (congrArg Subtype.val he))
      exact Set.toFinite _
    have hin : (range (Nat.pair i)).Infinite := infinite_range_of_injective
      (fun _ _ he ↦ (Prod.mk.inj (Nat.pairEquiv.injective he)).2)
    obtain ⟨n, ⟨k, rfl⟩, hn⟩ := hin.exists_notMem_finite (hf.union hm)
    have hne : ¬Disjoint (r (Nat.pair i k)) A := fun hd ↦ hn (.inl hd)
    obtain ⟨y, hy, hya⟩ := not_disjoint_iff_nonempty_inter.mp hne
    have hys : y ∈ s i := by simpa only [Nat.unpair_pair] using sub _ hy
    exact hn (.inr (not_disjoint_iff_nonempty_inter.mpr ⟨y, hy, hys, hya⟩))
  obtain ⟨A, -, -, -, ha, hc⟩ := h.out x t (fun i ↦ ⟨(hr i).1.mono (ht i), hi i,
    fun U hu ↦ ((hr i).2.2 U hu).subset (sdiff_subset_sdiff (ht i) Subset.rfl)⟩) (by simp)
  exact ⟨A, ha, hc⟩

/-- The α₄ gap persists under every thinning of every infinite subfamily.
On the same infinitely many rows one can choose both a converging
transversal and one missing a fixed neighbourhood. -/
theorem four_not_three (h : Space .four X) (hn : ¬Space .three X) :
    ∃ (x : X) (s : ℕ → Set X), Rows x s ∧ Pairwise (Disjoint on s) ∧
      (∀ A, Converges x A → {i | (s i ∩ A).Infinite}.Finite) ∧
      ∀ (e : ℕ ↪ ℕ) (t : ℕ → Set X), (∀ i, t i ⊆ s (e i)) → (∀ i, (t i).Infinite) →
        ∃ U ∈ 𝓝 x, ∃ A ⊆ U, Converges x A ∧
          {i | ¬t i ⊆ U ∧ (t i ∩ A).Nonempty}.Infinite := by
  obtain ⟨x, s, hs, -, bad⟩ := failure hn
  obtain ⟨r, hr, hd, sub⟩ := splitRows hs
  have small (A) (ha : Converges x A) : {i | (r i ∩ A).Infinite}.Finite :=
    (not_infinite.mp (show ¬{i | (s i ∩ A).Infinite}.Infinite from bad A ha)).subset
      fun i hi ↦ Set.Infinite.mono (inter_subset_inter (sub i) Subset.rfl) hi
  refine ⟨x, r, hr, hd, small, fun e t ht hi ↦ ?_⟩
  have ht' : Rows x t := fun i ↦ ⟨(hr _).1.mono (ht i), hi i, fun U hu ↦
    ((hr _).2.2 U hu).subset (sdiff_subset_sdiff (ht i) Subset.rfl)⟩
  have escape : ∃ U ∈ 𝓝 x, {i | ¬t i ⊆ U}.Infinite := by
    by_contra! hb
    have hu : Converges x (⋃ i, t i) := by
      intro U hU
      refine ((hb U hU).biUnion (t := fun i ↦ t i \ U) fun i _ ↦
        (ht' i).2.2 U hU).subset ?_
      rintro y ⟨hy, hn⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp hy
      exact mem_iUnion₂.mpr ⟨i, fun h ↦ hn (h hi), hi, hn⟩
    refine infinite_range_of_injective e.injective ((small _ hu).subset ?_)
    rintro _ ⟨i, rfl⟩
    exact (hi i).mono (subset_inter (ht i) (subset_iUnion t i))
  obtain ⟨U, hU, hu⟩ := escape
  let j := hu.natEmbedding _
  let v (n : ℕ) := t (j n) ∩ U
  have hv : Rows x v := by
    intro n
    have hh := ht' (j n)
    refine ⟨hh.1.mono inter_subset_left, ?_, fun W hw ↦
      (hh.2.2 W hw).subset (sdiff_subset_sdiff inter_subset_left Subset.rfl)⟩
    simpa only [v, _root_.sdiff_sdiff_right_self] using hh.2.1.sdiff (hh.2.2 _ hU)
  obtain ⟨A, hsub, -, -, ha, hc⟩ := h.out x v hv (by simp)
  change {i | (v i ∩ A).Nonempty}.Infinite at hc
  have hin : Injective (fun n ↦ (j n).val) := Subtype.val_injective.comp j.injective
  refine ⟨U, hU, A, hsub.trans (iUnion_subset fun _ ↦ inter_subset_right), ha,
    (hc.image hin.injOn).mono ?_⟩
  rintro _ ⟨i, ⟨z, hz, hza⟩, rfl⟩
  exact ⟨(j i).property, z, hz.1, hza⟩

end TopologyByExample.Alpha
