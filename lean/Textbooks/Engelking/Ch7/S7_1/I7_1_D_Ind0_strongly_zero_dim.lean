import Engelking.Glossary.Ch7
import Engelking.Ch6.S6_2.I6_2_4
open Set Topology
namespace Engelking

universe u

/-- The levels of `Ind` start at `-1`, so `Ind X` is never below `-1`. -/
private lemma neg_one_le_Ind' {X : Type u} [TopologicalSpace X] :
    ((-1 : ℤ) : WithTop ℤ) ≤ Ind X := by
  unfold Ind levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- `Ind X ≤ 0` says that every closed set is separated from the complement of any open set
containing it by a clopen set: the level-`0` condition on the frontiers is emptiness. -/
private lemma Ind_le_zero_iff' {X : Type u} [TopologicalSpace X] :
    Ind X ≤ ((0 : ℤ) : WithTop ℤ) ↔ ∀ A V : Set X, IsClosed A → IsOpen V → A ⊆ V →
      ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ U ⊆ V := by
  have h : Ind X ≤ ((0 : ℤ) : WithTop ℤ) ↔ IndLargeLEShift (0 + 1) X := by
    simpa using Ind_le_iff X 0
  rw [h]
  constructor
  · intro H A V hA hV hAV
    obtain ⟨U, _, hAU, hUV, hE⟩ := H A V hA hV hAV
    have hE' : IsEmpty (frontier U) := hE
    exact ⟨U, isClopen_iff_frontier_eq_empty.2 (Set.isEmpty_coe_sort.1 hE'), hAU, hUV⟩
  · intro H A V hA hV hAV
    obtain ⟨U, hU, hAU, hUV⟩ := H A V hA hV hAV
    exact ⟨U, hU.isOpen, hAU, hUV, Set.isEmpty_coe_sort.2 (isClopen_iff_frontier_eq_empty.1 hU)⟩

/-- A value of `WithTop ℤ` that is at least `-1`, different from `-1` and at most `0` is `0`. -/
private lemma eq_zero_of_bounds (I : WithTop ℤ) (h1 : ((-1 : ℤ) : WithTop ℤ) ≤ I)
    (h2 : I ≠ ((-1 : ℤ) : WithTop ℤ)) (h3 : I ≤ ((0 : ℤ) : WithTop ℤ)) :
    I = ((0 : ℤ) : WithTop ℤ) := by
  induction I using WithTop.recTopCoe with
  | top => exact absurd h3 (WithTop.not_top_le_coe _)
  | coe m =>
    rw [WithTop.coe_le_coe] at h1 h3
    have hm1 : m ≠ -1 := fun h => h2 (by rw [h])
    have hm0 : m = 0 := by omega
    rw [hm0]

theorem Ind_eq_zero_iff_isStronglyZeroDimensional {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) :
    Ind X = ((0 : ℤ) : WithTop ℤ) ↔ IsStronglyZeroDimensional X := by
  have hT4 : T4Space X := isNormalSpace_iff_t4Space.1 hX
  have : NormalSpace X := hT4.toNormalSpace
  have hTych : IsTychonoff X := isTychonoff_iff_t35Space.2 inferInstance
  constructor
  · intro hInd
    have hsep := Ind_le_zero_iff'.1 hInd.le
    have hne : Nonempty X := by
      by_contra hc
      have hE : IsEmpty X := not_nonempty_iff.1 hc
      have h := (Ind_eq_neg_one_iff X).2 hE
      rw [hInd] at h
      norm_num at h
    refine (isStronglyZeroDimensional_iff_clopen_between hne hTych).2 ?_
    intro A B hAB
    obtain ⟨f, hfc, hA0, hB1⟩ := hAB
    have hFc : IsClosed {x | f x = 0} := isClosed_eq hfc continuous_const
    have hVo : IsOpen (f ⁻¹' {1}ᶜ) := hfc.isOpen_preimage _ isOpen_compl_singleton
    have h01 : (0 : unitInterval) ≠ 1 := by
      intro h
      have := congrArg Subtype.val h
      norm_num at this
    have hsub : {x | f x = 0} ⊆ f ⁻¹' {1}ᶜ := fun x hx => by
      show f x ≠ 1
      intro h1
      exact h01 (hx.symm.trans h1)
    obtain ⟨U, hUc, hFU, hUV⟩ := hsep {x | f x = 0} (f ⁻¹' {1}ᶜ) hFc hVo hsub
    refine ⟨U, hUc, fun x hx => hFU (hA0 x hx), fun x hxU hxB => ?_⟩
    have hx1 : f x ∈ ({1}ᶜ : Set unitInterval) := hUV hxU
    exact hx1 (hB1 x hxB)
  · intro hSZD
    have hne : Nonempty X := hSZD.1
    have hsep : ∀ A V : Set X, IsClosed A → IsOpen V → A ⊆ V →
        ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ U ⊆ V := by
      intro A V hA hV hAV
      have hVc : IsClosed Vᶜ := hV.isClosed_compl
      have hdisj : Disjoint A Vᶜ := by
        rw [Set.disjoint_compl_right_iff_subset]
        exact hAV
      obtain ⟨g, hg0, hg1, hgI⟩ := exists_continuous_zero_one_of_isClosed hA hVc hdisj
      have hcont : Continuous (fun x => (⟨g x, hgI x⟩ : unitInterval)) :=
        Continuous.subtype_mk g.continuous _
      have hCS : CompletelySeparated A Vᶜ := by
        refine ⟨fun x => ⟨g x, hgI x⟩, hcont, fun x hx => ?_, fun x hx => ?_⟩
        · apply Subtype.ext
          show g x = 0
          exact hg0 hx
        · apply Subtype.ext
          show g x = 1
          exact hg1 hx
      obtain ⟨U, hUc, hAU, hUB⟩ :=
        (isStronglyZeroDimensional_iff_clopen_between hne hTych).1 hSZD A Vᶜ hCS
      refine ⟨U, hUc, hAU, fun x hx => ?_⟩
      have := hUB hx
      simpa using this
    have hle : Ind X ≤ ((0 : ℤ) : WithTop ℤ) := Ind_le_zero_iff'.2 hsep
    have h2 : Ind X ≠ ((-1 : ℤ) : WithTop ℤ) := by
      intro h
      obtain ⟨x⟩ := hne
      have hE := (Ind_eq_neg_one_iff X).1 h
      exact isEmptyElim x
    exact eq_zero_of_bounds (Ind X) neg_one_le_Ind' h2 hle

end Engelking
