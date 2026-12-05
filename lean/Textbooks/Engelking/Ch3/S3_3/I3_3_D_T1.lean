import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.3.D.T1. Every locally compact space (in the sense of `IsLocallyCompactSpace`,
which includes the Hausdorff clause) is a T₁ space. -/
theorem t1Space_of_isLocallyCompactSpace {X : Type u} [TopologicalSpace X]
    (h : Engelking.IsLocallyCompactSpace X) :
    T1Space X := by
  refine ⟨fun x => ?_⟩
  -- A compact neighbourhood closure `K = closure U` is Hausdorff, hence T₁, so `{x}` is closed in `K`.
  -- The closure of `{x}` in `X` stays inside `K`, and there it agrees with the closure in `K`.
  obtain ⟨U, ⟨_, hxU⟩, hc⟩ := h x
  obtain ⟨hT2, hK⟩ := hc
  have := hT2
  have := hK
  have hx : x ∈ closure U := subset_closure hxU
  have hsing : closure ({⟨x, hx⟩} : Set (closure U)) = {⟨x, hx⟩} :=
    isClosed_singleton.closure_eq
  apply isClosed_of_closure_subset
  intro y hy
  have hyK : y ∈ closure U := closure_mono (singleton_subset_iff.2 hxU) hy
  have hmem : (⟨y, hyK⟩ : closure U) ∈ closure ({⟨x, hx⟩} : Set (closure U)) := by
    rw [closure_subtype]
    simpa using hy
  rw [hsing, mem_singleton_iff] at hmem
  rw [mem_singleton_iff]
  exact congrArg Subtype.val hmem

end Engelking
