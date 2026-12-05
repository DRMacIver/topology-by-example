import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

/-- If `x ∉ F` for a closed set `F` and `y ∈ F`, the separating family already tells the two
points apart: the image of `y` lies in the closure of the image of `F`, while the image of `x`
lies outside it. -/
private lemma exists_ne_of_not_mem_closed
    {X : Type*} [TopologicalSpace X]
    {S : Type*} {Y : S → Type*} [∀ s, TopologicalSpace (Y s)]
    {f : ∀ s, X → Y s} (hsep : FamilySeparatesPointsAndClosedSets f)
    {x y : X} {F : Set X} (hF : IsClosed F) (hx : x ∉ F) (hy : y ∈ F) :
    ∃ s, f s x ≠ f s y := by
  obtain ⟨s, hs⟩ := hsep x F hF hx
  refine ⟨s, fun h => hs ?_⟩
  rw [h]
  exact subset_closure ⟨y, hy, rfl⟩

/--Engelking 2.3.D.T0-separation. If `X` is a `T₀`-space, then every family of continuous
maps that separates points and closed sets also separates points. The proof uses that for two
distinct points some open set contains exactly one of them. -/
theorem familySeparatesPoints_of_t0_of_separatesPointsAndClosedSets
    {X : Type*} [TopologicalSpace X] [T0Space X]
    {S : Type*} {Y : S → Type*} [∀ s, TopologicalSpace (Y s)]
    (f : ∀ s, X → Y s) (hf : ∀ s, Continuous (f s))
    (hsep : FamilySeparatesPointsAndClosedSets f) :
    FamilySeparatesPoints f := by
  -- Continuity of the maps is not needed for this implication.
  have _keep := hf
  intro x y hne
  obtain ⟨U, hU, hxor⟩ := exists_isOpen_xor_mem hne
  by_cases hx : x ∈ U
  · have hy : y ∉ U := fun hy => by simp_all [Xor]
    exact exists_ne_of_not_mem_closed hsep hU.isClosed_compl
      (fun h => h hx) (fun h => hy h)
  · have hy : y ∈ U := by
      by_contra hy
      exact (by simp_all [Xor] : False)
    obtain ⟨s, hs⟩ := exists_ne_of_not_mem_closed hsep hU.isClosed_compl
      (fun h => h hy) (fun h => hx h)
    exact ⟨s, hs.symm⟩

end Engelking
