import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u v

/-- Engelking 1.4.14. A continuous mapping is open exactly when some base of the domain is sent,
member by member, to open sets of the target. -/
theorem isOpenMapping_iff_exists_base_image_isOpen {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : Continuous f) :
    IsOpenMapping f ↔
      ∃ B : Set (Set X), IsBase B ∧ ∀ U ∈ B, IsOpen (f '' U) := by
  constructor
  · -- Forward: the family of all open sets is a base, and open mappings send it to open sets.
    intro h
    obtain ⟨_, h2⟩ := h
    exact ⟨{U : Set X | IsOpen U}, isBase_isOpen, fun U hU => h2 U hU⟩
  · -- Backward: a base is a topological basis, and for those the open-map condition reduces to
    -- its members, so Mathlib's basis criterion gives that `f` is an open map.
    rintro ⟨B, hB, himg⟩
    refine ⟨hf, ?_⟩
    intro A hA
    exact ((isBase_iff_isTopologicalBasis.1 hB).isOpenMap_iff.2 himg) A hA

end Engelking
