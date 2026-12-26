/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetitionActions
public import TopologyByExample.Spaces.OrbitRepetitionProjections

/-!
# The coordinate permutations act faithfully

When the factor has at least two points, finite changes separate distinct
coordinate functions. Transpositions already give noncommuting elements
and nontrivial point stabilizers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

open Function

variable {X : Type*} [TopologicalSpace X]

/-- Precompose with a coordinate permutation. -/
def permute (σ : Equiv.Perm ℕ) : Space X ≃ₜ Space X :=
  action σ fun _ ↦ Homeomorph.refl X

theorem permute_apply (σ : Equiv.Perm ℕ) (x : Space X) (i : ℕ) :
    (permute σ x).val i = x.val (σ i) := rfl

theorem permute_refl : permute (X := X) (Equiv.refl ℕ) = Homeomorph.refl _ :=
  Homeomorph.ext fun _ ↦ rfl

theorem permute_trans (σ τ : Equiv.Perm ℕ) :
    (permute (X := X) σ).trans (permute τ) = permute (τ.trans σ) :=
  Homeomorph.ext fun _ ↦ rfl

variable [Nonempty (Space X)] [Nontrivial X]

/-- Two coordinate projections are equal only if their indices agree. -/
theorem project_injective : Injective (project (X := X)) := by
  intro i j he
  by_contra hij
  obtain ⟨x⟩ := ‹Nonempty (Space X)›
  obtain ⟨a, ha⟩ := exists_ne (x.val j)
  have h := congrFun he (line x i a)
  rw [project_line] at h
  exact ha (h.trans (Function.update_of_ne (Ne.symm hij) _ _))

/-- Distinct index permutations act by distinct homeomorphisms. -/
theorem permute_injective : Injective (permute (X := X)) := by
  intro σ τ h
  apply Equiv.ext
  intro i
  apply project_injective (X := X)
  exact funext fun x ↦ congrArg (fun e : Space X ≃ₜ Space X ↦ (e x).val i) h

/-- Two overlapping transpositions do not commute. -/
theorem not_abelian : ¬ AbelianHomeomorphismGroup (Space X) := by
  intro h
  have he := h.out (permute (Equiv.swap 0 1)) (permute (Equiv.swap 1 2))
  rw [permute_trans, permute_trans] at he
  have h₀ := DFunLike.congr_fun (permute_injective he) 0
  exact absurd h₀ (by decide)

/-- Equal entries allow a nonidentity transposition to fix the tuple. -/
theorem not_uniquelyHomogeneous : ¬ UniquelyHomogeneousSpace (Space X) := by
  intro h
  obtain ⟨x⟩ := ‹Nonempty (Space X)›
  let y := line x 1 (x.val 0)
  have h₀ : y.val 0 = y.val 1 := by simp [y, line]
  have he : permute (Equiv.swap 0 1) y = y := by
    apply Subtype.ext
    funext i
    rw [permute_apply]
    by_cases hi : i = 0
    · simpa [hi] using h₀.symm
    by_cases hj : i = 1
    · simpa [hj] using h₀
    rw [Equiv.swap_apply_of_ne_of_ne hi hj]
  have hp : permute (Equiv.swap 0 1) = permute (X := X) (Equiv.refl ℕ) :=
    (h.out y y).unique he rfl
  have h₁ := DFunLike.congr_fun (permute_injective hp) 0
  simp at h₁

end TopologyByExample.OrbitRepetition
