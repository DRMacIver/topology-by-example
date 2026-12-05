import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.10.33. A closed subspace of a sequentially compact space is sequentially compact. -/
theorem isSequentiallyCompactSpace_of_isClosed {X : Type u} [TopologicalSpace X]
    (hX : IsSequentiallyCompactSpace X) (M : Set X) (hM : IsClosed M) :
    IsSequentiallyCompactSpace M := by
  -- A sequence in the closed set `M` is a sequence in `X`; a subsequence converges to some `a`
  -- in `X`, and `a` lies in `M` because `M` is closed.
  obtain ⟨_, hsc⟩ := isSequentiallyCompactSpace_iff.1 hX
  refine isSequentiallyCompactSpace_iff.2 ⟨inferInstance, ⟨?_⟩⟩
  intro x _
  obtain ⟨a, -, φ, hφ, hlim⟩ := hsc.isSeqCompact_univ (x := fun n => (x n : X)) (fun n => mem_univ _)
  have ha : a ∈ M := hM.mem_of_tendsto hlim (Filter.Eventually.of_forall fun n => (x (φ n)).2)
  exact ⟨⟨a, ha⟩, mem_univ _, φ, hφ, tendsto_subtype_rng.2 hlim⟩

end Engelking
