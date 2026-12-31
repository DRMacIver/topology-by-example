/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrEmbedding.Tests
public import TopologyByExample.OpenProblems.Resolved.BohrEmbedding.Partition

/-!
# Markers on a sequence of differences

The small component of a proposed injection is fixed on a homogeneous
sequence of pair differences. The Boolean component must therefore
change somewhere on each difference. Use one such coordinate as its
marker. The auxiliary colouring stabilizes the marker when other
differences are added.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrEmbedding

variable {I D : Type} [AddCommGroup D] {f : D → I →₀ ZMod 2}

/-- Each marker reads its own summand in a finite sum of differences. -/
structure Marks (f : D → I →₀ ZMod 2) (w : ℕ → D) (t : ℕ → I)
    (L : ℕ → AddSubgroup D) : Prop where
  changes : ∀ n, f (w n) (t n) ≠ f 0 (t n)
  other : ∀ n m, n ≠ m → w m ∈ L n
  fixed : ∀ n x, x ∈ L n →
    f x (t n) = f 0 (t n) ∧ f (w n + x) (t n) = f (w n) (t n)

theorem Marks.injective {w : ℕ → D} {t : ℕ → I} {L : ℕ → AddSubgroup D}
    (hm : Marks f w t L) : Injective t := by
  intro i j he
  by_contra h
  exact hm.changes j (he ▸ (hm.fixed i _ (hm.other i j h)).1)

theorem markers [Infinite I] (h : Rich I (ℕ →₀ ZMod 4)) (hD : ∀ x : D, 4 • x = 0)
    (hf : Matches f) {g : D → ℕ →₀ ZMod 4} (hg : Matches g)
    (hi : ∀ x, f x = f 0 → g x = g 0 → x = 0) {v : I → D} (hv : Injective v) :
    ∃ (a b t : ℕ → I) (L : ℕ → AddSubgroup D), Marks f (fun n ↦ v (a n) - v (b n)) t L := by
  classical
  have sep (x : D) : ∃ i, f x ≠ f 0 → f x i ≠ f 0 i := by
    by_cases he : f x = f 0
    · exact ⟨Classical.arbitrary _, fun h ↦ (h he).elim⟩
    by_contra! h
    exact he (Finsupp.ext fun i ↦ (h i).2)
  choose t ht using sep
  choose c L hc hL using fun x ↦ hf.local_colour hD x (t x)
  obtain ⟨s, p, hs, hp, hm⟩ := h (fun i j ↦ g (v i - v j))
    (fun i j k ↦ c (v i - v j) (v k))
  have he : p = g 0 := hg.constant hD (v ∘ s) hp
  let a (n) := s (2 * n)
  let b (n) := s (2 * n + 1)
  let w (n) := v (a n) - v (b n)
  refine ⟨a, b, t ∘ w, L ∘ w, fun n ↦ ht (w n) (fun hn ↦ ?_),
    fun n m hnm ↦ hc (w n) _ _ (hm n m hnm), fun n ↦ hL (w n)⟩
  have hz := hi _ hn ((hp (2 * n) (2 * n + 1) (by omega)).trans he)
  exact Nat.ne_of_lt (Nat.lt_succ_self _) (hs (hv (sub_eq_zero.mp hz)))

end TopologyByExample.OpenProblems.Resolved.BohrEmbedding
