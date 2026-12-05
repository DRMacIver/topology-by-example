import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_4.I1_4_D_topological_property
open Set Topology
namespace Engelking

universe u

/-! Auxiliary transfer lemmas: a homeomorphism `e : X ≃ₜ Y` carries bases (and bases at points)
of `Y` to bases (and bases at points) of `X` by taking preimages. -/

/-- A homeomorphism pulls a base at `e x` back to a base at `x`. -/
theorem isBaseAt_preimage_homeo {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) {x : X} {B : Set (Set Y)} (hB : IsBaseAt (e x) B) :
    IsBaseAt x ((fun U => e ⁻¹' U) '' B) := by
  refine ⟨?_, ?_⟩
  · rintro _ ⟨U, hU, rfl⟩
    exact ⟨(hB.1 U hU).1.preimage e.continuous, (hB.1 U hU).2⟩
  · intro W hW
    obtain ⟨U, hU, hxU, hUW⟩ := hB.2 (e '' W) ⟨e.isOpenMap W hW.1, ⟨x, hW.2, rfl⟩⟩
    refine ⟨e ⁻¹' U, ⟨U, hU, rfl⟩, hxU, fun z hz => ?_⟩
    obtain ⟨w, hw, hwz⟩ := hUW (show e z ∈ U from hz)
    rwa [e.injective hwz] at hw

/-- A homeomorphism pulls a base of `Y` back to a base of `X`. -/
theorem isBase_preimage_homeo {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) {B : Set (Set Y)} (hB : IsBase B) :
    IsBase ((fun U => e ⁻¹' U) '' B) := by
  rw [isBase_iff_forall_isNbhd] at hB ⊢
  obtain ⟨hopen, h⟩ := hB
  refine ⟨?_, fun x W hW => ?_⟩
  · rintro _ ⟨U, hU, rfl⟩
    exact (hopen U hU).preimage e.continuous
  · obtain ⟨U, hU, hxU, hUW⟩ := h (e x) (e '' W) ⟨e.isOpenMap W hW.1, ⟨x, hW.2, rfl⟩⟩
    refine ⟨e ⁻¹' U, ⟨U, hU, rfl⟩, hxU, fun z hz => ?_⟩
    obtain ⟨w, hw, hwz⟩ := hUW (show e z ∈ U from hz)
    rwa [e.injective hwz] at hw

/-- Weight does not increase along homeomorphisms. -/
theorem weight_le_weight_of_homeo {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) : weight X ≤ weight Y := by
  obtain ⟨B, hB, hc⟩ := exists_isBase_mk_eq_weight (X := Y)
  rw [weight_le_iff]
  exact ⟨_, isBase_preimage_homeo e hB, Cardinal.mk_image_le.trans hc.le⟩

/-- The character of a point is preserved, up to the homeomorphism, in the form needed. -/
theorem charAt_le_charAt_of_homeo {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (x : X) : charAt x ≤ charAt (e x) := by
  obtain ⟨B, hB, hc⟩ := exists_isBaseAt_mk_eq_charAt (e x)
  exact charAt_le_iff.2 ⟨_, isBaseAt_preimage_homeo e hB, Cardinal.mk_image_le.trans hc.le⟩

/-- Character does not increase along homeomorphisms. -/
theorem character_le_character_of_homeo {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) : character X ≤ character Y :=
  character_le_iff.2 fun x => (charAt_le_charAt_of_homeo e x).trans (charAt_le_character _)

/-- Density does not increase along homeomorphisms. -/
theorem density_le_density_of_homeo {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) : density X ≤ density Y := by
  obtain ⟨A, hA, hc⟩ := exists_dense_mk_eq_density (X := Y)
  exact density_le_iff.2 ⟨e ⁻¹' A, hA.preimage e.isOpenMap,
    (Cardinal.mk_preimage_of_injective _ _ e.injective).trans hc.le⟩

/-! Main results. -/

/-- Engelking 1.4.D.topological-classes-invariant. A property of spaces determines the class of
spaces having it: properties that are equal have the same members. -/
theorem spaceProperty_class_eq_of_eq (P Q : SpaceProperty.{u}) (h : P = Q) :
    ∀ (X : Type u) [TopologicalSpace X], P X ↔ Q X := by
  intro X _
  rw [h]

/-- Engelking 1.4.D.topological-classes-invariant. For a topological property `P`, the class of
spaces with `P` contains, together with a space `X`, every space homeomorphic to `X`. -/
theorem homeomorphic_has_of_isTopologicalProperty (P : SpaceProperty.{u})
    (hP : IsTopologicalProperty P) (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    (hXY : Homeomorphic X Y) (hX : P X) : P Y :=
  ((isTopologicalProperty_iff.1 hP) X Y hXY).1 hX

/-- Engelking 1.4.D.topological-classes-invariant. The property "weight at most `m`" is a
topological property, for every cardinal `m`. -/
theorem isTopologicalProperty_weight_le (m : Cardinal.{u}) :
    IsTopologicalProperty (fun (X : Type u) [TopologicalSpace X] => weight X ≤ m) := by
  refine isTopologicalProperty_iff.2 fun X Y _ _ hXY => ?_
  obtain ⟨e⟩ := homeomorphic_iff_nonempty.1 hXY
  show weight X ≤ m ↔ weight Y ≤ m
  exact ⟨fun h => le_trans (weight_le_weight_of_homeo e.symm) h,
    fun h => le_trans (weight_le_weight_of_homeo e) h⟩

/-- Engelking 1.4.D.topological-classes-invariant. The property "character at most `m`" is a
topological property, for every cardinal `m`. -/
theorem isTopologicalProperty_character_le (m : Cardinal.{u}) :
    IsTopologicalProperty (fun (X : Type u) [TopologicalSpace X] => character X ≤ m) := by
  refine isTopologicalProperty_iff.2 fun X Y _ _ hXY => ?_
  obtain ⟨e⟩ := homeomorphic_iff_nonempty.1 hXY
  show character X ≤ m ↔ character Y ≤ m
  exact ⟨fun h => le_trans (character_le_character_of_homeo e.symm) h,
    fun h => le_trans (character_le_character_of_homeo e) h⟩

/-- Engelking 1.4.D.topological-classes-invariant. The property "density at most `m`" is a
topological property, for every cardinal `m`. -/
theorem isTopologicalProperty_density_le (m : Cardinal.{u}) :
    IsTopologicalProperty (fun (X : Type u) [TopologicalSpace X] => density X ≤ m) := by
  refine isTopologicalProperty_iff.2 fun X Y _ _ hXY => ?_
  obtain ⟨e⟩ := homeomorphic_iff_nonempty.1 hXY
  show density X ≤ m ↔ density Y ≤ m
  exact ⟨fun h => le_trans (density_le_density_of_homeo e.symm) h,
    fun h => le_trans (density_le_density_of_homeo e) h⟩

/-- Engelking 1.4.D.topological-classes-invariant. The class of second-countable spaces is
topologically invariant: a space homeomorphic to a second-countable space is second-countable. -/
theorem secondCountable_of_homeomorphic (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    (hXY : Homeomorphic X Y) (hX : SecondCountable X) : SecondCountable Y := by
  obtain ⟨e⟩ := homeomorphic_iff_nonempty.1 hXY
  exact le_trans (weight_le_weight_of_homeo e.symm) hX

/-- Engelking 1.4.D.topological-classes-invariant. The class of first-countable spaces is
topologically invariant: a space homeomorphic to a first-countable space is first-countable. -/
theorem firstCountable_of_homeomorphic (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    (hXY : Homeomorphic X Y) (hX : FirstCountable X) : FirstCountable Y := by
  obtain ⟨e⟩ := homeomorphic_iff_nonempty.1 hXY
  exact le_trans (character_le_character_of_homeo e.symm) hX

/-- Engelking 1.4.D.topological-classes-invariant. The class of separable spaces is topologically
invariant: a space homeomorphic to a separable space is separable. -/
theorem separable_of_homeomorphic (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    (hXY : Homeomorphic X Y) (hX : Separable X) : Separable Y := by
  obtain ⟨e⟩ := homeomorphic_iff_nonempty.1 hXY
  rw [separable_iff] at hX ⊢
  exact (e.surjective.denseRange).separableSpace e.continuous

end Engelking
