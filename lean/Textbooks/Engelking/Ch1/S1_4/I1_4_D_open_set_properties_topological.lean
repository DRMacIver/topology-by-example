import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_4.I1_4_D_topological_property

open Set Topology

namespace Engelking

universe u

/-- Engelking 1.4.D.open-set-properties-topological: a homeomorphism `f` is a one-to-one
correspondence between the points of `X` and those of `Y`. -/
theorem isHomeomorphism_bijective {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsHomeomorphism f) : Function.Bijective f := by
  exact hf.2.1

/-- Engelking 1.4.D.open-set-properties-topological: a homeomorphism `f` preserves openness of
subsets in both directions, i.e. `f(U)` is open in `Y` exactly when `U` is open in `X`. -/
theorem isOpen_image_iff_of_isHomeomorphism {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsHomeomorphism f) (U : Set X) : IsOpen (f '' U) ↔ IsOpen U := by
  obtain ⟨h, rfl⟩ := isHomeomorphism_iff_exists_homeomorph.1 hf
  exact h.isOpen_image

/-- Engelking 1.4.D.open-set-properties-topological: a homeomorphism `f` induces a one-to-one
correspondence between the open sets of `X` and those of `Y`: the map `U ↦ f(U)` is injective on
open sets of `X` (surjectivity onto the open sets of `Y` is the next statement). -/
theorem injOn_image_isOpen_of_isHomeomorphism {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsHomeomorphism f) :
    Set.InjOn (fun U : Set X => f '' U) {U : Set X | IsOpen U} := by
  intro U _ V _ hUV
  exact Set.image_injective.2 hf.2.1.injective hUV

/-- Engelking 1.4.D.open-set-properties-topological: under images by a homeomorphism `f`, the
open sets of `X` are carried exactly onto the open sets of `Y`. -/
theorem image_setOf_isOpen_eq_of_isHomeomorphism {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsHomeomorphism f) :
    (fun U : Set X => f '' U) '' {U : Set X | IsOpen U} = {V : Set Y | IsOpen V} := by
  obtain ⟨h, rfl⟩ := isHomeomorphism_iff_exists_homeomorph.1 hf
  ext V
  constructor
  · rintro ⟨U, hU, rfl⟩
    exact h.isOpen_image.2 hU
  · intro hV
    refine ⟨⇑h ⁻¹' V, ?_, ?_⟩
    · exact h.continuous.isOpen_preimage V hV
    · exact Set.image_preimage_eq V h.surjective

/-- Engelking 1.4.D.open-set-properties-topological: a property `Q` of a space that is phrased
purely in terms of its family of open sets and set theory (here, `Q Z 𝒪` depends only on the set
`Z` and the family `𝒪` of subsets, and is invariant under relabelling the points by a bijection)
takes the same truth value on homeomorphic spaces. -/
theorem open_set_property_topological
    (Q : ∀ (Z : Type u), Set (Set Z) → Prop)
    (hQ : ∀ (Z W : Type u) (e : Z ≃ W) (𝒪 : Set (Set Z)),
      Q Z 𝒪 ↔ Q W ((fun U : Set Z => (⇑e) '' U) '' 𝒪))
    (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y)
    (hf : IsHomeomorphism f) :
    Q X {U : Set X | IsOpen U} ↔ Q Y {V : Set Y | IsOpen V} := by
  obtain ⟨h, rfl⟩ := isHomeomorphism_iff_exists_homeomorph.1 hf
  have himg : (fun U : Set X => (⇑h.toEquiv) '' U) '' {U : Set X | IsOpen U} =
      {V : Set Y | IsOpen V} := image_setOf_isOpen_eq_of_isHomeomorphism hf
  have key := hQ X Y h.toEquiv {U : Set X | IsOpen U}
  rw [himg] at key
  exact key

/-- Engelking 1.4.D.open-set-properties-topological: the same invariance, packaged as a statement
that the space property `Z ↦ Q Z {open sets of Z}` is a topological property. -/
theorem isTopologicalProperty_of_open_set_invariant
    (Q : ∀ (Z : Type u), Set (Set Z) → Prop)
    (hQ : ∀ (Z W : Type u) (e : Z ≃ W) (𝒪 : Set (Set Z)),
      Q Z 𝒪 ↔ Q W ((fun U : Set Z => (⇑e) '' U) '' 𝒪)) :
    IsTopologicalProperty (fun (Z : Type u) [TopologicalSpace Z] => Q Z {U : Set Z | IsOpen U}) := by
  intro X Y _ _ f hf _ _ hX
  exact (open_set_property_topological Q hQ X Y f hf).1 hX

end Engelking
