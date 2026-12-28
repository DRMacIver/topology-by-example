/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.ContinuousMap.Bounded.Normed
import Mathlib.Tactic.Linarith
import TopologyByExample.Theorems.Consolidated.TbeOp0381

/-!
# Countable sets of labels supporting separating directions

An ordered pair of distinct points of a Tychonoff space is determined by
the functional taking a bounded continuous real function to its difference
at the two points. For a prescribed sequence of labels we use Lucas Wiman's
countable closure lemma to keep the required separating functions supported
on a single countable set of labels. Support here means the set of pairs
on which the function takes unequal values.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set
open scoped BoundedContinuousFunction

namespace TopologyByExample.OpenProblems.Resolved.PsiLabels

variable {X I : Type} [TopologicalSpace X] [T35Space X]

private theorem bump (x y z : X) (hxy : x ≠ y) (hxz : x ≠ z) :
    ∃ g : X →ᵇ ℝ, g x = 0 ∧ g y = 1 ∧ g z = 1 ∧ ∀ w, g w ≤ 1 := by
  obtain ⟨f, hf, hx, h⟩ := CompletelyRegularSpace.completely_regular
    x {y, z} (((Set.finite_singleton z).insert y).isClosed) (by simp [hxy, hxz])
  let g := BoundedContinuousFunction.ofNormedAddCommGroup (fun a ↦ (f a : ℝ))
    (continuous_subtypeVal.comp hf) 1 (by
      intro a
      rw [Real.norm_eq_abs, abs_of_nonneg (f a).property.1]
      exact (f a).property.2)
  refine ⟨g, ?_, ?_, ?_, fun w ↦ (f w).property.2⟩
  · exact congrArg (fun u : unitInterval ↦ (u : ℝ)) hx
  · exact congrArg (fun u : unitInterval ↦ (u : ℝ)) (h (show y ∈ ({y, z} : Set X) by simp))
  · exact congrArg (fun u : unitInterval ↦ (u : ℝ)) (h (show z ∈ ({y, z} : Set X) by simp))

private theorem separate (a b c d : X) (hab : a ≠ b) (hne : (a, b) ≠ (c, d)) :
    ∃ g : X →ᵇ ℝ, g a - g b ≠ g c - g d := by
  by_cases e : a = c
  · subst c
    have hbd : b ≠ d := fun h ↦ hne (Prod.ext rfl h)
    obtain ⟨g, hb, hd, -, -⟩ := bump b d d hbd hbd
    exact ⟨g, by rw [hb, hd]; linarith⟩
  obtain ⟨g, ha, hb, hc, hg⟩ := bump a b c hab e
  exact ⟨g, by rw [ha, hb, hc]; linarith [hg d]⟩

/-- Enlarge the set of labels to support the given function and every
required separating direction. In the diagonal case we compare with
the zero functional so the prescribed differences will also be nonzero. -/
public theorem perturb_labels [DecidableEq I] (p q : I → X)
    (hne : ∀ i, p i ≠ q i) (hin : Function.Injective (fun i ↦ (p i, q i)))
    (hs : ∀ f : X → ℝ, Continuous f → Set.Countable {i | f (p i) ≠ f (q i)})
    (t : ℕ → I) (f : X → ℝ) (hf : Continuous f) :
    ∃ J : Set I, J.Countable ∧ (∀ n, t n ∈ J) ∧ (∀ j, j ∉ J → f (p j) = f (q j)) ∧
      ∀ n i, i ∈ J → ∃ g : X →ᵇ ℝ, (∀ j, j ∉ J → g (p j) = g (q j)) ∧
        g (p (t n)) - g (q (t n)) ≠ g (p i) - g (if t n = i then p i else q i) := by
  have diff (n : ℕ) (i : I) : (p (t n), q (t n)) ≠
      (p i, if t n = i then p i else q i) := by
    by_cases e : t n = i
    · simp [e, (hne i).symm]
    rw [ite_eq_right e]
    exact fun h ↦ e (hin h)
  choose g hg using fun n i ↦ separate _ _ _ _ (hne (t n)) (diff n i)
  let op (n : ℕ) (s : Finset I) := ⋃ i ∈ (s : Set I), {j | g n i (p j) ≠ g n i (q j)}
  have hop (n : ℕ) (s : Finset I) : (op n s).Countable :=
    s.countable_toSet.biUnion_iff.mpr fun i _ ↦ hs _ (g n i).continuous
  obtain ⟨J, hsub, hJ, hclosed⟩ := ScreenableDowker.exists_countable_closed op hop
    ((countable_range t).union (hs f hf))
  refine ⟨J, hJ, fun n ↦ hsub (.inl (mem_range_self n)), ?_, ?_⟩
  · intro j hj
    exact Classical.byContradiction fun h ↦ hj (hsub (.inr h))
  intro n i hi
  refine ⟨g n i, ?_, hg n i⟩
  intro j hj
  by_contra h
  apply hj
  exact hclosed n {i} (by simpa using hi)
    (mem_iUnion₂.mpr ⟨i, by simp, h⟩)

end TopologyByExample.OpenProblems.Resolved.PsiLabels
