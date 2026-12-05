import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_1.I7_1_4
import Engelking.Ch7.S7_1.I7_1_5
open Set Topology
namespace Engelking

universe u

/-! Helpers. Functional openness is closed under finite unions and contains `∅`; an order bound
passes to a family dominated by the original one, and to a swelling of it. -/

/-- The empty set is functionally open (it is the preimage of `{0}ᶜ` under the zero function). -/
private theorem fo_empty' {X : Type u} [TopologicalSpace X] : IsFunctionallyOpen (∅ : Set X) :=
  isFunctionallyOpen_iff_exists_real.2 ⟨fun _ => 0, continuous_const, by ext x; simp⟩

/-- A set which is either a functionally open set or `∅` is functionally open. -/
private theorem fo_ite' {X : Type u} [TopologicalSpace X] (p : Prop) [Decidable p] {A : Set X}
    (hA : IsFunctionallyOpen A) : IsFunctionallyOpen (if p then A else ∅) := by
  split_ifs
  · exact hA
  · exact fo_empty'

/-- A finite union of functionally open sets is functionally open: the sum of squares of
the defining functions vanishes exactly where all of them vanish. -/
private theorem fo_iUnion' {X : Type u} [TopologicalSpace X] {ι : Type*} [Fintype ι]
    (A : ι → Set X) (hA : ∀ i, IsFunctionallyOpen (A i)) : IsFunctionallyOpen (⋃ i, A i) := by
  choose g hg hAg using fun i => isFunctionallyOpen_iff_exists_real.1 (hA i)
  refine isFunctionallyOpen_iff_exists_real.2 ⟨fun x => ∑ i, (g i x) ^ 2,
    by fun_prop, ?_⟩
  ext x
  simp only [hAg, mem_iUnion, mem_preimage, mem_compl_iff, mem_singleton_iff]
  constructor
  · rintro ⟨i, hi⟩ hsum
    have hall := (Finset.sum_eq_zero_iff_of_nonneg fun j _ => sq_nonneg (g j x)).1 hsum
    exact hi (by simpa using hall i (Finset.mem_univ i))
  · intro hsum
    by_contra hall
    push Not at hall
    apply hsum
    refine (Finset.sum_eq_zero_iff_of_nonneg fun j _ => sq_nonneg (g j x)).2 fun j _ => ?_
    rw [hall j]
    norm_num

/-- An order bound passes to a family whose members are contained in the original ones. -/
private theorem orderLE_of_subsets' {X S : Type*} {A B : S → Set X} {n : ℤ} (h : OrderLE A n)
    (hBA : ∀ s, B s ⊆ A s) : OrderLE B n := by
  intro F hF
  exact Set.eq_empty_of_subset_empty ((Set.iInter₂_mono fun s _ => hBA s).trans (h F hF).subset)

/-- A swelling preserves an order bound. -/
private theorem orderLE_of_swelling' {X S : Type*} {A B : S → Set X} {n : ℤ} (h : OrderLE A n)
    (hB : IsSwelling A B) : OrderLE B n :=
  fun F hF => (hB.2 F).1 (h F hF)

