import Engelking.Glossary.Ch7
open Set Topology
namespace Engelking

universe u

/-- Engelking 7.1.D.Ex-closure. For an open set `U` of a Tychonoff space `X`, the closure in `βX`
of `Ex U` equals the closure in `βX` of `U`. This is the book's identity `Ex Ū = Ū` with the bar
read as closure in `βX`. -/
theorem closure_Ex_eq_closure_image_of_isOpen {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {U : Set X} (hU : IsOpen U) :
    closure (Ex U) = closure (stoneCechUnit '' U) := by
  -- Trace of `Ex U` on `X` is `U`, so `Ex U` meets the dense copy of `X` in `stoneCechUnit '' U`.
  have htrace : stoneCechUnit '' U = Ex U ∩ range stoneCechUnit := by
    rw [← image_preimage_eq_inter_range, stoneCechUnit_preimage_Ex hX hU]
  -- The open set `Ex U` lies in the closure of its intersection with the dense set `X`.
  have hsub : Ex U ⊆ closure (stoneCechUnit '' U) := by
    rw [htrace]
    exact (denseRange_stoneCechUnit : Dense (range (stoneCechUnit : X → StoneCech X))).open_subset_closure_inter
      (isOpen_Ex U)
  apply le_antisymm
  · exact closure_minimal hsub isClosed_closure
  · apply closure_mono
    rw [htrace]
    exact inter_subset_left

/-- Engelking 7.1.D.Ex-closure. For open sets `U ⊆ V` of a Tychonoff space `X`, `Ex U` is contained
in `Ex V`. -/
theorem Ex_subset_Ex_of_isOpen_of_subset {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hUV : U ⊆ V) :
    Ex U ⊆ Ex V := by
  -- The Tychonoff and openness hypotheses are not needed for monotonicity.
  have _h1 := hX
  have _h2 := hU
  have _h3 := hV
  exact Ex_mono hUV

end Engelking
