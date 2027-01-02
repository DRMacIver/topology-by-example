/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Thinning.Criterion

/-!
# Cofinite thinnings from one Baire space presentation

Suppose each member of the orthogonal meets only finitely many rows
infinitely often, and the rows themselves belong to the orthogonal.
There is an increasing countable cover with the same intersection
property. Removing finitely many points from each row then ensures
that each member of the orthogonal meets only finitely many rows at all.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Filter

namespace TopologyByExample.Alpha.Transversal.Separation

variable {X : Type} {I : Set (Set X)}

/-- The sets with infinite intersection on at most finitely many rows. -/
private def sparse (s : ℕ → Set X) : Order.Ideal (Set X) where
  carrier := {A | {n | (A ∩ s n).Infinite}.Finite}
  lower' := by
    intro A B hs hb
    exact hb.subset fun _ hi ↦ hi.mono (inter_subset_inter hs Subset.rfl)
  nonempty' := ⟨∅, by simp⟩
  directed' := by
    intro A ha B hb
    refine ⟨A ∪ B, ?_, subset_union_left, subset_union_right⟩
    refine (ha.union hb).subset fun i hi ↦ ?_
    by_cases h : (A ∩ s i).Finite
    · right
      intro h'
      exact hi (union_inter_distrib_right A B (s i) ▸ h.union h')
    exact Or.inl h

/-- Along an ultrafilter concentrated on sets with infinitely many
infinite sections, diagonal unions would give such a member of the
orthogonal by selecting one fresh section at a time. -/
private theorem no_diagonal (s : ℕ → Set X) (hs : ∀ n, s n ∈ orth I)
    (hne : ∀ A ∈ orth I, {n | (A ∩ s n).Infinite}.Finite)
    (μ : Ultrafilter X) (hμ : ∀ V ∈ μ, V ∉ sparse s) : ¬DiagonalAt (orth I) μ := by
  rintro ⟨D, hd, -, hu⟩
  have hex (n) : ∃ i, (D n ∩ s i).Infinite ∧ i ∉ Iic n :=
    (show {i | (D n ∩ s i).Infinite}.Infinite from hμ _ (hd n)).exists_notMem_finite
      (finite_Iic n)
  choose i hi hn using hex
  have hmem := hu (fun n ↦ D n ∩ s (i n))
    (fun n A ha ↦ (hs (i n) A ha).subset (inter_subset_inter inter_subset_right Subset.rfl))
    (fun _ ↦ inter_subset_left)
  obtain ⟨n, hn'⟩ := (hne _ hmem).bddAbove
  exact hn n (hn' (show ((⋃ m, D m ∩ s (i m)) ∩ s (i n)).Infinite from
    (hi n).mono fun _ hx ↦ ⟨mem_iUnion_of_mem n hx, hx.2⟩))

variable [Countable X]

/-- If every member of the orthogonal has infinite intersection with
only finitely many rows, an increasing sequence of sets with the same
restriction covers each member in one term. -/
public theorem Bipolar.row_cover (hi : Bipolar I)
    (hc : ∃ g : (ℕ → ℕ) → Set X, range g = I ∧ ∀ x : X, IsClopen {p | x ∈ g p})
    (s : ℕ → Set X) (hs : ∀ n, s n ∈ orth I)
    (hne : ∀ A ∈ orth I, {n | (A ∩ s n).Infinite}.Finite) :
    ∃ E : ℕ → Set X, Monotone E ∧ (∀ j, {n | (E j ∩ s n).Infinite}.Finite) ∧
      ∀ A ∈ orth I, ∃ j, A ⊆ E j :=
  (hi.cover_iff hc (sparse s) (fun x ↦ hne _ ((bipolar_orth I).finite_mem
    (finite_singleton x)))).mpr (no_diagonal s hs hne)

/-- A single finite deletion in each row makes the thinned rows
visible to every member of the orthogonal at only finitely many indices. -/
public theorem Bipolar.cofinite_thinning (hi : Bipolar I)
    (hc : ∃ g : (ℕ → ℕ) → Set X, range g = I ∧ ∀ x : X, IsClopen {p | x ∈ g p})
    (s : ℕ → Set X) (hs : ∀ n, s n ∈ orth I)
    (hne : ∀ A ∈ orth I, {n | (A ∩ s n).Infinite}.Finite) :
    ∃ T : ℕ → Set X, (∀ n, T n ⊆ s n ∧ (s n \ T n).Finite) ∧
      ∀ A ∈ orth I, {n | (A ∩ T n).Nonempty}.Finite := by
  obtain ⟨E, -, he, hcov⟩ := hi.row_cover hc s hs hne
  let F (n : ℕ) := {j ∈ Iic n | (E j ∩ s n).Finite}
  let D (n : ℕ) := ⋃ j ∈ F n, E j ∩ s n
  have hd (n) : (D n).Finite := ((finite_Iic n).subset (sep_subset _ _)).biUnion
    (fun _ hj ↦ hj.2)
  refine ⟨fun n ↦ s n \ D n, fun n ↦ ⟨sdiff_subset, (hd n).subset
    (fun _ hx ↦ by_contra fun h ↦ hx.2 ⟨hx.1, h⟩)⟩, ?_⟩
  intro A ha
  obtain ⟨j, hj⟩ := hcov A ha
  refine ((finite_Iio j).union (he j)).subset ?_
  rintro n ⟨x, hx, hn, hD⟩
  rcases lt_or_ge n j with h | h
  · exact Or.inl h
  exact Or.inr (fun hf ↦ hD (mem_iUnion₂.mpr ⟨j, ⟨h, hf⟩, hj hx, hn⟩))

/-- For infinite rows the deletions still leave infinite sets. -/
public theorem Bipolar.thinning (hi : Bipolar I)
    (hc : ∃ g : (ℕ → ℕ) → Set X, range g = I ∧ ∀ x : X, IsClopen {p | x ∈ g p})
    (s : ℕ → Set X) (hs : ∀ n, s n ∈ orth I) (hinf : ∀ n, (s n).Infinite)
    (hne : ∀ A ∈ orth I, {n | (A ∩ s n).Infinite}.Finite) :
    ∃ T : ℕ → Set X, (∀ n, T n ⊆ s n ∧ (T n).Infinite) ∧
      ∀ A ∈ orth I, {n | (A ∩ T n).Nonempty}.Finite := by
  obtain ⟨T, ht, he⟩ := hi.cofinite_thinning hc s hs hne
  refine ⟨T, fun n ↦ ⟨(ht n).1, ((hinf n).sdiff (ht n).2).mono ?_⟩, he⟩
  exact fun _ hx ↦ by_contra fun h ↦ hx.2 ⟨hx.1, h⟩

end TopologyByExample.Alpha.Transversal.Separation
