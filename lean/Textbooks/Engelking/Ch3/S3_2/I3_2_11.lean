import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_5.I1_5_20
import Engelking.Ch2.S2_4.I2_4_3
import Engelking.Ch2.S2_4.I2_4_8
import Engelking.Ch3.S3_1.I3_1_9
import Engelking.Ch3.S3_1.I3_1_10
import Engelking.Ch3.S3_1.I3_1_12
open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.2.11 (Alexandroff). If `E` is a closed equivalence relation on a compact space
`X`, then the quotient space `X/E` is Hausdorff. -/
theorem t2Space_quotient_of_isClosedEquivalence {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) {E : Setoid X} (hE : IsClosedEquivalence E) :
    T2Space (Quotient E) := by
  -- Engelking compact spaces are Hausdorff, and the quotient is closed-image of a normal space.
  have hXn : IsNormalSpace X := isNormalSpace_of_isCompactSpace hX
  have hYn : IsNormalSpace (Quotient E) :=
    isNormalSpace_of_isClosedMapping_surjective X (Quotient E) (Quotient.mk E) hE
      Quotient.mk_surjective hXn
  -- A normal T1 space is Hausdorff.
  have : T4Space (Quotient E) := (isNormalSpace_iff_t4Space).1 hYn
  exact inferInstance

/-- Engelking 3.2.11 (Alexandroff). If `E` is a closed equivalence relation on a compact space
`X`, then the quotient space `X/E` is compact (in Engelking's sense, so Hausdorff as well). -/
theorem isCompactSpace_quotient_of_isClosedEquivalence {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) {E : Setoid X} (hE : IsClosedEquivalence E) :
    IsCompactSpace (Quotient E) := by
  have := (t2Space_quotient_of_isClosedEquivalence hX hE)
  refine isCompactSpace_iff.mpr ⟨inferInstance, ?_⟩
  exact (isCompactSpace_of_continuous_surjective_image hX (Quotient.mk E)
    continuous_quotient_mk' Quotient.mk_surjective).2

/-- Engelking 3.2.11 (Alexandroff). For a closed equivalence relation `E` on a compact space `X`,
the natural mapping `q : X → X/E` is continuous. -/
theorem continuous_quotient_mk_of_isClosedEquivalence {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) {E : Setoid X} (hE : IsClosedEquivalence E) :
    Continuous (Quotient.mk E) := by
  -- Continuity is part of the definition of a closed relation; compactness is not needed.
  have _ := hX
  exact hE.1

/-- Engelking 3.2.11 (Alexandroff). For a closed equivalence relation `E` on a compact space `X`,
the natural mapping `q : X → X/E` maps `X` onto `X/E`. -/
theorem surjective_quotient_mk_of_isClosedEquivalence {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) {E : Setoid X} (hE : IsClosedEquivalence E) :
    Function.Surjective (Quotient.mk E) := by
  have _ := hX
  have _ := hE
  exact Quotient.mk_surjective

/-- Engelking 3.2.11 (Alexandroff). For a closed equivalence relation `E` on a compact space `X`,
the equivalence relation of the natural mapping `q : X → X/E` is `E` itself. -/
theorem setoid_ker_quotient_mk_of_isClosedEquivalence {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) {E : Setoid X} (hE : IsClosedEquivalence E) :
    Setoid.ker (Quotient.mk E) = E := by
  have _ := hX
  have _ := hE
  exact Setoid.ker_mk_eq E

/-- Engelking 3.2.11 (Alexandroff, uniqueness). Let `E` be a closed equivalence relation on a
compact space `X`, and let `f : X → Y` be a continuous map onto a Hausdorff space `Y` with
`E(f) = E`. Then there is a homeomorphism `h : X/E → Y` with `h ∘ q = f`, so the pair `(Y, f)`
is the quotient space with its natural mapping, up to homeomorphism. -/
theorem exists_homeomorph_comp_quotient_mk_eq_of_isClosedEquivalence
    {X : Type u} [TopologicalSpace X] (hX : IsCompactSpace X) {E : Setoid X}
    (hE : IsClosedEquivalence E) {Y : Type v} [TopologicalSpace Y] [T2Space Y]
    (f : X → Y) (hf : Continuous f) (hsurj : Function.Surjective f)
    (hker : Setoid.ker f = E) :
    ∃ h : Quotient E ≃ₜ Y, ∀ x : X, h (Quotient.mk E x) = f x := by
  -- Identify `E` with `E(f)`; then the induced bijection is a continuous bijection of a compact
  -- space onto a Hausdorff space, hence a homeomorphism.
  subst hker
  have : CompactSpace (Quotient (Setoid.ker f)) := (isCompactSpace_quotient_of_isClosedEquivalence hX hE).2
  have hc : Continuous (Setoid.kerLift f) := Continuous.quotient_lift hf (fun a b h => h)
  have hsurj' : Function.Surjective (Setoid.kerLift f) := by
    intro y
    obtain ⟨x, rfl⟩ := hsurj y
    exact ⟨Quotient.mk _ x, rfl⟩
  let e : Quotient (Setoid.ker f) ≃ Y :=
    Equiv.ofBijective (Setoid.kerLift f) ⟨Setoid.kerLift_injective f, hsurj'⟩
  have he : Continuous e := hc
  exact ⟨Continuous.homeoOfEquivCompactToT2 he, fun x => rfl⟩

/-- Engelking 3.2.11 (Alexandroff, converse). If `f : X → Y` is a continuous map of a compact
space `X` onto a Hausdorff space `Y`, then the equivalence relation `E(f)` is closed. -/
theorem isClosedEquivalence_setoid_ker_of_continuous_surjective
    {X : Type u} [TopologicalSpace X] (hX : IsCompactSpace X)
    {Y : Type v} [TopologicalSpace Y] [T2Space Y]
    (f : X → Y) (hf : Continuous f) (hsurj : Function.Surjective f) :
    IsClosedEquivalence (Setoid.ker f) := by
  -- Surjectivity is not needed for this direction.
  have _ := hsurj
  -- A continuous closed-mapping argument: the saturation of a closed set is the preimage of
  -- its (closed) image.
  have hcl : IsClosedMapping f := isClosedMapping_of_isCompactSpace_of_t2Space hX inferInstance f hf
  refine isClosedEquivalence_iff_union.2 ?_
  intro A hA
  have hset : {x | ∃ a ∈ A, Setoid.ker f a x} = f ⁻¹' (f '' A) := by
    ext x
    simp only [mem_ofPred_eq, mem_preimage, mem_image, Setoid.ker_def]
  rw [hset]
  exact (hcl.2 A hA).preimage hf

end Engelking
