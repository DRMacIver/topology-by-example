import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.18. In a normal space, every point-finite open cover can be shrunk to an open
cover whose members have closures inside the corresponding members of the original cover. -/
theorem exists_isOpenCover_closure_subset_of_pointFinite {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) {S : Type*} (U : S → Set X)
    (hU : IsOpenCover U) (hpf : PointFinite U) :
    ∃ V : S → Set X, IsOpenCover V ∧ ∀ s, closure (V s) ⊆ U s := by
  -- Engelking's normality (`T₁` plus separation) gives Mathlib's `NormalSpace`.
  have : NormalSpace X := (isNormalSpace_iff.1 hX).2
  -- The book's Zorn argument on maximal shrinkings is exactly Mathlib's shrinking lemma
  -- (`exists_iUnion_eq_closure_subset`), applied to the whole space as the closed subset.
  obtain ⟨V, hVcover, hVopen, hVcl⟩ :=
    exists_iUnion_eq_closure_subset (u := U) (fun s => hU.2 s) hpf hU.1
  exact ⟨V, ⟨hVcover, hVopen⟩, hVcl⟩

end Engelking
