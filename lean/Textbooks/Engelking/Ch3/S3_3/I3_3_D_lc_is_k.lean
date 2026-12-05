import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- A locally compact space in Engelking's sense is Hausdorff: its compact closures are Hausdorff
subspaces, and these separate points. -/
private theorem t2Space_of_isLocallyCompactSpace' {X : Type u} [TopologicalSpace X]
    (h : IsLocallyCompactSpace X) : T2Space X := by
  refine ⟨fun x y hxy => ?_⟩
  -- Take a neighbourhood `U` of `x` whose closure `K` is a compact Hausdorff subspace.
  obtain ⟨U, ⟨hUo, hxU⟩, hc⟩ := h x
  have : T2Space ↥(closure U) := (isCompactSpace_iff.1 hc).1
  by_cases hy : y ∈ closure U
  · -- Both points lie in `K`: separate them inside the Hausdorff space `K`, then pull back.
    have hne : (⟨x, subset_closure hxU⟩ : ↥(closure U)) ≠ ⟨y, hy⟩ := by
      intro heq
      exact hxy (congrArg Subtype.val heq)
    obtain ⟨A, B, hA, hB, hxA, hyB, hAB⟩ := t2_separation hne
    obtain ⟨V, hV, hVA⟩ := isOpen_induced_iff.1 hA
    obtain ⟨W, hW, hWB⟩ := isOpen_induced_iff.1 hB
    have hxV : x ∈ V := by
      rw [← hVA] at hxA
      exact hxA
    have hyW : y ∈ W := by
      rw [← hWB] at hyB
      exact hyB
    refine ⟨U ∩ V, W, hUo.inter hV, hW, ⟨hxU, hxV⟩, hyW, ?_⟩
    rw [Set.disjoint_left]
    rintro z ⟨hzU, hzV⟩ hzW
    have hzc : z ∈ closure U := subset_closure hzU
    have hzA : (⟨z, hzc⟩ : ↥(closure U)) ∈ A := by
      rw [← hVA]
      exact hzV
    have hzB : (⟨z, hzc⟩ : ↥(closure U)) ∈ B := by
      rw [← hWB]
      exact hzW
    exact Set.disjoint_left.1 hAB hzA hzB
  · -- `y` lies outside the closed set `K`, which separates it from the open set `U`.
    refine ⟨U, (closure U)ᶜ, hUo, isClosed_closure.isOpen_compl, hxU, hy, ?_⟩
    rw [Set.disjoint_left]
    intro z hzU hzc
    exact hzc (subset_closure hzU)

/-- Engelking 3.3.D.lc-is-k. A Hausdorff locally compact space is a k-space. The k-space
definition builds in the Hausdorff property, so the hypothesis `[T2Space X]` is kept explicit.
The statement follows the glossary's `IsLocallyCompactSpace` and `IsKSpace`. -/
theorem IsKSpace.of_isLocallyCompactSpace {X : Type u} [TopologicalSpace X]
    (h : IsLocallyCompactSpace X) : IsKSpace X := by
  have := t2Space_of_isLocallyCompactSpace' h
  exact isKSpace_of_isLocallyCompactSpace h

end Engelking
