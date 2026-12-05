import Engelking.Glossary.Ch7
import Engelking.Ch2.S2_3.I2_3_6
import Engelking.Ch3.S3_1.I3_1_13
import Engelking.Ch3.S3_2.I3_2_8
open Set Topology
namespace Engelking

/-- The standard simplex of coefficient vectors `t ∈ ℝ^(m+1)`: nonnegative coordinates summing to `1`. -/
private abbrev coeffSimplex (m : ℕ) : Set (Fin (m + 1) → ℝ) :=
  {t | (∀ j, 0 ≤ t j) ∧ ∑ j, t j = 1}

/-- The simplex spanned by `a` is the image of the coefficient simplex under the map `t ↦ ∑ tⱼ aⱼ`. -/
private theorem simplexSpan_eq_image_coeffSimplex {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) :
    simplexSpan a = (fun t : Fin (m + 1) → ℝ => ∑ j, t j • a j) '' coeffSimplex m := by
  ext x
  constructor
  · rintro ⟨t, h1, h2, rfl⟩
    exact ⟨t, ⟨h2, h1⟩, rfl⟩
  · rintro ⟨t, ⟨h2, h1⟩, rfl⟩
    exact ⟨t, h1, h2, rfl⟩

/-- The map `t ↦ ∑ tⱼ aⱼ` is continuous on all of `ℝ^(m+1)`. -/
private theorem continuous_linComb {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) :
    Continuous (fun t : Fin (m + 1) → ℝ => ∑ j, t j • a j) := by
  fun_prop

/-- A point of the coefficient simplex has each coordinate at most `1`. -/
private theorem le_one_of_mem_coeffSimplex {m : ℕ} {t : Fin (m + 1) → ℝ}
    (ht : t ∈ coeffSimplex m) (j : Fin (m + 1)) : t j ≤ 1 := by
  obtain ⟨h0, h1⟩ := ht
  rw [← h1]
  exact Finset.single_le_sum (fun i _ => h0 i) (Finset.mem_univ j)

/-- The coefficient simplex is compact: it is closed and lies in the cube `[0,1]^(m+1)`. -/
private theorem isCompact_coeffSimplex (m : ℕ) : IsCompact (coeffSimplex m) := by
  have hclosed : IsClosed (coeffSimplex m) := by
    show IsClosed ({t : Fin (m + 1) → ℝ | ∀ j, 0 ≤ t j} ∩ {t | ∑ j, t j = 1})
    refine IsClosed.inter ?_ ?_
    · simp only [Set.ofPred_forall]
      exact isClosed_iInter fun j => isClosed_le continuous_const (continuous_apply j)
    · exact isClosed_eq (by fun_prop) continuous_const
  have hsub : coeffSimplex m ⊆ Icc 0 1 := fun t ht =>
    ⟨fun j => ht.1 j, fun j => le_one_of_mem_coeffSimplex ht j⟩
  exact IsCompact.of_isClosed_subset isCompact_Icc hclosed hsub

/-- Coordinates of a point of the coefficient simplex are nonnegative. -/
private theorem nonneg_of_mem_coeffSimplex {m : ℕ} {t : Fin (m + 1) → ℝ}
    (ht : t ∈ coeffSimplex m) (i : Fin (m + 1)) : 0 ≤ t i :=
  ht.1 i

/-- Coordinates of a point of the coefficient simplex sum to `1`. -/
private theorem sum_of_mem_coeffSimplex {m : ℕ} {t : Fin (m + 1) → ℝ}
    (ht : t ∈ coeffSimplex m) : ∑ i, t i = 1 :=
  ht.2

