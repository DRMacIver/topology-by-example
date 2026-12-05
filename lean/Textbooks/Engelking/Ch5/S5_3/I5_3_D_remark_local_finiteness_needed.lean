import Engelking.Glossary.Ch5
import Engelking.Ch5.S5_3.I5_3_10
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.3.D.remark-local-finiteness-needed. For a `T₁`-space `X`, the family of all one-point
subsets of `X` (indexed by the points of `X`) is a cover of `X`. -/
theorem singletonFamily_isCover {X : Type u} [TopologicalSpace X] [T1Space X] :
    IsCover (fun x : X => ({x} : Set X)) := by
  unfold IsCover
  ext x
  simp

/-- Engelking 5.3.D.remark-local-finiteness-needed. For a `T₁`-space `X`, every one-point subset of `X`
is closed. -/
theorem singletonFamily_isClosed {X : Type u} [TopologicalSpace X] [T1Space X] (x : X) :
    IsClosed ({x} : Set X) := by
  exact isClosed_singleton

/-- Engelking 5.3.D.remark-local-finiteness-needed. For a `T₁`-space `X`, the family of all one-point
subsets of `X` is star-finite: each one-point set meets only finitely many members of the family. -/
theorem singletonFamily_isStarFinite {X : Type u} [TopologicalSpace X] [T1Space X] :
    IsStarFinite (fun x : X => ({x} : Set X)) := by
  unfold IsStarFinite
  intro s₀
  apply (Set.finite_singleton s₀).subset
  intro s hs
  simp only [Set.mem_ofPred_eq, Set.nonempty_def, Set.mem_inter_iff, Set.mem_singleton_iff] at hs
  simp only [Set.mem_singleton_iff]
  obtain ⟨y, hy1, hy2⟩ := hs
  exact hy1.symm.trans hy2

/-- Engelking 5.3.D.remark-local-finiteness-needed. For a `T₁`-space `X` and any cover `A` of `X`, the
family of all one-point subsets of `X` refines `A`: each one-point set lies in some member of `A`. -/
theorem singletonFamily_isRefinement {X : Type u} [TopologicalSpace X] [T1Space X] {S : Type*}
    (A : S → Set X) (hA : IsCover A) :
    IsRefinement (fun x : X => ({x} : Set X)) A := by
  unfold IsRefinement
  intro x
  have hcov : ⋃ s, A s = Set.univ := hA
  have hx : x ∈ ⋃ s, A s := by
    rw [hcov]
    exact Set.mem_univ x
  obtain ⟨s, hs⟩ := Set.mem_iUnion.mp hx
  exact ⟨s, Set.singleton_subset_iff.mpr hs⟩

end Engelking
