import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_4.I2_4_2

open Set Topology

namespace Engelking

universe u v

set_option linter.unusedVariables false in
/-- Engelking 2.4.D.fbar-factorization. For a continuous surjection `f` of `X` onto `Y`, the map
`f` is the composition of the natural mapping `X → X/E(f)` with the induced map `f̄ : X/E(f) → Y`. -/
theorem fbar_comp_quotientMk_eq_self {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] (f : X → Y) (hf : Continuous f) (hsurj : Function.Surjective f) :
    f = Setoid.kerLift f ∘ Quotient.mk (Setoid.ker f) := by
  funext x
  exact (Setoid.kerLift_mk f x).symm

set_option linter.unusedVariables false in
/-- Engelking 2.4.D.fbar-factorization. For a continuous surjection `f` of `X` onto `Y`, the
induced map `f̄` sends the fibre `f⁻¹(y)` to `y`. -/
theorem fbar_apply_fibre {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] (f : X → Y) (hf : Continuous f) (hsurj : Function.Surjective f)
    (y : Y) (x : X) (hx : f x = y) :
    Setoid.kerLift f (Quotient.mk (Setoid.ker f) x) = y := by
  rw [Setoid.kerLift_mk, hx]

set_option linter.unusedVariables false in
/-- Engelking 2.4.D.fbar-factorization. For a continuous surjection `f` of `X` onto `Y`, the
induced map `f̄` from the fibre quotient `X/E(f)` onto `Y` is surjective. -/
theorem fbar_surjective {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] (f : X → Y) (hf : Continuous f) (hsurj : Function.Surjective f) :
    Function.Surjective (Setoid.kerLift f) := by
  intro y
  obtain ⟨x, hx⟩ := hsurj y
  exact ⟨Quotient.mk (Setoid.ker f) x, by rw [Setoid.kerLift_mk, hx]⟩

/-- Engelking 2.4.D.fbar-factorization. For a continuous surjection `f` of `X` onto `Y`, the
induced map `f̄` from the fibre quotient `X/E(f)` (with its quotient topology) to `Y` is
continuous. -/
theorem fbar_continuous {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] (f : X → Y) (hf : Continuous f) (hsurj : Function.Surjective f) :
    Continuous (Setoid.kerLift f) := by
  have hcomp : Setoid.kerLift f ∘ Quotient.mk (Setoid.ker f) = f :=
    (fbar_comp_quotientMk_eq_self f hf hsurj).symm
  have hc : Continuous (Setoid.kerLift f ∘ Quotient.mk (Setoid.ker f)) := by
    rw [hcomp]
    exact hf
  exact (isQuotientMap_quotient_mk' (s := Setoid.ker f)).continuous_iff.2 hc

end Engelking
