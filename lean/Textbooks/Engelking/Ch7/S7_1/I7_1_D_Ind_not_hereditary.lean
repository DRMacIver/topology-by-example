import Engelking.Glossary.Ch7
import Engelking.Ch2.S2_1.I2_1_6
import Engelking.Ch2.S2_3.I2_3_36
open Set Topology
namespace Engelking

universe u

/-- Auxiliary: normality is preserved by homeomorphisms. -/
private theorem isNormalSpace_of_homeomorph {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y) (h : IsNormalSpace X) : IsNormalSpace Y := by
  obtain ⟨h1, h2⟩ := isNormalSpace_iff.1 h
  have := h1
  have := h2
  exact isNormalSpace_iff.2 ⟨e.t1Space, e.normalSpace⟩

/-- Engelking 7.1.D.Ind-not-hereditary. Normality is not a hereditary property, so there is a
normal space with a subspace that is not normal. Hence `Ind` can be defined for a space while it
is undefined for a subspace. -/
theorem exists_isNormalSpace_not_isNormalSpace_subtype :
    ∃ (X : Type u) (_ : TopologicalSpace X) (M : Set X),
      IsNormalSpace X ∧ ¬ IsNormalSpace ↥M := by
  -- The example `Z` of 2.3.36 lives in a `Type 0`; we move it to `Type u` via `ULift`.
  have hA : IsNormalSpace (AlexOfDiscrete ℕ × AlexOfDiscrete ℝ) := isNormalSpace_prod_alexOfDiscrete
  have hA4 : T4Space (AlexOfDiscrete ℕ × AlexOfDiscrete ℝ) := isNormalSpace_iff_t4Space.1 hA
  -- Transport the subspace `Z` along the homeomorphism `ULift.up`.
  let e : ↥exampleZ ≃ₜ ↥(Homeomorph.ulift.symm '' exampleZ) := Homeomorph.ulift.symm.image exampleZ
  refine ⟨ULift.{u} (AlexOfDiscrete ℕ × AlexOfDiscrete ℝ), inferInstance,
    Homeomorph.ulift.symm '' exampleZ, ?_, ?_⟩
  · exact isNormalSpace_iff_t4Space.2 inferInstance
  · intro h
    exact not_isNormalSpace_exampleZ (isNormalSpace_of_homeomorph e.symm h)

/-- Engelking 7.1.D.Ind-not-hereditary. If a normal space `X` is given, every closed subspace is
normal, so `Ind` is defined for every closed subspace of a space where `Ind` is defined. -/
theorem isNormalSpace_subtype_of_isClosed {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (M : Set X) (hM : IsClosed M) :
    IsNormalSpace ↥M :=
  isNormalSpace_of_isClosed_subspace hX hM

end Engelking
