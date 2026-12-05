import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_13
import Engelking.Ch3.S3_1.I3_1_18

open Set Topology

namespace Engelking

universe u

/-- A continuous injection cannot increase the weight: pulling back a base of the target along
an embedding gives a base of the source. -/
private theorem weight_le_of_isEmbedding_aux {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : Topology.IsEmbedding f) : weight X ≤ weight Y := by
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := Y)
  have hB' : IsBase ((fun U : Set Y => f ⁻¹' U) '' B) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact (hB.1 U hU).preimage hf.continuous
    · intro V hV hne
      obtain ⟨W, hW, rfl⟩ := (hf.isInducing.isOpen_iff).1 hV
      have hWne : W.Nonempty := by
        obtain ⟨x, hx⟩ := hne
        exact ⟨f x, hx⟩
      obtain ⟨A, hAB, hA⟩ := hB.2 W hW hWne
      refine ⟨(fun U : Set Y => f ⁻¹' U) '' A, ?_, ?_⟩
      · rintro _ ⟨U, hU, rfl⟩
        exact ⟨U, hAB hU, rfl⟩
      · rw [hA]
        ext x
        simp
  calc weight X ≤ Cardinal.mk ((fun U : Set Y => f ⁻¹' U) '' B) := weight_le_mk hB'
    _ ≤ Cardinal.mk B := Cardinal.mk_image_le
    _ = weight Y := hcard

/-- Engelking 3.1.19. For a compact space `X` the network weight `nw(X)` equals the weight `w(X)`. -/
theorem networkWeight_eq_weight_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) :
    networkWeight X = weight X := by
  refine le_antisymm networkWeight_le_weight ?_
  obtain ⟨hT2, _⟩ := isCompactSpace_iff.1 hX
  have := hT2
  obtain ⟨Y, tY, hYT2, f, hf, hinj, hsurj, hw⟩ :=
    exists_continuous_injective_surjective_t2Space_weight_le_networkWeight (X := X)
  have := hYT2
  have hhom := isHomeomorphism_iff.1 (isHomeomorphism_of_isCompactSpace_of_t2Space hX hf hinj hsurj)
  calc weight X ≤ weight Y := weight_le_of_isEmbedding_aux hhom.isEmbedding
    _ ≤ networkWeight X := hw

end Engelking
