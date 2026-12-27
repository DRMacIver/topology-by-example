/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ShrinkingLemma
public import Mathlib.Topology.Compactness.Compact

/-!
# Separating families on compact sets

We use an ambient form of finite-dimensional separation. On a compact set
the ability to avoid a common intersection of partitions is preserved by
finite unions. For fixed test pairs it is preserved by disjoint compact unions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.NFoldCells

variable {P : Type*} [TopologicalSpace P] {d : ℕ}
  {K L : Set P} {A B U V : Fin d → Set P}

/-- A family of pairs of disjoint closed sets. -/
def Tests (A B : Fin d → Set P) : Prop :=
  ∀ i, IsClosed (A i) ∧ IsClosed (B i) ∧ Disjoint (A i) (B i)

/-- Disjoint open neighborhoods of the two sets in each test. -/
def Enlarges (A B U V : Fin d → Set P) : Prop :=
  ∀ i, IsOpen (U i) ∧ IsOpen (V i) ∧ A i ⊆ U i ∧ B i ⊆ V i ∧ Disjoint (U i) (V i)

/-- The open neighborhoods can be chosen to cover a given set. -/
def Avoids (K : Set P) (A B : Fin d → Set P) : Prop :=
  ∃ U V, Enlarges A B U V ∧ K ⊆ ⋃ i, U i ∪ V i

/-- Every family of this many closed pairs admits partitions whose common
intersection misses the set under consideration. -/
def Thin (K : Set P) (d : ℕ) : Prop :=
  ∀ A B : Fin d → Set P, Tests A B → Avoids K A B

/-- Avoidance descends to subsets. -/
theorem Avoids.mono (h : Avoids K A B) (hs : L ⊆ K) : Avoids L A B := by
  obtain ⟨U, V, he, hc⟩ := h
  exact ⟨U, V, he, hs.trans hc⟩

/-- Thinness descends to subsets. -/
theorem Thin.mono (h : Thin K d) (hs : L ⊆ K) : Thin L d :=
  fun a b hab ↦ (h a b hab).mono hs

variable [NormalSpace P]

/-- With no points to cover, use ordinary normal separation. -/
theorem thin_empty : Thin (∅ : Set P) d := by
  intro A B h
  choose U V hu hv ha hb hd using fun i ↦
    normal_separation (h i).1 (h i).2.1 (h i).2.2
  exact ⟨U, V, fun i ↦ ⟨hu i, hv i, ha i, hb i, hd i⟩, empty_subset _⟩

/-- Every nonthin set is nonempty. -/
theorem nonempty_of_not_thin (h : ¬ Thin K d) : K.Nonempty := by
  by_contra! he
  exact h (he.symm ▸ thin_empty)

/-- Thinness is stable under adjoining a closed thin set. The closed shrinking
makes sure the second choice of neighborhoods preserves the first cover. -/
theorem Thin.union (hk : Thin K d) (hl : Thin L d) (hc : IsClosed K) :
    Thin (K ∪ L) d := by
  intro A B h
  obtain ⟨U, V, he, hcov⟩ := hk A B h
  obtain ⟨D, hd, hdc, hds⟩ := exists_subset_iUnion_closed_subset hc
    (fun i ↦ (he i).1.union (he i).2.1) (fun _ _ ↦ Set.toFinite _) hcov
  let A' i := A i ∪ D i \ V i
  let B' i := B i ∪ D i \ U i
  have ha : ∀ i, A' i ⊆ U i := fun i ↦ union_subset (he i).2.2.1
    (fun _ hx ↦ (hds i hx.1).resolve_right hx.2)
  have hb : ∀ i, B' i ⊆ V i := fun i ↦ union_subset (he i).2.2.2.1
    (fun _ hx ↦ (hds i hx.1).resolve_left hx.2)
  have ht : Tests A' B' := fun i ↦
    ⟨(h i).1.union ((hdc i).sdiff (he i).2.1), (h i).2.1.union ((hdc i).sdiff (he i).1),
     (he i).2.2.2.2.mono (ha i) (hb i)⟩
  obtain ⟨U', V', he', hl'⟩ := hl A' B' ht
  refine ⟨U', V', fun i ↦ ⟨(he' i).1, (he' i).2.1,
    subset_union_left.trans (he' i).2.2.1, subset_union_left.trans (he' i).2.2.2.1,
    (he' i).2.2.2.2⟩, union_subset ?_ hl'⟩
  intro x hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hd hx)
  refine mem_iUnion.mpr ⟨i, ?_⟩
  by_cases hv : x ∈ V i
  · exact Or.inr ((he' i).2.2.2.1 (Or.inr ⟨hi, disjoint_right.mp (he i).2.2.2.2 hv⟩))
  · exact Or.inl ((he' i).2.2.1 (Or.inr ⟨hi, hv⟩))

/-- A solution for each of two separated closed sets gives a simultaneous
solution, even for a fixed family of tests. -/
theorem Avoids.union (hk : Avoids K A B) (hl : Avoids L A B)
    (hc : IsClosed K) (hd : IsClosed L) (hne : Disjoint K L) : Avoids (K ∪ L) A B := by
  obtain ⟨U, V, he, hu⟩ := hk
  obtain ⟨W, Z, hf, hw⟩ := hl
  obtain ⟨S, T, hs, ht, hks, hlt, hst⟩ := normal_separation hc hd hne
  let glue (R Q : Set P) := (S ∩ R) ∪ (T ∩ Q) ∪ (R ∩ Q)
  have ho {R Q : Set P} (hr : IsOpen R) (hq : IsOpen Q) : IsOpen (glue R Q) :=
    ((hs.inter hr).union (ht.inter hq)).union (hr.inter hq)
  refine ⟨fun i ↦ glue (U i) (W i), fun i ↦ glue (V i) (Z i), fun i ↦
    ⟨ho (he i).1 (hf i).1, ho (he i).2.1 (hf i).2.1,
      fun _ ha ↦ Or.inr ⟨(he i).2.2.1 ha, (hf i).2.2.1 ha⟩,
      fun _ hb ↦ Or.inr ⟨(he i).2.2.2.1 hb, (hf i).2.2.2.1 hb⟩, ?_⟩, ?_⟩
  · apply disjoint_left.mpr
    intro x
    have h₁ : x ∈ U i → x ∉ V i := fun h ↦ disjoint_left.mp (he i).2.2.2.2 h
    have h₂ : x ∈ W i → x ∉ Z i := fun h ↦ disjoint_left.mp (hf i).2.2.2.2 h
    have h₃ : x ∈ S → x ∉ T := fun h ↦ disjoint_left.mp hst h
    rintro ((⟨s, u⟩ | ⟨t, w⟩) | ⟨u, w⟩) ((⟨s', v⟩ | ⟨t', z⟩) | ⟨v, z⟩) <;>
      first | exact h₁ u v | exact h₂ w z | exact h₃ s t' | exact h₃ s' t
  · rintro x (hx | hx)
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hu hx)
      exact mem_iUnion.mpr ⟨i, hi.imp (fun h ↦ Or.inl (Or.inl ⟨hks hx, h⟩))
        (fun h ↦ Or.inl (Or.inl ⟨hks hx, h⟩))⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hw hx)
      exact mem_iUnion.mpr ⟨i, hi.imp (fun h ↦ Or.inl (Or.inr ⟨hlt hx, h⟩))
        (fun h ↦ Or.inl (Or.inr ⟨hlt hx, h⟩))⟩

end TopologyByExample.NFoldCells
