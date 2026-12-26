/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UrysohnSphere.Continuity.DenseIsometries
public import Mathlib.Data.Set.Countable

/-!
# Countable closure under finite witnesses

At each finite subset we specify finitely many extra points and countably many isometries.
Closing the original set under all these requirements takes only countably many steps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Urysohn

variable {U : Type} {D : Set U}

/-- View a finite subset of a subtype as a finite subset of the full space. -/
def ambient (A : Finset D) : Finset U := A.map (Function.Embedding.subtype _)

/-- Membership in the ambient version of a finite subset. -/
theorem mem_ambient {x : U} {A : Finset D} :
    x ∈ ambient A ↔ ∃ y : D, y ∈ A ∧ y.val = x :=
  Finset.mem_map

/-- Membership for an element of the subtype. -/
theorem val_mem_ambient {x : D} {A : Finset D} : x.val ∈ ambient A ↔ x ∈ A := by
  refine ⟨fun h ↦ ?_, fun h ↦ mem_ambient.mpr ⟨x, h, rfl⟩⟩
  obtain ⟨y, hy, he⟩ := mem_ambient.mp h
  exact Subtype.ext he ▸ hy

/-- All elements of the lifted finite subset belong to the original subspace. -/
theorem ambient_subset (A : Finset D) : (ambient A : Set U) ⊆ D := by
  intro x hx
  obtain ⟨y, _, rfl⟩ := mem_ambient.mp hx
  exact y.property

/-- Lifting finite subsets preserves and reflects inclusion. -/
theorem ambient_mono {A B : Finset D} : ambient A ⊆ ambient B ↔ A ⊆ B := by
  refine ⟨fun h _ hx ↦ val_mem_ambient.mp (h (val_mem_ambient.mpr hx)), ?_⟩
  intro h x hx
  obtain ⟨y, hy, rfl⟩ := mem_ambient.mp hx
  exact val_mem_ambient.mpr (h hy)

/-- Recover a finite subset of the subtype from a finite set in the ambient space. -/
theorem exists_ambient (B : Finset U) (h : (B : Set U) ⊆ D) :
    ∃ A : Finset D, ambient A = B := by
  let f : B ↪ D :=
    ⟨fun x ↦ ⟨x, h x.property⟩, fun _ _ e ↦
      Subtype.ext (congrArg (Subtype.val : D → U) e)⟩
  refine ⟨B.attach.map f, Finset.ext fun x ↦ ⟨?_, fun hx ↦ ?_⟩⟩
  · intro hx
    obtain ⟨y, hy, rfl⟩ := mem_ambient.mp hx
    obtain ⟨z, _, rfl⟩ := Finset.mem_map.mp hy
    exact z.property
  · let z : B := ⟨x, hx⟩
    exact mem_ambient.mpr ⟨f z, Finset.mem_map.mpr ⟨z, Finset.mem_attach _ _, rfl⟩, rfl⟩

private theorem finite_stage (S : ℕ → Set U) (hm : Monotone S) (A : Finset U)
    (hA : (A : Set U) ⊆ ⋃ n, S n) : ∃ n, (A : Set U) ⊆ S n := by
  classical
  induction A using Finset.induction_on with
  | empty => exact ⟨0, by rw [Finset.coe_empty]; exact Set.empty_subset _⟩
  | @insert x A _ ih =>
    rw [Finset.coe_insert] at hA ⊢
    obtain ⟨m, hm'⟩ := Set.mem_iUnion.mp (hA (Set.mem_insert _ _))
    obtain ⟨n, hn⟩ := ih ((Set.subset_insert _ _).trans hA)
    exact ⟨max m n, Set.insert_subset_iff.mpr
      ⟨hm (le_max_left _ _) hm', hn.trans (hm (le_max_right _ _))⟩⟩

/-- Countably many finitary requirements for points and isometries can be met inside
a countable subspace containing the prescribed countable set. -/
theorem countable_closure [MetricSpace U] {E : Set U} (he : E.Countable)
    (points : Finset U → Finset U) (G : Finset U → Set (U ≃ᵢ U))
    (hG : ∀ A, (G A).Countable) :
    ∃ D : Set U, E ⊆ D ∧ D.Countable ∧
      ∀ A : Finset U, (A : Set U) ⊆ D → (points A : Set U) ⊆ D ∧ ∀ g ∈ G A, Stable D g := by
  let add := fun (S : Set U) (A : Finset U) ↦
    (points A : Set U) ∪ ⋃ g ∈ G A, (g '' S ∪ (fun x ↦ g⁻¹ x) '' S)
  let step := fun S : Set U ↦ S ∪ ⋃ A : Finset S, add S (ambient A)
  have hadd (S : Set U) (A : Finset U) (ha : (A : Set U) ⊆ S) : add S A ⊆ step S := by
    obtain ⟨B, rfl⟩ := exists_ambient A ha
    exact (Set.subset_iUnion (fun A : Finset S ↦ add S (ambient A)) B).trans
      Set.subset_union_right
  have hc (S : Set U) (hs : S.Countable) : (step S).Countable := by
    have : Countable S := hs
    exact hs.union (Set.countable_iUnion fun A ↦ (points (ambient A)).finite_toSet.countable.union
      ((hG _).biUnion fun _ _ ↦ (hs.image _).union (hs.image _)))
  let S : ℕ → Set U := Nat.rec E (fun _ X ↦ step X)
  have hm : Monotone S := monotone_nat_of_le_succ fun _ ↦ Set.subset_union_left
  have hsc : ∀ n, (S n).Countable := by
    intro n
    induction n with
    | zero => exact he
    | succ n ih => exact hc _ ih
  refine ⟨⋃ n, S n, Set.subset_iUnion S 0, Set.countable_iUnion hsc, fun A hA ↦ ?_⟩
  obtain ⟨n, hn⟩ := finite_stage S hm A hA
  refine ⟨?_, fun g hg x hx ↦ ?_⟩
  · exact (Set.subset_union_left.trans (hadd (S n) A hn)).trans (Set.subset_iUnion S (n + 1))
  · obtain ⟨m, hm'⟩ := Set.mem_iUnion.mp hx
    have has := hadd (S (max n m)) A (hn.trans (hm (le_max_left _ _)))
    have hsub : g '' S (max n m) ∪ (fun y ↦ g⁻¹ y) '' S (max n m) ⊆ ⋃ n, S n := by
      refine Set.Subset.trans ?_ (Set.subset_iUnion S (max n m + 1))
      exact (Set.Subset.trans (Set.subset_iUnion₂_of_subset g hg (Set.Subset.refl _))
        Set.subset_union_right).trans has
    have hxm := hm (le_max_right n m) hm'
    exact ⟨hsub (.inl ⟨x, hxm, rfl⟩), hsub (.inr ⟨x, hxm, rfl⟩)⟩

end TopologyByExample.Urysohn
