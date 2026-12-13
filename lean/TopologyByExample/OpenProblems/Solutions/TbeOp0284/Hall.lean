/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Combinatorics.Hall.Basic
public import Mathlib.Data.Finset.Sum

/-!
# Compatibility by Hall's theorem

For two lists of disjoint blocks, give each block half its size in requests.
The requests on either side of a finite family use at most half its neighborhood.
A transversal thus gives globally disjoint subblocks.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0284

variable {I J : Type}

/-- One request for each pair of available places in a block. -/
private abbrev Request (D : I → Finset ℕ) := Σ i, Fin ((D i).card / 2)

/-- The requests from one list occupy at most half any union of their blocks. -/
private theorem half_bound (D : I → Finset ℕ) (hd : Pairwise (fun i j ↦ Disjoint (D i) (D j)))
    (s : Finset (Request D)) (b : Finset ℕ) (h : ∀ r ∈ s, D r.1 ⊆ b) :
    2 * s.card ≤ b.card := by
  classical
  let a := s.image Sigma.fst
  let R (i : I) := (Finset.univ : Finset (Fin ((D i).card / 2)))
  have sub : s ⊆ a.sigma R := by
    intro r hr
    exact Finset.mem_sigma.2 ⟨Finset.mem_image_of_mem _ hr, Finset.mem_univ _⟩
  have sub' : a.biUnion D ⊆ b := by
    intro k hk
    obtain ⟨i, hi, hki⟩ := Finset.mem_biUnion.1 hk
    obtain ⟨r, hr, rfl⟩ := Finset.mem_image.1 hi
    exact h r hr hki
  calc
    2 * s.card ≤ 2 * (a.sigma R).card := Nat.mul_le_mul_left _ (Finset.card_le_card sub)
    _ = ∑ i ∈ a, 2 * ((D i).card / 2) := by
      simp only [Finset.card_sigma, Finset.mul_sum, R, Finset.card_univ, Fintype.card_fin]
    _ ≤ ∑ i ∈ a, (D i).card := Finset.sum_le_sum fun i _ ↦ by omega
    _ = (a.biUnion D).card := (Finset.card_biUnion fun _ _ _ _ hne ↦ hd hne).symm
    _ ≤ b.card := Finset.card_le_card sub'

/-- Choose disjoint half-size subblocks simultaneously from both lists. -/
theorem disjoint_halves (D : I → Finset ℕ) (E : J → Finset ℕ)
    (hd : Pairwise (fun i j ↦ Disjoint (D i) (D j)))
    (he : Pairwise (fun i j ↦ Disjoint (E i) (E j))) :
    ∃ B : I ⊕ J → Finset ℕ, Pairwise (fun i j ↦ Disjoint (B i) (B j)) ∧
      (∀ i, B i ⊆ Sum.elim D E i) ∧
      ∀ i, (B i).card = ((Sum.elim D E i).card / 2) := by
  classical
  let U : Request D ⊕ Request E → Finset ℕ :=
    Sum.elim (fun r ↦ D r.1) (fun r ↦ E r.1)
  have hall (s : Finset (Request D ⊕ Request E)) : s.card ≤ (s.biUnion U).card := by
    have left := half_bound D hd s.toLeft (s.biUnion U) fun r hr _ hk ↦
      Finset.mem_biUnion.2 ⟨Sum.inl r, Finset.mem_toLeft.1 hr, hk⟩
    have right := half_bound E he s.toRight (s.biUnion U) fun r hr _ hk ↦
      Finset.mem_biUnion.2 ⟨Sum.inr r, Finset.mem_toRight.1 hr, hk⟩
    have := Finset.card_toLeft_add_card_toRight (u := s)
    omega
  obtain ⟨f, hf, hmem⟩ :=
    (Finset.all_card_le_biUnion_card_iff_exists_injective U).1 hall
  let L (i : I) := Finset.univ.image fun k ↦ f (Sum.inl ⟨i, k⟩)
  let R (j : J) := Finset.univ.image fun k ↦ f (Sum.inr ⟨j, k⟩)
  let B := Sum.elim L R
  have pre (i : I ⊕ J) (k : ℕ) (hk : k ∈ B i) :
      ∃ r, f r = k ∧ Sum.elim (fun t ↦ Sum.inl t.1) (fun t ↦ Sum.inr t.1) r = i := by
    cases i with
    | inl i =>
      obtain ⟨a, -, rfl⟩ := Finset.mem_image.1 (show k ∈ L i from hk)
      exact ⟨Sum.inl ⟨i, a⟩, rfl, rfl⟩
    | inr j =>
      obtain ⟨b, -, rfl⟩ := Finset.mem_image.1 (show k ∈ R j from hk)
      exact ⟨Sum.inr ⟨j, b⟩, rfl, rfl⟩
  refine ⟨B, ?_, ?_, ?_⟩
  · intro i j hne
    apply Finset.disjoint_left.2
    intro k hi hj
    obtain ⟨r, hr, rfl⟩ := pre i k hi
    obtain ⟨s, hs, rfl⟩ := pre j k hj
    exact hne (congrArg _ (hf (hr.trans hs.symm)))
  · intro i k hk
    obtain ⟨r, rfl, rfl⟩ := pre i k hk
    cases r <;> exact hmem _
  · rintro (i | j)
    · have hinj : Function.Injective (fun k ↦ f (Sum.inl ⟨i, k⟩)) := by
        intro a b h
        exact eq_of_heq (Sigma.mk.inj_iff.1 (Sum.inl.inj (hf h))).2
      exact (Finset.card_image_of_injective Finset.univ hinj).trans
        (Finset.card_univ.trans (Fintype.card_fin _))
    · have hinj : Function.Injective (fun k ↦ f (Sum.inr ⟨j, k⟩)) := by
        intro a b h
        exact eq_of_heq (Sigma.mk.inj_iff.1 (Sum.inr.inj (hf h))).2
      exact (Finset.card_image_of_injective Finset.univ hinj).trans
        (Finset.card_univ.trans (Fintype.card_fin _))

end TopologyByExample.OpenProblems.Solutions.TbeOp0284
