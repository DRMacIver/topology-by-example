import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_3.I7_3_2
import Engelking.Ch7.S7_3.I7_3_4
import Engelking.Ch7.S7_3.I7_3_5
import Engelking.Ch7.S7_3.I7_3_6
import Engelking.Ch7.S7_3.I7_3_7
import Engelking.Ch7.S7_3.I7_3_8
import Engelking.Ch7.S7_3.I7_3_9
import Engelking.Ch7.S7_3.I7_3_10
import Engelking.Ch7.S7_3.I7_3_11
import Engelking.Ch7.S7_3.I7_3_12
import Engelking.Ch7.S7_3.I7_3_13
import Engelking.Ch7.S7_3.I7_3_14
import Engelking.Ch7.S7_3.I7_3_15
import Engelking.Ch7.S7_3.I7_3_16
import Engelking.Ch7.S7_3.I7_3_17
open Set Topology
namespace Engelking

universe u

/-! The remark 7.3.D.dim-transfer says that, by the Katětov-Morita theorem (7.3.2), every theorem of §7.3 from
7.3.4 on also holds with the covering dimension `dim` in place of `Ind`. Each such result is stated below as
its own declaration, with `Ind` replaced by `dim` everywhere (hypotheses and conclusion alike). Items that do not
mention `Ind` (7.3.18, the Brouwer fixed-point theorem) and items already stated with `dim` (7.3.19 to 7.3.21) are
not restated. -/

/-- Helper: on a metrizable space, `Ind` and `dim` agree on every subspace (a subspace of a metrizable space is
metrizable, then apply 7.3.2). -/
private theorem ind_eq_dim_of_subset_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) (A : Set X) : Ind ↥A = dim ↥A :=
  Ind_eq_dim_of_isMetrizable (isMetrizable_subset hX A)

open scoped Uniformity in
/-- Helper: a countable product of metrizable spaces is metrizable. Each factor carries its pseudometrizable
uniformity; the product uniformity is countably generated and `T0`, so `UniformSpace.metrizableSpace` applies. -/
private theorem metrizableSpace_pi_of_countable {ι : Type*} [Countable ι] {Y : ι → Type u}
    [∀ i, TopologicalSpace (Y i)] (h : ∀ i, TopologicalSpace.MetrizableSpace (Y i)) :
    TopologicalSpace.MetrizableSpace (∀ i, Y i) := by
  have hPM : ∀ i, TopologicalSpace.PseudoMetrizableSpace (Y i) := fun i => (h i).toPseudoMetrizableSpace
  let U : ∀ i, UniformSpace (Y i) := fun i =>
    @TopologicalSpace.pseudoMetrizableSpaceUniformity (Y i) _ (hPM i)
  have hCG : ∀ i, (𝓤 (Y i)).IsCountablyGenerated := fun i =>
    @TopologicalSpace.pseudoMetrizableSpaceUniformity_countably_generated (Y i) _ (hPM i)
  have hT0 : ∀ i, T0Space (Y i) := fun i => (h i).toT0Space
  let : UniformSpace (∀ i, Y i) := Pi.uniformSpace Y
  have : (𝓤 (∀ i, Y i)).IsCountablyGenerated := inferInstance
  have : T0Space (∀ i, Y i) := inferInstance
  exact UniformSpace.metrizableSpace

/-- Engelking 7.3.D.dim-transfer (the dimension version of 7.3.4). For every subspace `M` of a metrizable space `X`,
the covering dimension of `M` is at most that of `X`. -/
theorem dim_transfer_subspace_le_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) (M : Set X) :
    dim ↥M ≤ dim X := by
  rw [← ind_eq_dim_of_subset_of_isMetrizable hX M, ← Ind_eq_dim_of_isMetrizable hX]
  exact Ind_subspace_le_Ind_of_isMetrizable hX M

/-- Engelking 7.3.D.dim-transfer (the dimension version of 7.3.5). If a metrizable space `X` has a σ-locally finite
closed cover `F` such that every member has covering dimension at most `n`, then `dim X ≤ n`. -/
theorem dim_transfer_le_of_isMetrizable_of_isSigmaLocallyFiniteClosedCover {S : Type*} {X : Type u}
    [TopologicalSpace X] (hX : IsMetrizable X) (F : S → Set X)
    (hcov : IsClosedCover F) (hsig : IsSigmaLocallyFiniteFamily F)
    (n : ℕ) (hF : ∀ s, dim ↥(F s) ≤ ((n : ℤ) : WithTop ℤ)) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) := by
  rw [← Ind_eq_dim_of_isMetrizable hX]
  exact Ind_le_of_isMetrizable_of_isSigmaLocallyFiniteClosedCover hX F hcov hsig n
    (fun s => by rw [ind_eq_dim_of_subset_of_isMetrizable hX (F s)]; exact hF s)

