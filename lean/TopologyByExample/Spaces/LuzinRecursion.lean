/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LuzinPsi
import TopologyByExample.Spaces.LuzinTraces
import Mathlib.Data.Nat.Pairing

/-!
# An almost disjoint Luzin family with separated initial segments

Choose a trace and a separator at each countable ordinal. For a finite list
of earlier separators it suffices to avoid the last one at a sufficiently
large height, since the separators increase modulo finite sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter

namespace TopologyByExample.LuzinTraces

private structure Stage where
  trace : Set Q
  sep : Set Q

private structure Step {i : I} (P : Iio i → Stage) (s : Stage) : Prop where
  sub : s.trace ⊆ s.sep
  thin : Thin s.sep
  large : Large s.trace
  prior : ∀ j, (s.trace ∩ (P j).sep).Finite ∧ ((P j).sep \ s.sep).Finite
  overlap : ∀ m : ℕ, ∀ᶠ j in cofinite, ∃ q ∈ (P j).trace ∩ s.trace, m < q.2.1
  reserve : ∀ k m : ℕ, ∀ᶠ j in cofinite,
    ∃ q ∈ (P j).trace \ s.sep, q.1 = k ∧ m < q.2.1

private def earlier {i : I} (P : Iio i → Stage) (j : Iio i) (t : Iio j.val) : Stage :=
  P ⟨t.val, (mem_Iio.mp t.property).trans (mem_Iio.mp j.property)⟩

private theorem bound_heights {T : Set Q} (h : T.Finite) :
    ∃ m : ℕ, ∀ q ∈ T, q.2.1 ≤ m := by
  obtain ⟨m, hm⟩ := (h.image (fun q : Q ↦ q.2.1)).bddAbove
  exact ⟨m, fun _ hq ↦ hm (mem_image_of_mem _ hq)⟩

private theorem avoid_one {i : I} {P : Iio i → Stage}
    (h : ∀ j, Step (earlier P j) (P j)) (j : Iio i) (k m : ℕ) :
    ∀ᶠ t in cofinite, ∃ q ∈ (P t).trace \ (P j).sep, q.1 = k ∧ m < q.2.1 := by
  let e (a : Iio j.val) : Iio i :=
    ⟨a.val, (mem_Iio.mp a.property).trans (mem_Iio.mp j.property)⟩
  have he := (eventually_cofinite.mp ((h j).reserve k m)).image e
  filter_upwards [he.eventually_cofinite_notMem, eventually_cofinite_ne j] with t ht hne
  rcases hne.lt_or_gt with lt | gt
  · by_contra hn
    exact ht ⟨⟨t.val, lt⟩, hn, rfl⟩
  obtain ⟨n, hn⟩ := bound_heights ((h t).prior ⟨j.val, gt⟩).1
  obtain ⟨q, hq, hk, hm⟩ := (h t).large k (max m n)
  exact ⟨q, ⟨hq, fun h' ↦ (max_lt_iff.mp hm).2.not_ge (hn q ⟨hq, h'⟩)⟩,
    hk, (max_lt_iff.mp hm).1⟩

