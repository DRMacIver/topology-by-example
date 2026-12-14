/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6221.Graph

/-!
# TBE-OP-6221: a map preserving all generator cosets acts coordinatewise

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6221

open Set

variable {A : Type} [AddCommGroup A]

namespace LGraph

variable (L : LGraph A)

/-- In a Boolean group, `x + y = 0` exactly when `x = y`. -/
private theorem add_eq_zero_iff_eq_of_bool (hb : ∀ a : A, a + a = 0) {x y : A} :
    x + y = 0 ↔ x = y := by
  rw [add_eq_zero_iff_eq_neg, neg_eq_of_add_eq_zero_left (hb y)]

/-- Lemma 5.6, first half. -/
theorem coords (hb : ∀ a : A, a + a = 0) (f : (ℕ → A) → (ℕ → A))
    (hf : Function.Bijective f) (hf0 : f 0 = 0)
    (h : ∀ (X : ℕ ⊕ ℕ) (c v : ℕ → A), L.ell X (v + c) = 0 ↔ L.ell X (f v + f c) = 0) :
    ∃ g : ℕ → A → A, (∀ v i, f v i = g i (v i)) ∧ (∀ i, Function.Bijective (g i)) ∧
      (∀ i, g i 0 = 0) ∧ (∀ i a b, g i (a + b) = g i a + g i b) ∧
      (∀ k x, L.lab k (g (L.edge k).2 x) = g (L.edge k).1 (L.lab k x)) := by
  have hB : ∀ {x y : A}, x + y = 0 ↔ x = y := add_eq_zero_iff_eq_of_bool hb
  -- the generator relation, in the form `ℓ_X v = ℓ_X c ↔ ℓ_X (f v) = ℓ_X (f c)`
  have hE : ∀ (X : ℕ ⊕ ℕ) (c v : ℕ → A), L.ell X v = L.ell X c ↔
      L.ell X (f v) = L.ell X (f c) := by
    intro X c v
    have := h X c v
    rwa [map_add, map_add, hB, hB] at this
  set g : ℕ → A → A := fun i a => f (Pi.single i a) i with hg
  have hcoord : ∀ v i, f v i = g i (v i) := by
    intro v i
    have := (hE (.inl i) (Pi.single i (v i)) v).1 (by simp)
    simpa [hg] using this
  have hg0 : ∀ i, g i 0 = 0 := by
    intro i
    simp [hg, hf0]
  have hbij : ∀ i, Function.Bijective (g i) := by
    intro i
    refine ⟨fun a b hab => ?_, fun y => ?_⟩
    · have := (hE (.inl i) (Pi.single i b) (Pi.single i a)).2 (by simpa [hg] using hab)
      simpa using this
    · obtain ⟨v, hv⟩ := hf.2 (Pi.single i y)
      exact ⟨v i, by rw [← hcoord, hv]; simp⟩
  -- the edge relation
  have hK : ∀ k a b a' b', a + L.lab k b = a' + L.lab k b' →
      g (L.edge k).1 a + L.lab k (g (L.edge k).2 b) =
        g (L.edge k).1 a' + L.lab k (g (L.edge k).2 b') := by
    intro k a b a' b' hab
    have hne := L.ne k
    set u : A → A → ℕ → A := fun a b =>
      Pi.single (L.edge k).1 a + Pi.single (L.edge k).2 b with hu
    have hu1 : ∀ a b, u a b (L.edge k).1 = a := by
      intro a b; simp [hu, hne]
    have hu2 : ∀ a b, u a b (L.edge k).2 = b := by
      intro a b; simp [hu, hne.symm]
    have := (hE (.inr k) (u a' b') (u a b)).1 (by simp [hu1, hu2, hab])
    simpa [hcoord, hu1, hu2] using this
  have hlab : ∀ k x, L.lab k (g (L.edge k).2 x) = g (L.edge k).1 (L.lab k x) := by
    intro k x
    have := hK k (L.lab k x) 0 0 x (by simp)
    simpa [hg0] using this.symm
  -- additivity at the first endpoint of every edge
  have hadd1 : ∀ k a b, g (L.edge k).1 (a + b) = g (L.edge k).1 a + g (L.edge k).1 b := by
    intro k a b
    obtain ⟨y, rfl⟩ := (L.lab k).surjective b
    have := hK k (a + L.lab k y) 0 a y (by simp)
    rw [hg0, map_zero, add_zero, hlab] at this
    exact this
  have hadd : ∀ i a b, g i (a + b) = g i a + g i b := by
    intro i a b
    obtain ⟨j, -, -, ⟨k, hk | hk⟩, -⟩ := L.deg2 i
    · have h1 : (L.edge k).1 = i := by rw [hk]
      rw [← h1]; exact hadd1 k a b
    · have h2 : (L.edge k).2 = i := by rw [hk]
      rw [← h2]
      apply (L.lab k).injective
      rw [map_add, hlab, hlab, hlab, map_add, hadd1]
  exact ⟨g, hcoord, hbij, hg0, hadd, hlab⟩

end LGraph

end TopologyByExample.OpenProblems.Solutions.TbeOp6221
