import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

universe u

/-- Engelking 4.4.12. If every open cover of a space `X` has a locally finite closed refinement,
then every open cover of `X` has a locally finite open refinement. Covers and refinements are
indexed families, as in `IsOpenCover`, `IsClosedCover` and `IsRefinement`. -/
theorem exists_locallyFiniteOpenRefinement_of_locallyFiniteClosedRefinement
    {X : Type u} [TopologicalSpace X]
    (hclosed : ∀ (S : Type u) (U : S → Set X), IsOpenCover U →
      ∃ (T : Type u) (F : T → Set X), IsClosedCover F ∧ IsRefinement F U ∧ LocallyFiniteFamily F) :
    ∀ (S : Type u) (U : S → Set X), IsOpenCover U →
      ∃ (T : Type u) (V : T → Set X), IsOpenCover V ∧ IsRefinement V U ∧ LocallyFiniteFamily V := by
  classical
  intro S U hU
  -- A locally finite closed refinement `A` of `U`, from the hypothesis.
  obtain ⟨T, A, hAcl, hAref, hAlf⟩ := hclosed S U hU
  have hcA : ⋃ t, A t = univ := hAcl.1
  have hAref' : ∀ t, ∃ s, A t ⊆ U s := hAref
  choose u hu using hAref'
  -- For each point `x`, an open neighbourhood `V x` meeting only finitely many `A t`.
  have hV : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {t | (W ∩ A t).Nonempty}.Finite := by
    intro x
    obtain ⟨N, ⟨hNo, hxN⟩, hfin⟩ := hAlf x
    exact ⟨N, hNo, hxN, hfin⟩
  choose V hVo hxV hVfin using hV
  have hVcov : IsOpenCover V :=
    ⟨eq_univ_of_forall fun x => mem_iUnion.2 ⟨x, hxV x⟩, hVo⟩
  -- A locally finite closed refinement `F` of the cover `{V x}`.
  obtain ⟨R, F, hFcl, hFref, hFlf⟩ := hclosed X V hVcov
  have hFc : ⋃ r, F r = univ := hFcl.1
  have hFref' : ∀ r, ∃ x, F r ⊆ V x := hFref
  choose gF hgF using hFref'
  have hFlM : LocallyFinite F := locallyFiniteFamily_iff.1 hFlf
  -- Each `F r` meets only finitely many `A t`.
  have hFfin : ∀ r, {t | (A t ∩ F r).Nonempty}.Finite := by
    intro r
    refine (hVfin (gF r)).subset ?_
    rintro t ⟨y, hyA, hyF⟩
    exact ⟨y, hgF r hyF, hyA⟩
  -- The open sets `W t`: complements of the unions of those `F r` that miss `A t`.
  have hW : ∀ t : T, ∃ W : Set X, IsOpen W ∧ A t ⊆ W ∧
      ∀ r : R, (W ∩ F r).Nonempty → (A t ∩ F r).Nonempty := by
    intro t
    let gt : R → Set X := fun r => if F r ∩ A t = ∅ then F r else ∅
    have hgt_sub : ∀ r, gt r ⊆ F r := by
      intro r
      by_cases h : F r ∩ A t = ∅
      · have : gt r = F r := by simp [gt, h]
        rw [this]
      · have : gt r = ∅ := by simp [gt, h]
        rw [this]
        exact empty_subset _
    have hgt_cl : ∀ r, IsClosed (gt r) := by
      intro r
      by_cases h : F r ∩ A t = ∅
      · have : gt r = F r := by simp [gt, h]
        rw [this]
        exact hFcl.2 r
      · have : gt r = ∅ := by simp [gt, h]
        rw [this]
        exact isClosed_empty
    have hgt_lf : LocallyFinite gt := hFlM.subset hgt_sub
    have hcl : IsClosed (⋃ r, gt r) := hgt_lf.isClosed_iUnion hgt_cl
    refine ⟨(⋃ r, gt r)ᶜ, hcl.isOpen_compl, ?_, ?_⟩
    · intro x hx
      rw [mem_compl_iff]
      intro hmem
      obtain ⟨r, hr⟩ := mem_iUnion.1 hmem
      have hne : (F r ∩ A t).Nonempty := ⟨x, hgt_sub r hr, hx⟩
      have hgr : gt r = ∅ := by simp [gt, Set.nonempty_iff_ne_empty.1 hne]
      rw [hgr] at hr
      simp at hr
    · rintro r ⟨y, hyW, hyF⟩
      by_contra hno
      have hempty : F r ∩ A t = ∅ := by
        rw [inter_comm]
        exact Set.not_nonempty_iff_eq_empty.1 hno
      have hgr : gt r = F r := by simp [gt, hempty]
      have hyU : y ∈ ⋃ r', gt r' := mem_iUnion.2 ⟨r, by rw [hgr]; exact hyF⟩
      exact hyW hyU
  choose W hWo hAW hWF using hW
  refine ⟨T, fun t => W t ∩ U (u t), ?_, ?_, ?_⟩
  · refine ⟨eq_univ_of_forall fun x => ?_, fun t => (hWo t).inter (hU.2 (u t))⟩
    have hx : x ∈ ⋃ t, A t := by
      rw [hcA]
      exact mem_univ x
    obtain ⟨t, hxt⟩ := mem_iUnion.1 hx
    exact mem_iUnion.2 ⟨t, hAW t hxt, hu t hxt⟩
  · intro t
    exact ⟨u t, inter_subset_right⟩
  · intro x
    obtain ⟨N, hN, hfinR⟩ := hFlf x
    refine ⟨N, hN, ?_⟩
    have hfinal : (⋃ r ∈ {r : R | (N ∩ F r).Nonempty}, {t | (A t ∩ F r).Nonempty}).Finite :=
      hfinR.biUnion fun r _ => hFfin r
    refine hfinal.subset ?_
    rintro t ⟨y, hyN, hyV⟩
    have hyF : y ∈ ⋃ r, F r := by
      rw [hFc]
      exact mem_univ y
    obtain ⟨r, hyr⟩ := mem_iUnion.1 hyF
    have hr : r ∈ {r : R | (N ∩ F r).Nonempty} := ⟨y, hyN, hyr⟩
    exact mem_iUnion₂.2 ⟨r, hr, hWF t r ⟨y, hyV.1, hyr⟩⟩

end Engelking
