import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.4.D.j-k-notation. In the adjunction space, the map `j` from `X` (the composition of
the inclusion of `X` into the sum with the natural quotient mapping) is continuous. -/
theorem continuous_adjunctionJ {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] (M : Set X) (f : M → Y) :
    Continuous (adjunctionJ M f) :=
  continuous_quotient_mk'.comp continuous_inl

/-- Engelking 2.4.D.j-k-notation. In the adjunction space, the map `k` from `Y` (the composition of
the inclusion of `Y` into the sum with the natural quotient mapping) is continuous. -/
theorem continuous_adjunctionK {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] (M : Set X) (f : M → Y) :
    Continuous (adjunctionK M f) :=
  continuous_quotient_mk'.comp continuous_inr

/-- Engelking 2.4.D.j-k-notation. A set in the adjunction space is open exactly when its preimages
under the maps `j` and `k` are open in `X` and `Y` respectively. -/
theorem isOpen_iff_preimage_adjunctionJ_K {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] (M : Set X) (f : M → Y) (C : Set (adjunctionSpace M f)) :
    IsOpen C ↔ IsOpen (adjunctionJ M f ⁻¹' C) ∧ IsOpen (adjunctionK M f ⁻¹' C) :=
  isOpen_adjunction_iff

/-- Engelking 2.4.D.j-k-notation. A set in the adjunction space is closed exactly when its preimages
under the maps `j` and `k` are closed in `X` and `Y` respectively. -/
theorem isClosed_iff_preimage_adjunctionJ_K {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] (M : Set X) (f : M → Y) (C : Set (adjunctionSpace M f)) :
    IsClosed C ↔ IsClosed (adjunctionJ M f ⁻¹' C) ∧ IsClosed (adjunctionK M f ⁻¹' C) :=
  isClosed_adjunction_iff

end Engelking
