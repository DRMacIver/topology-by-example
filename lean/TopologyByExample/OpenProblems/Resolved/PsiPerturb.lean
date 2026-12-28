/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.PsiPerturbLabels
import TopologyByExample.OpenProblems.Resolved.PsiPerturbBaire

/-!
# Perturbing a real function to distinguish prescribed labels

We solve the separation problem on a countable set of labels supporting
the starting function and all our separating directions. The differences
outside that set stay zero. We include the requirement that the differences
on the prescribed sequence be nonzero so that they also distinguish its
labels from every label outside the set.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.PsiLabels

/-- Given distinct ordered pairs of distinct points, assume every continuous
real function separates just countably many pairs. Any continuous real function
can be perturbed uniformly by less than a prescribed positive amount so that
each pair in a given sequence is uniquely determined by its signed difference. -/
public theorem perturb {X I : Type} [TopologicalSpace X] [T35Space X]
    (p q : I → X) (hne : ∀ i, p i ≠ q i)
    (hin : Function.Injective (fun i ↦ (p i, q i)))
    (hs : ∀ f : X → ℝ, Continuous f → Set.Countable {i | f (p i) ≠ f (q i)})
    (t : ℕ → I) (f : X → ℝ) (hf : Continuous f) (ε : ℝ) (hε : 0 < ε) :
    ∃ g : X → ℝ, Continuous g ∧ (∀ x, |g x - f x| < ε) ∧
      ∀ n i, g (p (t n)) - g (q (t n)) = g (p i) - g (q i) → t n = i := by
  classical
  obtain ⟨J, hJ, ht, hfj, sep⟩ := perturb_labels p q hne hin hs t f hf
  have := hJ.to_subtype
  obtain ⟨v, hv, hsmall, hdiff⟩ := perturb_baire p q J
    (fun k : ℕ × J ↦ p (t k.1)) (fun k ↦ q (t k.1)) (fun k ↦ p k.2.val)
    (fun k ↦ if t k.1 = k.2.val then p k.2.val else q k.2.val)
    (fun k ↦ sep k.1 k.2.val k.2.property) f ε hε
  let g (x : X) := f x + v x
  refine ⟨g, hf.add v.continuous, ?_, ?_⟩
  · intro x
    simpa only [g, add_sub_cancel_left] using hsmall x
  intro n i e
  by_contra hne'
  by_cases hi : i ∈ J
  · have h := hdiff (n, ⟨i, hi⟩)
    change g (p (t n)) - g (q (t n)) ≠ g (p i) - g (if t n = i then p i else q i) at h
    rw [ite_eq_right hne'] at h
    exact h e
  have h := hdiff (n, ⟨t n, ht n⟩)
  have hn : g (p (t n)) - g (q (t n)) ≠ 0 := by simpa [g] using h
  have he : g (p i) = g (q i) := congrArg₂ (· + ·) (hfj i hi) (hv i hi)
  exact hn (e.trans (sub_eq_zero.mpr he))

end TopologyByExample.OpenProblems.Resolved.PsiLabels
