/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeightedRemoval.Restrict

/-!
# Choosing a common positive set for countably many requirements

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.WeightedRemoval

open Set

variable {L X ι : Type*}

/-- Thin a given positive set to meet countably many requirements. Each
requirement must be achievable on every positive subset and preserved
under taking subsets modulo finite sets within the target. -/
theorem Ideal.simultaneous (I : Ideal L) [Countable ι] {A : Set L} (hA : ¬I.small A)
    (P : ι → Set L → Prop)
    (ha : ∀ i, ∀ B ⊆ A, ¬I.small B → ∃ D ⊆ B, ¬I.small D ∧ P i D)
    (hp : ∀ i, ∀ C ⊆ A, ∀ B ⊆ A, (B \ C).Finite → P i C → P i B) :
    ∃ B ⊆ A, B.Countable ∧ ¬I.small B ∧ ∀ i, P i B := by
  classical
  cases isEmpty_or_nonempty ι with
  | inl h =>
    obtain ⟨B, hb, hc, hi, _⟩ := I.diagonal (D := fun _ ↦ A) antitone_const fun _ ↦ hA
    exact ⟨_, hb, hc, hi, fun i ↦ isEmptyElim i⟩
  | inr h =>
    obtain ⟨e, he⟩ := (countable_univ (α := ι)).exists_eq_range univ_nonempty
    let T := {B : Set L // B ⊆ A ∧ ¬I.small B}
    have step (n : ℕ) (C : T) : ∃ D : T, D.val ⊆ C.val ∧ P (e n) D.val := by
      obtain ⟨D, hd, hi, ht⟩ := ha (e n) _ C.property.1 C.property.2
      exact ⟨⟨D, hd.trans C.property.1, hi⟩, hd, ht⟩
    choose f hf using step
    let s : ℕ → T := Nat.rec ⟨A, Subset.rfl, hA⟩ f
    have hm : Antitone fun n ↦ (s n).val := antitone_nat_of_succ_le fun n ↦ (hf n (s n)).1
    obtain ⟨B, hb, hc, hi, hall⟩ := I.diagonal hm fun n ↦ (s n).property.2
    refine ⟨_, hb, hc, hi, fun i ↦ ?_⟩
    obtain ⟨n, rfl⟩ : i ∈ range e := he ▸ mem_univ i
    exact hp _ _ (s (n + 1)).property.1 _ hb (hall (n + 1)) (hf n (s n)).2

/-- A label either designates one point or is absent. No two labels in
the domain name the same point. -/
structure Labelling (L X : Type*) where
  /-- Labels present in this space. -/
  domain : Set L
  /-- The designated points. -/
  point : domain → X
  /-- Distinct labels designate distinct points. -/
  inj : Function.Injective point

namespace Labelling

variable (f : Labelling L X)

/-- Points designated by a set of labels. -/
def marked (A : Set L) : Set X := f.point '' (Subtype.val ⁻¹' A)

/-- Labels designating a point of the given set. -/
def labels (D : Set X) : Set L := Subtype.val '' (f.point ⁻¹' D)

/-- Transfer the ideal to the named points. -/
def onPoints (I : Ideal L) : Ideal X :=
  (I.pull _ Subtype.val_injective).push f.point f.inj

theorem countable {A : Set L} (ha : A.Countable) : (f.marked A).Countable :=
  (ha.preimage Subtype.val_injective).image f.point

theorem finite_extra {B C : Set L} (h : (B \ C).Finite) : (f.marked B \ f.marked C).Finite := by
  rw [marked, marked, ← image_sdiff f.inj, ← preimage_sdiff]
  exact (h.preimage Subtype.val_injective.injOn).image f.point

theorem lift {A : Set L} {D : Set X} (h : D ⊆ f.marked A) :
    f.labels D ⊆ A ∧ f.marked (f.labels D) = D := by
  constructor
  · apply image_subset_iff.mpr
    exact (preimage_mono h).trans (preimage_image_eq _ f.inj).subset
  · rw [marked, labels, preimage_image_eq _ Subtype.val_injective,
      image_preimage_eq_of_subset (h.trans (image_subset_range _ _))]

theorem labels_marked (A : Set L) : f.labels (f.marked A) = A ∩ f.domain := by
  rw [labels, marked, preimage_image_eq _ f.inj, image_preimage_eq_inter_range, Subtype.range_coe]

end Labelling

end TopologyByExample.WeightedRemoval
