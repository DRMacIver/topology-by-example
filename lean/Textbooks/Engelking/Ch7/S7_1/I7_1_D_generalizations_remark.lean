import Engelking.Glossary.Ch7
import Engelking.Ch6.S6_2.I6_2_5
import Engelking.Ch6.S6_2.I6_2_6
import Engelking.Ch6.S6_2.I6_2_11
import Engelking.Ch6.S6_2.I6_2_13
import Engelking.Ch7.S7_1.I7_1_1
import Engelking.Ch7.S7_1.I7_1_2
import Engelking.Ch7.S7_1.I7_1_3
import Engelking.Ch7.S7_1.I7_1_7
import Engelking.Ch7.S7_1.I7_1_8
open Set Topology
namespace Engelking

universe u

/-- Engelking 7.1.D.generalizations-remark. The zero-level case of Theorem 7.1.1: if a regular space `X`
has small inductive dimension at most `0`, then so does every subspace `M` of `X`. This is the
dimension-function form of the hereditary part of Theorem 6.2.11. -/
theorem ind_subspace_le_zero_of_ind_le_zero {X : Type u} [TopologicalSpace X] (hX : IsRegularSpace X)
    (hXind : ind X ≤ ((0 : ℤ) : WithTop ℤ)) (M : Set X) :
    ind ↥M ≤ ((0 : ℤ) : WithTop ℤ) := by
  exact (ind_subspace_le_ind hX M).trans hXind