/-- Engelking 7.3.D.dim-transfer (the dimension version of the lemma 7.3.6). A metrizable space with a
σ-locally finite base consisting of open-and-closed sets has `dim X ≤ 0`. -/
theorem dim_transfer_le_zero_of_isMetrizable_isSigmaLocallyFinite_clopen_base {X : Type u}
    [TopologicalSpace X] (hX : IsMetrizable X) {B : Set (Set X)} (hB : IsBase B)
    (hσ : IsSigmaLocallyFiniteSet B) (hclopen : ∀ U ∈ B, IsClopen U) :
    dim X ≤ ((0 : ℤ) : WithTop ℤ) := by
  rw [← Ind_eq_dim_of_isMetrizable hX]
  exact Ind_le_zero_of_isMetrizable_isSigmaLocallyFinite_clopen_base hX hB hσ hclopen

/-- Engelking 7.3.D.dim-transfer (the dimension version of the lemma 7.3.7). In a metrizable space `X`, if a
subspace `Z` has `dim Z ≤ 0`, then for every closed `A ⊆ X` and open `V ⊇ A` there is an open `U` with
`A ⊆ U`, `closure U ⊆ V` and `Z` disjoint from the frontier of `U`. -/
theorem dim_transfer_exists_isOpen_subset_closure_subset_disjoint_frontier_of_dim_subspace_le_zero
    {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) (Z : Set X)
    (hZ : dim ↥Z ≤ ((0 : ℤ) : WithTop ℤ))
    (A V : Set X) (hA : IsClosed A) (hV : IsOpen V) (hAV : A ⊆ V) :
    ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ closure U ⊆ V ∧ Z ∩ frontier U = ∅ := by
  have hZ' : Ind ↥Z ≤ ((0 : ℤ) : WithTop ℤ) := by
    rw [ind_eq_dim_of_subset_of_isMetrizable hX Z]; exact hZ
  exact exists_isOpen_subset_closure_subset_disjoint_frontier_of_Ind_subspace_le_zero hX Z hZ' A V hA hV hAV

/-- Engelking 7.3.D.dim-transfer (the dimension version of 7.3.8). For a metrizable space `X` and a natural number
`n`, the following are equivalent: `dim X ≤ n`; `X` has a σ-locally finite base `B` whose members have frontiers of
covering dimension at most `n - 1`; `X` is the union of a subspace of `dim` at most `n - 1` and a subspace of `dim`
at most `0`. The three conditions are stated as the two equivalences `(i ↔ ii)` and `(ii ↔ iii)`. -/
theorem dim_transfer_le_iff_exists_sigmaLocallyFinite_base_iff_exists_union_of_isMetrizable {X : Type u}
    [TopologicalSpace X] (hX : IsMetrizable X) (n : ℕ) :
    (dim X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∃ B : Set (Set X), IsBase B ∧ IsSigmaLocallyFiniteSet B ∧
        ∀ U ∈ B, dim ↥(frontier U) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ)) ∧
    ((∃ B : Set (Set X), IsBase B ∧ IsSigmaLocallyFiniteSet B ∧
        ∀ U ∈ B, dim ↥(frontier U) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ)) ↔
      ∃ Y Z : Set X, Y ∪ Z = univ ∧ dim ↥Y ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ) ∧
        dim ↥Z ≤ ((0 : ℤ) : WithTop ℤ)) := by
  have h := Ind_le_iff_exists_sigmaLocallyFinite_base_iff_exists_union_of_isMetrizable hX n
  simp only [ind_eq_dim_of_subset_of_isMetrizable hX, Ind_eq_dim_of_isMetrizable hX] at h
  exact h

/-- Engelking 7.3.D.dim-transfer (the dimension version of the decomposition theorem 7.3.9). A metrizable space `X`
satisfies `dim X ≤ n` (for `n ≥ 0`) exactly when `X` is the union of `n + 1` subsets `Z_1, …, Z_{n+1}`, each with
`dim Z_i ≤ 0`. -/
theorem dim_transfer_le_iff_exists_cover_dim_subspace_le_zero
    {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) (n : ℕ) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∃ Z : Fin (n + 1) → Set X, (⋃ i, Z i = univ) ∧
        ∀ i, dim ↥(Z i) ≤ ((0 : ℤ) : WithTop ℤ) := by
  have h := Ind_le_iff_exists_cover_Ind_subspace_le_zero hX n
  simp only [ind_eq_dim_of_subset_of_isMetrizable hX, Ind_eq_dim_of_isMetrizable hX] at h
  exact h

