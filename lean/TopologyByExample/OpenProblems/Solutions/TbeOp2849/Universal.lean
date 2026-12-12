/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.Solutions.TbeOp2849.BackForth

/-!
# The universal `ℕ`-valued submeasure is universal and ultrahomogeneous

The submeasure `univSubmeasure` built in `TbeOp2849.Limit` satisfies the catalogue predicate
`IsFraisseUniversalNatSubmeasure`: every finite `ℕ`-valued submeasure embeds into it (forth steps
from the empty partial bijection), and every isomorphism between finite substructures extends to
an automorphism (back and forth).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Finset
open TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2849

/-- A submeasure on the finite subsets of `Fin n`, transported to the finite subsets of `ℕ`. -/
def finTransport {n : ℕ} (φ : Finset (Fin n) → ℕ) (C : Finset ℕ) : ℕ :=
  φ (univ.filter fun i => i.val ∈ C)

lemma isSubmeasure_finTransport {n : ℕ} {φ : Finset (Fin n) → ℕ} (h0 : φ ∅ = 0)
    (hm : ∀ A B, A ⊆ B → φ A ≤ φ B) (hs : ∀ A B, φ (A ∪ B) ≤ φ A + φ B) :
    IsSubmeasure (finTransport φ) := by
  refine ⟨by simpa [finTransport] using h0, fun A B hAB => hm _ _ ?_, fun A B => ?_⟩
  · exact monotone_filter_right _ fun _ _ h => hAB h
  · have : (univ.filter fun i : Fin n => i.val ∈ A ∪ B) =
        (univ.filter fun i : Fin n => i.val ∈ A) ∪ univ.filter fun i => i.val ∈ B := by
      rw [← filter_or]
      simp only [mem_union]
    simp only [finTransport, this]
    exact hs _ _

lemma good_empty (μ ν : Finset ℕ → ℕ) (hμ : μ ∅ = 0) (hν : ν ∅ = 0) : Good μ ν ∅ := by
  refine ⟨by simp, by simp, fun s hs => ?_⟩
  rw [subset_empty.1 hs]
  simp [hμ, hν]

/-- The universal submeasure is universal for finite `ℕ`-valued submeasures. -/
theorem univSubmeasure_universal (n : ℕ) (φ : Finset (Fin n) → ℕ) (h0 : φ ∅ = 0)
    (hm : ∀ A B, A ⊆ B → φ A ≤ φ B) (hs : ∀ A B, φ (A ∪ B) ≤ φ A + φ B) :
    ∃ e : Fin n ↪ ℕ, ∀ (A : Finset (Fin n)) (B : Finset ℕ),
      (B : Set ℕ) = e '' (A : Set (Fin n)) → univSubmeasure B = φ A := by
  classical
  have hμ := isSubmeasure_finTransport h0 hm hs
  have hP : ∀ k, ∃ P, Good (finTransport φ) univSubmeasure P ∧ range k ⊆ P.image Prod.fst := by
    intro k
    induction k with
    | zero => exact ⟨∅, good_empty _ _ hμ.1 univSubmeasure_empty, by simp⟩
    | succ k ih =>
      obtain ⟨P, hP, hk⟩ := ih
      by_cases hkP : k ∈ P.image Prod.fst
      · refine ⟨P, hP, ?_⟩
        rw [range_add_one]
        exact insert_subset hkP hk
      · obtain ⟨y, hy⟩ := good_forth hμ hasExtension_univSubmeasure hP hkP
        refine ⟨_, hy, ?_⟩
        rw [range_add_one]
        refine insert_subset (mem_image.2 ⟨(k, y), mem_insert_self _ _, rfl⟩) ?_
        exact hk.trans (image_subset_image (subset_insert _ _))
  obtain ⟨P, hP, hdom⟩ := hP n
  have hex : ∀ i : Fin n, ∃ y, (i.val, y) ∈ P := fun i => by
    obtain ⟨q, hq, he⟩ := mem_image.1 (hdom (mem_range.2 i.isLt))
    exact ⟨q.2, he ▸ hq⟩
  choose f hf using hex
  have finj : Function.Injective f := fun i j hij => by
    have := hP.2.1 (mem_coe.2 (hf i)) (mem_coe.2 (hf j)) (by simp [hij])
    exact Fin.ext (congrArg Prod.fst this)
  refine ⟨⟨f, finj⟩, fun A B hB => ?_⟩
  have hBA : B = A.image f := by
    apply coe_injective
    rw [hB, coe_image]
    rfl
  set s := A.image fun i => (i.val, f i)
  have hs : s ⊆ P := by
    intro q hq
    obtain ⟨i, -, rfl⟩ := mem_image.1 hq
    exact hf i
  have := hP.2.2 s hs
  simp only [s, image_image, Function.comp_def] at this
  rw [hBA, ← this]
  simp only [finTransport]
  congr 1
  ext i
  simp [Fin.val_inj]

