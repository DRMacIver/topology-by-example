import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking
open scoped Pointwise

universe u

/-- Engelking 8.1.D.open-products. In a topological group, the inverse of an open set is open. -/
theorem isOpen_inv_of_isOpen {G : Type u} [Group G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) (A : Set G) (hA : IsOpen A) :
    IsOpen A⁻¹ := by
  -- Inversion is a homeomorphism of `G`, so it maps open sets to open sets.
  have : _root_.IsTopologicalGroup G := hG.2
  exact hA.inv

/-- Engelking 8.1.D.open-products. In a topological group, the product `A * B` is open
if at least one of `A` and `B` is open. -/
theorem isOpen_mul_of_isOpen_left_or_right {G : Type u} [Group G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) (A B : Set G) (hAB : IsOpen A ∨ IsOpen B) :
    IsOpen (A * B) := by
  -- Multiplying an open set on either side by an arbitrary set gives an open set,
  -- since each translate `a • B` (resp. `A • b`) is open.
  have : _root_.IsTopologicalGroup G := hG.2
  rcases hAB with h | h
  · exact h.mul_right
  · exact h.mul_left

/-- Engelking 8.1.D.open-products. In a topological group, the left translate `x • H` of an open
set `H` by any element `x` is open. -/
theorem isOpen_smul_set_of_isOpen {G : Type u} [Group G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) (H : Set G) (hH : IsOpen H) (x : G) :
    IsOpen (x • H) := by
  -- Left translation by `x` is a homeomorphism of `G`.
  have : _root_.IsTopologicalGroup G := hG.2
  exact hH.smul x

/-- Engelking 8.1.D.open-products. In a topological group, the right translate `H * {x}` of an open
set `H` by any element `x` is open. -/
theorem isOpen_mul_singleton_of_isOpen {G : Type u} [Group G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) (H : Set G) (hH : IsOpen H) (x : G) :
    IsOpen (H * {x}) := by
  -- Right translation by `x` is a homeomorphism of `G`.
  have : _root_.IsTopologicalGroup G := hG.2
  exact hH.mul_right

end Engelking
