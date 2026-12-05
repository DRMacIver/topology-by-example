module

public import Mathlib
public import Engelking.Glossary.S1_4

@[expose] public section

/-!
# Glossary for Engelking, Section 3.7 (Perfect mappings)

Conventions:
* A *perfect mapping* `f : X → Y` is a continuous mapping, with `X` Hausdorff (Mathlib `T2Space`),
  which is closed (`IsClosedMapping`, 1.4.D) and has compact fibres `f ⁻¹' {y}` (Mathlib `IsCompact`).
* An *almost perfect* mapping drops the Hausdorff clause and asks only for quasi-compact fibres.
  Mathlib's `IsProperMap` (a continuous, closed map with compact fibres) is the same notion, which is
  recorded as a bridge lemma.
* Invariance of properties under a class of mappings uses the general notions `SpaceProperty`,
  `MapClass`, `IsInvariantOf`, `IsInverseInvariantOf` from `S1_4` (1.4.D.invariant-of-class).
* Item ids refer to `items/3.7.json`.
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u

section PerfectMapping

variable {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Engelking 3.7.D.perfect-mapping: a continuous mapping `f : X → Y` is *perfect* if `X` is a
Hausdorff space, `f` is a closed mapping, and all fibres `f⁻¹(y)` are compact subsets of `X`. -/
def IsPerfectMapping (f : X → Y) : Prop :=
  T2Space X ∧ IsClosedMapping f ∧ ∀ y : Y, IsCompact (f ⁻¹' {y})

/-- Engelking 3.7.D.almost-perfect: a continuous mapping `f : X → Y` is *almost perfect* if `f` is a
closed mapping and all fibres `f⁻¹(y)` are quasi-compact subsets of `X`. -/
def IsAlmostPerfectMapping (f : X → Y) : Prop :=
  IsClosedMapping f ∧ ∀ y : Y, IsCompact (f ⁻¹' {y})

/-- Engelking 3.7.D.almost-perfect (bridge): almost perfect mappings are exactly Mathlib's proper
maps. -/
theorem isAlmostPerfectMapping_iff_isProperMap {f : X → Y} :
    IsAlmostPerfectMapping f ↔ IsProperMap f := by
  unfold IsAlmostPerfectMapping
  rw [isProperMap_iff_isClosedMap_and_compact_fibers, isClosedMapping_iff]
  exact ⟨fun ⟨⟨c, cm⟩, h⟩ => ⟨c, cm, h⟩, fun ⟨c, cm, h⟩ => ⟨⟨c, cm⟩, h⟩⟩

/-- Engelking 3.7.D.perfect-mapping (bridge): a perfect mapping is a Hausdorff domain together with
an almost perfect mapping. -/
theorem isPerfectMapping_iff {f : X → Y} :
    IsPerfectMapping f ↔ T2Space X ∧ IsAlmostPerfectMapping f :=
  ⟨fun ⟨h, a, b⟩ => ⟨h, a, b⟩, fun ⟨h, a, b⟩ => ⟨h, a, b⟩⟩

/-- Engelking 3.7.D.perfect-mapping (bridge): perfect mappings are exactly the proper maps defined
on Hausdorff spaces (Mathlib's `IsProperMap`). -/
theorem isPerfectMapping_iff_isProperMap {f : X → Y} :
    IsPerfectMapping f ↔ T2Space X ∧ IsProperMap f := by
  rw [isPerfectMapping_iff, isAlmostPerfectMapping_iff_isProperMap]

/-- Engelking 3.7.D.perfect-mapping (bridge): a perfect mapping is continuous. -/
theorem IsPerfectMapping.continuous {f : X → Y} (h : IsPerfectMapping f) : Continuous f :=
  h.2.1.1

/-- Engelking 3.7.D.perfect-mapping (bridge): the domain of a perfect mapping is Hausdorff. -/
theorem IsPerfectMapping.t2Space {f : X → Y} (h : IsPerfectMapping f) : T2Space X :=
  h.1

/-- Engelking 3.7.D.perfect-mapping: every perfect mapping is almost perfect. -/
theorem IsPerfectMapping.isAlmostPerfectMapping {f : X → Y} (h : IsPerfectMapping f) :
    IsAlmostPerfectMapping f :=
  ⟨h.2.1, h.2.2⟩

end PerfectMapping

section PerfectProperties

/-- Engelking 3.7.D.perfect-property: the class of all perfect mappings, as a `MapClass`
(the class over which invariance and inverse invariance are taken). -/
def perfectMappingClass : MapClass.{u} := fun _ _ _ _ f => IsPerfectMapping f

/-- Engelking 3.7.D.perfect-property: a *perfect property* is a property of Hausdorff spaces that is
both an invariant and an inverse invariant of perfect mappings. The invariance clauses only concern
Hausdorff domains, since every perfect mapping has a Hausdorff domain. -/
def IsPerfectProperty (P : SpaceProperty.{u}) : Prop :=
  IsInvariantOf P perfectMappingClass ∧ IsInverseInvariantOf P perfectMappingClass

/-- Engelking 3.7.D.perfect-property: the *perfect class of spaces* determined by `P` is the class
of all Hausdorff spaces having `P`. -/
def perfectClassOf (P : SpaceProperty.{u}) : SpaceProperty.{u} :=
  fun (X : Type u) [TopologicalSpace X] => T2Space X ∧ P X

/-- Engelking 3.7.D.perfect-property (bridge): membership in the perfect class of `P` means
Hausdorff and having `P`. -/
theorem perfectClassOf_iff {P : SpaceProperty.{u}} (X : Type u) [TopologicalSpace X] :
    perfectClassOf P X ↔ T2Space X ∧ P X :=
  Iff.rfl

end PerfectProperties

end Engelking

end
