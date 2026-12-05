import Engelking.Glossary.Ch5
import Engelking.Ch5.S5_3.I5_3_10
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.3.11. Every Lindelöf space is strongly paracompact. -/
theorem isStronglyParacompact_of_isLindelofSpace {X : Type u} [TopologicalSpace X]
    (h : IsLindelofSpace X) : IsStronglyParacompact X := by
  -- A Lindelöf space is regular, and every open cover has a countable subcover. The subcover,
  -- indexed by its own index set, is a star-countable open refinement, since a countable family is
  -- star-countable. Theorem 5.3.10 (iv) then gives strong paracompactness.
  obtain ⟨hreg, hcount⟩ := h
  refine ((isStronglyParacompact_iff_of_isRegularSpace hreg).2.2).mpr ?_
  intro S A hA
  obtain ⟨T, hTc, hT⟩ := hcount A hA
  have : Countable T := hTc.to_subtype
  refine ⟨T, fun t : T => A t, ⟨?_, fun t => hA.2 t⟩, fun t => ⟨t.1, subset_rfl⟩, ?_⟩
  · refine eq_univ_of_forall fun x => ?_
    have hx : x ∈ ⋃ s ∈ T, A s := by
      rw [hT]
      exact mem_univ x
    obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 hx
    exact mem_iUnion.2 ⟨⟨s, hs⟩, hxs⟩
  · intro t0
    exact Set.to_countable _

end Engelking