private theorem avoid_finite {i : I} {P : Iio i → Stage}
    (h : ∀ j, Step (earlier P j) (P j)) (F : Finset (Iio i)) (k m : ℕ) :
    ∀ᶠ t in cofinite,
      ∃ q ∈ (P t).trace, q.1 = k ∧ m < q.2.1 ∧ ∀ a ∈ F, q ∉ (P a).sep := by
  rcases F.eq_empty_or_nonempty with rfl | hf
  · refine Eventually.of_forall fun t ↦ ?_
    obtain ⟨q, hq, hk, hm⟩ := (h t).large k m
    exact ⟨q, hq, hk, hm, by simp⟩
  let j := F.max' hf
  have he : (⋃ a ∈ F, (P a).sep \ (P j).sep).Finite := by
    apply F.finite_toSet.biUnion
    intro a ha
    rcases (show a ≤ j from F.le_max' a ha).eq_or_lt with he | lt
    · simp [he]
    exact ((h j).prior ⟨a.val, lt⟩).2
  obtain ⟨n, hn⟩ := bound_heights he
  filter_upwards [avoid_one h j k (max m n)] with t ht
  obtain ⟨q, ⟨hq, hj⟩, hk, hm⟩ := ht
  refine ⟨q, hq, hk, (max_lt_iff.mp hm).1, fun a ha ha' ↦ ?_⟩
  exact (max_lt_iff.mp hm).2.not_ge (hn q (mem_iUnion₂.mpr ⟨a, ha, ha', hj⟩))

private theorem recursion
    (next : ∀ (i : I) (P : Iio i → Stage), (∀ j, Step (earlier P j) (P j)) → ∃ s, Step P s) :
    ∃ R : I → Stage, ∀ i : I, Step (fun j : Iio i ↦ R j) (R i) := by
  have total (i : I) (P : Iio i → Stage) :
      ∃ s, (∀ j, Step (earlier P j) (P j)) → Step P s := by
    by_cases h : ∀ j, Step (earlier P j) (P j)
    · obtain ⟨s, hs⟩ := next i P h
      exact ⟨s, fun _ ↦ hs⟩
    exact ⟨⟨∅, ∅⟩, fun hh ↦ (h hh).elim⟩
  let R : I → Stage :=
    wellFounded_lt.fix fun i f ↦ (total i fun j ↦ f j j.property).choose
  refine ⟨R, fun i ↦ ?_⟩
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    have he : R i = (total i fun j ↦ R j).choose := WellFounded.fix_eq _ _ _
    rw [he]
    exact (total i _).choose_spec fun j ↦ ih j j.property

private theorem family_of_steps (R : I → Stage)
    (h : ∀ i : I, Step (fun j : Iio i ↦ R j) (R i)) : Nonempty Family := by
  let e : Q ≃ ℕ :=
    ((Equiv.refl ℕ).prodCongr Nat.pairEquiv).trans Nat.pairEquiv
  have fin {i j : I} (lt : j < i) : ((R i).trace ∩ (R j).trace).Finite :=
    ((h i).prior ⟨j, lt⟩).1.subset (inter_subset_inter_right _ (h j).sub)
  let A : PsiPartitions.Data I :=
    { trace := fun i ↦ e '' (R i).trace
      infinite := fun i ↦ by
        intro hf
        obtain ⟨m, hm⟩ := bound_heights (hf.of_finite_image e.injective.injOn)
        obtain ⟨q, hq, -, hm'⟩ := (h i).large 0 m
        exact hm'.not_ge (hm q hq)
      finite := fun {i j} hne ↦ by
        rw [← image_inter e.injective]
        rcases hne.lt_or_gt with lt | gt
        · rw [inter_comm]
          exact (fin lt).image e
        exact (fin gt).image e }
  refine ⟨A, fun i ↦ ⟨e '' (R i).sep, ?_, ?_⟩, fun i F ↦ ?_⟩
  · intro j hj
    change (e '' (R j).trace \ e '' (R i).sep).Finite
    rw [← image_sdiff e.injective]
    apply Finite.image
    rcases (mem_Iic.mp hj).eq_or_lt with rfl | lt
    · exact finite_empty.subset fun _ hq ↦ (hq.2 ((h j).sub hq.1)).elim
    exact ((h i).prior ⟨j, lt⟩).2.subset fun _ hq ↦ ⟨(h j).sub hq.1, hq.2⟩
  · intro j hj
    change (e '' (R j).trace ∩ e '' (R i).sep).Finite
    rw [← image_inter e.injective]
    have lt : i < j := lt_of_not_ge fun hji ↦ hj (mem_Iic.mpr hji)
    exact ((h j).prior ⟨i, lt⟩).1.image e
  obtain ⟨m, hm⟩ := bound_heights (F.finite_toSet.preimage e.injective.injOn)
  filter_upwards [(h i).overlap m] with j hj
  obtain ⟨q, ⟨hq, hq'⟩, ht⟩ := hj
  exact ⟨e q, ⟨mem_image_of_mem e hq, mem_image_of_mem e hq'⟩,
    fun hF ↦ ht.not_ge (hm q hF)⟩

/-- There exists an almost disjoint family on the first uncountable ordinal
with separated initial segments and the Luzin intersection property. -/
public theorem exists_family : Nonempty Family := by
  have next (i : I) (P : Iio i → Stage) (h : ∀ j, Step (earlier P j) (P j)) :
      ∃ s, Step P s := by
    obtain ⟨A, S, hsub, hthin, hlarge, hprior, hoverlap, hreserve⟩ :=
      extend (fun j ↦ (P j).trace) (fun j ↦ (P j).sep) (fun j ↦ (h j).thin) (avoid_finite h)
    exact ⟨⟨A, S⟩, hsub, hthin, hlarge, hprior, hoverlap, hreserve⟩
  obtain ⟨R, hR⟩ := recursion next
  exact family_of_steps R hR

/-- Fix a Luzin family with a separator for each initial segment. -/
public noncomputable def exampleFamily : Family := Classical.choice exists_family

/-- The Ψ-space built from the chosen Luzin family. -/
public abbrev Space := exampleFamily.data.Space

end TopologyByExample.LuzinTraces
