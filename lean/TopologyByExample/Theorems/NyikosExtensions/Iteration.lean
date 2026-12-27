/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal

/-!
# Iterating countably compact extensions

Each stage carries a set of points in a fixed first countable space and a set
of auxiliary data. At each step only countably many new data are needed to
provide a cluster point for a given sequence. Iteration for continuum many
steps suffices, since every sequence appears at a bounded stage by König's
theorem. A schedule of pairs of ordinals handles all the sequences from every
bounded stage. No regularity hypothesis on the continuum is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Nyikos.Iteration

variable {X M : Type}

/-- A stage consists of its point set and a collection of auxiliary data. -/
abbrev Stage (X M : Type) := Set X × Set M

/-- Union of stages in the two coordinates. -/
@[expose] def unionStages {ι : Type} (f : ι → Stage X M) : Stage X M :=
  (⋃ i, (f i).1, ⋃ i, (f i).2)

/-- An invariant is stable when it persists at increasing unions. -/
@[expose] def Stable (P : Stage X M → Prop) : Prop :=
  ∀ {ι : Type} [LinearOrder ι] [Nonempty ι] (f : ι → Stage X M),
    Monotone f → (∀ i, P (f i)) → P (unionStages f)

/-- A new cluster point can be provided at a cost of countably many new data. -/
@[expose] def CanAdvance [TopologicalSpace X] (P : Stage X M → Prop) : Prop :=
  ∀ s, P s → #s.2 < 𝔠 → ∀ u : ℕ → X, (∀ n, u n ∈ s.1) →
    (∀ p ∈ s.1, ¬ MapClusterPt p atTop u) →
    ∃ t : Stage X M, s ≤ t ∧ P t ∧ (t.2 \ s.2).Countable ∧
      ∃ p ∈ t.1, MapClusterPt p atTop u

private abbrev I := continuum.{0}.ord.ToType

private theorem card_I : #I = 𝔠 := mk_ord_toType _

private theorem small (i : I) : #(Iio i) < 𝔠 := by
  simpa only [card_I] using Cardinal.mk_Iio_lt i (by simp [I])

private theorem bounded (f : ℕ → I) : ∃ i, ∀ n, f n < i := by
  have h : ℵ₀ < Order.cof I := by
    rw [Ordinal.cof_toType, ← Cardinal.two_power_aleph0]
    exact lt_cof_ord_power le_rfl one_lt_two
  have h' : ¬ IsCofinal (range f) := fun hc ↦
    h.not_ge ((Order.cof_le hc).trans (mk_range_le.trans mk_nat.le))
  obtain ⟨i, hi⟩ := not_isCofinal_iff.mp h'
  exact ⟨i, fun n ↦ hi _ (mem_range_self n)⟩

private theorem schedule :
    ∃ g : I → I × I, ∀ j k, ∃ i, j < i ∧ g i = (j, k) := by
  have hc : #I = #((I × I) × I) := by
    simp only [mk_prod, lift_id, card_I, mul_eq_self aleph0_le_continuum]
  obtain ⟨e⟩ := Cardinal.eq.mp hc
  refine ⟨fun i ↦ (e i).1, fun j k ↦ ?_⟩
  obtain ⟨i, hi⟩ := bounded fun _ ↦ j
  by_contra! h
  let t (l : I) : Iio i := ⟨e.symm ((j, k), l), by
    have hle : e.symm ((j, k), l) ≤ j := le_of_not_gt fun hlt ↦
      h _ hlt (by rw [e.apply_symm_apply])
    exact hle.trans_lt (hi 0)⟩
  have ht : Function.Injective t := fun _ _ he ↦
    (Prod.mk.inj (e.symm.injective (congrArg Subtype.val he))).2
  exact (small i).not_ge (card_I.ge.trans (mk_le_of_injective ht))

private theorem recurse {α : Type} (R : ∀ i : I, (∀ j, j < i → α) → α → Prop)
    (h : ∀ i r, ∃ y, R i r y) :
    ∃ f : I → α, ∀ i, R i (fun j _ ↦ f j) (f i) := by
  choose F hF using h
  refine ⟨wellFounded_lt.fix F, fun i ↦ ?_⟩
  rw [WellFounded.fix_eq wellFounded_lt F i]
  exact hF i _

private def prior (s : Stage X M) {i : I} (r : ∀ j, j < i → Stage X M) : Stage X M :=
  (s.1 ∪ ⋃ j : Iio i, (r j j.property).1, s.2 ∪ ⋃ j : Iio i, (r j j.property).2)

