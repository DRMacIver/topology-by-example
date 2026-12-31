/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.TracePair
public import Mathlib.Analysis.InnerProductSpace.Projection.FiniteDimensional

/-!
# Orthogonal projection and the trace pairing

Taking the adjoint of the operator of commutation with a matrix amounts
to taking the adjoint of that matrix. Stable subspaces for a collection
closed under adjoints have stable orthogonal complements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

namespace TopologyByExample.MaltsevCompact.Lie

attribute [local instance 100] LieRing.ofAssociativeRing

variable {ι : Type} [Fintype ι] [DecidableEq ι] {S : Closed ι}

attribute [local instance] tracePair

open scoped InnerProductSpace

theorem inner_bracket (X Y Z : Mat ι) :
    inner ℂ (⁅X, Y⁆ : Mat ι) Z = inner ℂ Y (⁅Xᴴ, Z⁆ : Mat ι) := by
  change ((⁅X, Y⁆ : Mat ι)ᴴ * Z).trace = (Yᴴ * (⁅Xᴴ, Z⁆ : Mat ι)).trace
  rw [adj_bracket, Ring.lie_def, Ring.lie_def, sub_mul, mul_sub, trace_sub, trace_sub,
    mul_assoc, mul_assoc Xᴴ, trace_mul_comm Xᴴ, mul_assoc]

variable {I W : Submodule ℂ (Mat ι)} {X : Mat ι}

theorem bracket_orthogonal (h : ∀ ⦃Y⦄, Y ∈ W → ⁅Xᴴ, Y⁆ ∈ W)
    {Z : Mat ι} (hz : Z ∈ Wᗮ) : ⁅X, Z⁆ ∈ Wᗮ := by
  intro Y hy
  simpa only [inner_bracket, conjTranspose_conjTranspose] using hz _ (h hy)

theorem project_bracket (h : ∀ ⦃Y⦄, Y ∈ W → ⁅X, Y⁆ ∈ W)
    (h' : ∀ ⦃Y⦄, Y ∈ W → ⁅Xᴴ, Y⁆ ∈ W) (Z : Mat ι) :
    W.starProjection ⁅X, Z⁆ = ⁅X, W.starProjection Z⁆ := by
  apply Submodule.eq_starProjection_of_mem_orthogonal (h (W.starProjection_apply_mem Z))
  rw [← lie_sub]
  exact bracket_orthogonal h' (Submodule.sub_starProjection_mem_orthogonal Z)

/-- Addition identifies a space with the direct sum of a subspace
and its orthogonal complement within the given space. -/
def addPerp (h : W ≤ I) : (W × ↥(I ⊓ Wᗮ)) ≃ₗ[ℂ] I := by
  let f : (W × ↥(I ⊓ Wᗮ)) →ₗ[ℂ] I :=
    (Submodule.inclusion h).coprod (Submodule.inclusion inf_le_left)
  refine LinearEquiv.ofBijective f ⟨?_, ?_⟩
  · apply (injective_iff_map_eq_zero f).mpr
    rintro ⟨x, y⟩ e
    have he : x.val + y.val = 0 := congrArg Subtype.val e
    have hx : x.val = 0 := by
      apply (@inner_self_eq_zero ℂ _ _ _ _ _).mp
      nth_rw 2 [eq_neg_of_add_eq_zero_left he]
      rw [inner_neg_right, y.property.2 _ x.property, neg_zero]
    rw [hx, zero_add] at he
    exact Prod.ext (Subtype.ext hx) (Subtype.ext he)
  · intro z
    let x := W.starProjection z.val
    have hx : x ∈ W := W.starProjection_apply_mem _
    refine ⟨(⟨x, hx⟩, ⟨z.val - x, I.sub_mem z.property (h hx),
      Submodule.sub_starProjection_mem_orthogonal _⟩), Subtype.ext ?_⟩
    exact add_sub_cancel _ _

theorem addPerp_apply (h : W ≤ I) (x : W) (y : ↥(I ⊓ Wᗮ)) :
    (addPerp h (x, y)).val = x.val + y.val := rfl

theorem finrank_perp_lt (h : W ≤ I) (hW : W ≠ ⊥) :
    Module.finrank ℂ ↥(I ⊓ Wᗮ) < Module.finrank ℂ I := by
  have he := (addPerp h).finrank_eq
  rw [Module.finrank_prod] at he
  have hp : Module.finrank ℂ W ≠ 0 := mt Submodule.finrank_eq_zero.mp hW
  omega

end TopologyByExample.MaltsevCompact.Lie