/-- The universal submeasure is ultrahomogeneous. -/
theorem univSubmeasure_homogeneous (n : ℕ) (e₁ e₂ : Fin n ↪ ℕ)
    (h : ∀ (A : Finset (Fin n)) (B₁ B₂ : Finset ℕ),
      (B₁ : Set ℕ) = e₁ '' (A : Set (Fin n)) →
      (B₂ : Set ℕ) = e₂ '' (A : Set (Fin n)) → univSubmeasure B₁ = univSubmeasure B₂) :
    ∃ σ : Equiv.Perm ℕ,
      (∀ F G : Finset ℕ, (G : Set ℕ) = σ '' (F : Set ℕ) → univSubmeasure G = univSubmeasure F) ∧
      ∀ i : Fin n, σ (e₁ i) = e₂ i := by
  classical
  set P₀ := (univ : Finset (Fin n)).image fun i => (e₁ i, e₂ i)
  have hgood : Good univSubmeasure univSubmeasure P₀ := by
    refine ⟨?_, ?_, fun s hs => ?_⟩
    · rintro _ hp _ hq he
      simp only [P₀, coe_image, coe_univ, Set.image_univ, Set.mem_range] at hp hq
      obtain ⟨i, rfl⟩ := hp
      obtain ⟨j, rfl⟩ := hq
      rw [e₁.injective he]
    · rintro _ hp _ hq he
      simp only [P₀, coe_image, coe_univ, Set.image_univ, Set.mem_range] at hp hq
      obtain ⟨i, rfl⟩ := hp
      obtain ⟨j, rfl⟩ := hq
      rw [e₂.injective he]
    · set A := (univ : Finset (Fin n)).filter fun i => (e₁ i, e₂ i) ∈ s
      have hsA : s = A.image fun i => (e₁ i, e₂ i) := by
        ext q
        simp only [A, mem_image, mem_filter, mem_univ, true_and]
        constructor
        · intro hq
          obtain ⟨i, -, rfl⟩ := mem_image.1 (hs hq)
          exact ⟨i, hq, rfl⟩
        · rintro ⟨i, hi, rfl⟩
          exact hi
      rw [hsA, image_image, image_image]
      exact h A _ _ (by rw [coe_image]; rfl) (by rw [coe_image]; rfl)
  obtain ⟨σ, hσ, hσP⟩ :=
    exists_perm_of_good isSubmeasure_univSubmeasure hasExtension_univSubmeasure hgood
  refine ⟨σ, fun F G hG => ?_, fun i => hσP _ (mem_image.2 ⟨i, mem_univ _, rfl⟩)⟩
  have : G = F.image σ := by
    apply coe_injective
    rw [hG, coe_image]
  rw [this, hσ]

theorem isFraisseUniversalNatSubmeasure_univSubmeasure :
    IsFraisseUniversalNatSubmeasure univSubmeasure :=
  ⟨⟨univSubmeasure_empty, fun _ _ h => univSubmeasure_mono h, univSubmeasure_union⟩,
    univSubmeasure_universal, univSubmeasure_homogeneous⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2849