private theorem Stable.priorStable {P : Stage X M → Prop} (h : Stable P)
    {s : Stage X M} (hs : P s) {i : I} {r : ∀ j, j < i → Stage X M}
    (hseed : ∀ j hj, s ≤ r j hj)
    (hmono : Monotone fun j : Iio i ↦ r j j.property)
    (hr : ∀ j hj, P (r j hj)) : P (prior s r) := by
  rcases isEmpty_or_nonempty (Iio i) with h' | hx
  · simpa [prior] using hs
  obtain ⟨j⟩ := hx
  have : Nonempty (Iio i) := ⟨j⟩
  have he : prior s r = unionStages (fun j : Iio i ↦ r j j.property) :=
    Prod.ext (union_eq_right.mpr ((hseed j j.property).1.trans
      (subset_iUnion (fun k : Iio i ↦ (r k k.property).1) j)))
      (union_eq_right.mpr ((hseed j j.property).2.trans
        (subset_iUnion (fun k : Iio i ↦ (r k k.property).2) j)))
  rw [he]
  exact h _ hmono fun j ↦ hr _ j.property

private def before (s : Stage X M) (f : I → Stage X M) (i : I) : Stage X M :=
  prior s (i := i) (fun j _ ↦ f j)

private theorem seed_le (s : Stage X M) (f : I → Stage X M) (i : I) :
    s ≤ before s f i := ⟨subset_union_left, subset_union_left⟩

private theorem old_le (s : Stage X M) (f : I → Stage X M) {j i : I} (h : j < i) :
    f j ≤ before s f i :=
  ⟨(subset_iUnion (fun k : Iio i ↦ (f k).1) ⟨j, h⟩).trans subset_union_right,
    (subset_iUnion (fun k : Iio i ↦ (f k).2) ⟨j, h⟩).trans subset_union_right⟩