/-- Engelking 7.3.App.thm1. If the points `a₀, …, a_m` of `ℝⁿ` are linearly independent, then the simplex
they span is a compact subspace of `ℝⁿ`. -/
theorem isCompact_simplexSpan_of_isLinIndepPoints {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    (ha : IsLinIndepPoints a) : IsCompact (simplexSpan a) := by
  -- The simplex is a continuous image of the compact simplex of coefficient vectors.
  -- Compactness needs no independence, so the hypothesis is not used.
  have _ := ha
  rw [simplexSpan_eq_image_coeffSimplex]
  exact (isCompact_coeffSimplex m).image (continuous_linComb a)

/-- Engelking 7.3.App.thm1. If the points `a₀, …, a_m` of `ℝⁿ` are linearly independent, then for each vertex
index `j` there is a continuous map from the simplex they span into `I` which takes, at each point, the value of
the `j`-th barycentric coordinate of that point. (The barycentric coordinates are unique by linear independence,
so this map is the coordinate function `λⱼ`.) -/
theorem exists_continuous_barycentricCoord_of_isLinIndepPoints {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    (ha : IsLinIndepPoints a) (j : Fin (m + 1)) :
    ∃ f : ↥(simplexSpan a) → unitInterval, Continuous f ∧
      ∀ (x : ↥(simplexSpan a)) (t : Fin (m + 1) → ℝ),
        IsBarycentricCoordsOf a (x : Fin n → ℝ) t → ((f x : unitInterval) : ℝ) = t j := by
  classical
  have : CompactSpace (coeffSimplex m) := isCompact_iff_compactSpace.mp (isCompact_coeffSimplex m)
  -- The map `G : T → S`, `t ↦ ∑ tᵢ aᵢ`, from the coefficient simplex `T` onto the simplex `S`.
  have hmem : ∀ t : coeffSimplex m, ∑ i, t.1 i • a i ∈ simplexSpan a := fun t => by
    rw [simplexSpan_eq_image_coeffSimplex]
    exact ⟨t.1, t.2, rfl⟩
  let G : coeffSimplex m → simplexSpan a := fun t => ⟨∑ i, t.1 i • a i, hmem t⟩
  have hGcont : Continuous G :=
    Continuous.subtype_mk ((continuous_linComb a).comp continuous_subtype_val) hmem
  -- `G` is injective, by linear independence of the vertices.
  have hinj : Function.Injective G := by
    intro s t hst
    have h := congrArg Subtype.val hst
    have h0 : ∑ i, (s.1 i - t.1 i) • a i = 0 := by
      simp only [sub_smul, Finset.sum_sub_distrib]
      rw [sub_eq_zero]
      exact h
    have hsum : ∑ i, (s.1 i - t.1 i) = 0 := by
      rw [Finset.sum_sub_distrib, sum_of_mem_coeffSimplex s.2, sum_of_mem_coeffSimplex t.2, sub_self]
    apply Subtype.ext
    funext j
    have : s.1 j - t.1 j = 0 := ha (fun i => s.1 i - t.1 i) h0 hsum j
    linarith
  -- `G` is surjective, by the definition of the simplex.
  have hsurj : Function.Surjective G := by
    rintro ⟨x, hx⟩
    have hx' := hx
    rw [simplexSpan_eq_image_coeffSimplex] at hx'
    obtain ⟨t, ht, rfl⟩ := hx'
    exact ⟨⟨t, ht⟩, rfl⟩
  -- A continuous bijection from a compact space onto a Hausdorff space is a homeomorphism.
  let Hm : coeffSimplex m ≃ₜ simplexSpan a :=
    Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective G ⟨hinj, hsurj⟩) hGcont
  have key : ∀ x : simplexSpan a, G (Hm.symm x) = x := fun x => Hm.apply_symm_apply x
  refine ⟨fun x => ⟨(Hm.symm x).1 j, nonneg_of_mem_coeffSimplex (Hm.symm x).2 j,
    le_one_of_mem_coeffSimplex (Hm.symm x).2 j⟩, ?_, ?_⟩
  · have hc : Continuous (fun x : simplexSpan a => (Hm.symm x).1 j) :=
      ((continuous_apply j).comp continuous_subtype_val).comp Hm.symm.continuous
    exact hc.subtype_mk _
  · intro x t ht
    -- The coordinates of `x` with respect to `a` are unique, and `Hm.symm x` provides a solution.
    have hs : IsBarycentricCoordsOf a (x : Fin n → ℝ) (Hm.symm x).1 :=
      ⟨sum_of_mem_coeffSimplex (Hm.symm x).2, nonneg_of_mem_coeffSimplex (Hm.symm x).2,
        (congrArg Subtype.val (key x)).symm⟩
    have heq : t = (Hm.symm x).1 := IsBarycentricCoordsOf.unique ha ht hs
    show (Hm.symm x).1 j = t j
    rw [heq]

end Engelking
