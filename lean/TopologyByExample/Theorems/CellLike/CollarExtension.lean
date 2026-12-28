/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CollarMap

/-!
# Extension of a deformed boundary

A map on the boundary of a simplex extends if it can be
deformed there to a map admitting an extension. Put the
deformation on the outer collar and the given extension
on the inner simplex.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

namespace Geo

variable {n : ℕ} [NeZero n] {X : Type*} [TopologicalSpace X]

theorem extend_boundary {H : I × Geo n → X} {g : Geo n → X}
    (hH : ContinuousOn H {z | Boundary z.2}) (hg : Continuous g)
    (he : ∀ x, Boundary x → H (1, x) = g x) :
    ∃ f : Geo n → X, Continuous f ∧ ∀ x, Boundary x → f x = H (0, x) := by
  let f := fun x ↦ if level x ≤ width n then H (elapsed x, expand x) else g (expand x)
  have h₁ : ContinuousOn f {x | level x ≤ width n} := by
    refine (hH.comp (continuous_elapsed.prodMk continuous_expand).continuousOn
      (fun _ hx ↦ expand_outer hx)).congr ?_
    exact fun _ hx ↦ ite_eq_left hx
  have h₂ : ContinuousOn f {x | width n ≤ level x} := by
    refine (hg.comp continuous_expand).continuousOn.congr ?_
    intro x hx
    unfold f comp
    split
    · rename_i h
      rw [elapsed_inner hx, he _ (expand_outer h)]
    · rfl
  have hu : {x : Geo n | level x ≤ width n} ∪ {x | width n ≤ level x} = Set.univ :=
    Set.eq_univ_of_forall fun x ↦ le_total (level x) (width n)
  have hc := h₁.union_of_isClosed h₂ (isClosed_le continuous_level continuous_const)
    (isClosed_le continuous_const continuous_level)
  rw [hu, continuousOn_univ] at hc
  refine ⟨f, hc, ?_⟩
  intro x hx
  have hl : level x ≤ width n := (level_boundary hx).trans_le (width_pos n).le
  rw [show f x = _ from ite_eq_left hl, elapsed_boundary hx, expand_fixed hx]

end Geo

end TopologyByExample.CellLike
