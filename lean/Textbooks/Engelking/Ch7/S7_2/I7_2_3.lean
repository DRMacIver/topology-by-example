import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_1.I7_1_5
import Engelking.Ch7.S7_1.I7_1_7
import Engelking.Ch7.S7_2.I7_2_2
open Set Topology
namespace Engelking

universe u

/-! ### Helpers -/

/-- A functionally open set is open. -/
private theorem isOpen_of_fo_7_2_3 {Y : Type*} [TopologicalSpace Y] {A : Set Y}
    (h : IsFunctionallyOpen A) : IsOpen A := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 h
  exact isOpen_compl_singleton.preimage hg

/-- A space with no points has covering dimension at most `n`. -/
private theorem dimLE_of_isEmpty_7_2_3 {Y : Type u} [TopologicalSpace Y] [IsEmpty Y] (n : ℤ) :
    DimLE n Y := by
  intro k U _
  refine ⟨0, fun j => j.elim0, ⟨?_, fun j => j.elim0⟩, fun t => t.elim0, ?_⟩
  · unfold IsCover
    exact Set.eq_univ_of_forall fun y => isEmptyElim y
  · intro F _
    ext y
    constructor <;> intro _ <;> exact isEmptyElim y

/-- A cover indexed by `ULift (Fin k)` is a cover iff its reindexing by `Fin k` is. -/
private theorem isCover_ulift_iff_7_2_3 {Y : Type u} {k : ℕ} (A : ULift.{u} (Fin k) → Set Y) :
    IsCover A ↔ IsCover (fun i : Fin k => A ⟨i⟩) := by
  rw [isCover_iff_forall_exists, isCover_iff_forall_exists]
  constructor
  · intro h x
    obtain ⟨j, hj⟩ := h x
    exact ⟨j.down, hj⟩
  · intro h x
    obtain ⟨i, hi⟩ := h x
    exact ⟨⟨i⟩, hi⟩

/-- Shrinking the sets of an order bound keeps the order bound. -/
private theorem orderLE_mono_7_2_3 {Y S : Type*} {A B : S → Set Y} {n : ℤ} (h : OrderLE A n)
    (hBA : ∀ s, B s ⊆ A s) : OrderLE B n := by
  intro F hF
  exact Set.eq_empty_of_subset_empty ((Set.iInter₂_mono fun s _ => hBA s).trans (h F hF).subset)

/-- Reindexing an order bound from `ULift (Fin k)` to `Fin k`. -/
private theorem orderLE_ulift_7_2_3 {Y : Type u} {k : ℕ} {V : ULift.{u} (Fin k) → Set Y} {n : ℤ}
    (h : OrderLE V n) : OrderLE (fun i : Fin k => V ⟨i⟩) n := by
  intro F hF
  have hF' := h (F.map ⟨ULift.up, ULift.up_injective⟩) (by rwa [Finset.card_map])
  have e : (⋂ s ∈ F.map ⟨ULift.up, ULift.up_injective⟩, V s) = ⋂ s ∈ F, V ⟨s⟩ := by
    ext x
    simp
  rw [e] at hF'
  exact hF'

