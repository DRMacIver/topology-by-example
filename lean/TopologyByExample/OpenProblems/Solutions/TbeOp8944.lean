/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Theorems.BiconnectedObstructions

/-!
# Biconnected limit point compact spaces are pseudocompact (TBE-OP-8944)

Let `X` be biconnected, with every infinite subset having an accumulation point, and suppose a
continuous `f : X → ℝ` is unbounded. Choose points `xₙ` with `|f xₙ₊₁| > |f xₙ| + 2`. For an
infinite set `N` of indices, an accumulation point `z` of `{xₙ : n ∈ N}` has a neighbourhood on
which `|f|` is within `1` of `|f z|`, and this neighbourhood contains at most one `xₖ`. Hence every
neighbourhood of `z` contains that `xₖ ≠ z`: `z ∈ closure {xₖ}`, so `{xₖ, z}` is connected and
`f z = f xₖ`. Applied to the even and to the odd indices this gives two disjoint connected sets with
two points each, which a biconnected space cannot contain. Hence TBE-OP-8944 is false.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8944

variable {X : Type*} [TopologicalSpace X]

/-- A two-point set `{x, z}` with `z ∈ closure {x}` is preconnected. -/
theorem isPreconnected_pair {x z : X} (h : z ∈ closure ({x} : Set X)) :
    IsPreconnected ({x, z} : Set X) :=
  isPreconnected_singleton.subset_closure (singleton_subset_iff.2 (mem_insert _ _)) (by
    rintro y (rfl | rfl)
    · exact subset_closure rfl
    · exact h)

/-- A sequence along which `|f|` grows by more than `2` at each step. -/
noncomputable def seq (f : C(X, ℝ)) (g : ℝ → X) : ℕ → X
  | 0 => g 0
  | n + 1 => g (|f (seq f g n)| + 2)

/-- In a limit point compact space, a continuous real function is bounded in absolute value. -/
theorem exists_bound [BiconnectedSpace X]
    (hacc : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) (f : C(X, ℝ)) :
    ∃ M : ℝ, ∀ x, |f x| ≤ M := by
  by_contra hcon
  push Not at hcon
  choose g hg using hcon
  set x := seq f g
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
  -- the pair lemma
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
  rcases BiconnectedSpace.subsingleton_or_subsingleton (isPreconnected_pair hc₁)
    (isPreconnected_pair hc₂) hdisj with h | h
  · exact hz₁ (h (mem_insert_of_mem _ rfl) (mem_insert _ _))
  · exact hz₂ (h (mem_insert_of_mem _ rfl) (mem_insert _ _))

/-- TBE-OP-8944 is false: a biconnected space in which every infinite set has an accumulation
point is pseudocompact. -/
theorem not_curated100Frontier8944 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8944 := by
  rintro ⟨X, _, hB, hacc, hP⟩
  apply hP
  refine ⟨fun f ↦ ?_⟩
  obtain ⟨M, hM⟩ := exists_bound hacc f
  exact ⟨⟨M, by rintro _ ⟨y, rfl⟩; exact (le_abs_self _).trans (hM y)⟩,
    ⟨-M, by rintro _ ⟨y, rfl⟩; exact neg_le.1 ((neg_le_abs _).trans (hM y))⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8944
