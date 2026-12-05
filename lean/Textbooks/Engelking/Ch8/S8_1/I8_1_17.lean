import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.17. In a group, the identity is unique: any element that acts as a two-sided
identity for every element equals the identity `1`. -/
theorem identity_eq_one_of_forall_mul_eq {G : Type u} [Group G] (e : G)
    (he : ∀ x : G, x * e = x ∧ e * x = x) :
    e = 1 := by
  -- Apply the hypothesis to `x = 1`: the left-hand identity `1 * e = 1` reads `e = 1`.
  have h := (he 1).1
  simpa using h

/-- Engelking 8.1.17. In a group, every element has exactly one inverse element: for each `x`
there is a unique `y` with `x * y = 1`. -/
theorem existsUnique_mul_eq_one {G : Type u} [Group G] (x : G) :
    ∃! y : G, x * y = 1 := by
  -- The candidate is `x⁻¹`; any `y` with `x * y = 1` must equal `x⁻¹`.
  refine ⟨x⁻¹, mul_inv_cancel x, fun y hy => ?_⟩
  exact (inv_eq_of_mul_eq_one_right hy).symm

end Engelking