/-- Engelking 7.2.3. The locally finite sum theorem for covering dimension. If `X` is a normal space
and `F = {F_s}_{s ∈ S}` is a locally finite closed cover of `X` such that every member `F_s` has
covering dimension `≤ n`, then `dim X ≤ n`. The dimension of each member is taken with its subspace
topology. -/
theorem dimLE_of_isNormalSpace_locallyFinite_closed_cover {X : Type u} [TopologicalSpace X]
    {S : Type*} (hX : IsNormalSpace X) (F : S → Set X) (hcov : IsClosedCover F)
    (hlf : LocallyFiniteFamily F) (n : ℤ) (hF : ∀ s, DimLE n ↥(F s)) :
    DimLE n X := by
  classical
  by_cases hn : 0 ≤ n
  · lift n to ℕ using hn
    intro k U hU
    have hUc : IsCover (fun i : ULift.{u} (Fin k) => U i.down) :=
      (isCover_ulift_iff_7_2_3 _).2 hU.1
    have hUo : IsOpenCover (fun i : ULift.{u} (Fin k) => U i.down) :=
      ⟨hUc, fun i => isOpen_of_fo_7_2_3 (hU.2 i.down)⟩
    have hcov' : ⋃ s, F s = univ := hcov.1
    let Fi : ↥(Set.range F) → Set X := fun t => t.1
    have hFc : IsClosedCover Fi := by
      refine ⟨?_, fun t => ?_⟩
      · refine Set.eq_univ_of_forall fun x => ?_
        have hx : x ∈ ⋃ s, F s := by
          rw [hcov']
          exact mem_univ x
        obtain ⟨s, hs⟩ := mem_iUnion.1 hx
        exact mem_iUnion.2 ⟨⟨F s, mem_range_self s⟩, hs⟩
      · obtain ⟨s, hs⟩ := t.2
        show IsClosed t.1
        rw [← hs]
        exact hcov.2 s
    have hFlf : LocallyFiniteFamily Fi := by
      intro x
      obtain ⟨V, hVn, hfin⟩ := hlf x
      refine ⟨V, hVn, (hfin.image (fun s => (⟨F s, mem_range_self s⟩ : ↥(Set.range F)))).subset ?_⟩
      rintro ⟨_, s, rfl⟩ hne
      exact ⟨s, hne, rfl⟩
    have hdim : ∀ t : ↥(Set.range F), dim ↥(Fi t) ≤ ((n : ℤ) : WithTop ℤ) := by
      intro t
      obtain ⟨s, hs⟩ := t.2
      show dim ↥(t.1) ≤ _
      rw [← hs]
      exact (dim_le_iff _ n).2 (hF s)
    have hmeet : ∀ t : ↥(Set.range F),
        {i : ULift.{u} (Fin k) | (Fi t ∩ (fun j : ULift.{u} (Fin k) => U j.down) i).Nonempty}.Finite :=
      fun t => Set.toFinite _
    obtain ⟨V, hVsh, hVord⟩ :=
      exists_isOpenShrinking_orderLE_of_locallyFinite_closed_cover hX
        (fun j : ULift.{u} (Fin k) => U j.down) hUo Fi hFc hFlf n hdim hmeet
    obtain ⟨hVo, hVsub⟩ := isOpenShrinking_iff.1 hVsh
    have hVf : IsOpenCover (fun i : Fin k => V ⟨i⟩) :=
      ⟨(isCover_ulift_iff_7_2_3 V).1 hVo.1, fun i => hVo.2 ⟨i⟩⟩
    obtain ⟨_, W, _, _, hWsh, hWfo, _⟩ :=
      exists_shrinkings_of_isOpenCover_of_isNormalSpace hX k (fun i : Fin k => V ⟨i⟩) hVf
    refine ⟨k, W, ⟨hWsh.1, hWfo⟩, fun i => ⟨i, (hWsh.2 i).trans (hVsub ⟨i⟩)⟩, ?_⟩
    exact orderLE_mono_7_2_3 (orderLE_ulift_7_2_3 hVord) (fun i => hWsh.2 i)
  · have hemp : ∀ s, IsEmpty ↥(F s) := fun s =>
      (dimLE_neg_one_iff _).1 (dimLE_of_le (m := -1) (hF s) (by omega))
    have hcov' : ⋃ s, F s = univ := hcov.1
    have : IsEmpty X := ⟨fun x => by
      have hx : x ∈ ⋃ s, F s := by
        rw [hcov']
        exact mem_univ x
      obtain ⟨s, hs⟩ := mem_iUnion.1 hx
      exact (hemp s).false ⟨x, hs⟩⟩
    exact dimLE_of_isEmpty_7_2_3 n

end Engelking
