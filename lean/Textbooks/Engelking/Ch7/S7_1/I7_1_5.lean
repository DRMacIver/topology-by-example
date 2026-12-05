import Engelking.Glossary.Ch7
import Engelking.Ch1.S1_5.I1_5_14
import Engelking.Ch7.S7_1.I7_1_4
open Set Topology
namespace Engelking

universe u

/-! Helpers. A swelling `V` of the complements `(U i)ᶜ` of a cover gives the closed shrinking
`F i = (V i)ᶜ`; the rest is bookkeeping with covers. -/

/-- A functionally closed set is closed. -/
private theorem shrink75_isClosed {X : Type u} [TopologicalSpace X] {A : Set X}
    (h : IsFunctionallyClosed A) : IsClosed A := by
  obtain ⟨f, hf, rfl⟩ := h
  exact isClosed_singleton.preimage hf

/-- Enlarging the members of a cover keeps it a cover. -/
private theorem shrink75_isCover_of_subset {S : Type*} {X : Type u} (A B : S → Set X)
    (hA : IsCover A) (hAB : ∀ s, A s ⊆ B s) : IsCover B := by
  unfold IsCover at hA ⊢
  refine Set.eq_univ_of_forall fun x => ?_
  have hx : x ∈ ⋃ s, A s := by
    rw [hA]
    exact Set.mem_univ x
  obtain ⟨s, hs⟩ := Set.mem_iUnion.1 hx
  exact Set.mem_iUnion.2 ⟨s, hAB s hs⟩

/-- If `V` is a swelling of the complements of a cover `U`, then the complements of `V` form a
cover shrinking `U`. -/
private theorem shrink75_compl_of_swelling {X : Type u} [TopologicalSpace X] {k : ℕ}
    (U : Fin k → Set X) (hcov : IsCover U) (V : Fin k → Set X)
    (hV : IsSwelling (fun i => (U i)ᶜ) V) :
    IsCover (fun i => (V i)ᶜ) ∧ ∀ i, (V i)ᶜ ⊆ U i := by
  have hsub : ∀ i, (V i)ᶜ ⊆ U i := fun i x hx => by
    by_contra hu
    exact hx (hV.1 i hu)
  refine ⟨?_, hsub⟩
  have h0 : ⋂ i ∈ (Finset.univ : Finset (Fin k)), (fun i => (U i)ᶜ) i = ∅ := by
    unfold IsCover at hcov
    simp only [Finset.mem_univ, Set.iInter_true]
    rw [← Set.compl_iUnion, hcov, compl_univ]
  have h1 : ⋂ i ∈ (Finset.univ : Finset (Fin k)), V i = ∅ := (hV.2 Finset.univ).1 h0
  have h2 : ⋂ i, V i = ∅ := by simpa using h1
  unfold IsCover
  show ⋃ i, (V i)ᶜ = univ
  rw [← Set.compl_iInter, h2, compl_empty]

/-- Engelking 7.1.5. A finite functionally open cover of a topological space has a functionally closed
shrinking and a functionally open shrinking, nested so that each functionally closed member lies in the
corresponding functionally open member, whose closure lies in the original cover member. -/
theorem exists_shrinkings_of_isFunctionallyOpenCover {X : Type u} [TopologicalSpace X]
    (k : ℕ) (U : Fin k → Set X) (hU : IsFunctionallyOpenCover U) :
    ∃ F W : Fin k → Set X,
      IsShrinking U F ∧ (∀ i, IsFunctionallyClosed (F i)) ∧
      IsShrinking U W ∧ (∀ i, IsFunctionallyOpen (W i)) ∧
      ∀ i, F i ⊆ W i ∧ W i ⊆ closure (W i) ∧ closure (W i) ⊆ U i := by
  obtain ⟨V, hV, hVo⟩ := exists_swelling_isFunctionallyOpen_of_isFunctionallyClosed
    (fun i => (U i)ᶜ) (fun i => hU.2 i)
  obtain ⟨hFc, hFU⟩ := shrink75_compl_of_swelling U hU.1 V hV
  obtain ⟨W, hW, hWo, hWcl⟩ :=
    exists_swelling_isFunctionallyOpen_closure_subset_of_isFunctionallyClosed
      (fun i => (V i)ᶜ) U (fun i => hVo i) hU.2 hFU
  exact ⟨fun i => (V i)ᶜ, W, ⟨hFc, hFU⟩, fun i => hVo i,
    ⟨shrink75_isCover_of_subset _ _ hFc hW.1, fun i => subset_closure.trans (hWcl i)⟩, hWo,
    fun i => ⟨hW.1 i, subset_closure, hWcl i⟩⟩

/-- Engelking 7.1.5. The same conclusion holds for a finite open cover of a normal space: it has a
functionally closed shrinking and a functionally open shrinking, nested as above. -/
theorem exists_shrinkings_of_isOpenCover_of_isNormalSpace {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (k : ℕ) (U : Fin k → Set X) (hU : IsOpenCover U) :
    ∃ F W : Fin k → Set X,
      IsShrinking U F ∧ (∀ i, IsFunctionallyClosed (F i)) ∧
      IsShrinking U W ∧ (∀ i, IsFunctionallyOpen (W i)) ∧
      ∀ i, F i ⊆ W i ∧ W i ⊆ closure (W i) ∧ closure (W i) ⊆ U i := by
  obtain ⟨V, hV, hVo⟩ := exists_swelling_isFunctionallyOpen_of_isClosed_of_isNormalSpace hX
    (fun i => (U i)ᶜ) (fun i => (hU.2 i).isClosed_compl)
  obtain ⟨hFc, hFU⟩ := shrink75_compl_of_swelling U hU.1 V hV
  obtain ⟨W, hW, hWo, hWcl⟩ :=
    exists_swelling_isFunctionallyOpen_closure_subset_of_isClosed_of_isNormalSpace hX
      (fun i => (V i)ᶜ) U (fun i => shrink75_isClosed (A := (V i)ᶜ) (hVo i)) hU.2 hFU
  exact ⟨fun i => (V i)ᶜ, W, ⟨hFc, hFU⟩, fun i => hVo i,
    ⟨shrink75_isCover_of_subset _ _ hFc hW.1, fun i => subset_closure.trans (hWcl i)⟩, hWo,
    fun i => ⟨hW.1 i, subset_closure, hWcl i⟩⟩

end Engelking
