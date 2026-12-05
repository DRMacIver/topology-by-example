import Engelking.Glossary.Ch7
import Engelking.Ch1.S1_5.I1_5_18
open Set Topology
namespace Engelking

universe u

/-- Engelking 7.1.D.shrinking-normal-remark. The normal-space version of Theorem 7.1.5: for a finite open
cover `U = {U_i}_{i=1}^k` of a normal space `X` there are a closed shrinking `F` and an open shrinking `W`
of `U` such that `F_i ⊆ W_i ⊆ closure (W_i) ⊆ U_i` for every `i`. -/
theorem normal_finite_openCover_closed_open_shrinkings {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) {k : ℕ} (U : Fin k → Set X) (hU : IsOpenCover U) :
    ∃ F W : Fin k → Set X,
      IsShrinking U F ∧ IsShrinking U W ∧
        (∀ i, IsClosed (F i)) ∧ (∀ i, IsOpen (W i)) ∧
        ∀ i, F i ⊆ W i ∧ W i ⊆ closure (W i) ∧ closure (W i) ⊆ U i := by
  -- A finite family is point-finite, so Theorem 1.5.18 applies to it.
  have hpf : ∀ V : Fin k → Set X, PointFinite V := fun V x => Set.toFinite _
  -- First shrinking: an open cover `W` whose closures lie in `U`.
  obtain ⟨W, hWc, hWcl⟩ := exists_isOpenCover_closure_subset_of_pointFinite hX U hU (hpf U)
  -- Second shrinking of `W`: an open cover `V` whose closures lie in `W`.
  obtain ⟨V, hVc, hVcl⟩ := exists_isOpenCover_closure_subset_of_pointFinite hX W hWc (hpf W)
  have hWU : ∀ i, W i ⊆ U i := fun i => (subset_closure).trans (hWcl i)
  refine ⟨fun i => closure (V i), W, ?_, ?_, fun i => isClosed_closure, fun i => hWc.2 i,
    fun i => ⟨hVcl i, subset_closure, hWcl i⟩⟩
  · refine ⟨?_, fun i => (hVcl i).trans (hWU i)⟩
    apply eq_univ_of_forall
    intro x
    have hx : x ∈ ⋃ i, V i := by
      rw [hVc.1]
      exact mem_univ x
    obtain ⟨i, hi⟩ := mem_iUnion.1 hx
    exact mem_iUnion.2 ⟨i, subset_closure hi⟩
  · exact ⟨hWc.1, hWU⟩

end Engelking
