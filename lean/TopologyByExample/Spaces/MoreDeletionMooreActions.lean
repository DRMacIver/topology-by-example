/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MoreDeletionIsolatedGroup
public import TopologyByExample.Spaces.MoreDeletionFiniteRows
public import TopologyByExample.Spaces.DeletionExtremal

/-!
# Permutations on Moore's L-space

The original space is Fréchet–Urysohn and has infinitely many isolated
points. In its countable-deletion refinement the finite ordinals form
a clopen discrete set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

variable {X : Type} [TopologicalSpace X]

/-- A countably infinite open set becomes clopen discrete, so that
its entire permutation group acts on the refinement. -/
theorem countable_open_actions {A : Set X} (ho : IsOpen A) (hc : A.Countable)
    (hi : A.Infinite) :
    ¬ CountableHomeomorphismGroup (CountableDeletion X) ∧
    ¬ AbelianHomeomorphismGroup (CountableDeletion X) ∧
    ¬ TorsionHomeomorphismGroup (CountableDeletion X) ∧
    ∀ x : CountableDeletion X, ∃ g : CountableDeletion X ≃ₜ CountableDeletion X,
      g x = x ∧ g ≠ Homeomorph.refl (CountableDeletion X) := by
  let S := out ⁻¹' A
  have hs : S.Countable := hc.preimage bijective_out.1
  have hinf : S.Infinite := fun hf ↦ hi (hf.of_preimage bijective_out.2)
  apply IsolatedActions.actions (S := S)
  refine IsolatedActions.supports hinf ?_ fun x hx ↦
    (hx.2 ((isClosedOfCountable hs).closure_subset hx.1)).elim
  intro x hx
  have he : S \ (S \ {x}) = {x} := by rw [sdiff_sdiff_right_self, inter_singleton_of_mem hx]
  rw [← he]
  exact (ho.preimage continuousOut).sdiff (isClosedOfCountable (hs.mono sdiff_subset))

namespace Moore

open OpenProblemFrontierSpaces

private theorem original_actions :
    ¬ CountableHomeomorphismGroup MooreZfcLSpace ∧
    ¬ AbelianHomeomorphismGroup MooreZfcLSpace ∧
    ¬ TorsionHomeomorphismGroup MooreZfcLSpace ∧
    ∀ x : MooreZfcLSpace, ∃ g : MooreZfcLSpace ≃ₜ MooreZfcLSpace,
      g x = x ∧ g ≠ Homeomorph.refl MooreZfcLSpace := by
  have : T2Space MooreZfcLSpace := BasicSeparation.mooreZfcLSpace_t2
  have := frechet
  obtain ⟨_, _, _, hi, ho⟩ := countable_open
  exact IsolatedActions.frechet_actions hi ho

private theorem refined_actions :
    ¬ CountableHomeomorphismGroup (CountableDeletion MooreZfcLSpace) ∧
    ¬ AbelianHomeomorphismGroup (CountableDeletion MooreZfcLSpace) ∧
    ¬ TorsionHomeomorphismGroup (CountableDeletion MooreZfcLSpace) ∧
    ∀ x : CountableDeletion MooreZfcLSpace, ∃ g : CountableDeletion MooreZfcLSpace ≃ₜ
      CountableDeletion MooreZfcLSpace,
      g x = x ∧ g ≠ Homeomorph.refl (CountableDeletion MooreZfcLSpace) := by
  obtain ⟨_, ho, hc, hi, _⟩ := countable_open
  exact countable_open_actions ho hc hi

theorem uncountable_group : ¬ CountableHomeomorphismGroup MooreZfcLSpace :=
  original_actions.1

theorem not_abelian : ¬ AbelianHomeomorphismGroup MooreZfcLSpace :=
  original_actions.2.1

theorem not_torsion : ¬ TorsionHomeomorphismGroup MooreZfcLSpace :=
  original_actions.2.2.1

theorem stabilizers (x : MooreZfcLSpace) : ∃ g : MooreZfcLSpace ≃ₜ MooreZfcLSpace,
    g x = x ∧ g ≠ Homeomorph.refl MooreZfcLSpace :=
  original_actions.2.2.2 x

theorem refined_uncountable_group :
    ¬ CountableHomeomorphismGroup (CountableDeletion MooreZfcLSpace) :=
  refined_actions.1

theorem refined_not_abelian : ¬ AbelianHomeomorphismGroup (CountableDeletion MooreZfcLSpace) :=
  refined_actions.2.1

theorem refined_not_torsion : ¬ TorsionHomeomorphismGroup (CountableDeletion MooreZfcLSpace) :=
  refined_actions.2.2.1

theorem refined_stabilizers (x : CountableDeletion MooreZfcLSpace) :
    ∃ g : CountableDeletion MooreZfcLSpace ≃ₜ CountableDeletion MooreZfcLSpace,
      g x = x ∧ g ≠ Homeomorph.refl (CountableDeletion MooreZfcLSpace) :=
  refined_actions.2.2.2 x

end Moore

end TopologyByExample.CountableDeletion
