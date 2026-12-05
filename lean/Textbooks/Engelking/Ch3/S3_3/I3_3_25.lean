import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_4.I2_4_15
import Engelking.Ch3.S3_3.I3_3_8
open Set Topology
namespace Engelking

universe u

/-- Restricting a quotient witness `f : Y → X` of a k-space to the preimage of a closed or open
set `B ⊆ X` gives a quotient witness for the subspace `B`. The preimage `f⁻¹(B)` is locally compact
by 3.3.8, since it is closed (resp. open) in the locally compact space `Y`. -/
private theorem isKSpace_subtype_of_closed_or_open {X : Type u} [TopologicalSpace X]
    (hX : IsKSpace X) (B : Set X) (hB : IsClosed B ∨ IsOpen B) :
    IsKSpace ↥B := by
  obtain ⟨hT2, Y, tY, f, hY, hf⟩ := hX
  have : T2Space X := hT2
  refine ⟨inferInstance, ↥(f ⁻¹' B), inferInstance, B.restrictPreimage f, ?_,
    isQuotientMapping_restrictPreimage_of_isClosed_or_isOpen f hf B hB⟩
  rcases hB with hBc | hBo
  · -- `f⁻¹(B)` is closed in `Y`, and `f⁻¹(B) = f⁻¹(B) ∩ Y`.
    exact isLocallyCompactSpace_subspace_of_closed_inter_open hY (f ⁻¹' B)
      ⟨f ⁻¹' B, univ, hBc.preimage (isQuotientMapping_iff.1 hf).1, isOpen_univ,
        (inter_univ _).symm⟩
  · -- `f⁻¹(B)` is open in `Y`, and `f⁻¹(B) = Y ∩ f⁻¹(B)`.
    exact isLocallyCompactSpace_subspace_of_closed_inter_open hY (f ⁻¹' B)
      ⟨univ, f ⁻¹' B, isClosed_univ, hBo.preimage (isQuotientMapping_iff.1 hf).1,
        (univ_inter _).symm⟩

/-- Engelking 3.3.25 (closed part). Being a k-space is hereditary with respect to closed subsets:
every closed subspace of a k-space is a k-space. -/
theorem isKSpace_subtype_of_isClosed {X : Type u} [TopologicalSpace X] (hX : IsKSpace X)
    (F : Set X) (hF : IsClosed F) :
    IsKSpace ↥F :=
  isKSpace_subtype_of_closed_or_open hX F (Or.inl hF)

/-- Engelking 3.3.25 (open part). Being a k-space is hereditary with respect to open subsets:
every open subspace of a k-space is a k-space. -/
theorem isKSpace_subtype_of_isOpen {X : Type u} [TopologicalSpace X] (hX : IsKSpace X)
    (V : Set X) (hV : IsOpen V) :
    IsKSpace ↥V :=
  isKSpace_subtype_of_closed_or_open hX V (Or.inr hV)

end Engelking