/-- Engelking 7.1.6. For a Tychonoff space `X` and a natural number `n`, the following are
equivalent: (i) `dim X ≤ n`; (ii) every finite functionally open cover of `X` has a functionally
open shrinking of order at most `n`; (iii) every finite functionally open cover of `X` has a
functionally closed shrinking of order at most `n`; (iv) every finite functionally open cover of
`X` has a finite functionally closed refinement of order at most `n`. -/
theorem dim_le_tfae_of_isTychonoff {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (n : ℕ) :
    [dim X ≤ ((n : ℤ) : WithTop ℤ),
     ∀ (k : ℕ) (U : Fin k → Set X), IsFunctionallyOpenCover U →
       ∃ V : Fin k → Set X, IsShrinking U V ∧ (∀ i, IsFunctionallyOpen (V i)) ∧
         OrderLE V (n : ℤ),
     ∀ (k : ℕ) (U : Fin k → Set X), IsFunctionallyOpenCover U →
       ∃ V : Fin k → Set X, IsShrinking U V ∧ (∀ i, IsFunctionallyClosed (V i)) ∧
         OrderLE V (n : ℤ),
     ∀ (k : ℕ) (U : Fin k → Set X), IsFunctionallyOpenCover U →
       ∃ (m : ℕ) (V : Fin m → Set X), IsFunctionallyClosedCover V ∧ IsRefinement V U ∧
         OrderLE V (n : ℤ)].TFAE := by
  -- the equivalences use no Tychonoff property, so the hypothesis is not needed
  have _hTychonoff : IsTychonoff X := hX
  tfae_have 1 → 2 := by
    intro hdim k U hU
    rw [dim_le_iff] at hdim
    obtain ⟨m, V, hV, href, hord⟩ := hdim k U hU
    have href' : ∀ j, ∃ i, V j ⊆ U i := href
    choose c hc using href'
    -- the shrinking takes the union of the refining sets assigned to each index
    refine ⟨fun i => ⋃ j, if c j = i then V j else ∅, ⟨?_, fun i => ?_⟩,
      fun i => fo_iUnion' _ fun j => fo_ite' _ (hV.2 j), ?_⟩
    · unfold IsCover
      refine Set.eq_univ_of_forall fun x => ?_
      have hVc : ⋃ j, V j = univ := hV.1
      have hx : x ∈ ⋃ j, V j := by rw [hVc]; exact mem_univ x
      obtain ⟨j, hj⟩ := mem_iUnion.1 hx
      exact mem_iUnion.2 ⟨c j, mem_iUnion.2 ⟨j, by simpa using hj⟩⟩
    · show ⋃ j, (if c j = i then V j else ∅) ⊆ U i
      refine iUnion_subset fun j => ?_
      split_ifs with h
      · rw [← h]
        exact hc j
      · exact empty_subset _
    · intro S hS
      refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
      have hx' : ∀ i ∈ S, ∃ j, c j = i ∧ x ∈ V j := by
        intro i hi
        obtain ⟨j, hj⟩ := mem_iUnion.1 (mem_iInter₂.1 hx i hi)
        by_cases h : c j = i
        · exact ⟨j, h, by simpa [h] using hj⟩
        · simp [h] at hj
      obtain ⟨i0, hi0⟩ : S.Nonempty := Finset.card_pos.1 (by omega)
      obtain ⟨j0, -⟩ := hx' i0 hi0
      have : Nonempty (Fin m) := ⟨j0⟩
      choose! f hf using hx'
      have hinj : Set.InjOn f S := fun a ha b hb hab =>
        (hf a ha).1.symm.trans ((congrArg c hab).trans (hf b hb).1)
      have hcard : (n : ℤ) + 2 ≤ ((S.image f).card : ℤ) := by
        rw [Finset.card_image_of_injOn hinj]
        exact hS
      have hxV : x ∈ ⋂ j ∈ S.image f, V j := mem_iInter₂.2 fun j hj => by
        obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hj
        exact (hf i hi).2
      rw [hord _ hcard] at hxV
      exact notMem_empty x hxV
  tfae_have 2 → 3 := by
    intro hii k U hU
    obtain ⟨V, hVsh, hVo, hVord⟩ := hii k U hU
    obtain ⟨F, -, hFs, hFc, -⟩ :=
      exists_shrinkings_of_isFunctionallyOpenCover k V ⟨hVsh.1, hVo⟩
    exact ⟨F, ⟨hFs.1, fun i => (hFs.2 i).trans (hVsh.2 i)⟩, hFc,
      orderLE_of_subsets' hVord hFs.2⟩
  tfae_have 3 → 4 := by
    intro hiii k U hU
    obtain ⟨F, hFs, hFc, hFord⟩ := hiii k U hU
    exact ⟨k, F, ⟨hFs.1, hFc⟩, fun j => ⟨j, hFs.2 j⟩, hFord⟩
  tfae_have 4 → 1 := by
    intro hiv
    rw [dim_le_iff]
    intro k U hU
    obtain ⟨m, F, hFc, hFref, hFord⟩ := hiv k U hU
    have hFref' : ∀ j, ∃ i, F j ⊆ U i := hFref
    choose c hc using hFref'
    -- a functionally open swelling of the closed refinement, with closures inside the members
    obtain ⟨G, hGs, hGo, hGcl⟩ :=
      exists_swelling_isFunctionallyOpen_closure_subset_of_isFunctionallyClosed F
        (fun j => U (c j)) hFc.2 (fun j => hU.2 (c j)) hc
    refine ⟨m, G, ⟨?_, hGo⟩, fun j => ⟨c j, subset_closure.trans (hGcl j)⟩,
      orderLE_of_swelling' hFord hGs⟩
    show ⋃ j, G j = univ
    have hFu : ⋃ j, F j = univ := hFc.1
    refine Set.eq_univ_of_forall fun x => ?_
    have hx : x ∈ ⋃ j, F j := by rw [hFu]; exact mem_univ x
    obtain ⟨j, hj⟩ := mem_iUnion.1 hx
    exact mem_iUnion.2 ⟨j, hGs.1 j hj⟩
  tfae_finish

end Engelking
