import Engelking.Glossary.Ch2
open Set Topology
namespace Engelking

universe u v

/-- Engelking 2.1.12. A map is continuous exactly when every point has a neighbourhood
on which the restriction of the map is continuous (continuity is a local property). -/
theorem continuous_iff_forall_exists_isNbhd_continuous_domRestrict
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) :
    Continuous f ↔
      ∀ x : X, ∃ U : Set X, IsNbhd x U ∧ Continuous (U.domRestrict f) := by
  constructor
  · -- A continuous map restricts continuously to the whole space, which is a neighbourhood.
    intro hf x
    exact ⟨univ, ⟨isOpen_univ, mem_univ x⟩, hf.comp continuous_subtype_val⟩
  · -- Continuity at each point follows from continuity on an open neighbourhood of it.
    intro h
    rw [continuous_iff_continuousAt]
    intro x
    obtain ⟨U, ⟨hUo, hxU⟩, hc⟩ := h x
    exact (continuousOn_iff_continuous_domRestrict.2 hc).continuousAt (hUo.mem_nhds hxU)

end Engelking
