import Engelking.Glossary.Ch7
import Engelking.Ch2.S2_1.I2_1_8
import Engelking.Ch2.S2_3.I2_3_6
import Engelking.Ch7.S7_3.I7_3_App_thm1
import Engelking.Ch7.S7_3.I7_3_App_cor_homeo_simplices
import Engelking.Ch7.S7_3.I7_3_App_thm2
import Engelking.Ch7.S7_3.I7_3_App_ineq_13
import Engelking.Ch7.S7_3.I7_3_App_lemma1
import Engelking.Ch7.S7_3.I7_3_App_lemma2
import Engelking.Ch7.S7_3.I7_3_App_thm3
import Engelking.Ch7.S7_3.I7_3_App_sperner
import Engelking.Ch7.S7_3.I7_3_App_thm4
open Set Topology
namespace Engelking

/-! Strategy. The cube `Iⁿ` sits inside the simplex `T` with vertices `0, n e₁, …, n eₙ`. The
barycentric coordinates with respect to these vertices are explicit affine functions. We push a map
`f` on the cube to a continuous self-map of `ℝⁿ` with values in the cube (composition with a coordinatewise
clamp), and then run the Knaster–Kuratowski–Mazurkiewicz argument of Theorem 4 on `T`. A fixed point
of the resulting map lies in the cube, and it is a fixed point of `f`. -/

/-- The vertices `a₀ = 0`, `aⱼ = n eⱼ` of the simplex `T ⊇ Iⁿ`. -/
private noncomputable def bVert (n : ℕ) : Fin (n + 1) → (Fin n → ℝ) :=
  Fin.cons 0 (fun j : Fin n => Pi.single j (n : ℝ))

/-- The barycentric coordinates of a point `y ∈ ℝⁿ` with respect to `bVert n` (the formula holds for every
`y`; it gives nonnegative coordinates exactly on `T`). -/
private noncomputable def bCoord {n : ℕ} (y : Fin n → ℝ) : Fin (n + 1) → ℝ :=
  Fin.cons (1 - ∑ i, y i / (n : ℝ)) (fun j : Fin n => y j / (n : ℝ))

/-- Nearest-point retraction of `ℝⁿ` onto the cube, coordinatewise. -/
private noncomputable def clampCube {n : ℕ} (y : Fin n → ℝ) : Fin n → unitInterval :=
  fun i => Set.projIcc (0 : ℝ) 1 zero_le_one (y i)

private theorem clampCube_cont (n : ℕ) : Continuous (clampCube (n := n)) :=
  continuous_pi fun i => continuous_projIcc.comp (continuous_apply i)

private theorem clampCube_val {n : ℕ} (y : Fin n → ℝ) (i : Fin n) (hi : y i ∈ Icc (0 : ℝ) 1) :
    ((clampCube y i : unitInterval) : ℝ) = y i := by
  unfold clampCube
  rw [Set.projIcc_of_mem _ hi]

/-- The self-map `y ↦ f(clamp y)` of `ℝⁿ`, with values in the cube. -/
private noncomputable def cubeMap {n : ℕ} (f : (Fin n → unitInterval) → (Fin n → unitInterval))
    (y : Fin n → ℝ) : Fin n → ℝ :=
  fun i => ((f (clampCube y) i : unitInterval) : ℝ)

private theorem cubeMap_cont {n : ℕ} (f : (Fin n → unitInterval) → (Fin n → unitInterval))
    (hf : Continuous f) : Continuous (cubeMap f) :=
  continuous_pi fun i =>
    continuous_subtype_val.comp ((continuous_apply i).comp (hf.comp (clampCube_cont n)))

private theorem cubeMap_mem {n : ℕ} (f : (Fin n → unitInterval) → (Fin n → unitInterval))
    (y : Fin n → ℝ) (i : Fin n) : cubeMap f y i ∈ Icc (0 : ℝ) 1 :=
  (f (clampCube y) i).2

private theorem bCoord_cont {n : ℕ} (i : Fin (n + 1)) :
    Continuous fun y : Fin n → ℝ => bCoord y i := by
  refine Fin.cases ?_ (fun j => ?_) i
  · simp only [bCoord, Fin.cons_zero]
    fun_prop
  · simp only [bCoord, Fin.cons_succ]
    fun_prop

