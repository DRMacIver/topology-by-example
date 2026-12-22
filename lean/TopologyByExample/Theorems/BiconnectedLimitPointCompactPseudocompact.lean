/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.CompactnessVariants

/-!
# Biconnected limit point compact spaces are pseudocompact

In a biconnected space where every infinite subset has an accumulation point, every continuous
real-valued function is bounded: otherwise choosing points with `|f xₙ₊₁| > |f xₙ| + 2` and
taking accumulation points of the even and odd subsequences produces two disjoint nondegenerate
connected two-point sets `{x_{2a}, z₁}` and `{x_{2b+1}, z₂}`, contradicting biconnectedness.

Extracted from `TopologyByExample.OpenProblems.Solutions.TbeOp8944` (written by Claude Opus 5.5
under the direction of Deklan Webster) by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem isPreconnected_pair_of_mem_closure {x z : X} (h : z ∈ closure ({x} : Set X)) :
    IsPreconnected ({x, z} : Set X) :=
  isPreconnected_singleton.subset_closure (singleton_subset_iff.2 (mem_insert _ _)) (by
    rintro y (rfl | rfl)
    · exact subset_closure rfl
    · exact h)

private noncomputable def growthSeq (f : C(X, ℝ)) (g : ℝ → X) : ℕ → X
  | 0 => g 0
  | n + 1 => g (|f (growthSeq f g n)| + 2)

/-- Every biconnected limit point compact space is pseudocompact. -/
theorem pseudocompactSpace_of_biconnectedSpace_of_limitPointCompact [BiconnectedSpace X]
    (hacc : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : PseudocompactSpace X := by
  refine ⟨fun f ↦ ?_⟩
  suffices ∃ M : ℝ, ∀ x, |f x| ≤ M by
    obtain ⟨M, hM⟩ := this
    exact ⟨⟨M, by rintro _ ⟨y, rfl⟩; exact (le_abs_self _).trans (hM y)⟩,
      ⟨-M, by rintro _ ⟨y, rfl⟩; exact neg_le.1 ((neg_le_abs _).trans (hM y))⟩⟩
  by_contra hcon
  push Not at hcon
  choose g hg using hcon
  set x := growthSeq f g
  have hstep : ∀ n, |f (x n)| + 2 < |f (x (n + 1))| := fun n ↦ hg _
  have hlt : ∀ m n, m < n → |f (x m)| + 2 < |f (x n)| := by
    intro m n hmn
    induction n with
    | zero => omega
    | succ n ih =>
      rcases Nat.lt_succ_iff_lt_or_eq.1 hmn with h | rfl
      · linarith [ih h, hstep n]
      · exact hstep m
  have huniq : ∀ m n (w : ℝ), |(|f (x m)|) - w| < 1 → |(|f (x n)|) - w| < 1 → m = n := by
    intro m n w hm hn
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · have := hlt m n h
      rw [abs_lt] at hm hn; linarith
    · have := hlt n m h
      rw [abs_lt] at hm hn; linarith
  have hinj : Injective x := fun m n h ↦ huniq m n (|f (x m)|) (by simp) (by simp [h])
  have hpair : ∀ N : Set ℕ, N.Infinite → ∃ k ∈ N, ∃ z, z ≠ x k ∧ z ∈ closure {x k} := by
    intro N hN
    obtain ⟨z, hz⟩ := hacc _ (hN.image hinj.injOn)
    rw [accPt_iff_nhds] at hz
    set w := |f z|
    have hW0 : {y | |(|f y|) - w| < 1} ∈ 𝓝 z :=
      (isOpen_lt ((continuous_abs.comp f.continuous).sub continuous_const).abs
        continuous_const).mem_nhds (by simp)
    obtain ⟨y, ⟨hy0, k, hkN, rfl⟩, hyz⟩ := hz _ hW0
    refine ⟨k, hkN, z, Ne.symm hyz, mem_closure_iff_nhds.2 fun W hW ↦ ?_⟩
    obtain ⟨y', ⟨⟨hy'W, hy'0⟩, m, hmN, rfl⟩, -⟩ := hz _ (inter_mem hW hW0)
    exact ⟨x m, hy'W, by rw [huniq m k w hy'0 hy0]; rfl⟩
  obtain ⟨k₁, ⟨a, rfl⟩, z₁, hz₁, hc₁⟩ := hpair (range (2 * ·))
    (infinite_range_of_injective fun a b h ↦ by simpa using h)
  obtain ⟨k₂, ⟨b, rfl⟩, z₂, hz₂, hc₂⟩ := hpair (range (2 * · + 1))
    (infinite_range_of_injective fun a b h ↦ by simpa using h)
  have hf₁ : f z₁ = f (x (2 * a)) := by
    simpa using map_mem_closure f.continuous hc₁ (mapsTo_singleton.2 (mem_singleton _))
  have hf₂ : f z₂ = f (x (2 * b + 1)) := by
    simpa using map_mem_closure f.continuous hc₂ (mapsTo_singleton.2 (mem_singleton _))
  have hne : 2 * a ≠ 2 * b + 1 := by omega
  have hdisj : Disjoint ({x (2 * a), z₁} : Set X) {x (2 * b + 1), z₂} := by
    rw [disjoint_iff_forall_ne]
    have key : ∀ p ∈ ({x (2 * a), z₁} : Set X), ∀ q ∈ ({x (2 * b + 1), z₂} : Set X),
        f p = f (x (2 * a)) ∧ f q = f (x (2 * b + 1)) := by
      rintro p (rfl | rfl) q (rfl | rfl) <;> simp [hf₁, hf₂]
    intro p hp q hq hpq
    obtain ⟨h1, h2⟩ := key p hp q hq
    subst hpq
    exact hne (huniq _ _ (|f p|) (by simp [← h1]) (by simp [← h2]))
  rcases BiconnectedSpace.subsingleton_or_subsingleton
      (isPreconnected_pair_of_mem_closure hc₁)
      (isPreconnected_pair_of_mem_closure hc₂) hdisj with h | h
  · exact hz₁ (h (mem_insert_of_mem _ rfl) (mem_insert _ _))
  · exact hz₂ (h (mem_insert_of_mem _ rfl) (mem_insert _ _))

end TopologyByExample
