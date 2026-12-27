/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Oscillation.Frames

/-!
# The left completion of the linear isometry group

For strong convergence the left uniformity is that induced by the product
uniformity on the space of all maps. Indeed, the displacement of `x` under
`g⁻¹ * h` is the distance between `g x` and `h x`. On a Banach space the
space of linear isometric embeddings is complete for this uniformity, being
closed in the product. We work directly with the closure of the group.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Oscillation

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Linear isometric embeddings approximable on finite sets by surjective
linear isometries. -/
def InLeftCompletion (T : E →ₗᵢ[ℝ] E) : Prop :=
  ∀ F : Finset E, ∀ δ : ℝ, 0 < δ →
    ∃ g : E ≃ₗᵢ[ℝ] E, ∀ x ∈ F, dist (g x) (T x) < δ

theorem inLeftCompletion_equiv (g : E ≃ₗᵢ[ℝ] E) : InLeftCompletion g.toLinearIsometry :=
  fun _ _ h ↦ ⟨g, fun _ _ ↦ (dist_self _).trans_lt h⟩

theorem InLeftCompletion.comp {T U : E →ₗᵢ[ℝ] E}
    (hT : InLeftCompletion T) (hU : InLeftCompletion U) : InLeftCompletion (T.comp U) := by
  classical
  intro F δ hδ
  obtain ⟨g, hg⟩ := hT (F.image U) _ (half_pos hδ)
  obtain ⟨h, hh⟩ := hU F _ (half_pos hδ)
  refine ⟨g * h, fun x hx ↦ (dist_triangle (g (h x)) (g (U x)) (T (U x))).trans_lt ?_⟩
  rw [g.isometry.dist_eq]
  exact (add_lt_add (hh x hx) (hg _ (Finset.mem_image_of_mem _ hx))).trans_eq (add_halves _)

/-- In a real inner product space, any linear isometric embedding belongs
to the strong closure, with exact agreement on every given finite set. -/
theorem inLeftCompletion_hilbert {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (T : H →ₗᵢ[ℝ] H) : InLeftCompletion T := by
  intro F δ hδ
  obtain ⟨g, hg⟩ := match_gram id T F fun i _ j _ ↦ (T.inner_map_map i j).symm
  exact ⟨g, fun x hx ↦ by rw [show g x = T x from hg x hx, dist_self]; exact hδ⟩

/-- A nonempty right ideal of the strong left completion. -/
def RightIdeal (J : Set (E →ₗᵢ[ℝ] E)) : Prop :=
  J.Nonempty ∧ (∀ T ∈ J, InLeftCompletion T) ∧
    ∀ T ∈ J, ∀ U, InLeftCompletion U → T.comp U ∈ J

/-- Right multiples of a single operator. -/
def multiples (T : E →ₗᵢ[ℝ] E) : Set (E →ₗᵢ[ℝ] E) :=
  T.comp '' {U | InLeftCompletion U}

theorem InLeftCompletion.rightIdeal {T : E →ₗᵢ[ℝ] E} (hT : InLeftCompletion T) :
    RightIdeal (multiples T) := by
  refine ⟨⟨_, _, inLeftCompletion_equiv 1, rfl⟩, ?_, ?_⟩
  · rintro _ ⟨U, hU, rfl⟩
    exact hT.comp hU
  · rintro _ ⟨U, hU, rfl⟩ V hV
    exact ⟨_, InLeftCompletion.comp hU hV, rfl⟩

theorem RightIdeal.contains_multiples {J : Set (E →ₗᵢ[ℝ] E)} (hJ : RightIdeal J) :
    ∃ T, InLeftCompletion T ∧ multiples T ⊆ J := by
  obtain ⟨T, hT⟩ := hJ.1
  refine ⟨T, hJ.2.1 _ hT, ?_⟩
  rintro _ ⟨U, hU, rfl⟩
  exact hJ.2.2 _ hT _ hU

end TopologyByExample.Banach.Oscillation
