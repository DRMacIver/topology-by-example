import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.4.D.regular-is-point-regular. Every regular base of a space `X` is a point-regular base of `X`.
The book states this as obvious; the proof shrinks each finite family of the regular condition to the members
that contain the point. -/
theorem isPointRegularBase_of_isRegularBase {X : Type u} [TopologicalSpace X] {𝓑 : Set (Set X)}
    (h : IsRegularBase 𝓑) :
    IsPointRegularBase 𝓑 := by
  obtain ⟨hB, hreg⟩ := h
  refine ⟨hB, fun x U hU => ?_⟩
  -- Shrink the finite family given by the regular condition at `x` to the members containing `x`.
  obtain ⟨V, hV, _, hfin⟩ := hreg x U hU
  refine hfin.subset ?_
  intro A hA
  obtain ⟨hAB, hxA, hAU⟩ := hA
  exact ⟨hAB, ⟨x, hxA, hV.2⟩, hAU⟩

end Engelking
