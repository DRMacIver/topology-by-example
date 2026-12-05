import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.functionally-closed-open-inverse-images. A clopen subset of a space is
functionally closed. -/
theorem isFunctionallyClosed_of_isClopen' {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : IsClopen A) : IsFunctionallyClosed A := by
  -- The indicator of the complement of `A` is continuous because `Aᶜ` is clopen, and
  -- its zero set is exactly `A`.
  refine ⟨Aᶜ.indicator 1, hA.compl.continuous_indicator continuous_one, ?_⟩
  ext x
  by_cases hx : x ∈ A <;> simp [Set.indicator, hx]

/-- Engelking 1.5.D.functionally-closed-open-inverse-images. A clopen subset of a space is
functionally open. -/
theorem isFunctionallyOpen_of_isClopen' {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : IsClopen A) : IsFunctionallyOpen A :=
  -- `A` is functionally open iff `Aᶜ` is functionally closed, and `Aᶜ` is clopen too.
  isFunctionallyClosed_of_isClopen' hA.compl

/-- Engelking 1.5.D.functionally-closed-open-inverse-images. The preimage of a functionally closed
set under a continuous map is functionally closed. -/
theorem isFunctionallyClosed_preimage_of_continuous {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} {B : Set Y} (hf : Continuous f)
    (hB : IsFunctionallyClosed B) : IsFunctionallyClosed (f ⁻¹' B) := by
  -- If `B = g⁻¹(0)`, then `f⁻¹(B) = (g ∘ f)⁻¹(0)` and `g ∘ f` is continuous.
  obtain ⟨g, hg, rfl⟩ := hB
  exact ⟨g ∘ f, hg.comp hf, rfl⟩

/-- Engelking 1.5.D.functionally-closed-open-inverse-images. The preimage of a functionally open
set under a continuous map is functionally open. -/
theorem isFunctionallyOpen_preimage_of_continuous {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} {B : Set Y} (hf : Continuous f)
    (hB : IsFunctionallyOpen B) : IsFunctionallyOpen (f ⁻¹' B) := by
  -- Complements commute with preimages, so this reduces to the closed case applied to `Bᶜ`.
  show IsFunctionallyClosed (f ⁻¹' B)ᶜ
  rw [← preimage_compl]
  exact isFunctionallyClosed_preimage_of_continuous hf hB

end Engelking
