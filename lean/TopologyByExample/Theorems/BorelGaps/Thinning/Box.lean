/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Thinning.Rows
public import TopologyByExample.Theorems.BorelGaps.Codes

/-!
# The surviving rows carry the full ideal of row-finite sets

After finite deletions, a subset of the union belongs to the original
ideal exactly when it meets each of the remaining rows finitely. For
disjoint rows this includes every partial transversal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set MeasureTheory

namespace TopologyByExample.Alpha.Transversal.Separation

variable {X : Type} {I : Set (Set X)}

/-- If each member of the orthogonal hits only finitely many rows,
membership in the ideal on their union amounts to a test in each row. -/
public theorem Bipolar.mem_iff_row_finite (hi : Bipolar I) (T : ℕ → Set X)
    (ht : ∀ n, T n ∈ orth I) (he : ∀ A ∈ orth I, {n | (A ∩ T n).Nonempty}.Finite)
    {B : Set X} (hb : B ⊆ ⋃ n, T n) : B ∈ I ↔ ∀ n, (B ∩ T n).Finite := by
  refine ⟨fun hm n ↦ subset_bipolar I hm (T n) (ht n), fun hf ↦ ?_⟩
  rw [← show orth (orth I) = I from hi]
  intro A ha
  refine ((he A ha).biUnion (t := fun n ↦ B ∩ T n) fun n _ ↦ hf n).subset ?_
  rintro x ⟨hx, ha'⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hb hx)
  exact mem_iUnion₂.mpr ⟨n, ⟨x, ha', hn⟩, hx, hn⟩

/-- A bipolar analytic ideal restricts to exactly the row-finite sets
on a cofinite thinning, provided its orthogonal contains the rows and
has no member with infinitely many infinite sections. -/
public theorem Bipolar.cofinite_box [Countable X] (hi : Bipolar I)
    (hc : AnalyticSet (incidence I)) (s : ℕ → Set X) (hs : ∀ n, s n ∈ orth I)
    (hne : ∀ A ∈ orth I, {n | (A ∩ s n).Infinite}.Finite) :
    ∃ T : ℕ → Set X, (∀ n, T n ⊆ s n ∧ (s n \ T n).Finite) ∧
      ∀ B ⊆ ⋃ n, T n, B ∈ I ↔ ∀ n, (B ∩ T n).Finite := by
  have hg := presented_of_analytic ⟨_, hi.finite_mem finite_empty⟩ hc
  obtain ⟨T, ht, he⟩ := hi.cofinite_thinning hg s hs hne
  have hm (n) : T n ∈ orth I := fun A ha ↦
    (hs n A ha).subset (inter_subset_inter (ht n).1 Subset.rfl)
  exact ⟨T, ht, fun _ hb ↦ hi.mem_iff_row_finite T hm he hb⟩

end TopologyByExample.Alpha.Transversal.Separation