/-- Engelking 7.1.D.generalizations-remark. The zero-level case of Theorem 7.1.2: for a normal space `X`,
`ind X ≤ 0` holds whenever `Ind X ≤ 0`. This is the dimension-function form of the comparison in
Theorem 6.2.6 (strongly zero-dimensional implies zero-dimensional). -/
theorem ind_le_zero_of_Ind_le_zero {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (hXInd : Ind X ≤ ((0 : ℤ) : WithTop ℤ)) :
    ind X ≤ ((0 : ℤ) : WithTop ℤ) := by
  exact (ind_le_Ind_of_isNormalSpace hX).trans hXInd

/-- Engelking 7.1.D.generalizations-remark. The zero-level case of Theorem 7.1.3: for a closed subspace `M`
of a normal space `X`, `Ind X ≤ 0` implies `Ind M ≤ 0`. -/
theorem Ind_closed_subspace_le_zero_of_Ind_le_zero {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (M : Set X) (hM : IsClosed M) (hXInd : Ind X ≤ ((0 : ℤ) : WithTop ℤ)) :
    Ind ↥M ≤ ((0 : ℤ) : WithTop ℤ) := by
  exact (Ind_closed_subspace_le hX M hM).trans hXInd

/-- Engelking 7.1.D.generalizations-remark. The zero-level case of Theorem 7.1.7 (conditions (i) and (ii)):
for a normal space `X`, `dim X ≤ 0` holds exactly when every open cover of `X` indexed by `Fin k` has an
open refinement indexed by `Fin m` of order at most `0`. -/
theorem dim_le_zero_iff_open_refinement_order_le_zero {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) :
    dim X ≤ ((0 : ℤ) : WithTop ℤ) ↔
      ∀ (k : ℕ) (U : Fin k → Set X), IsOpenCover U →
        ∃ (m : ℕ) (V : Fin m → Set X), IsOpenCover V ∧ IsRefinement V U ∧ OrderLE V 0 := by
  exact (tfae_dim_le_of_isNormalSpace hX 0 (by norm_num)).out 1 2

/-- Engelking 7.1.D.generalizations-remark. The form of Theorem 6.2.5 obtained from the zero-level case of
Theorem 7.1.7: a non-empty normal space `X` is strongly zero-dimensional exactly when every finite open cover
has a finite open refinement whose distinct members are disjoint. -/
theorem isStronglyZeroDimensional_iff_open_refinement_disjoint {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (hne : Nonempty X) :
    IsStronglyZeroDimensional X ↔
      ∀ (k : ℕ) (U : Fin k → Set X), IsOpenCover U →
        ∃ (m : ℕ) (V : Fin m → Set X), IsOpenCover V ∧ IsRefinement V U ∧
          ∀ i j : Fin m, i ≠ j → V i ∩ V j = ∅ := by
  exact isStronglyZeroDimensional_iff_finite_open_cover_refinement_disjoint hne hX

/-- Engelking 7.1.D.generalizations-remark. The zero-level case of Theorem 7.1.8 (the extension form):
if every continuous `f : M → I` extends continuously over a Tychonoff space `X`, then `dim X ≤ 0`
implies `dim M ≤ 0`. -/
theorem dim_subspace_le_zero_of_extendable {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (M : Set X)
    (hext : ∀ f : ↥M → unitInterval, Continuous f →
      ∃ g : X → unitInterval, Continuous g ∧ ∀ x : ↥M, g (x : X) = f x)
    (hXdim : dim X ≤ ((0 : ℤ) : WithTop ℤ)) :
    dim ↥M ≤ ((0 : ℤ) : WithTop ℤ) := by
  refine le_trans (dim_subspace_le_dim_of_forall_exists_extension hX M ?_) hXdim
  intro f
  obtain ⟨g, hg, hgf⟩ := hext f f.2
  exact ⟨⟨g, hg⟩, fun x => hgf x⟩

/-- A closed subspace of a normal space is normal (a closed embedding preserves normality). -/
private theorem isNormalSpace_closed_subtype_remark {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (F : Set X) (hF : IsClosed F) : IsNormalSpace ↥F := by
  obtain ⟨hT1, hN⟩ := isNormalSpace_iff.1 hX
  have := hT1
  have := hN
  exact isNormalSpace_iff.2 ⟨inferInstance, hF.isClosedEmbedding_subtypeVal.normalSpace⟩

/-- Engelking 7.1.D.generalizations-remark. The closed-subspace case of Theorem 7.1.8 at level zero: for a
closed subspace `M` of a normal space `X`, `dim X ≤ 0` implies `dim M ≤ 0`. This is the form of Theorem 6.2.11
that concerns closed subspaces of normal spaces. -/
theorem dim_closed_subspace_le_zero_of_normal {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (M : Set X) (hM : IsClosed M) (hXdim : dim X ≤ ((0 : ℤ) : WithTop ℤ)) :
    dim ↥M ≤ ((0 : ℤ) : WithTop ℤ) := by
  have hXcov := ((tfae_dim_le_of_isNormalSpace hX 0 (by norm_num)).out 1 2).mp hXdim
  have hMn : IsNormalSpace ↥M := isNormalSpace_closed_subtype_remark hX M hM
  refine ((tfae_dim_le_of_isNormalSpace hMn 0 (by norm_num)).out 1 2).mpr ?_
  intro k V hV
  have hc : ⋃ i, V i = univ := hV.1
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · -- an empty index set covers only the empty space, so `M` is empty
    have hE : IsEmpty ↥M := by
      constructor
      intro y
      have hy : (y : ↥M) ∈ ⋃ i : Fin 0, V i := by rw [hc]; exact mem_univ y
      simp at hy
    refine ⟨0, fun t => Fin.elim0 t, ⟨?_, fun t => Fin.elim0 t⟩, fun t => Fin.elim0 t, ?_⟩
    · ext y
      exact isEmptyElim y
    · intro F _
      ext y
      exact isEmptyElim y
  · -- transfer the cover of `M` to open sets of `X`, using a cover of `X` by these sets and `X \ M`
    choose O hO hOV using fun i : Fin k => isOpen_induced_iff.1 (hV.2 i)
    let U' : Fin (k + 1) → Set X := Fin.cons (Mᶜ : Set X) (fun i : Fin k => O i)
    have hU'0 : U' 0 = Mᶜ := rfl
    have hU'S : ∀ i : Fin k, U' i.succ = O i := fun i => rfl
    have hUcov : IsOpenCover U' := by
      refine ⟨?_, fun l => ?_⟩
      · ext x
        simp only [mem_iUnion, mem_univ, iff_true]
        by_cases hx : x ∈ M
        · have hxM : (⟨x, hx⟩ : ↥M) ∈ ⋃ i, V i := by rw [hc]; exact mem_univ _
          obtain ⟨i, hi⟩ := mem_iUnion.1 hxM
          refine ⟨i.succ, ?_⟩
          rw [hU'S i]
          rw [← hOV i] at hi
          exact hi
        · exact ⟨0, by rw [hU'0]; exact hx⟩
      · rcases Fin.eq_zero_or_eq_succ l with rfl | ⟨i, rfl⟩
        · rw [hU'0]; exact hM.isOpen_compl
        · rw [hU'S i]; exact hO i
    obtain ⟨m, Z, hZ, hZref, hZord⟩ := hXcov (k + 1) U' hUcov
    refine ⟨m, fun j => Subtype.val ⁻¹' Z j, ⟨?_, fun j => (hZ.2 j).preimage continuous_subtype_val⟩, ?_, ?_⟩
    · have hZc : ⋃ j, Z j = univ := hZ.1
      ext y
      simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
      have hy : (y : X) ∈ ⋃ j, Z j := by rw [hZc]; exact mem_univ _
      exact mem_iUnion.1 hy
    · intro j
      obtain ⟨l, hl⟩ := hZref j
      rcases Fin.eq_zero_or_eq_succ l with rfl | ⟨i, rfl⟩
      · refine ⟨⟨0, hk⟩, fun y hy => ?_⟩
        have h1 : (y : X) ∉ M := by
          have := hl hy
          rw [hU'0] at this
          exact this
        exact absurd y.2 h1
      · refine ⟨i, fun y hy => ?_⟩
        rw [← hOV i]
        rw [hU'S i] at hl
        exact hl hy
    · intro F hF
      ext y
      simp only [mem_iInter, mem_preimage, mem_empty_iff_false, iff_false]
      intro hy
      have hyX : (y : X) ∈ ⋂ s ∈ F, Z s := by
        simp only [mem_iInter]
        intro s hs
        exact hy s hs
      rw [hZord F hF] at hyX
      simp at hyX

end Engelking
