import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_4.I2_4_3
import Engelking.Ch2.S2_4.I2_4_4

open Set Topology

namespace Engelking

universe u

/-- The composite `q'q` of the natural mappings `q : X → X/E` and `q' : X/E → (X/E)/E'`. -/
private def compQuot {X : Type u} [TopologicalSpace X] (E : Setoid X) (E' : Setoid (Quotient E))
    (x : X) : Quotient E' :=
  Quotient.mk E' (Quotient.mk E x)

/-- The composite `q'q` is a quotient mapping, by 2.4.4 applied to the two natural mappings. -/
private theorem isQuotientMapping_compQuot {X : Type u} [TopologicalSpace X]
    (E : Setoid X) (E' : Setoid (Quotient E)) :
    IsQuotientMapping (compQuot E E') := by
  have hq1 : IsQuotientMapping (Quotient.mk E : X → Quotient E) :=
    isQuotientMapping_iff.2 ⟨continuous_quotient_mk', isQuotientMap_quotient_mk'⟩
  have hq2 : IsQuotientMapping (Quotient.mk E' : Quotient E → Quotient E') :=
    isQuotientMapping_iff.2 ⟨continuous_quotient_mk', isQuotientMap_quotient_mk'⟩
  exact isQuotientMapping_comp hq1 hq2

/-- The map induced by `q'q` on `X/E(q'q)` is a homeomorphism, by 2.4.3 (i)⇔(iv). -/
private theorem isHomeomorphism_kerLift_compQuot {X : Type u} [TopologicalSpace X]
    (E : Setoid X) (E' : Setoid (Quotient E)) :
    IsHomeomorphism (Setoid.kerLift (compQuot E E')) := by
  have hQ := isQuotientMapping_compQuot E E'
  have hc : Continuous (compQuot E E') := (isQuotientMapping_iff.1 hQ).1
  have hs : Function.Surjective (compQuot E E') :=
    Quotient.mk_surjective.comp Quotient.mk_surjective
  exact ((isQuotientMapping_tfae (compQuot E E') hc hs).out 1 4).1 hQ

/-- Engelking 2.4.14. A quotient space of a quotient space of `X` is (homeomorphic to) a quotient
space of `X`: for an equivalence relation `E` on `X` and an equivalence relation `E'` on `X/E`,
there is an equivalence relation `F` on `X` with `(X/E)/E'` homeomorphic to `X/F`. -/
theorem exists_quotient_homeomorphic_quotient_quotient {X : Type u} [TopologicalSpace X]
    (E : Setoid X) (E' : Setoid (Quotient E)) :
    ∃ F : Setoid X, ∃ φ : Quotient E' → Quotient F, IsHomeomorphism φ := by
  refine ⟨Setoid.ker (compQuot E E'), ?_⟩
  obtain ⟨h, _⟩ := isHomeomorphism_iff_exists_homeomorph.1
    (isHomeomorphism_kerLift_compQuot E E')
  exact ⟨h.symm, isHomeomorphism_iff_exists_homeomorph.2 ⟨h.symm, rfl⟩⟩

/-- Engelking 2.4.14. For equivalence relations `E` on `X` and `E'` on `X/E`, the induced
bijection `X/E(q'q) → (X/E)/E'` from the kernel of the composite of the natural mappings `q` and
`q'` is a homeomorphism. Here `φ` is any map with `φ ∘ q_{E(q'q)} = q' ∘ q`, which determines
the induced map uniquely. -/
theorem isHomeomorphism_induced_quotient_quotient {X : Type u} [TopologicalSpace X]
    (E : Setoid X) (E' : Setoid (Quotient E))
    (φ : Quotient (Setoid.ker (fun x : X => Quotient.mk E' (Quotient.mk E x))) → Quotient E')
    (hφ : ∀ x : X, φ (Quotient.mk (Setoid.ker (fun x : X => Quotient.mk E' (Quotient.mk E x))) x)
      = Quotient.mk E' (Quotient.mk E x)) :
    IsHomeomorphism φ := by
  have heq : φ = Setoid.kerLift (compQuot E E') := by
    funext q
    induction q using Quotient.inductionOn with
    | h x => exact hφ x
  rw [heq]
  exact isHomeomorphism_kerLift_compQuot E E'

end Engelking
