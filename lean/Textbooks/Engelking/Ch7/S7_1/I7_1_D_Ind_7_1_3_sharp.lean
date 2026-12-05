import Engelking.Glossary.Ch7
import Engelking.Ch6.S6_2.I6_2_20
import Engelking.Ch7.S7_1.I7_1_3
import Engelking.Ch7.S7_1.I7_1_D_Ind0_strongly_zero_dim
open Set Topology
namespace Engelking

universe u

/-- Helper: `Ind` never drops below `-1`. -/
private lemma sharp_ind_ge_neg_one (X : Type u) [TopologicalSpace X] :
    ((-1 : ℤ) : WithTop ℤ) ≤ Ind X := by
  unfold Ind levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- Helper: a homeomorphism `X ≃ₜ Y` with `Y` zero-dimensional makes `X` zero-dimensional. -/
private lemma sharp_isZD_of_homeo {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (hY : IsZeroDimensional Y) : IsZeroDimensional X := by
  obtain ⟨hne, ht1, hZ⟩ := isZeroDimensional_iff.1 hY
  obtain ⟨y⟩ := hne
  have hB := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 hZ
  have hB' := e.isInducing.isTopologicalBasis hB
  have hZ' : ZeroDimensionalSpace X := ZeroDimensionalSpace.of_isTopologicalBasis (by
    rintro U ⟨V, hV, rfl⟩
    exact hV.preimage e.continuous) hB'
  exact isZeroDimensional_iff.2 ⟨⟨e.symm y⟩, e.isEmbedding.t1Space, hZ'⟩

