import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.2.D.paracompact-implies-countably-paracompact.
Every paracompact space is countably paracompact. -/
theorem isCountablyParacompact_of_isParacompact {X : Type u} [TopologicalSpace X]
    (hX : IsParacompact X) :
    IsCountablyParacompact X :=
  IsParacompact.isCountablyParacompact hX

/-- Engelking 5.2.D.paracompact-implies-countably-paracompact.
Every countably compact space is countably paracompact. -/
theorem isCountablyParacompact_of_isCountablyCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCountablyCompactSpace X) :
    IsCountablyParacompact X := by
  refine ⟨hX.1, fun S hS A hA => ?_⟩
  -- A countable open cover has a finite subcover; the finite subfamily is the refinement.
  obtain ⟨𝒱, h𝒱sub, h𝒱fin, h𝒱cov⟩ :=
    hX.2 (Set.range A) (Set.countable_range A)
      (by rintro _ ⟨s, rfl⟩; exact hA.2 s)
      (by rw [Set.sUnion_range]; exact hA.1)
  have : Finite 𝒱 := h𝒱fin.to_subtype
  refine ⟨𝒱, fun t => t.1, ⟨?_, fun t => ?_⟩, fun t => ?_, locallyFiniteFamily_iff.2 (locallyFinite_of_finite _)⟩
  · apply Set.eq_univ_of_forall
    intro x
    have hx : x ∈ ⋃₀ 𝒱 := by rw [h𝒱cov]; exact mem_univ x
    obtain ⟨V, hV, hxV⟩ := hx
    exact mem_iUnion.2 ⟨⟨V, hV⟩, hxV⟩
  · obtain ⟨s, hs⟩ := h𝒱sub t.2
    show IsOpen t.1
    rw [← hs]
    exact hA.2 s
  · obtain ⟨s, hs⟩ := h𝒱sub t.2
    exact ⟨s, hs.symm.subset⟩

end Engelking
