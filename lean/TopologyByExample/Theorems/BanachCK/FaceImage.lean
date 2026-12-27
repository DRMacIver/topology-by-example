/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Faces
import Mathlib.Tactic.Linarith

/-!
# Common norming points under an isometric embedding

For every nonempty evaluation face in the real C₀ space and every
linear isometry into a vector-valued C₀ space, some point of the target
domain simultaneously norms the entire face. The norming sets are
compact and directed by taking midpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK.C0

variable {X Y E : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [NormedAddCommGroup E] [NormedSpace ℝ E] {x : X}

/-- A point norming the image of a midpoint norms both endpoints. -/
theorem norm_eq_one_of_midpoint (T : C₀(X, ℝ) →ₗᵢ[ℝ] C₀(Y, E))
    {f g : C₀(X, ℝ)} (hf : f ∈ evalFace x) (hg : g ∈ evalFace x) {y : Y}
    (h : ‖T ((1 / 2 : ℝ) • (f + g)) y‖ = 1) : ‖T f y‖ = 1 ∧ ‖T g y‖ = 1 := by
  have h₁ : ‖T f y‖ ≤ 1 :=
    (norm_apply_le (T f) y).trans ((T.norm_map f).trans_le hf.1)
  have h₂ : ‖T g y‖ ≤ 1 :=
    (norm_apply_le (T g) y).trans ((T.norm_map g).trans_le hg.1)
  rw [map_smul, map_add] at h
  change ‖(1 / 2 : ℝ) • (T f y + T g y)‖ = 1 at h
  rw [norm_smul, Real.norm_of_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 2)] at h
  have h₃ := norm_add_le (T f y) (T g y)
  constructor <;> linarith

/-- The image of a nonempty evaluation face has a common norming point. -/
theorem exists_norm_evalFace (T : C₀(X, ℝ) →ₗᵢ[ℝ] C₀(Y, E)) (hx : (evalFace x).Nonempty) :
    ∃ y : Y, ∀ f ∈ evalFace x, ‖T f y‖ = 1 := by
  let N : evalFace x → Set Y := fun f ↦ {y | ‖T f.val y‖ = 1}
  have : Nonempty (evalFace x) := hx.to_subtype
  have hd : Directed (· ⊇ ·) N := by
    intro f g
    refine ⟨⟨_, midpoint_mem_evalFace f.property g.property⟩, fun _ hy ↦ ?_, fun _ hy ↦ ?_⟩
    · exact (norm_eq_one_of_midpoint T f.property g.property hy).1
    exact (norm_eq_one_of_midpoint T f.property g.property hy).2
  have hn (f : evalFace x) : (N f).Nonempty :=
    nonempty_norm_level_one ((T.norm_map f.val).trans (norm_eq_one_of_mem_evalFace f.property))
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed N hd hn
    (fun f ↦ isCompact_norm_level (T f.val) zero_lt_one)
    (fun f ↦ isClosed_eq (map_continuous (T f.val)).norm continuous_const)
  exact ⟨y, fun f hf ↦ mem_iInter.mp hy ⟨f, hf⟩⟩

end TopologyByExample.BanachCK.C0