private theorem bVert_linIndep (n : ℕ) : IsLinIndepPoints (bVert n) := by
  intro t h1 h2 j
  have h1' : ∑ i : Fin n, t i.succ • Pi.single i (n : ℝ) = 0 := by
    have := h1
    rw [Fin.sum_univ_succ] at this
    simpa [bVert] using this
  have hcoord : ∀ i : Fin n, t i.succ * (n : ℝ) = 0 := fun i => by
    have := congrFun h1' i
    simpa [Finset.sum_apply, Pi.single_apply] using this
  have hn : ∀ i : Fin n, t i.succ = 0 := fun i => by
    have hn0 : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by have := i.2; omega)
    exact (mul_eq_zero.1 (hcoord i)).resolve_right hn0
  have h0 : t 0 = 0 := by
    have := h2
    rw [Fin.sum_univ_succ, Finset.sum_eq_zero (fun i _ => hn i)] at this
    simpa using this
  refine Fin.cases h0 (fun i => hn i) j

private theorem bCoord_sum {n : ℕ} (y : Fin n → ℝ) : ∑ j, bCoord y j = 1 := by
  simp [bCoord, Fin.sum_univ_succ]

private theorem bCoord_comb {n : ℕ} (y : Fin n → ℝ) : ∑ j, bCoord y j • bVert n j = y := by
  funext i
  have hn0 : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by have := i.2; omega)
  rw [Fin.sum_univ_succ]
  simp [bCoord, bVert, Finset.sum_apply, Pi.single_apply]
  field_simp

private theorem bCoord_eq_of_comb {n : ℕ} (y : Fin n → ℝ) (t : Fin (n + 1) → ℝ)
    (h1 : ∑ j, t j = 1) (h2 : ∑ j, t j • bVert n j = y) : t = bCoord y := by
  funext j
  have key := bVert_linIndep n (fun j => t j - bCoord y j)
    (by
      simp only [sub_smul, Finset.sum_sub_distrib]
      rw [h2, bCoord_comb, sub_self])
    (by
      rw [Finset.sum_sub_distrib, h1, bCoord_sum, sub_self])
  exact sub_eq_zero.1 (key j)

private theorem bCoord_nonneg_of_mem {n : ℕ} {y : Fin n → ℝ}
    (hy : y ∈ simplexSpan (bVert n)) : ∀ j, 0 ≤ bCoord y j := by
  obtain ⟨t, h1, h0, h2⟩ := hy
  have ht := bCoord_eq_of_comb y t h1 h2.symm
  intro j
  rw [← ht]
  exact h0 j

private theorem cube_mem_simplex {n : ℕ} (y : Fin n → ℝ) (hy : ∀ i, y i ∈ Icc (0 : ℝ) 1) :
    y ∈ simplexSpan (bVert n) := by
  refine ⟨bCoord y, bCoord_sum y, ?_, (bCoord_comb y).symm⟩
  intro j
  refine Fin.cases ?_ (fun i => ?_) j
  · simp only [bCoord, Fin.cons_zero]
    rcases Nat.eq_zero_or_pos n with h | h
    · subst h
      simp
    · have hs : ∑ i, y i ≤ (n : ℝ) := by
        calc ∑ i, y i ≤ ∑ _i : Fin n, (1 : ℝ) := Finset.sum_le_sum (fun i _ => (hy i).2)
          _ = n := by simp
      have : ∑ i, y i / (n : ℝ) ≤ 1 := by
        rw [← Finset.sum_div]
        exact (div_le_one (by exact_mod_cast h)).2 hs
      linarith
  · simp only [bCoord, Fin.cons_succ]
    exact div_nonneg (hy i).1 (Nat.cast_nonneg n)