/-- Engelking 7.3.D.dim-transfer (the dimension version of the addition theorem 7.3.10). For any two subspaces `X`
and `Y` of a metrizable space `Z`, `dim (X ∪ Y) ≤ dim X + dim Y + 1`. -/
theorem dim_transfer_union_le_add_add_one_of_isMetrizable {Z : Type u} [TopologicalSpace Z]
    (hZ : IsMetrizable Z) (X Y : Set Z) :
    dim ↥(X ∪ Y) ≤ dim ↥X + dim ↥Y + 1 := by
  have h := Ind_union_le_Ind_add_Ind_add_one_of_isMetrizable hZ X Y
  simp only [ind_eq_dim_of_subset_of_isMetrizable hZ] at h
  exact h

/-- Engelking 7.3.D.dim-transfer (the dimension version of the separation theorem 7.3.11). In a metrizable space `X`,
let `M` be a subspace with `dim M ≤ n`, `n ≥ 0`. Then for every closed `A ⊆ X` and open `V ⊇ A` there is an open
`U` with `A ⊆ closure U ⊆ V` such that `dim (M ∩ Fr U) ≤ n - 1`. -/
theorem dim_transfer_exists_isOpen_subset_closure_subset_dim_inter_frontier_le
    {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) (M : Set X) (n : ℕ)
    (hM : dim ↥M ≤ ((n : ℤ) : WithTop ℤ))
    (A V : Set X) (hA : IsClosed A) (hV : IsOpen V) (hAV : A ⊆ V) :
    ∃ U : Set X, IsOpen U ∧ A ⊆ closure U ∧ closure U ⊆ V ∧
      dim ↥(M ∩ frontier U) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ) := by
  have hM' : Ind ↥M ≤ ((n : ℤ) : WithTop ℤ) := by
    rw [ind_eq_dim_of_subset_of_isMetrizable hX M]; exact hM
  have h := exists_isOpen_subset_closure_subset_Ind_inter_frontier_le hX M n hM' A V hA hV hAV
  simp only [ind_eq_dim_of_subset_of_isMetrizable hX] at h
  exact h

/-- Engelking 7.3.D.dim-transfer (the dimension version of the corollary 7.3.12). In a metrizable space `X` with
`dim X ≤ n`, for any `n + 1` pairs of disjoint closed sets `(A i, B i)`, there are open sets `U i` with
`A i ⊆ U i ⊆ closure (U i) ⊆ X \ B i`, whose frontiers have empty common intersection. -/
theorem dim_transfer_exists_isOpen_seq_subset_closure_subset_compl_iInter_frontier_eq_empty
    {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) (n : ℕ)
    (hdim : dim X ≤ ((n : ℤ) : WithTop ℤ))
    (A B : Fin (n + 1) → Set X)
    (hA : ∀ i, IsClosed (A i)) (hB : ∀ i, IsClosed (B i))
    (hAB : ∀ i, Disjoint (A i) (B i)) :
    ∃ U : Fin (n + 1) → Set X,
      (∀ i, IsOpen (U i)) ∧
      (∀ i, A i ⊆ U i ∧ U i ⊆ closure (U i) ∧ closure (U i) ⊆ (B i)ᶜ) ∧
      (⋂ i, frontier (U i)) = ∅ := by
  have hdim' : Ind X ≤ ((n : ℤ) : WithTop ℤ) := by
    rw [Ind_eq_dim_of_isMetrizable hX]; exact hdim
  exact exists_isOpen_seq_subset_closure_subset_compl_iInter_frontier_eq_empty hX n hdim' A B hA hB hAB

/-- Engelking 7.3.D.dim-transfer (the dimension version of the example 7.3.13, Euclidean space). For every natural
number `n`, `dim ℝⁿ ≤ n`, where `ℝⁿ` is `Fin n → ℝ`. -/
theorem dim_transfer_euclidean_le (n : ℕ) :
    dim (Fin n → ℝ) ≤ ((n : ℤ) : WithTop ℤ) := by
  have hM : IsMetrizable (Fin n → ℝ) := isMetrizable_iff_metrizableSpace.2 inferInstance
  rw [← Ind_eq_dim_of_isMetrizable hM]
  exact Ind_euclidean_le n

/-- Engelking 7.3.D.dim-transfer (the dimension version of the example 7.3.13, spheres). For every natural number
`n`, the sphere `Sⁿ` (the subspace `unitSphere n` of `ℝ^{n+1}`) satisfies `dim Sⁿ ≤ n`. -/
theorem dim_transfer_sphere_le (n : ℕ) :
    dim ↥(unitSphere n) ≤ ((n : ℤ) : WithTop ℤ) := by
  have hM : IsMetrizable (Fin (n + 1) → ℝ) := isMetrizable_iff_metrizableSpace.2 inferInstance
  rw [← Ind_eq_dim_of_isMetrizable (isMetrizable_subset hM (unitSphere n))]
  exact Ind_unitSphere_le n

