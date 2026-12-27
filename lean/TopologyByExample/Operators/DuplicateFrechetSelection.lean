/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FrechetAlpha
public import TopologyByExample.Theorems.DuplicateCovering
import all TopologyByExample.Operators.DuplicateTransfers
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The α-properties and Fréchet–Urysohn selection in the Alexandroff duplicate

At an inner point convergence of a set is determined by its projection.
The projection can destroy disjointness, so for α₁.₅ we select separately
from the two layers, thinning the index set at each step.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.AlexandroffDuplicate

open Alpha

variable {X : Type*} [TopologicalSpace X] {x : X} {k : Kind}

omit [TopologicalSpace X] in
private theorem finite_lift {S : Set X} (h : S.Finite) : (fst ⁻¹' S).Finite := by
  apply ((h.image inner).union (h.image outer)).subset
  intro p hp
  induction p using induction with
  | inner y => exact Or.inl ⟨y, hp, rfl⟩
  | outer y => exact Or.inr ⟨y, hp, rfl⟩

private theorem project_set {S : Set (AlexandroffDuplicate X)}
    (h : Converges (inner x) S) : Converges x (fst '' S) := by
  intro U hu
  apply ((h _ (continuous_fst.continuousAt.preimage_mem_nhds hu)).image fst).subset
  rintro _ ⟨⟨p, hp, rfl⟩, he⟩
  exact ⟨p, ⟨hp, he⟩, rfl⟩

private theorem lift_set {B : Set X} (h : Converges x B)
    {S : Set (AlexandroffDuplicate X)} (hs : S ⊆ fst ⁻¹' B) :
    Converges (inner x) S := by
  intro W hw
  obtain ⟨V, hvw, hv, hx⟩ := mem_nhds_iff.mp hw
  obtain ⟨U, F, hu, hxu, hf, hb⟩ := exists_block hv hx
  apply ((finite_lift (h U (hu.mem_nhds hxu))).union (hf.image outer)).subset
  exact fun p hp ↦ or_iff_not_imp_right.mpr fun hn ↦
    ⟨hs hp.1, fun he ↦ hp.2 (hvw (hb ⟨he, hn⟩))⟩

private theorem half_thin (h : Space .half X) (t : ℕ → Set X)
    (hc : ∀ n, (t n).Countable) (ht : ∀ n, Converges x (t n))
    (hd : Pairwise (Disjoint on t)) {I : Set ℕ} (hi : I.Infinite) :
    ∃ B : Set X, Converges x B ∧ {n ∈ I | (t n \ B).Finite}.Infinite := by
  by_cases hf : {n ∈ I | (t n).Finite}.Infinite
  · exact ⟨∅, fun _ _ ↦ finite_empty.subset sdiff_subset, by simpa using hf⟩
  let J := {n ∈ I | (t n).Infinite}
  have hj : J.Infinite := by
    apply (hi.sdiff (not_infinite.mp hf)).mono
    exact fun n hn ↦ ⟨hn.1, fun he ↦ hn.2 ⟨hn.1, he⟩⟩
  let f := hj.natEmbedding J
  have hfi : Injective (fun n ↦ (f n).val) := Subtype.val_injective.comp f.injective
  obtain ⟨B, _, _, _, hb, hk⟩ := h.out x (fun n ↦ t (f n).val)
    (fun n ↦ ⟨hc _, (f n).property.2, ht _⟩) (fun _ _ _ he ↦ hd (hfi.ne he))
  change {n | (t (f n).val \ B).Finite}.Infinite at hk
  refine ⟨B, hb, (hk.image hfi.injOn).mono ?_⟩
  rintro _ ⟨n, hn, rfl⟩
  exact ⟨(f n).property.1, hn⟩

private theorem half_traces (h : Space .half X) (s : ℕ → Set (AlexandroffDuplicate X))
    (hs : ∀ n, (s n).Countable ∧ (s n).Infinite ∧ Converges (inner x) (s n))
    (hd : Pairwise (Disjoint on s)) :
    ∃ B : Set X, Converges x B ∧ {n | (s n \ fst ⁻¹' B).Finite}.Infinite := by
  have aux (f : X → AlexandroffDuplicate X) (hf : LeftInverse fst f)
      {I : Set ℕ} (hi : I.Infinite) :
      ∃ B : Set X, Converges x B ∧ {n ∈ I | (f ⁻¹' s n \ B).Finite}.Infinite := by
    apply half_thin h (fun i ↦ f ⁻¹' s i) (fun i ↦ (hs i).1.preimage hf.injective) _ _ hi
    · intro i U hu
      exact (project_set (hs i).2.2 U hu).subset fun y hy ↦
        ⟨⟨f y, hy.1, hf y⟩, hy.2⟩
    exact fun _ _ he ↦ disjoint_left.mpr fun _ hu hv ↦ disjoint_left.mp (hd he) hu hv
  obtain ⟨A, ha, hi⟩ := aux inner fst_inner infinite_univ
  obtain ⟨B, hb, hj⟩ := aux outer fst_outer hi
  refine ⟨A ∪ B, fun U hu ↦ ?_, hj.mono ?_⟩
  · rw [union_sdiff_distrib]
    exact (ha _ hu).union (hb _ hu)
  intro n hn
  apply ((hn.1.2.image inner).union (hn.2.image outer)).subset
  intro p hp
  induction p using induction with
  | inner y => exact .inl ⟨y, ⟨hp.1, fun he ↦ hp.2 (.inl he)⟩, rfl⟩
  | outer y => exact .inr ⟨y, ⟨hp.1, fun he ↦ hp.2 (.inr he)⟩, rfl⟩

omit [TopologicalSpace X] in
private theorem captures_lift {s : ℕ → Set (AlexandroffDuplicate X)} {B : Set X}
    (h : Captures (fun n ↦ fst '' s n) B k) :
    Captures s ((⋃ i, s i) ∩ fst ⁻¹' B) k := by
  let A := (⋃ i, s i) ∩ fst ⁻¹' B
  have hf (n) (hn : (fst '' s n \ B).Finite) : (s n \ A).Finite :=
    (finite_lift hn).subset fun p hp ↦
      ⟨mem_image_of_mem _ hp.1, fun he ↦ hp.2 ⟨subset_iUnion s n hp.1, he⟩⟩
  have him (n) : fst '' s n ∩ B ⊆ fst '' (s n ∩ A) := by
    rintro _ ⟨⟨p, hp, rfl⟩, he⟩
    exact ⟨p, ⟨hp, subset_iUnion s n hp, he⟩, rfl⟩
  have hi (n) (hn : (fst '' s n ∩ B).Infinite) : (s n ∩ A).Infinite :=
    .of_image fst (hn.mono (him n))
  cases k <;> simp only [Captures] at h ⊢
  · exact fun n ↦ hf n (h n)
  · exact h.mono fun n hn ↦ hf n hn
  · exact fun n ↦ hi n (h n)
  · exact h.mono fun n hn ↦ hi n hn
  apply h.mono
  intro n hn
  change (fst '' s n ∩ B).Nonempty at hn
  exact image_nonempty.mp (hn.mono (him n))

/-- The Alexandroff duplicate preserves and reflects each of the five α-properties. -/
theorem selection_alpha : Space k (AlexandroffDuplicate X) ↔ Space k X := by
  refine ⟨fun _ ↦ of_embedding innerEmbedding, fun h ↦ ⟨?_⟩⟩
  intro p s hs hd
  induction p using induction with
  | outer x =>
    have hf := (hs 0).2.2 _ ((isOpen_singleton_outer x).mem_nhds (mem_singleton _))
    exact False.elim ((hs 0).2.1 ((hf.union (finite_singleton _)).subset
      fun _ hp ↦ or_iff_not_imp_right.mpr fun hn ↦ ⟨hp, hn⟩))
  | inner x =>
    have hc := countable_iUnion fun n ↦ (hs n).1
    by_cases he : k = .half
    · subst k
      obtain ⟨B, hb, hk⟩ := half_traces h s hs (hd rfl)
      let A := (⋃ i, s i) ∩ fst ⁻¹' B
      have hf (n) (hn : (s n \ fst ⁻¹' B).Finite) : (s n \ A).Finite :=
        hn.subset fun p hp ↦ ⟨hp.1, fun hy ↦ hp.2 ⟨subset_iUnion s n hp.1, hy⟩⟩
      obtain ⟨n, hn⟩ := hk.nonempty
      exact ⟨A, inter_subset_left, hc.mono inter_subset_left,
        ((hs n).2.1.sdiff (hf n hn)).mono fun p (hp : p ∈ s n \ (s n \ A)) ↦
          by_contra fun hy ↦ hp.2 ⟨hp.1, hy⟩,
        lift_set hb inter_subset_right, hk.mono fun i hi ↦ hf i hi⟩
    have hi (n) : (fst '' s n).Infinite := fun hf ↦
      (hs n).2.1 ((finite_lift hf).subset (subset_preimage_image _ _))
    obtain ⟨B, hB, _, hbi, hb, hk⟩ := h.out x (fun n ↦ fst '' s n)
      (fun n ↦ ⟨(hs n).1.image _, hi n, project_set (hs n).2.2⟩) (fun he' ↦ (he he').elim)
    refine ⟨(⋃ i, s i) ∩ fst ⁻¹' B, inter_subset_left, hc.mono inter_subset_left, ?_,
      lift_set hb inter_subset_right, captures_lift hk⟩
    apply Set.Infinite.of_image fst
    apply hbi.mono
    intro y hy
    obtain ⟨i, p, hp, rfl⟩ := mem_iUnion.mp (hB hy)
    exact ⟨p, ⟨subset_iUnion s i hp, hy⟩, rfl⟩

/-- Strong Fréchet–Urysohn selection is unchanged by taking the duplicate. -/
theorem strong_iff :
    StronglyFrechetUrysohn (AlexandroffDuplicate X) ↔ StronglyFrechetUrysohn X := by
  refine ⟨fun h ↦ h.inducing innerEmbedding.isInducing, fun h ↦ ?_⟩
  have := frechetUrysohnSpace_iff.mpr h.frechet
  have := selection_alpha.mpr h.alphaFour
  exact StronglyFrechetUrysohn.of_alphaFour

/-- Strict Fréchet–Urysohn selection is unchanged by taking the duplicate. -/
theorem strict_iff :
    StrictlyFrechetUrysohn (AlexandroffDuplicate X) ↔ StrictlyFrechetUrysohn X := by
  refine ⟨fun h ↦ h.inducing innerEmbedding.isInducing, fun h ↦ ?_⟩
  have := frechetUrysohnSpace_iff.mpr h.frechet
  have := selection_alpha.mpr h.alphaTwo
  exact StrictlyFrechetUrysohn.of_alphaTwo

end TopologyByExample.AlexandroffDuplicate