/-- Helper: strong zero-dimensionality is transported along a homeomorphism of Tychonoff spaces. -/
private lemma sharp_sz_of_homeo {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (hX : IsTychonoff X) (hY : IsTychonoff Y) (hSZ : IsStronglyZeroDimensional X) :
    IsStronglyZeroDimensional Y := by
  have hneX : Nonempty X := hSZ.1
  have hneY : Nonempty Y := ⟨e (Classical.choice hneX)⟩
  rw [isStronglyZeroDimensional_iff_clopen_between hneY hY]
  intro A B hAB
  obtain ⟨f, hf⟩ := hAB
  unfold Separates at hf
  obtain ⟨hfc, hf0, hf1⟩ := hf
  have hAB' : CompletelySeparated (e ⁻¹' A) (e ⁻¹' B) := by
    refine ⟨fun x => f (e x), ?_⟩
    unfold Separates
    exact ⟨hfc.comp e.continuous, fun x hx => hf0 (e x) hx, fun x hx => hf1 (e x) hx⟩
  obtain ⟨U, hUc, hAU, hUB⟩ :=
    (isStronglyZeroDimensional_iff_clopen_between hneX hX).1 hSZ _ _ hAB'
  refine ⟨e.symm ⁻¹' U, hUc.preimage e.symm.continuous, ?_, ?_⟩
  · intro y hy
    exact hAU (show e.symm y ∈ e ⁻¹' A by simpa using hy)
  · intro y hyU hyB
    exact hUB hyU (show e.symm y ∈ e ⁻¹' B by simpa using hyB)

/-- Helper: `Y` of Dowker's example is Tychonoff (it is a subspace of a compact Hausdorff product). -/
private lemma sharp_dowkerY_tychonoff (Q : Ordinal.{0} → Set unitInterval) :
    IsTychonoff ↥(dowkerY Q) := by
  have : CompactSpace OrdinalW := isCompactSpace_ordinalW.2
  have : T2Space OrdinalW := isCompactSpace_ordinalW.1
  exact isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 7.1.D.Ind-7.1.3-sharp. Theorem 7.1.3 (`Ind M ≤ Ind X` for closed subspaces `M` of
a normal space `X`) fails when closedness is weakened to normality of `M`: there is a normal space
`X` with a normal subspace `M` such that `Ind M` is not at most `Ind X`. This is taken from the
final part of Example 6.2.20 (cited, not proved here). -/
theorem exists_isNormalSpace_subspace_Ind_not_le :
    ∃ (X : Type u) (_ : TopologicalSpace X) (M : Set X),
      IsNormalSpace X ∧ IsNormalSpace ↥M ∧ ¬ (Ind ↥M ≤ Ind X) := by
  obtain ⟨Q, hQ⟩ := dowker_exists_sequence
  have hY := dowker_Y_zeroDimensional Q hQ
  have hYne : Nonempty ↥(dowkerY Q) := hY.1
  have hW : Small.{0} OrdinalW := by
    unfold OrdinalW
    infer_instance
  have hsmall : Small.{u} ↥(dowkerY Q) := small_lift _
  -- a copy `X` of Dowker's `Y` living in the universe `u`
  let X : Type u := Shrink.{u} ↥(dowkerY Q)
  let eX : ↥(dowkerY Q) ≃ₜ X := Shrink.homeomorph (dowkerY Q)
  have hXZD : IsZeroDimensional X := sharp_isZD_of_homeo eX.symm hY
  -- a compact Hausdorff (hence normal) zero-dimensional compactification `K.Y` of `X`
  obtain ⟨K, hKZD, -⟩ := exists_isZeroDimensional_compactification_weight hXZD _ rfl
  have hSZZ : IsStronglyZeroDimensional K.Y :=
    isStronglyZeroDimensional_of_isZeroDimensional_of_isLindelofSpace hKZD
      (isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩)
  have hKN : IsNormalSpace K.Y := isNormalSpace_iff_t4Space.2 inferInstance
  have hK0 : Ind K.Y = ((0 : ℤ) : WithTop ℤ) :=
    (Ind_eq_zero_iff_isStronglyZeroDimensional hKN).2 hSZZ
  obtain ⟨y0⟩ := hYne
  have hAne : (Set.range K.c).Nonempty := ⟨K.c (eX y0), Set.mem_range_self _⟩
  let eA : ↥(dowkerY Q) ≃ₜ ↥(Set.range K.c) := eX.trans K.isEmbedding.toHomeomorph
  have hPN : IsNormalSpace ↥(dowkerY Q) := dowker_Y_normal Q hQ
  have hAN : IsNormalSpace ↥(Set.range K.c) := by
    rw [isNormalSpace_iff_t4Space] at hPN ⊢
    exact eA.t4Space
  have hTyA : IsTychonoff ↥(Set.range K.c) := isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
  refine ⟨K.Y, inferInstance, Set.range K.c, hKN, hAN, ?_⟩
  intro h
  rw [hK0] at h
  -- the subspace `A = range K.c` has `Ind A ≤ 0`, hence `Ind A = 0` since `A` is non-empty
  have hAZ : Ind ↥(Set.range K.c) = ((0 : ℤ) : WithTop ℤ) := by
    have hge := sharp_ind_ge_neg_one ↥(Set.range K.c)
    have hne : Ind ↥(Set.range K.c) ≠ ((-1 : ℤ) : WithTop ℤ) := by
      intro he
      have : Nonempty ↥(Set.range K.c) := hAne.to_subtype
      obtain ⟨a⟩ := this
      exact ((Ind_eq_neg_one_iff _).1 he).false a
    generalize hI : Ind ↥(Set.range K.c) = I at h hge hne
    induction I using WithTop.recTopCoe with
    | top => simp at h
    | coe n =>
      have h1 : n ≤ 0 := WithTop.coe_le_coe.1 h
      have h2 : -1 ≤ n := WithTop.coe_le_coe.1 hge
      have h3 : n ≠ -1 := fun e => hne (by rw [e])
      have h4 : n = 0 := by omega
      rw [h4]
  have hASZ : IsStronglyZeroDimensional ↥(Set.range K.c) :=
    (Ind_eq_zero_iff_isStronglyZeroDimensional hAN).1 hAZ
  exact dowker_Y_not_stronglyZeroDimensional Q hQ
    (sharp_sz_of_homeo eA.symm hTyA (sharp_dowkerY_tychonoff Q) hASZ)

end Engelking
