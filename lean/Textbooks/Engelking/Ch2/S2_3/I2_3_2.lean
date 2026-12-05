import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_1

open Set Topology

namespace Engelking

universe u

/-- The natural bijection between the product of the subspaces `A s` and the set `∏ A s`
inside the Cartesian product. It is the identity on coordinates. -/
private def piSubtypeEquiv {S : Type u} {X : S → Type u} (A : ∀ s, Set (X s)) :
    (∀ s, ↥(A s)) ≃ ↥(Set.pi univ A) where
  toFun x := ⟨fun s => (x s : X s), fun s _ => (x s).2⟩
  invFun y := fun s => ⟨y.1 s, y.2 s (Set.mem_univ s)⟩
  left_inv := fun _ => rfl
  right_inv := fun _ => Subtype.ext rfl

/-- Engelking 2.3.2. For a family of subspaces `A s ⊆ X s`, the Cartesian product of the subspaces
`A s` (with the product topology) and the subspace `∏ A s` of the Cartesian product `∏ X s`
(with the subspace topology) carry the same topology on the common underlying set. The statement
asserts a homeomorphism between the two spaces that sends each point to itself, which is the same
as equality of the two topologies on that set. -/
theorem product_of_subspaces_homeomorph_subspace_of_product {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (A : ∀ s, Set (X s)) :
    ∃ e : (∀ s, ↥(A s)) ≃ₜ ↥(Set.pi univ A),
      ∀ x : ∀ s, ↥(A s), (e x : ∀ s, X s) = fun s => (x s : X s) := by
  -- The underlying bijection is continuous, and the map to the ambient product is an
  -- inducing map (a product of subspace inclusions), so the bijection is inducing as well.
  have hcont : Continuous (piSubtypeEquiv A) :=
    Continuous.subtype_mk
      (continuous_pi fun s => continuous_subtype_val.comp (continuous_apply s)) _
  have hind : IsInducing (piSubtypeEquiv A) := by
    refine IsInducing.of_comp hcont continuous_subtype_val ?_
    exact IsInducing.piMap fun s => IsInducing.subtypeVal
  exact ⟨(piSubtypeEquiv A).toHomeomorphOfIsInducing hind, fun x => rfl⟩

end Engelking
