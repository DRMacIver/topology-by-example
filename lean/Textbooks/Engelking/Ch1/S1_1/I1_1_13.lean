import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

/-- Engelking 1.1.13. Taking closures preserves local finiteness of an indexed family of sets:
if `{A s}` is locally finite, then so is `{closure (A s)}`. -/
theorem locallyFiniteFamily_closure {X : Type*} [TopologicalSpace X] {S : Type*}
    {A : S → Set X} (h : LocallyFiniteFamily A) :
    LocallyFiniteFamily (fun s => closure (A s)) := by
  -- The same neighbourhood works: if an open set meets the closure of `A s`,
  -- it already meets `A s`, so the index set can only shrink.
  intro x
  obtain ⟨U, hU, hfin⟩ := h x
  refine ⟨U, hU, hfin.subset ?_⟩
  rintro s ⟨y, hyU, hy⟩
  exact mem_closure_iff.1 hy U hU.1 hyU

/-- Engelking 1.1.13. Taking closures preserves discreteness of an indexed family of sets:
if `{A s}` is discrete, then so is `{closure (A s)}`. -/
theorem discreteFamily_closure {X : Type*} [TopologicalSpace X] {S : Type*}
    {A : S → Set X} (h : DiscreteFamily A) :
    DiscreteFamily (fun s => closure (A s)) := by
  -- Same neighbourhood as for `A`; the index set for the closures is contained in
  -- the index set for `A`, and a subset of a subsingleton is a subsingleton.
  intro x
  obtain ⟨U, hU, hsub⟩ := h x
  refine ⟨U, hU, hsub.anti ?_⟩
  rintro s ⟨y, hyU, hy⟩
  exact mem_closure_iff.1 hy U hU.1 hyU

end Engelking
