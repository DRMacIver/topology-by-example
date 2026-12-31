/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpecialTwo.General
public import Mathlib.Topology.Connected.PathConnected
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.LinearAlgebra.Eigenspace.Minpoly
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Paths in a complex general linear group

The complex line joining an invertible operator to the identity is
singular at only finitely many parameters. A path avoiding these
parameters connects the two operators while fixing their common fixed
vectors pointwise.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SpecialTwo

open Function

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℂ V] [FiniteDimensional ℂ V]

namespace General

/-- The affine line from the identity to an operator. -/
def line (g : General V) (z : ℂ) : V →ₗ[ℂ] V :=
  LinearMap.id + z • (g.val.toLinearMap - LinearMap.id)

omit [FiniteDimensional ℂ V] in
theorem line_apply (g : General V) (z : ℂ) (x : V) :
    line g z x = x + z • (g.val x - x) := rfl

omit [FiniteDimensional ℂ V] in
theorem line_zero (g : General V) : line g 0 = LinearMap.id := by
  rw [line, zero_smul, add_zero]

omit [FiniteDimensional ℂ V] in
theorem line_one (g : General V) : line g 1 = g.val.toLinearMap := by
  rw [line, one_smul, add_sub_cancel]

theorem line_finite (g : General V) : Set.Finite {z | ¬Injective (line g z)} := by
  let B : Module.End ℂ V := g.val.toLinearMap - LinearMap.id
  refine (B.finite_hasEigenvalue.image (fun z : ℂ ↦ -z⁻¹)).subset ?_
  intro z hz
  have hn : z ≠ 0 := by
    intro h
    exact hz (by rw [h, line_zero]; exact injective_id)
  have he : ∃ x, line g z x = 0 ∧ x ≠ 0 := by
    by_contra! ht
    exact hz ((injective_iff_map_eq_zero _).mpr ht)
  obtain ⟨x, hx, h⟩ := he
  change x + z • B x = 0 at hx
  have hh : B x = -z⁻¹ • x := by
    calc
      B x = z⁻¹ • z • B x := (inv_smul_smul₀ hn _).symm
      _ = -z⁻¹ • x := by rw [eq_neg_of_add_eq_zero_right hx, smul_neg, neg_smul]
  exact ⟨-z⁻¹, Module.End.hasEigenvalue_of_hasEigenvector
    ⟨Module.End.mem_eigenspace_iff.mpr hh, h⟩, by simp⟩

theorem path (g : General V) :
    ∃ γ : Path (1 : General V) g, ∀ x, g.val x = x → ∀ t, (γ t).val x = x := by
  let bad := {z | ¬Injective (line g z)}
  have hp : IsPathConnected badᶜ :=
    (line_finite g).countable.isPathConnected_compl_of_one_lt_rank (by
      rw [Complex.rank_real_complex]; norm_num)
  have h₀ : (0 : ℂ) ∈ badᶜ := fun h ↦ h (by rw [line_zero]; exact injective_id)
  have h₁ : (1 : ℂ) ∈ badᶜ := fun h ↦ h (by rw [line_one]; exact injective g)
  obtain ⟨w, hw⟩ := hp.joinedIn 0 h₀ 1 h₁
  let f := fun t ↦ ofLinear (line g (w t)) (not_not.mp (hw t))
  have hf (t x) : (f t).val x = x + w t • (g.val x - x) := rfl
  have hc : Continuous f := by
    refine continuous_iff.mpr fun x ↦ ?_
    simp only [hf]
    exact continuous_const.add (w.continuous.smul continuous_const)
  have he : f 0 = 1 := ext fun x ↦ by rw [hf, w.source, zero_smul, add_zero, one_apply]
  have he' : f 1 = g := ext fun x ↦ by rw [hf, w.target, one_smul, add_sub_cancel]
  refine ⟨⟨⟨f, hc⟩, he, he'⟩, ?_⟩
  intro x hx t
  change (f t).val x = x
  rw [hf, hx, sub_self, smul_zero, add_zero]

theorem pathConnected : PathConnectedSpace (General V) where
  nonempty := ⟨1⟩
  joined g h := Joined.trans (Joined.symm ⟨(path g).choose⟩) ⟨(path h).choose⟩

end General

end TopologyByExample.SpecialTwo
