/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LpEmbedding
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.Topology.ContinuousMap.Algebra

/-!
# The dual space `L_p(X)` as a dense subspace of a power of the line

The space `L_p(X)` is embedded as a dense subspace in a power of the real line, by evaluation at
the members of a basis of the vector space `C(X)`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.LpEmbedding

open TkachukCpOpenProblems

variable {X : Type} [TopologicalSpace X]

section Basis

open Module

private noncomputable def toLin (ℓ : LpSpace X) : C(X, ℝ) →ₗ[ℝ] ℝ where
  toFun f := ℓ.val.val ⟨f, f.continuous⟩
  map_add' f g := ℓ.property.1 ⟨f, f.continuous⟩ ⟨g, g.continuous⟩
  map_smul' a f := ℓ.property.2 a ⟨f, f.continuous⟩

/-- The dual space `L_p(X)` is a dense subspace of a power of the real line whose coordinates are
evaluations at functions. -/
theorem exists_isDenseInducing : ∃ (H : Type) (b : H → CpSpace X),
    IsDenseInducing fun (ℓ : LpSpace X) h ↦ ℓ.val.val (b h) := by
  classical
  let B := Basis.ofVectorSpace ℝ C(X, ℝ)
  refine ⟨_, fun h ↦ ⟨B h, (B h).continuous⟩, ?_, ?_⟩
  · let r : (_ → ℝ) → CpSpace X → ℝ := fun v f ↦
      (B.repr ⟨f.val, f.property⟩).sum fun h a ↦ a * v h
    refine .of_comp (g := r) ?_ ?_ ?_
    · exact continuous_pi fun h ↦ (continuous_apply _).comp inducing_val.continuous
    · exact continuous_pi fun f ↦ continuous_finsetSum _ fun h _ ↦
        continuous_const.mul (continuous_apply h)
    · have : (r ∘ fun (ℓ : LpSpace X) h ↦ ℓ.val.val ⟨B h, (B h).continuous⟩) =
          fun ℓ ↦ ℓ.val.val := by
        funext ℓ f
        have h1 := congrArg (toLin ℓ) (B.linearCombination_repr ⟨f.val, f.property⟩)
        rw [Finsupp.linearCombination_apply, Finsupp.sum, map_sum] at h1
        simp only [map_smul, smul_eq_mul] at h1
        exact h1
      rw [this]
      exact inducing_val
  · intro v
    refine mem_closure_iff.2 fun O hO hv ↦ ?_
    obtain ⟨F, u, hu, hF⟩ := isOpen_pi_iff.1 hO v hv
    let e (x : X) : F → ℝ := fun h ↦ B h.val x
    have hspan : Submodule.span ℝ (range e) = ⊤ := by
      by_contra hne
      obtain ⟨φ, hφ, hle⟩ := Submodule.exists_le_ker_of_lt_top _ (lt_top_iff_ne_top.2 hne)
      have h1 (x : X) : ∑ h : F, φ (Pi.single h 1) * B h.val x = 0 := by
        have h2 : φ (e x) = 0 := hle (Submodule.subset_span (mem_range_self x))
        rw [← h2]
        conv_rhs => rw [pi_eq_sum_univ' (e x), map_sum]
        refine Finset.sum_congr rfl fun h _ ↦ ?_
        rw [map_smul, smul_eq_mul, mul_comm]
      have h2 := (B.linearIndependent.comp (Subtype.val : F → _) Subtype.val_injective)
      have h3 := Fintype.linearIndependent_iff.1 h2 (fun h ↦ φ (Pi.single h 1)) (by
        ext x
        simpa only [ContinuousMap.coe_sum, Finset.sum_apply, ContinuousMap.coe_smul,
          Pi.smul_apply, smul_eq_mul, Function.comp_apply, ContinuousMap.coe_zero,
          Pi.zero_apply] using h1 x)
      refine hφ (LinearMap.pi_ext' fun h ↦ LinearMap.ext_ring ?_)
      exact h3 h
    have h1 : (fun h : F ↦ v h.val) ∈ Submodule.span ℝ (range e) := hspan ▸ Submodule.mem_top
    obtain ⟨c, hc⟩ := Finsupp.mem_span_range_iff_exists_finsupp.1 h1
    refine ⟨_, hF ?_, comb (fun x : c.support ↦ c x) fun x ↦ x, rfl⟩
    intro h hh
    have h2 : ∑ x : c.support, c x * B h x = v h := by
      have := congrFun hc ⟨h, hh⟩
      rw [← this, Finsupp.sum, Finset.sum_apply]
      exact Finset.sum_coe_sort c.support fun x ↦ c x * B h x
    change ∑ x : c.support, c x * B h x ∈ u h
    rw [h2]
    exact (hu h hh).2

end Basis

end TopologyByExample.OpenProblems.Resolved.LpEmbedding

end