private theorem small_before {s : Stage X M} {f : I → Stage X M} (h : #s.2 < 𝔠)
    (hd : ∀ i, ((f i).2 \ (before s f i).2).Countable) (i : I) :
    #(before s f i).2 < 𝔠 := by
  let D (j : Iio i) := (f j).2 \ (before s f j).2
  have hsub : (before s f i).2 ⊆ s.2 ∪ ⋃ j, D j := by
    intro m hm
    by_cases hs : m ∈ s.2
    · exact Or.inl hs
    have hh : {j | j < i ∧ m ∈ (f j).2}.Nonempty := by
      obtain ⟨j, hj⟩ := mem_iUnion.mp (Or.resolve_left hm hs)
      exact ⟨j, j.property, hj⟩
    obtain ⟨j, ⟨hj, hmj⟩, hmin⟩ := wellFounded_lt.has_min _ hh
    refine Or.inr (mem_iUnion.mpr ⟨⟨j, hj⟩, hmj, fun ho ↦ ?_⟩)
    obtain ⟨k, hk⟩ := mem_iUnion.mp (Or.resolve_left ho hs)
    exact hmin k ⟨k.property.trans hj, hk⟩ k.property
  let κ := max ℵ₀ (max (#s.2) #(Iio i))
  have hκ : ℵ₀ ≤ κ := le_max_left _ _
  have hsκ : #s.2 ≤ κ := (le_max_left _ _).trans (le_max_right _ _)
  have hiκ : #(Iio i) ≤ κ := (le_max_right _ _).trans (le_max_right _ _)
  have hdκ : #(⋃ j, D j) ≤ κ := by
    refine (mk_iUnion_le D).trans (mul_le_of_le hκ hiκ (ciSup_le' fun j ↦ ?_))
    exact (le_aleph0_iff_set_countable.mpr (hd j)).trans hκ
  exact ((mk_le_mk_of_subset hsub).trans ((mk_union_le _ _).trans
    (add_le_of_le hκ hsκ hdκ))).trans_lt (max_lt aleph0_lt_continuum (max_lt h (small i)))

private theorem enumerate [Nonempty X] :
    ∃ a : Stage X M → I → ℕ → X, ∀ s, #s.1 ≤ 𝔠 →
      ∀ u : ℕ → X, (∀ n, u n ∈ s.1) → ∃ k, a s k = u := by
  classical
  inhabit X
  suffices ∀ s : Stage X M, ∃ b : I → ℕ → X, #s.1 ≤ 𝔠 →
      ∀ u : ℕ → X, (∀ n, u n ∈ s.1) → ∃ k, b k = u by
    choose a ha using this
    exact ⟨a, ha⟩
  intro s
  by_cases h : #s.1 ≤ 𝔠
  · have hc : #(ℕ → s.1) ≤ #I := by
      simp only [mk_arrow, lift_id, mk_nat, card_I]
      exact (power_le_power_right h).trans_eq continuum_power_aleph0
    obtain ⟨e⟩ := hc
    let v (u : ℕ → s.1) (n : ℕ) := (u n).val
    refine ⟨Function.extend e v (fun _ _ ↦ default), fun _ u hu ↦ ?_⟩
    exact ⟨_, e.injective.extend_apply _ _ (fun n ↦ ⟨u n, hu n⟩)⟩
  exact ⟨fun _ _ ↦ default, fun hc ↦ (h hc).elim⟩

variable [TopologicalSpace X] {P : Stage X M → Prop}

private theorem CanAdvance.request (ha : CanAdvance P) (s : Stage X M) (u : ℕ → X) :
    ∃ t : Stage X M, s ≤ t ∧ (t.2 \ s.2).Countable ∧
      (P s → #s.2 < 𝔠 → P t ∧ ((∀ n, u n ∈ s.1) → ∃ p ∈ t.1, MapClusterPt p atTop u)) := by
  by_cases h : P s ∧ #s.2 < 𝔠 ∧ (∀ n, u n ∈ s.1) ∧ ∀ p ∈ s.1, ¬ MapClusterPt p atTop u
  · obtain ⟨t, ht, hp, hc, he⟩ := ha s h.1 h.2.1 u h.2.2.1 h.2.2.2
    exact ⟨t, ht, hc, fun _ _ ↦ ⟨hp, fun _ ↦ he⟩⟩
  refine ⟨s, le_rfl, by simp, fun hp hc ↦ ⟨hp, fun hu ↦ ?_⟩⟩
  by_contra hn
  exact h ⟨hp, hc, hu, fun p hps hpc ↦ hn ⟨p, hps, hpc⟩⟩

/-- Complete a chain of extensions by handling every sequence. The size
bound on the point set only needs to hold at stages with at most continuum
many auxiliary data. -/
theorem complete [FirstCountableTopology X] [Nonempty X]
    (hstable : Stable P) (ha : CanAdvance P)
    (hb : ∀ s, P s → #s.2 ≤ 𝔠 → #s.1 ≤ 𝔠)
    (s : Stage X M) (hs : P s) (hc : #s.2 < 𝔠) :
    ∃ t : Stage X M, P t ∧ CountablyCompactSpace t.1 := by
  classical
  inhabit X
  obtain ⟨a, he⟩ := enumerate (X := X) (M := M)
  obtain ⟨g, hg⟩ := schedule
  let task (i : I) (r : ∀ j, j < i → Stage X M) : ℕ → X :=
    if h : (g i).1 < i then a (r _ h) (g i).2 else fun _ ↦ default
  obtain ⟨f, hf⟩ := recurse _ fun i r ↦ ha.request (prior s r) (task i r)
  have hseed (i : I) := (seed_le s f i).trans (hf i).1
  have hm : Monotone f := by
    intro j i h
    rcases h.eq_or_lt with rfl | hl
    · exact le_rfl
    exact (old_le s f hl).trans (hf i).1
  have hsmall (i : I) := small_before hc (f := f) (fun j ↦ (hf j).2.1) i
  have hprior (i : I) : P (before s f i) := by
    refine wellFounded_lt.induction (C := fun k ↦ P (before s f k)) i ?_
    intro k ih
    exact hstable.priorStable hs (fun j _ ↦ hseed j)
      (fun _ _ hj ↦ hm hj) (fun j hj ↦ ((hf j).2.2 (ih j hj) (hsmall j)).1)
  have hp (i : I) := (hf i).2.2 (hprior i) (hsmall i)
  have hsize (i : I) : #(f i).1 ≤ 𝔠 := by
    apply hb _ (hp i).1
    have hsub : (f i).2 ⊆ (before s f i).2 ∪ ((f i).2 \ (before s f i).2) :=
      fun m hm ↦ or_iff_not_imp_left.mpr fun hn ↦ ⟨hm, hn⟩
    exact (mk_le_mk_of_subset hsub).trans ((mk_union_le _ _).trans
      (add_le_of_le aleph0_le_continuum (hsmall i).le
        ((le_aleph0_iff_set_countable.mpr (hf i).2.1).trans aleph0_le_continuum)))
  have : Nonempty I := mk_ne_zero_iff.mp (card_I.trans_ne continuum_ne_zero)
  refine ⟨unionStages f, hstable f hm (fun i ↦ (hp i).1),
    isCountablyCompact_iff_countablyCompactSpace.mp (IsSeqCompact.isCountablyCompact ?_)⟩
  intro u hu
  choose j hj using fun n ↦ mem_iUnion.mp (show u n ∈ ⋃ i, (f i).1 from hu n)
  obtain ⟨l, hl⟩ := bounded j
  have hul (n : ℕ) : u n ∈ (f l).1 := (hm (hl n).le).1 (hj n)
  obtain ⟨k, hk⟩ := he _ (hsize l) u hul
  obtain ⟨i, hi, hgi⟩ := hg l k
  have ht : task i (fun j _ ↦ f j) = u := by simp [task, hgi, hi, hk]
  have hr := (hp i).2
  rw [ht] at hr
  obtain ⟨p, hpi, hcluster⟩ := hr (fun n ↦ (old_le s f hi).1 (hul n))
  exact ⟨p, mem_iUnion.mpr ⟨i, hpi⟩, hcluster.tendsto_subseq⟩

end TopologyByExample.Nyikos.Iteration
