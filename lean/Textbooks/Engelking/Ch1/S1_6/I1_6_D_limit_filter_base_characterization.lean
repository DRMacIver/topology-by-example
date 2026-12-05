import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.6.D.limit-filter-base-characterization. For a filter-base `G` in a space `X`, a
point `x` is a limit of `G` exactly when every neighbourhood of `x` contains a member of `G`. -/
theorem mem_baseLim_iff_forall_exists_subset {X : Type u} [TopologicalSpace X]
    {G : Set (Set X)} (_hG : IsEFilterBase G) {x : X} :
    x ∈ baseLim G ↔ ∀ U : Set X, IsNbhd x U → ∃ B ∈ G, B ⊆ U := by
  -- `baseLim G` is the set of `x` with `IsBaseLimit G x`, so this is the glossary bridge.
  exact isBaseLimit_iff

end Engelking
