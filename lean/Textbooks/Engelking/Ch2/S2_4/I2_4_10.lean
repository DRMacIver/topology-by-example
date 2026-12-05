import Engelking.Glossary.Ch2
open Set Topology
namespace Engelking

universe u v

/-- Engelking 2.4.10 (closed case). For a quotient mapping `f`, the mapping is closed exactly when
the preimage of the image of every closed set is closed. -/
theorem isClosedMapping_iff_isClosed_preimage_image {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsQuotientMapping f) :
    IsClosedMapping f ↔ ∀ A : Set X, IsClosed A → IsClosed (f ⁻¹' (f '' A)) := by
  rw [isQuotientMapping_iff] at hf
  obtain ⟨hc, hq⟩ := hf
  constructor
  · rintro ⟨-, hcl⟩ A hA
    exact (hcl A hA).preimage hc
  · intro h
    refine ⟨hc, fun A hA => ?_⟩
    exact hq.isClosed_preimage.1 (h A hA)

/-- Engelking 2.4.10 (open case). For a quotient mapping `f`, the mapping is open exactly when
the preimage of the image of every open set is open. -/
theorem isOpenMapping_iff_isOpen_preimage_image {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsQuotientMapping f) :
    IsOpenMapping f ↔ ∀ A : Set X, IsOpen A → IsOpen (f ⁻¹' (f '' A)) := by
  rw [isQuotientMapping_iff] at hf
  obtain ⟨hc, hq⟩ := hf
  constructor
  · rintro ⟨-, hop⟩ A hA
    exact (hop A hA).preimage hc
  · intro h
    refine ⟨hc, fun A hA => ?_⟩
    exact hq.isOpen_preimage.1 (h A hA)

end Engelking
