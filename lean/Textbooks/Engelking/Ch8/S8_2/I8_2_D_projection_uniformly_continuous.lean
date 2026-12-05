import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

/-- Engelking 8.2.D.projection-uniformly-continuous. For a family of uniform spaces with uniformities `U s`,
each coordinate projection of the product uniformity onto the `s`-th factor is uniformly continuous. -/
theorem projection_isUniformlyContinuous {ι : Type*} {Z : ι → Type*}
    (U : ∀ s, Set (Set (Z s × Z s))) (hU : ∀ s, IsUniformity (U s)) (s : ι) :
    IsUniformlyContinuous (productUniformity U) (U s) (fun p : ∀ t, Z t => p s) := by
  classical
  -- Pick an arbitrary entourage in each factor; only the `s`-th one will matter.
  choose V0 hV0 using fun t => (hU t).nonempty
  intro W hW
  -- The cylinder over `{s}` whose `s`-th entourage is `W`.
  set C : Set ((∀ t, Z t) × (∀ t, Z t)) :=
    {p | ∀ t ∈ ({s} : Finset ι), (p.1 t, p.2 t) ∈ Function.update V0 s W t} with hCdef
  have hC : C ∈ productBase U :=
    mem_productBase.2 ⟨{s}, Function.update V0 s W, fun t => by
      by_cases h : t = s
      · subst h; simpa using hW
      · simpa [Function.update_of_ne h] using hV0 t, rfl⟩
  refine ⟨C, ?_, ?_⟩
  · exact ⟨(productBase_isBUBase hU).2.1 hC, C, hC, subset_rfl⟩
  · intro x x' hx
    have := hx s (Finset.mem_singleton_self s)
    simpa using this

end Engelking