/-- Engelking 7.3.D.dim-transfer (the dimension version of the example 7.3.13, cubes). For every natural number
`n`, the cube `Iⁿ` (`Fin n → unitInterval`) satisfies `dim Iⁿ ≤ n`. -/
theorem dim_transfer_cube_le (n : ℕ) :
    dim (Fin n → unitInterval) ≤ ((n : ℤ) : WithTop ℤ) := by
  have hM : IsMetrizable (Fin n → unitInterval) := isMetrizable_iff_metrizableSpace.2 inferInstance
  rw [← Ind_eq_dim_of_isMetrizable hM]
  exact Ind_unitCube_le n

/-- Engelking 7.3.D.dim-transfer (the dimension version of the example 7.3.14). For every infinite cardinal `𝔪`,
the Baire space `B(𝔪)` has covering dimension `dim B(𝔪) = 0`. -/
theorem dim_transfer_baireSpaceOfWeight_eq_zero (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    dim (BaireSpaceOfWeight m) = ((0 : ℤ) : WithTop ℤ) := by
  have hM : IsMetrizable (BaireSpaceOfWeight m) := isMetrizable_iff_metrizableSpace.2 inferInstance
  rw [← Ind_eq_dim_of_isMetrizable hM]
  exact Ind_baireSpaceOfWeight_eq_zero m hm

/-- Engelking 7.3.D.dim-transfer (the dimension version of the universality theorem 7.3.15). For every infinite
cardinal `𝔪`, the Baire space `B(𝔪)` is universal for the metrizable spaces `X` with `dim X = 0` and weight
`w(X) = 𝔪`: it has these properties itself, and every such space embeds in it. -/
theorem dim_transfer_baireSpaceOfWeight_isUniversalFor_metrizable_dim_zero_weight (m : Cardinal.{u})
    (hm : Cardinal.aleph0 ≤ m) :
    IsUniversalFor
      (fun (Y : Type u) [TopologicalSpace Y] =>
        IsMetrizable Y ∧ dim Y = ((0 : ℤ) : WithTop ℤ) ∧ weight Y = m)
      (BaireSpaceOfWeight m) := by
  obtain ⟨⟨hM, h0, hw⟩, hE⟩ := baireSpaceOfWeight_isUniversalFor_metrizable_Ind_zero_weight m hm
  refine ⟨⟨hM, ?_, hw⟩, fun Y _ hY => hE Y ?_⟩
  · rw [← Ind_eq_dim_of_isMetrizable hM]; exact h0
  · obtain ⟨hYM, hY0, hYw⟩ := hY
    exact ⟨hYM, by rw [Ind_eq_dim_of_isMetrizable hYM]; exact hY0, hYw⟩

/-- Engelking 7.3.D.dim-transfer (the dimension version of the product theorem 7.3.16). A countable Cartesian product
of metrizable spaces `X_i` (indexed by `ℕ`) has covering dimension `dim` equal to `0` if and only if each factor has
`dim X_i = 0`. -/
theorem dim_transfer_pi_eq_zero_iff_forall_dim_eq_zero
    {X : ℕ → Type u} [∀ i, TopologicalSpace (X i)] (hX : ∀ i, IsMetrizable (X i)) :
    dim (∀ i, X i) = ((0 : ℤ) : WithTop ℤ) ↔
      ∀ i, dim (X i) = ((0 : ℤ) : WithTop ℤ) := by
  have hP : IsMetrizable (∀ i, X i) :=
    isMetrizable_iff_metrizableSpace.2 (metrizableSpace_pi_of_countable fun i => isMetrizable_iff_metrizableSpace.1 (hX i))
  have hI : ∀ i, Ind (X i) = dim (X i) := fun i => Ind_eq_dim_of_isMetrizable (hX i)
  have h := Ind_pi_eq_zero_iff_forall_Ind_eq_zero hX
  rw [Ind_eq_dim_of_isMetrizable hP] at h
  simp only [hI] at h
  exact h

/-- Engelking 7.3.D.dim-transfer (the dimension version of the product inequality 7.3.17). For metrizable spaces `X`
and `Y`, at least one of them non-empty, `dim (X × Y) ≤ dim X + dim Y`. -/
theorem dim_transfer_prod_le_add_of_isMetrizable {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (hX : IsMetrizable X) (hY : IsMetrizable Y)
    (hne : Nonempty X ∨ Nonempty Y) :
    dim (X × Y) ≤ dim X + dim Y := by
  have hP : IsMetrizable (X × Y) := by
    have := isMetrizable_iff_metrizableSpace.1 hX
    have := isMetrizable_iff_metrizableSpace.1 hY
    exact isMetrizable_iff_metrizableSpace.2 inferInstance
  rw [← Ind_eq_dim_of_isMetrizable hP, ← Ind_eq_dim_of_isMetrizable hX,
    ← Ind_eq_dim_of_isMetrizable hY]
  exact Ind_prod_le_Ind_add_Ind_of_isMetrizable hX hY hne

end Engelking
