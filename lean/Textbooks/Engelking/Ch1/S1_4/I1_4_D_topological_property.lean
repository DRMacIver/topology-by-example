import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_4.I1_4_D_homeomorphic_is_equivalence
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.4.D.topological-property. A topological property is preserved by homeomorphisms in
both directions: a space has it exactly when every space homeomorphic to it has it. -/
theorem topologicalProperty_iff_forall_homeomorphic {P : SpaceProperty.{u}}
    (hP : IsTopologicalProperty P) (X : Type u) [TopologicalSpace X] :
    P X ↔ ∀ (Y : Type u) [TopologicalSpace Y], Homeomorphic X Y → P Y := by
  constructor
  · -- Forward: push `P` along any homeomorphism `X → Y`, using the invariance hypothesis.
    intro hX Y _ hXY
    obtain ⟨f, hf⟩ := hXY
    exact hP X Y f hf hf.1 hf.2.1.2 hX
  · -- Backward: `X` is homeomorphic to itself, so the hypothesis applies to `Y := X`.
    intro h
    exact h X (homeomorphic_refl_space X)

/-- Engelking 1.4.D.topological-property. For the class of homeomorphisms, being an invariant and
being an inverse invariant coincide. -/
theorem isInvariantOf_homeomorphismClass_iff_isInverseInvariantOf {P : SpaceProperty.{u}} :
    IsInvariantOf P homeomorphismClass ↔ IsInverseInvariantOf P homeomorphismClass :=
  isInverseInvariantOf_homeomorphismClass_iff.symm

/-- Engelking 1.4.D.topological-property. A homeomorphism is a bijection, and it carries open sets
to open sets and back, so it matches the open sets of its domain with those of its codomain. -/
theorem bijective_and_isOpen_image_iff_of_isHomeomorphism {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsHomeomorphism f) :
    Function.Bijective f ∧ ∀ U : Set X, IsOpen (f '' U) ↔ IsOpen U := by
  refine ⟨hf.2.1, fun U => ?_⟩
  -- Replace `f` by the underlying map of a Mathlib homeomorphism and use its open-image lemma.
  obtain ⟨h, rfl⟩ := isHomeomorphism_iff_exists_homeomorph.1 hf
  exact h.isOpen_image

/-- Engelking 1.4.D.topological-property. Any property defined from the family of open sets by a
set-theoretic condition that is invariant under bijections is a topological property. -/
theorem isTopologicalProperty_of_openSets_invariant
    (Q : ∀ (X : Type u), Set (Set X) → Prop)
    (hQ : ∀ (X Y : Type u) (e : X → Y), Function.Bijective e →
      ∀ 𝒪 : Set (Set X), Q X 𝒪 ↔ Q Y ((fun U => e '' U) '' 𝒪)) :
    IsTopologicalProperty (fun (X : Type u) [TopologicalSpace X] => Q X {U : Set X | IsOpen U}) := by
  intro X Y _ _ f hf hc hs hQX
  -- A homeomorphism matches open sets with open sets, so the image family is the open sets of `Y`.
  have himg : (fun U => f '' U) '' {U : Set X | IsOpen U} = {V : Set Y | IsOpen V} := by
    ext V
    constructor
    · rintro ⟨U, hU, rfl⟩
      exact ((bijective_and_isOpen_image_iff_of_isHomeomorphism hf).2 U).2 hU
    · intro hV
      refine ⟨f ⁻¹' V, ?_, ?_⟩
      · exact hc.isOpen_preimage V hV
      · exact hs.image_preimage V
  have h1 := (hQ X Y f (bijective_and_isOpen_image_iff_of_isHomeomorphism hf).1
    {U : Set X | IsOpen U}).1 hQX
  rw [himg] at h1
  exact h1

end Engelking