/-- Engelking 7.3.18. Brouwer's fixed-point theorem: every continuous self-map of the unit `n`-cube
`Iⁿ` (the product `Fin n → unitInterval`) has a fixed point. -/
theorem exists_fixedPoint_of_continuous_unitCube (n : ℕ)
    (f : (Fin n → unitInterval) → (Fin n → unitInterval)) (hf : Continuous f) :
    ∃ x : Fin n → unitInterval, f x = x := by
  -- The simplex `T` is compact, hence closed.
  have hTclosed : IsClosed (simplexSpan (bVert n)) :=
    (isCompact_simplexSpan_of_isLinIndepPoints (bVert n) (bVert_linIndep n)).isClosed
  have hG : Continuous (cubeMap f) := cubeMap_cont f hf
  -- The Knaster–Kuratowski–Mazurkiewicz sets `Fᵢ = {x ∈ T : λᵢ(f̄ x) ≤ λᵢ(x)}`.
  let F : Fin (n + 1) → Set (Fin n → ℝ) := fun i =>
    {y | y ∈ simplexSpan (bVert n) ∧ bCoord (cubeMap f y) i ≤ bCoord y i}
  have hsub : ∀ i, F i ⊆ simplexSpan (bVert n) := fun i y hy => hy.1
  have hclosed : ∀ i, IsClosed ((fun x : simplexSpan (bVert n) => (x : Fin n → ℝ)) ⁻¹' F i) := by
    intro i
    apply IsClosed.preimage continuous_subtype_val
    exact hTclosed.inter (isClosed_le ((bCoord_cont i).comp hG) (bCoord_cont i))
  -- The face condition of Theorem 4.
  have hface : ∀ (k : ℕ) (e : Fin (k + 1) → Fin (n + 1)), Function.Injective e →
      simplexSpan (bVert n ∘ e) ⊆ ⋃ j, F (e j) := by
    intro k e he x hx
    have hsubT : simplexSpan (bVert n ∘ e) ⊆ simplexSpan (bVert n) := by
      rw [simplexSpan_eq_convexHull, simplexSpan_eq_convexHull]
      exact convexHull_mono (Set.range_comp_subset_range e (bVert n))
    have hxT : x ∈ simplexSpan (bVert n) := hsubT hx
    obtain ⟨μ, hμ1, hμ0, hxμ⟩ := hx
    -- the coordinates of `x` in the big simplex, supported on the image of `e`
    let t' : Fin (n + 1) → ℝ := fun i => ∑ j, if e j = i then μ j else 0
    have ht'1 : ∑ i, t' i = 1 := by
      simp only [t']
      rw [Finset.sum_comm]
      simp [hμ1]
    have ht'2 : ∑ i, t' i • bVert n i = x := by
      simp only [t', Finset.sum_smul, ite_smul, zero_smul]
      rw [Finset.sum_comm]
      simp [hxμ]
    have hlam : bCoord x = t' := (bCoord_eq_of_comb x t' ht'1 ht'2).symm
    have hsum_e : ∑ j, bCoord x (e j) = 1 := by
      rw [hlam]
      simp only [t']
      simp [he.eq_iff, hμ1]
    -- the sum of the coordinates of `f̄ x` over the face is at most `1`
    have hnonneg := bCoord_nonneg_of_mem (cube_mem_simplex (cubeMap f x) (cubeMap_mem f x))
    have hsumG : ∑ j, bCoord (cubeMap f x) (e j) ≤ 1 := by
      calc ∑ j, bCoord (cubeMap f x) (e j)
          = ∑ i ∈ Finset.univ.image e, bCoord (cubeMap f x) i :=
            (Finset.sum_image (fun a _ b _ h => he h)).symm
        _ ≤ ∑ i, bCoord (cubeMap f x) i := Finset.sum_le_univ_sum_of_nonneg hnonneg
        _ = 1 := bCoord_sum _
    have hsum_cmp : ∑ j, bCoord (cubeMap f x) (e j) ≤ ∑ j, bCoord x (e j) := by
      rw [hsum_e]
      exact hsumG
    obtain ⟨j, -, hj⟩ := Finset.exists_le_of_sum_le Finset.univ_nonempty hsum_cmp
    exact Set.mem_iUnion.2 ⟨j, ⟨hxT, hj⟩⟩
  obtain ⟨x, hx⟩ :=
    nonempty_iInter_of_closed_of_faces_subset_union (bVert n) (bVert_linIndep n) F hsub hclosed hface
  have hxF : ∀ i, x ∈ F i := fun i => Set.mem_iInter.1 hx i
  have hle : ∀ i, bCoord (cubeMap f x) i ≤ bCoord x i := fun i => (hxF i).2
  -- a point of the simplex with `λ(f̄ x) ≤ λ(x)` coordinatewise has equal coordinates
  have hEq : bCoord (cubeMap f x) = bCoord x := by
    funext i
    exact (Finset.sum_eq_sum_iff_of_le (fun i _ => hle i)).1
      (by rw [bCoord_sum, bCoord_sum]) i (Finset.mem_univ i)
  have hGx : cubeMap f x = x := by
    calc cubeMap f x = ∑ j, bCoord (cubeMap f x) j • bVert n j := (bCoord_comb _).symm
      _ = ∑ j, bCoord x j • bVert n j := by rw [hEq]
      _ = x := bCoord_comb x
  have hxcube : ∀ i, x i ∈ Icc (0 : ℝ) 1 := fun i => by
    have := cubeMap_mem f x i
    rwa [hGx] at this
  have hfix : f (clampCube x) = clampCube x := by
    funext i
    apply Subtype.ext
    have h1 : ((f (clampCube x) i : unitInterval) : ℝ) = x i := congrFun hGx i
    rw [h1, clampCube_val x i (hxcube i)]
  exact ⟨clampCube x, hfix⟩

end Engelking
