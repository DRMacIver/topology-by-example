import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_1.I2_1_6
import Engelking.Ch2.S2_3.I2_3_11
open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.5.2. The limit of an inverse system of `T₀`-spaces is a `T₀`-space. -/
theorem limit_t0Space {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (h : ∀ σ, T0Space (X σ)) :
    T0Space S.Limit := by
  -- The limit is a subspace of the product, and products and subspaces keep `T₀`.
  have : ∀ σ, T0Space (X σ) := h
  infer_instance

/-- Engelking 2.5.2. The limit of an inverse system of `T₁`-spaces is a `T₁`-space. -/
theorem limit_t1Space {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (h : ∀ σ, T1Space (X σ)) :
    T1Space S.Limit := by
  -- Same argument as for `T₀`: product, then subspace.
  have : ∀ σ, T1Space (X σ) := h
  infer_instance

/-- Engelking 2.5.2. The limit of an inverse system of Hausdorff (`T₂`) spaces is a Hausdorff space. -/
theorem limit_t2Space {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (h : ∀ σ, T2Space (X σ)) :
    T2Space S.Limit := by
  have : ∀ σ, T2Space (X σ) := h
  infer_instance

/-- Engelking 2.5.2. The limit of an inverse system of regular (`T₃`) spaces is a regular space. -/
theorem limit_isRegularSpace {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (h : ∀ σ, IsRegularSpace (X σ)) :
    IsRegularSpace S.Limit := by
  -- Split "regular" into `T₁` plus Mathlib's `RegularSpace` (glossary bridge), then use the
  -- product and subspace instances for each.
  have h' : ∀ σ, T1Space (X σ) ∧ RegularSpace (X σ) := fun σ => Engelking.isRegularSpace_iff.1 (h σ)
  have : ∀ σ, T1Space (X σ) := fun σ => (h' σ).1
  have : ∀ σ, RegularSpace (X σ) := fun σ => (h' σ).2
  exact Engelking.isRegularSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 2.5.2. The limit of an inverse system of Tychonoff (`T₃½`) spaces is a Tychonoff space. -/
theorem limit_isTychonoff {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (h : ∀ σ, IsTychonoff (X σ)) :
    IsTychonoff S.Limit := by
  -- Split "Tychonoff" into `T₁` plus Mathlib's `CompletelyRegularSpace` (glossary bridge).
  have h' : ∀ σ, T1Space (X σ) ∧ CompletelyRegularSpace (X σ) :=
    fun σ => Engelking.isTychonoff_iff.1 (h σ)
  have : ∀ σ, T1Space (X σ) := fun σ => (h' σ).1
  have : ∀ σ, CompletelyRegularSpace (X σ) := fun σ => (h' σ).2
  exact Engelking.isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩

end Engelking
