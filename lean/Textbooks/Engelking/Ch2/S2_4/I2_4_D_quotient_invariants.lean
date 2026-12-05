import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_4.I1_4_10

open Set Topology

namespace Engelking

universe u

-- LOCAL DEF: the class of quotient mappings, as a `MapClass`, so that invariance can be stated
-- with `IsInvariantOf`.
/-- Engelking 2.4.D.quotient-invariants. The class of quotient mappings, viewed as a class of maps
between spaces in the universe `u`. -/
def quotientMappingClass : MapClass.{u} := fun _ _ _ _ f => IsQuotientMapping f

-- LOCAL DEF: the class of closed mappings, as a `MapClass`.
/-- Engelking 2.4.D.quotient-invariants. The class of closed mappings, viewed as a class of maps
between spaces in the universe `u`. -/
def closedMappingClass : MapClass.{u} := fun _ _ _ _ f => IsClosedMapping f

-- LOCAL DEF: the class of open mappings, as a `MapClass`.
/-- Engelking 2.4.D.quotient-invariants. The class of open mappings, viewed as a class of maps
between spaces in the universe `u`. -/
def openMappingClass : MapClass.{u} := fun _ _ _ _ f => IsOpenMapping f

/-- Engelking 2.4.D.quotient-invariants. A continuous closed mapping of a space onto another
space is a quotient mapping. -/
theorem isQuotientMapping_of_isClosedMapping {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsClosedMapping f) (hs : Function.Surjective f) :
    IsQuotientMapping f := by
  -- A continuous closed surjection is a quotient map (Mathlib), and that is the book's notion.
  exact isQuotientMapping_iff.2 ⟨hf.1, IsClosedMap.isQuotientMap hf.2 hf.1 hs⟩

/-- Engelking 2.4.D.quotient-invariants. A continuous open mapping of a space onto another space
is a quotient mapping. -/
theorem isQuotientMapping_of_isOpenMapping {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsOpenMapping f) (hs : Function.Surjective f) :
    IsQuotientMapping f := by
  -- Same argument for an open surjection.
  exact isQuotientMapping_iff.2 ⟨hf.1, IsOpenMap.isQuotientMap hf.2 hf.1 hs⟩

/-- Engelking 2.4.D.quotient-invariants. A property of spaces that is invariant under quotient
mappings is invariant under closed mappings onto spaces. -/
theorem isInvariantOf_closedMapping_of_isInvariantOf_quotientMapping {P : SpaceProperty.{u}}
    (hP : IsInvariantOf P quotientMappingClass) : IsInvariantOf P closedMappingClass := by
  intro X Y _ _ f hf hc hs hPX
  -- A closed mapping onto is quotient, so `P` is preserved by it.
  exact hP X Y f (isQuotientMapping_of_isClosedMapping hf hs) hc hs hPX

/-- Engelking 2.4.D.quotient-invariants. A property of spaces that is invariant under quotient
mappings is invariant under open mappings onto spaces. -/
theorem isInvariantOf_openMapping_of_isInvariantOf_quotientMapping {P : SpaceProperty.{u}}
    (hP : IsInvariantOf P quotientMappingClass) : IsInvariantOf P openMappingClass := by
  intro X Y _ _ f hf hc hs hPX
  -- An open mapping onto is quotient, so `P` is preserved by it.
  exact hP X Y f (isQuotientMapping_of_isOpenMapping hf hs) hc hs hPX

/-- Engelking 2.4.D.quotient-invariants. For a topological property, being invariant under
quotient mappings is equivalent to being preserved when one forms a quotient space by an
arbitrary equivalence relation. -/
theorem isInvariantOf_quotientMapping_iff_quotientSpace {P : SpaceProperty.{u}}
    (hP : IsTopologicalProperty P) :
    IsInvariantOf P quotientMappingClass ↔
      ∀ (X : Type u) [TopologicalSpace X] (E : Setoid X), P X → P (Quotient E) := by
  constructor
  · -- Forward: the natural mapping `X → X/E` is a quotient mapping, so `P` passes to `X/E`.
    intro hQ X _ E hPX
    have hq : IsQuotientMapping (Quotient.mk E) :=
      isQuotientMapping_iff.2 ⟨continuous_quotient_mk' (s := E), isQuotientMap_quotient_mk' (s := E)⟩
    exact hQ X (Quotient E) (Quotient.mk E) hq hq.1 Quotient.mk_surjective hPX
  · -- Backward: a quotient mapping is `f' ∘ q` with `f'` a homeomorphism `X/E → Y`, so `P` moves
    -- from `X/E` to `Y` by topological invariance.
    intro hQ X Y _ _ f hf _ _ hPX
    obtain ⟨_, E, f', hf', _⟩ := hf
    have hPQ : P (Quotient E) := hQ X E hPX
    exact hP (Quotient E) Y f' hf' hf'.1 hf'.2.1.2 hPQ

/-- Engelking 2.4.D.quotient-invariants. For a fixed cardinal `m`, the property of having density
at most `m` is invariant under quotient mappings. -/
theorem isInvariantOf_quotientMapping_density (m : Cardinal.{u}) :
    IsInvariantOf (fun (X : Type u) [TopologicalSpace X] => density X ≤ m) quotientMappingClass := by
  intro X Y _ _ f _ hc hs hPX
  -- A continuous surjection does not increase density (Theorem 1.4.10).
  exact (density_le_density_of_continuous_surjection f hc hs).trans hPX

end Engelking
