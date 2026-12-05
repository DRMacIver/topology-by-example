import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.inclusions. Every `T₁`-space is a `T₀`-space. -/
theorem t0Space_of_t1Space (X : Type u) [TopologicalSpace X] [T1Space X] :
    T0Space X := by
  -- `T₁` already gives `T₀`: a `T₁` point is separated from each other point by an open set,
  -- which is the `T₀` condition.
  exact inferInstance

/-- Engelking 1.5.D.inclusions. Every `T₂`-space (Hausdorff space) is a `T₁`-space. -/
theorem t1Space_of_t2Space (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X := by
  -- Distinct points are separated by disjoint open sets, in particular by an open set missing
  -- one of them.
  exact inferInstance

/-- Engelking 1.5.D.inclusions. Every regular space (`T₃` in the book's sense, which includes
`T₁`) is a Hausdorff space. -/
theorem t2Space_of_isRegularSpace (X : Type u) [TopologicalSpace X]
    (h : IsRegularSpace X) :
    T2Space X := by
  -- Unfold the book's `T₃` into `T₁` plus regularity, and use that a regular `T₀` space is `T₂`.
  have h3 : T3Space X := isRegularSpace_iff_t3Space.1 h
  exact inferInstance

/-- Engelking 1.5.D.inclusions. Every normal space (`T₄` in the book's sense, which includes
`T₁`) is a regular space (`T₃` in the book's sense). -/
theorem isRegularSpace_of_isNormalSpace (X : Type u) [TopologicalSpace X]
    (h : IsNormalSpace X) :
    IsRegularSpace X := by
  -- Normality plus `T₁` gives `T₄`, and `T₄` in Mathlib includes regularity (`T₃`) once `T₁`
  -- is available, so we pass through the glossary bridge to `IsRegularSpace`.
  have h4 : T4Space X := isNormalSpace_iff_t4Space.1 h
  exact isRegularSpace_iff_t3Space.2 inferInstance

end Engelking
