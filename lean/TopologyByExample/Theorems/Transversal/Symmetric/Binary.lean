/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Submatrix
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties
import Mathlib.Data.Nat.Nth

/-!
# Transversal dichotomies on two overlapping pieces

Let two injections cover the ambient space and preserve and reflect
convergence of sets at the points in question. Each local dichotomy on
the ambient space is equivalent to its validity on both pieces. For
the full dichotomy we pass to a subsequence of successful rows twice.
For the partial dichotomy we combine thinnings eliminating hits on each
piece. The images need not be disjoint or contain the ambient limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha

open Transversal

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    {x : X} {y : Y} {z : Z} {f : X → Z} {g : Y → Z} {s : ℕ → Set Z}

omit [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z] in
/-- Every infinite set has infinite trace on at least one piece. -/
theorem infinite_trace_of_cover (cover : ∀ p, p ∈ range f ∨ p ∈ range g)
    {S : Set Z} (h : S.Infinite) : (f ⁻¹' S).Infinite ∨ (g ⁻¹' S).Infinite := by
  have hs : S ⊆ f '' (f ⁻¹' S) ∪ g '' (g ⁻¹' S) := by
    intro p hp
    rcases cover p with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · exact Or.inl ⟨a, hp, rfl⟩
    exact Or.inr ⟨b, hp, rfl⟩
  exact (infinite_union.mp (h.mono hs)).imp (.of_image f) (.of_image g)

/-- Full selection from every thinning gives cofinite capture of the
traces on one piece along an infinite subsequence. -/
theorem FullAt.capture_preimages (h : FullAt x) (hi : Injective f)
    (hc : ∀ A, Converges z (f '' A) ↔ Converges x A) (hs : Rows z s)
    (hd : Pairwise (Disjoint on s)) (ht : HasFull z s) :
    ∃ A, Converges x A ∧ {i | (f ⁻¹' s i \ A).Finite}.Infinite := by
  rcases {i | (f ⁻¹' s i).Infinite}.finite_or_infinite with hf | hin
  · refine ⟨∅, fun _ _ ↦ finite_empty.sdiff, (infinite_univ.sdiff hf).mono ?_⟩
    intro i h'
    exact (not_infinite.mp h'.2).sdiff
  let e := hin.natEmbedding _
  let j : ℕ → ℕ := fun i ↦ (e i).val
  have hj : Injective j := Subtype.val_injective.comp e.injective
  let t (i) := f ⁻¹' s (j i)
  have hr : Rows x t := fun i ↦ ⟨(hs _).1.preimage hi, (e i).property,
    (hc _).mp ((hs _).2.2.subset (image_preimage_subset _ _))⟩
  have hdis : Pairwise (Disjoint on t) := fun _ _ hij ↦
    disjoint_left.mpr fun _ ha hb ↦ disjoint_left.mp (hd (hj.ne hij)) ha hb
  have hh : HasFull x t := by
    intro u hu hu'
    have ht' := ht.reindex hs hj (r := fun i ↦ f '' u i)
      (fun i ↦ image_subset_iff.mpr (hu i))
    obtain ⟨A, ha, hm⟩ := ht' _ (fun _ ↦ Subset.rfl) (fun i ↦ (hu' i).image hi.injOn)
    refine ⟨_, (hc _).mp (ha.subset (image_preimage_subset _ _)), fun i hi' ↦ ?_⟩
    obtain ⟨_, ⟨a, ha', rfl⟩, hm'⟩ := hm i hi'
    exact ⟨a, ha', hm'⟩
  obtain ⟨A, ha, hA⟩ := h t hr hdis hh
  refine ⟨A, ha, (hA.image hj.injOn).mono ?_⟩
  rintro _ ⟨i, hi', rfl⟩
  exact hi'

/-- Full capture on each of two pieces suffices, since full eligibility
is inherited by subsequences. -/
theorem fullAt_iff_binary (hi : Injective f) (hj : Injective g)
    (hf : ∀ A, Converges z (f '' A) ↔ Converges x A)
    (hg : ∀ B, Converges z (g '' B) ↔ Converges y B)
    (cover : ∀ p, p ∈ range f ∨ p ∈ range g) :
    FullAt z ↔ FullAt x ∧ FullAt y := by
  refine ⟨fun h ↦ ⟨h.restrict hi hf, h.restrict hj hg⟩, ?_⟩
  rintro ⟨hx, hy⟩ s hs hd ht
  obtain ⟨A, ha, hA⟩ := hx.capture_preimages hi hf hs hd ht
  let e := hA.natEmbedding _
  let j : ℕ → ℕ := fun i ↦ (e i).val
  have he : Injective j := Subtype.val_injective.comp e.injective
  have hr : HasFull z (s ∘ j) := HasFull.reindex ht hs he (fun _ ↦ Subset.rfl)
  obtain ⟨B, hb, hB⟩ := hy.capture_preimages hj hg (hs.reindex j)
    (fun _ _ hij ↦ hd (he.ne hij)) hr
  refine ⟨_, ((hf _).mpr ha).union ((hg _).mpr hb), (hB.image he.injOn).mono ?_⟩
  rintro _ ⟨i, hBi, rfl⟩
  have hAi : (f ⁻¹' s (j i) \ A).Finite := (e i).property
  refine ((hAi.image f).union (Set.Finite.image g hBi)).subset ?_
  intro p hp
  rcases cover p with ⟨a, rfl⟩ | ⟨b, rfl⟩
  · exact .inl ⟨a, ⟨hp.1, fun ha' ↦ hp.2 (.inl (mem_image_of_mem f ha'))⟩, rfl⟩
  exact .inr ⟨b, ⟨hp.1, fun hb' ↦ hp.2 (.inr (mem_image_of_mem g hb'))⟩, rfl⟩

