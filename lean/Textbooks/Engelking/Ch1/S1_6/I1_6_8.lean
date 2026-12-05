import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.6.8. A cluster point of a finer filter `F'` is a cluster point of `F`. -/
theorem isFilterCluster_of_isFinerFilter_isFilterCluster {X : Type u} [TopologicalSpace X]
    {F F' : Set (Set X)} (_hF : IsEFilter F) (_hF' : IsEFilter F') (hfin : IsFinerFilter F' F)
    {x : X} (hx : IsFilterCluster F' x) : IsFilterCluster F x := by
  -- Every member of `F` is a member of the finer `F'`, so `x` lies in its closure.
  intro A hA
  exact hx A (hfin hA)

/-- Engelking 1.6.8. If `x` is a limit of a filter `F`, then `x` is a limit of every filter `F'`
finer than `F`. -/
theorem isFilterLimit_of_isFinerFilter_isFilterLimit {X : Type u} [TopologicalSpace X]
    {F F' : Set (Set X)} (_hF : IsEFilter F) (_hF' : IsEFilter F') (hfin : IsFinerFilter F' F)
    {x : X} (hx : IsFilterLimit F x) : IsFilterLimit F' x := by
  -- Each neighbourhood of `x` lies in `F`, hence in the finer `F'`.
  intro U hU
  exact hfin (hx U hU)

/-- Engelking 1.6.8. If `x` is a cluster point of a filter `F`, then there is a filter `F'`
finer than `F` having `x` as a limit. -/
theorem exists_isFinerFilter_isFilterLimit_of_isFilterCluster {X : Type u} [TopologicalSpace X]
    {F : Set (Set X)} (hF : IsEFilter F) {x : X} (hx : IsFilterCluster F x) :
    ∃ F' : Set (Set X), IsEFilter F' ∧ IsFinerFilter F' F ∧ IsFilterLimit F' x := by
  -- Work with the Mathlib filter `f` of `F`. The filter `f ⊓ 𝓝 x` is finer than `f`,
  -- consists of sets meeting the neighbourhood filter of `x`, and converges to `x`.
  obtain ⟨f, hf, rfl⟩ := isEFilter_iff.1 hF
  have hc : ClusterPt x f := (isFilterCluster_setOf_mem_iff f).1 hx
  have hc' : Filter.NeBot (f ⊓ nhds x) := by
    rw [inf_comm]
    exact hc
  refine ⟨{A | A ∈ f ⊓ nhds x}, isEFilter_setOf_mem _, ?_, ?_⟩
  · exact (isFinerFilter_setOf_mem_iff _ _).2 inf_le_left
  · exact (isFilterLimit_setOf_mem_iff _).2 inf_le_right

end Engelking
