/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteClosed
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Bounding and padding the coordinate set

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

open Cardinal

variable {D I : Type}

/-- Adding first-disagreement coordinates needs at most continuum
many positions for a power of weight at most continuum. -/
theorem count {X : Type} (f : X → D → ℕ) (h : #D ≤ 𝔠) : #(Positions f) ≤ 𝔠 := by
  have hd : #(D × ℕ) ≤ 𝔠 := by
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact (mul_le_mul' h aleph0_le_continuum).trans_eq continuum_mul_self
  have ht : #(Test f) ≤ 𝔠 := by
    refine (mk_set_le {t : ℕ → D × ℕ | ∀ x, ∃ n, f x (t n).1 ≠ (t n).2}).trans ?_
    rw [mk_arrow, lift_id, lift_id, mk_nat]
    exact (power_le_power_right hd).trans_eq continuum_power_aleph0
  rw [Positions, mk_sum, lift_id, lift_id]
  exact (add_le_add h ht).trans_eq continuum_add_self

/-- Extend by zero on the unused coordinates. -/
theorem pad (e : D ↪ I) : ∃ g : (D → ℕ) → (I → ℕ), IsClosedEmbedding g := by
  classical
  let g (x : D → ℕ) (i : I) := if h : i ∈ range e then x h.choose else 0
  have hg : Continuous g := by
    apply continuous_pi
    intro i
    by_cases h : i ∈ range e
    · simp only [g, dite_eq_left h]
      exact continuous_apply _
    simp only [g, dite_eq_right h]
    exact continuous_const
  let p (x : I → ℕ) (d : D) := x (e d)
  have he : LeftInverse p g := by
    intro x
    funext d
    have h : e d ∈ range e := mem_range_self d
    simp only [p, g, dite_eq_left h]
    exact congrArg x (e.injective h.choose_spec)
  exact ⟨g, he.isClosedEmbedding (continuous_pi fun d ↦ continuous_apply (e d)) hg⟩

/-- Every Lindelöf subspace of a power of at most continuum many
discrete countable factors embeds as a closed subspace of an arbitrary
natural-number power with at least continuum many factors. -/
theorem into_power {X : Type} [TopologicalSpace X] [LindelofSpace X]
    {f : X → D → ℕ} (hf : IsEmbedding f) (hd : #D ≤ 𝔠) (hi : 𝔠 ≤ #I) :
    ∃ g : X → I → ℕ, IsClosedEmbedding g := by
  obtain ⟨e⟩ := (count f hd).trans hi
  obtain ⟨p, hp⟩ := pad e
  exact ⟨_, hp.comp (closed hf)⟩

end TopologyByExample.WideDiscrete
