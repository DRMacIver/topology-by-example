import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 2.1.2. Let `M` be a subspace of `X` and `L ⊆ M`. The subspace topology that `L`
inherits from `M` and the one it inherits from `X` coincide: the identity map of `L` is a
homeomorphism between the two. Here the subspace `L` of `M` is the preimage of `L` under the
inclusion of `M` in `X`. -/
theorem subspace_of_subspace_homeomorph {M L : Set X} (hLM : L ⊆ M) :
    ∃ h : Homeomorph (↥(Subtype.val ⁻¹' L : Set ↥M)) (↥L),
      ∀ x, ((h x : L) : X) = ((x.1 : M) : X) := by
  -- The two topologies agree because both are induced by the same inclusion into `X`:
  -- the identity on the underlying points is continuous both ways, with the inverse
  -- read off from the membership `L ⊆ M`.
  refine ⟨{ toFun := fun x => ⟨x.1.1, x.2⟩
            invFun := fun y => ⟨⟨y.1, hLM y.2⟩, y.2⟩
            left_inv := fun x => rfl
            right_inv := fun y => rfl
            continuous_toFun :=
              (continuous_subtype_val.comp continuous_subtype_val).subtype_mk _
            continuous_invFun :=
              (continuous_subtype_val.subtype_mk _).subtype_mk _ }, fun x => rfl⟩