/-- For possibly finite traces, keep each infinite trace infinite and
discard all finite traces. In the absence of infinite capture, the
retained traces can be made invisible to every convergent set apart
from finitely many indices. -/
theorem PartialAt.thin_traces (h : PartialAt x) {t : ℕ → Set X}
    (ht : ∀ i, (t i).Countable ∧ Converges x (t i)) (hd : Pairwise (Disjoint on t))
    (hn : ∀ A, Converges x A → {i | (t i ∩ A).Infinite}.Finite) :
    ∃ u : ℕ → Set X, (∀ i, u i ⊆ t i) ∧ (∀ i, (t i).Infinite → (u i).Infinite) ∧
      ∀ A, Converges x A → {i | (u i ∩ A).Nonempty}.Finite := by
  classical
  let J := {i | (t i).Infinite}
  rcases J.finite_or_infinite with hf | hi
  · refine ⟨fun i ↦ if i ∈ J then t i else ∅, fun i ↦ ?_, fun i hi ↦ ?_,
      fun _ _ ↦ hf.subset ?_⟩
    · dsimp only
      split
      · exact Subset.rfl
      exact empty_subset _
    · simpa only [ite_eq_left (show i ∈ J from hi)] using hi
    rintro i ⟨a, ha, _⟩
    by_contra h'
    simp only [ite_eq_right h'] at ha
    exact ha
  let e := Nat.nth (fun i ↦ (t i).Infinite)
  have he : Injective e := Nat.nth_injective hi
  have hr : Rows x (t ∘ e) := fun i ↦ ⟨(ht _).1, Nat.nth_mem_of_infinite hi i, (ht _).2⟩
  have bad : ¬∃ A, Converges x A ∧ Captures (t ∘ e) A .three := by
    rintro ⟨A, ha, hA⟩
    exact hA ((hn A ha).preimage he.injOn)
  have hh := mt (h _ hr (fun _ _ hij ↦ hd (he.ne hij))) bad
  push Not at hh
  obtain ⟨v, hv, hv', he'⟩ := hh
  let u := extend e v (fun _ ↦ ∅)
  have eq (i) : u (e i) = v i := he.extend_apply _ _ i
  have empty (i) (hi : i ∉ range e) : u i = ∅ := extend_apply' _ _ i hi
  refine ⟨u, fun i ↦ ?_, fun i hi ↦ ?_, fun A ha ↦ ?_⟩
  · by_cases hi : i ∈ range e
    · obtain ⟨n, rfl⟩ := hi
      rw [eq]
      exact hv n
    rw [empty i hi]
    exact empty_subset _
  · obtain ⟨n, rfl⟩ : i ∈ range e := Nat.subset_range_nth hi
    rw [eq]
    exact hv' n
  have hf : {i | (v i ∩ A).Nonempty}.Finite := not_infinite.mp (he' A ha)
  apply (hf.image e).subset
  rintro i ⟨a, h₁, h₂⟩
  have hi : i ∈ range e := by
    by_contra h'
    rw [empty i h'] at h₁
    exact h₁
  obtain ⟨n, rfl⟩ := hi
  rw [eq] at h₁
  exact ⟨n, ⟨a, h₁, h₂⟩, rfl⟩

private theorem thin_preimages (h : PartialAt x) (hi : Injective f)
    (hc : ∀ A, Converges z (f '' A) ↔ Converges x A)
    (hs : Rows z s) (hd : Pairwise (Disjoint on s))
    (hn : ∀ A, Converges z A → {i | (s i ∩ A).Infinite}.Finite) :
    ∃ u : ℕ → Set X, (∀ i, f '' u i ⊆ s i) ∧
      (∀ i, (f ⁻¹' s i).Infinite → (f '' u i).Infinite) ∧
      ∀ A, Converges z A → {i | (f '' u i ∩ A).Nonempty}.Finite := by
  have ht (i) : (f ⁻¹' s i).Countable ∧ Converges x (f ⁻¹' s i) :=
    ⟨(hs i).1.preimage hi, (hc _).mp ((hs i).2.2.subset (image_preimage_subset _ _))⟩
  have hdis : Pairwise (Disjoint on fun i ↦ f ⁻¹' s i) :=
    fun _ _ hij ↦ disjoint_left.mpr fun _ ha hb ↦ disjoint_left.mp (hd hij) ha hb
  have hbad (A) (ha : Converges x A) : {i | (f ⁻¹' s i ∩ A).Infinite}.Finite := by
    refine (hn _ ((hc _).mpr ha)).subset fun i hin ↦ ?_
    refine ((show (f ⁻¹' s i ∩ A).Infinite from hin).image hi.injOn).mono ?_
    rintro _ ⟨a, h₁, rfl⟩
    exact ⟨h₁.1, mem_image_of_mem f h₁.2⟩
  obtain ⟨u, hu, hiu, h⟩ := h.thin_traces ht hdis hbad
  refine ⟨u, fun i ↦ image_subset_iff.mpr (hu i), fun i h' ↦ (hiu i h').image hi.injOn,
    fun A ha ↦ (h _ ((hc _).mp (ha.subset (image_preimage_subset _ _)))).subset ?_⟩
  rintro _ ⟨_, ⟨a, ha', rfl⟩, hA⟩
  exact ⟨a, ha', hA⟩

/-- Partial selection is preserved by joint coverage. Combining the
thinnings on both pieces leaves every row infinite. -/
theorem partialAt_iff_binary (hi : Injective f) (hj : Injective g)
    (hf : ∀ A, Converges z (f '' A) ↔ Converges x A)
    (hg : ∀ B, Converges z (g '' B) ↔ Converges y B)
    (cover : ∀ p, p ∈ range f ∨ p ∈ range g) :
    PartialAt z ↔ PartialAt x ∧ PartialAt y := by
  refine ⟨fun h ↦ ⟨h.restrict hi hf, h.restrict hj hg⟩, ?_⟩
  rintro ⟨hx, hy⟩ s hs hd ht
  by_contra h
  have hn (A) (ha : Converges z A) : {i | (s i ∩ A).Infinite}.Finite :=
    not_infinite.mp fun hi ↦ h ⟨A, ha, hi⟩
  obtain ⟨u, hu, hiu, hfu⟩ := thin_preimages hx hi hf hs hd hn
  obtain ⟨v, hv, hiv, hgv⟩ := thin_preimages hy hj hg hs hd hn
  obtain ⟨A, ha, hA⟩ := ht (fun i ↦ f '' u i ∪ g '' v i)
    (fun i ↦ union_subset (hu i) (hv i)) fun i ↦ infinite_union.mpr
      ((infinite_trace_of_cover cover (hs i).2.1).imp (hiu i) (hiv i))
  apply hA
  refine ((hfu A ha).union (hgv A ha)).subset ?_
  rintro i ⟨p, h | h, hp⟩
  · exact .inl ⟨p, h, hp⟩
  exact .inr ⟨p, h, hp⟩

end TopologyByExample.Alpha
