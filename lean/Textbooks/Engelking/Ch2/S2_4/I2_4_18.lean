import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_4.I2_4_3
open Set Topology
namespace Engelking

universe u v

/-- Engelking 2.4.18. Let `g` be the continuous combination of compatible continuous mappings
`f_s : A_s → Y` of a cover `{A_s}` of `X`. Suppose that for every index in `S0` the restriction of
`f_s` to its image `f_s(A_s)` is a quotient mapping, and that the images `{f_s(A_s)}_{s ∈ S0}` form
either an open cover of `Y` or a locally finite closed cover of `Y`. Then `g` is a quotient
mapping. -/
theorem isQuotientMapping_combination_of_quotient_restrictions {S : Type*}
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (A : S → Set X) (hA : IsCover A)
    (f : ∀ s, A s → Y) (hf_cont : ∀ s, Continuous (f s)) (hcompat : AreCompatible A f)
    (g : X → Y) (hg : IsCombination A f g) (hg_cont : Continuous g)
    (S0 : Set S)
    (hS0_quot : ∀ s ∈ S0, IsQuotientMapping (Set.rangeFactorization (f s)))
    (hS0_cover :
      IsOpenCover (fun s : S0 => Set.range (f s)) ∨
        (IsClosedCover (fun s : S0 => Set.range (f s)) ∧
          LocallyFiniteFamily (fun s : S0 => Set.range (f s)))) :
    IsQuotientMapping g := by
  -- The cover, continuity and compatibility hypotheses are not needed for this argument.
  have _ := hA
  have _ := hf_cont
  have _ := hcompat
  -- Both cases of the hypothesis on `S0` give a cover of `Y` by the ranges `f_s(A_s)`, `s ∈ S0`.
  have hcov : (⋃ s : S0, Set.range (f s)) = univ :=
    hS0_cover.elim (fun h => h.1) (fun h => h.1.1)
  -- `g` is surjective: each point of `Y` lies in some `f_s(A_s)`, and `g` agrees with `f_s` on `A_s`.
  have hsurj : Function.Surjective g := by
    intro y
    have hy : y ∈ ⋃ s : S0, Set.range (f s) := by rw [hcov]; trivial
    obtain ⟨s, a, ha⟩ := mem_iUnion.1 hy
    exact ⟨a.1, (hg s a).trans ha⟩
  -- Coinduction: a set `U` with open (resp. closed) preimage is open (resp. closed), using that
  -- each restriction `f_s|A_s : A_s → f_s(A_s)` is quotient, plus the cover hypothesis.
  have hcoind : IsCoinducing g := by
    rcases hS0_cover with hopen | hclosed
    · have hRo : ∀ s : S0, IsOpen (Set.range (f s)) := fun s => hopen.2 s
      have hiff : ∀ U : Set Y, IsOpen (g ⁻¹' U) ↔ IsOpen U := by
        intro U
        refine ⟨fun hU => ?_, fun hU => hg_cont.isOpen_preimage U hU⟩
        have hsub : ∀ s : S0, IsOpen (Set.range (f s) ∩ U) := by
          intro s
          have hq := isQuotientMapping_iff.1 (hS0_quot s s.2)
          have hpre : IsOpen (Set.rangeFactorization (f s) ⁻¹'
              (Subtype.val ⁻¹' U : Set (Set.range (f s)))) := by
            have heq : Set.rangeFactorization (f s) ⁻¹' (Subtype.val ⁻¹' U : Set (Set.range (f s)))
                = Subtype.val ⁻¹' (g ⁻¹' U) := by
              ext a
              simp [Set.rangeFactorization, hg s a]
            rw [heq]
            exact hU.preimage continuous_subtype_val
          have hV : IsOpen (Subtype.val ⁻¹' U : Set (Set.range (f s))) :=
            hq.2.isCoinducing.isOpen_preimage.1 hpre
          have himg := (hRo s).isOpenMap_subtype_val _ hV
          rwa [Subtype.image_preimage_coe] at himg
        have h1 : (⋃ s : S0, Set.range (f s) ∩ U) = (⋃ s : S0, Set.range (f s)) ∩ U :=
          (Set.iUnion_inter _ _).symm
        rw [hcov, univ_inter] at h1
        rw [← h1]
        exact isOpen_iUnion hsub
      exact IsCoinducing.of_isOpen_preimage_iff_isOpen hiff
    · have hRc : ∀ s : S0, IsClosed (Set.range (f s)) := fun s => hclosed.1.2 s
      have hiff : ∀ F : Set Y, IsClosed (g ⁻¹' F) ↔ IsClosed F := by
        intro F
        refine ⟨fun hF => ?_, fun hF => hF.preimage hg_cont⟩
        have hsub : ∀ s : S0, IsClosed (Set.range (f s) ∩ F) := by
          intro s
          have hq := isQuotientMapping_iff.1 (hS0_quot s s.2)
          have hpre : IsClosed (Set.rangeFactorization (f s) ⁻¹'
              (Subtype.val ⁻¹' F : Set (Set.range (f s)))) := by
            have heq : Set.rangeFactorization (f s) ⁻¹' (Subtype.val ⁻¹' F : Set (Set.range (f s)))
                = Subtype.val ⁻¹' (g ⁻¹' F) := by
              ext a
              simp [Set.rangeFactorization, hg s a]
            rw [heq]
            exact hF.preimage continuous_subtype_val
          have hV : IsClosed (Subtype.val ⁻¹' F : Set (Set.range (f s))) :=
            hq.2.isCoinducing.isClosed_preimage.1 hpre
          have himg := (hRc s).isClosedMap_subtype_val _ hV
          rwa [Subtype.image_preimage_coe] at himg
        have hloc : LocallyFinite (fun s : S0 => Set.range (f s) ∩ F) :=
          (locallyFiniteFamily_iff.1 hclosed.2).subset fun s => inter_subset_left
        have h1 : (⋃ s : S0, Set.range (f s) ∩ F) = (⋃ s : S0, Set.range (f s)) ∩ F :=
          (Set.iUnion_inter _ _).symm
        rw [hcov, univ_inter] at h1
        rw [← h1]
        exact hloc.isClosed_iUnion hsub
      exact IsCoinducing.of_isClosed_preimage_iff_isClosed hiff
  exact isQuotientMapping_iff.2 ⟨hg_cont, ⟨hcoind, hsurj⟩⟩

end Engelking
