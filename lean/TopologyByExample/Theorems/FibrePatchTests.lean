/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibrePatchMaximal
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Countably many tests on a closed layer

Use the first coordinates of a maximal family. If none of these
coordinates distinguishes a given pair, the pair could be added
to the family.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SquareExtent

open Set Topology Filter

variable {X : Type*} [TopologicalSpace X] [T1Space X]

/-- A countable family of sections distinguishes all pairs in a
closed layer on which the diagonal test is nonzero. -/
theorem layer (h : ∀ S : Set (X × X), ¬S.Countable → ∃ x, AccPt x (𝓟 S))
    {f : X × X → ℝ} (hf : Continuous f) (hz : ∀ x, f (x, x) = 0)
    {K : Set (X × X)} (hc : IsClosed K) (hn : ∀ p ∈ K, f p ≠ 0) :
    ∃ A : Set X, A.Countable ∧ ∀ p ∈ K, ∃ a ∈ A, f (a, p.1) ≠ f (a, p.2) := by
  let P (p q : X × X) := f (p.1, q.1) = f (p.1, q.2)
  let R (p q) := P p q ∨ P q p
  have hr : IsClosed {z : (X × X) × X × X | R z.1 z.2} := by
    have hp : IsClosed {z : (X × X) × X × X | P z.1 z.2} :=
      isClosed_eq (hf.comp (continuous_fst.fst.prodMk continuous_snd.fst))
        (hf.comp (continuous_fst.fst.prodMk continuous_snd.snd))
    exact hp.union (hp.preimage continuous_swap)
  have hd (x : X × X) (hx : x ∈ K) : ¬ R x x := by
    rintro (he | he) <;> exact hn x hx (he.symm.trans (hz _))
  obtain ⟨E, he⟩ := maximal_pairwise K R
  have hh := countable_pairwise h hc hr hd he.prop.1 he.prop.2
  refine ⟨_, hh.image Prod.fst, fun x hx ↦ ?_⟩
  by_contra! h'
  have hp (y : X × X) (hy : y ∈ E) : P y x := h' y.1 (mem_image_of_mem _ hy)
  have hs : insert x E ⊆ K ∧ (insert x E).Pairwise R := by
    refine ⟨insert_subset hx he.prop.1, ?_⟩
    rintro y (rfl | hy) z (rfl | hz) hne
    · exact (hne rfl).elim
    · exact Or.inr (hp z hz)
    · exact Or.inl (hp y hy)
    exact he.prop.2 hy hz hne
  exact hd x hx (Or.inl (hp x (he.2 hs (subset_insert _ _) (mem_insert _ _))))

end TopologyByExample.SquareExtent
