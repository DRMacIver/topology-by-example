/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin007
public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Data.Nat.Pairing

/-!
# Ultrafilters with disjoint representatives on countable subfamilies

Index by sets of reals, recording membership patterns along all sequences
of reals. One sequence separates any countable family of labels. The space
recording the patterns is a separable cube. A single dense sequence, sampled
with repetition, supplies free ultrafilters on the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.HighRank

open scoped Cardinal

/-- A coordinate asks whether a subset of the reals has a specified
membership pattern on a sequence of reals. -/
abbrev Question := (ℕ → ℝ) × Set ℕ

open Classical in
/-- The answers given by a set of reals. -/
def answer (s : Set ℝ) (q : Question) : Bool := decide (q.1 ⁻¹' s = q.2)

theorem answer_limits :
    ∃ (d : ℕ → Question → Bool) (p : Set ℝ → Ultrafilter ℕ),
      (∀ s, (p s : Filter ℕ) ≤ cofinite) ∧
      ∀ s q, ∀ᶠ n in (p s : Filter ℕ), d n q = answer s q := by
  obtain ⟨e⟩ : Nonempty (Question ↪ (ℕ → Bool)) := by
    apply (Cardinal.le_def _ _).mp
    simp [Question, mk_real]
  have : SeparableSpace (Question → Bool) :=
    Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective
  obtain ⟨f, hf⟩ := exists_dense_seq (Question → Bool)
  let d (n : ℕ) := f n.unpair.1
  have hc (s : Set ℝ) : MapClusterPt (answer s) atTop d := by
    refine mapClusterPt_iff_frequently.mpr fun U hU ↦ ?_
    obtain ⟨_, hu, k, rfl⟩ := mem_closure_iff_nhds.mp (hf (answer s)) U hU
    exact frequently_atTop.mpr fun n ↦
      ⟨Nat.pair k n, Nat.right_le_pair _ _, by simpa [d] using hu⟩
  choose p hp ht using fun s ↦ mapClusterPt_iff_ultrafilter.mp (hc s)
  refine ⟨d, p, fun s ↦ (hp s).trans_eq Nat.cofinite_eq_atTop.symm, fun s q ↦ ?_⟩
  have h := tendsto_pi_nhds.mp (ht s) q
  rw [nhds_discrete] at h
  exact tendsto_pure.mp h

variable {I : Type}

/-- Choose a single sequence distinguishing the sets in a countable family. -/
theorem distinguish [Countable I] (F : I ↪ Set ℝ) :
    ∃ g : ℕ → ℝ, Injective (fun i ↦ g ⁻¹' F i) := by
  classical
  have h (i j : I) : ∃ x, (x ∈ F i ↔ x ∈ F j) → i = j := by
    by_contra! h
    exact (h 0).2 (F.injective (Set.ext fun x ↦ (h x).1))
  choose x hx using h
  let S := range (uncurry x)
  obtain ⟨g, hg⟩ := ((countable_range (uncurry x)).insert 0).exists_eq_range
    (Set.insert_nonempty _ _)
  refine ⟨g, fun i j he ↦ ?_⟩
  have hm : x i j ∈ S := mem_range_self (f := uncurry x) (i, j)
  obtain ⟨n, hn⟩ := hg.subset (mem_insert_of_mem _ hm)
  apply hx i j
  rw [← hn]
  exact Set.ext_iff.mp he n

/-- Free ultrafilters with pairwise disjoint large sets available after
restriction to any countable family of indices. -/
theorem local_disjoint (F : I ↪ Set ℝ) :
    ∃ p : I → Ultrafilter ℕ, (∀ i, (p i : Filter ℕ) ≤ cofinite) ∧
      ∀ D : Set I, D.Countable →
        ∃ W : D → Set ℕ, (∀ i, W i ∈ p i.val) ∧ Pairwise fun i j ↦ Disjoint (W i) (W j) := by
  obtain ⟨d, p, hp, hd⟩ := answer_limits
  refine ⟨fun i ↦ p (F i), fun i ↦ hp _, fun D hD ↦ ?_⟩
  have : Countable D := hD.to_subtype
  obtain ⟨g, hg⟩ := distinguish (⟨fun i : D ↦ F i.val, F.injective.comp Subtype.val_injective⟩)
  obtain ⟨e, he⟩ := Countable.exists_injective_nat D
  let q (i : D) : Question := (g, g ⁻¹' F i.val)
  let A (i : D) := {n | d n (q i) = true}
  let W (i : D) := A i \ ⋃ j ∈ {j | e j < e i}, A j
  have dis {i j : D} (h : e i < e j) : Disjoint (W i) (W j) :=
    disjoint_left.mpr fun _ hx hy ↦ hy.2 (mem_iUnion₂.mpr ⟨i, h, hx.1⟩)
  refine ⟨W, fun i ↦ ?_, fun _ _ h ↦ (lt_or_gt_of_ne (he.ne h)).elim dis fun h ↦ (dis h).symm⟩
  have hf : {j | e j < e i}.Finite := (finite_Iio _).preimage he.injOn
  unfold W
  rw [Set.sdiff_eq, compl_iUnion₂]
  refine inter_mem ?_ ((biInter_mem hf).mpr fun j hj ↦ ?_)
  · change ∀ᶠ n in (p (F i.val) : Filter ℕ), d n (q i) = true
    simpa [q, answer] using hd (F i.val) (q i)
  · have hn : g ⁻¹' F i.val ≠ g ⁻¹' F j.val :=
      fun h ↦ (show e j < e i from hj).ne' (congrArg e (hg h))
    filter_upwards [hd (F i.val) (q j)] with n h
    change ¬ d n (q j) = true
    simp [h, answer, q, hn]

end TopologyByExample.OpenProblems.Resolved.HighRank
