/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.Perturbation
import Mathlib.Tactic.Linarith

/-!
# Moving a graph by a controlled homeomorphism

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Function
open scoped NNReal

namespace TopologyByExample.Banach.Shrinking

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- Two sufficiently close graphs differ by a small homeomorphism that
preserves the parameter. Closeness need only be measured in the range. -/
theorem exists_graph_motion (P : Type*) [TopologicalSpace P] {U : Set (E × E)}
    (ho : IsOpen U) (hd : ∀ x, (x, x) ∈ U) :
    ∃ V : Set (E × E), IsOpen V ∧ (∀ x, (x, x) ∈ V) ∧
      ∀ a b : P → E, Continuous a → Continuous b → (∀ p, (a p, b p) ∈ V) →
        ∃ e : E × P ≃ₜ E × P, (∀ p, e (a p, p) = (b p, p)) ∧
          ∀ u, (u.1, (e u).1) ∈ U := by
  obtain ⟨r, hr, hp, hl, hc⟩ := Frechet.exists_tolerance ho hd
  refine ⟨{p | dist p.2 p.1 < r p.1},
    isOpen_lt (continuous_snd.dist continuous_fst) (hr.comp continuous_fst),
    fun x ↦ by simpa using hp x, ?_⟩
  intro a b ha hb hv
  let d (p : P) := (r (a p))⁻¹ • (b p - a p)
  have hdc : Continuous d :=
    ((hr.comp ha).inv₀ (fun p ↦ (hp (a p)).ne')).smul (hb.sub ha)
  have hl₁ (p : P) : ‖d p‖ < 1 := by
    unfold d
    rw [norm_smul, Real.norm_eq_abs,
      abs_of_pos (inv_pos.mpr (hp _)), inv_mul_lt_iff₀ (hp _), mul_one, ← dist_eq_norm]
    exact hv p
  let f (p : P) (x : E) := r x • d p
  have hfc : Continuous fun u : E × P ↦ f u.2 u.1 :=
    (hr.comp continuous_fst).smul (hdc.comp continuous_snd)
  have hfl (p) : LipschitzWith (1 / 2 : ℝ≥0) (f p) := by
    refine LipschitzWith.of_dist_le_mul fun x y ↦ ?_
    unfold f
    rw [dist_eq_norm, ← sub_smul, norm_smul, Real.norm_eq_abs]
    refine (mul_le_of_le_one_right (abs_nonneg _) (hl₁ p).le).trans ?_
    push_cast
    apply abs_le.mpr
    constructor <;> linarith [hl x y, hl y x, dist_comm x y]
  obtain ⟨e, he⟩ := exists_perturbation (by norm_num) hfc hfl
  refine ⟨e, fun p ↦ ?_, ?_⟩
  · rw [he]
    simp only [f, d, smul_inv_smul₀ (hp (a p)).ne', add_sub_cancel]
  rintro ⟨x, p⟩
  rw [he]
  have hx : dist x (x + f p x) < r x := by
    rw [dist_comm, dist_eq_norm, add_sub_cancel_left]
    unfold f
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos (hp _)]
    exact mul_lt_of_lt_one_right (hp _) (hl₁ p)
  exact hc x x _ (by rw [dist_self]; linarith [hp x]) (by dsimp; linarith [hp x])

end TopologyByExample.Banach.Shrinking
