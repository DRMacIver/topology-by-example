import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_3.I7_3_8
import Engelking.Ch7.S7_3.I7_3_4
import Engelking.Ch7.S7_1.I7_1_D_large_Ind_homeo
open Set Topology
namespace Engelking

universe u

/-- Helper: homeomorphic spaces have the same `Ind`. -/
private theorem Ind_eq_of_homeo' {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) : Ind X = Ind Y :=
  Ind_eq_of_homeomorphic (homeomorphic_iff_nonempty.2 ⟨e⟩)

/-- Helper: the part of a subspace `A` lying in `B` is homeomorphic to `A ∩ B`. -/
private def homeoPreimageInter {X : Type u} [TopologicalSpace X] (A B : Set X) :
    ↥(Subtype.val ⁻¹' B : Set ↥A) ≃ₜ ↥(A ∩ B) where
  toFun x := ⟨x.1.1, ⟨x.1.2, x.2⟩⟩
  invFun y := ⟨⟨y.1, y.2.1⟩, y.2.2⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun :=
    Continuous.subtype_mk (continuous_subtype_val.comp continuous_subtype_val) _
  continuous_invFun :=
    Continuous.subtype_mk
      (Continuous.subtype_mk continuous_subtype_val (fun y => y.2.1)) (fun y => y.2.2)

/-- Helper: `Ind` is monotone under inclusion of subsets of a metrizable space. -/
private theorem Ind_le_of_subset {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X)
    {A B : Set X} (hBA : B ⊆ A) : Ind ↥B ≤ Ind ↥A := by
  have hA : IsMetrizable ↥A := isMetrizable_subset hX A
  have h := Ind_subspace_le_Ind_of_isMetrizable hA (Subtype.val ⁻¹' B : Set ↥A)
  have e : Ind ↥B = Ind ↥(Subtype.val ⁻¹' B : Set ↥A) :=
    Ind_eq_of_homeo' ((Homeomorph.setCongr (Set.inter_eq_right.2 hBA)).symm.trans
      (homeoPreimageInter A B).symm)
  rw [e]
  exact h

/-- Helper: the trace of `S` on a subspace `A` has `Ind` at most `Ind S`. -/
private theorem Ind_preimage_le {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X)
    (A S : Set X) : Ind ↥(Subtype.val ⁻¹' S : Set ↥A) ≤ Ind ↥S := by
  rw [Ind_eq_of_homeo' (homeoPreimageInter A S)]
  exact Ind_le_of_subset hX Set.inter_subset_right

/-- The proof of 7.3.9, by induction on `n`, for all metrizable spaces at once. -/
private theorem decomp_aux (n : ℕ) : ∀ (X : Type u) [TopologicalSpace X], IsMetrizable X →
    (Ind X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∃ Z : Fin (n + 1) → Set X, (⋃ i, Z i = univ) ∧
        ∀ i, Ind ↥(Z i) ≤ ((0 : ℤ) : WithTop ℤ)) := by
  induction n with
  | zero =>
    intro X _ hX
    constructor
    · intro h
      refine ⟨fun _ => univ, ?_, ?_⟩
      · ext x
        simp
      · intro i
        show Ind ↥(univ : Set X) ≤ ((0 : ℤ) : WithTop ℤ)
        rw [Ind_eq_of_homeo' (Homeomorph.Set.univ X)]
        simpa using h
    · rintro ⟨Z, hcov, hZ⟩
      have hz : Z 0 = univ := by
        rw [← hcov]
        ext x
        simp
      have h0 := hZ 0
      rw [hz, Ind_eq_of_homeo' (Homeomorph.Set.univ X)] at h0
      simpa using h0
  | succ n ih =>
    intro X _ hX
    have hc : ((n + 1 : ℕ) : ℤ) - 1 = (n : ℤ) := by push_cast; ring
    have h38 := Ind_le_iff_exists_sigmaLocallyFinite_base_iff_exists_union_of_isMetrizable hX (n + 1)
    constructor
    · intro h
      obtain ⟨Y, Zs, hYZ, hY, hZs⟩ := h38.2.mp (h38.1.mp h)
      rw [hc] at hY
      obtain ⟨W, hW, hWZ⟩ := (ih ↥Y (isMetrizable_subset hX Y)).1 hY
      have emb : ∀ j : Fin (n + 1), Topology.IsEmbedding (fun w : ↥(W j) => w.1.1) :=
        fun j => Topology.IsEmbedding.subtypeVal.comp Topology.IsEmbedding.subtypeVal
      refine ⟨Fin.lastCases (motive := fun _ => Set X) Zs
        (fun j => Set.range fun w : ↥(W j) => w.1.1), ?_, ?_⟩
      · apply Set.eq_univ_of_forall
        intro x
        have hx : x ∈ Y ∪ Zs := by
          rw [hYZ]
          exact Set.mem_univ _
        rcases hx with hxY | hxZ
        · have hy : (⟨x, hxY⟩ : ↥Y) ∈ ⋃ j, W j := by
            rw [hW]
            exact Set.mem_univ _
          obtain ⟨j, hj⟩ := Set.mem_iUnion.1 hy
          refine Set.mem_iUnion.2 ⟨Fin.castSucc j, ?_⟩
          simp only [Fin.lastCases_castSucc]
          exact Set.mem_range.2 ⟨⟨⟨x, hxY⟩, hj⟩, rfl⟩
        · refine Set.mem_iUnion.2 ⟨Fin.last (n + 1), ?_⟩
          simp only [Fin.lastCases_last]
          exact hxZ
      · intro i
        induction i using Fin.lastCases with
        | last =>
          rw [Fin.lastCases_last]
          exact hZs
        | cast j =>
          rw [Fin.lastCases_castSucc]
          rw [← Ind_eq_of_homeo' (emb j).toHomeomorph]
          exact hWZ j
    · rintro ⟨Z, hcov, hZ⟩
      have hYZ : (⋃ j : Fin (n + 1), Z (Fin.castSucc j)) ∪ Z (Fin.last (n + 1)) = univ := by
        apply Set.eq_univ_of_forall
        intro x
        have hx : x ∈ ⋃ i, Z i := by
          rw [hcov]
          exact Set.mem_univ _
        obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hx
        induction i using Fin.lastCases with
        | last => exact Or.inr hi
        | cast j => exact Or.inl (Set.mem_iUnion.2 ⟨j, hi⟩)
      have hY : Ind ↥(⋃ j : Fin (n + 1), Z (Fin.castSucc j)) ≤ ((n : ℤ) : WithTop ℤ) := by
        refine (ih ↥(⋃ j : Fin (n + 1), Z (Fin.castSucc j)) (isMetrizable_subset hX _)).2
          ⟨fun j => Subtype.val ⁻¹' Z (Fin.castSucc j), ?_, ?_⟩
        · apply Set.eq_univ_of_forall
          intro y
          obtain ⟨j, hj⟩ := Set.mem_iUnion.1 y.2
          exact Set.mem_iUnion.2 ⟨j, hj⟩
        · intro j
          exact (Ind_preimage_le hX _ _).trans (hZ _)
      have hY' : Ind ↥(⋃ j : Fin (n + 1), Z (Fin.castSucc j)) ≤
          (((((n + 1 : ℕ) : ℤ) - 1 : ℤ)) : WithTop ℤ) := by
        rw [hc]
        exact hY
      exact h38.1.mpr (h38.2.mpr ⟨_, _, hYZ, hY', hZ _⟩)

/-- Engelking 7.3.9 (decomposition theorem). For a metrizable space `X` and `n ≥ 0`, `Ind X ≤ n` holds exactly
when `X` is the union of `n + 1` subsets `Z_1, …, Z_{n+1}`, each with `Ind Z_i ≤ 0`. -/
theorem Ind_le_iff_exists_cover_Ind_subspace_le_zero
    {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) (n : ℕ) :
    Ind X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∃ Z : Fin (n + 1) → Set X, (⋃ i, Z i = univ) ∧
        ∀ i, Ind ↥(Z i) ≤ ((0 : ℤ) : WithTop ℤ) :=
  decomp_aux n X hX

end Engelking
