import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_3.I7_3_App_lemma2
import Engelking.Ch7.S7_3.I7_3_App_thm2
open Set Topology
namespace Engelking

/-- A face of a simplex is a subset of it. -/
private lemma thm3_isFaceOf_subset {n : ℕ} {F R : Set (Fin n → ℝ)} (h : IsFaceOf F R) : F ⊆ R := by
  obtain ⟨m, a, _, hR, k, e, _, hF⟩ := h
  rw [hF, hR, simplexSpan_eq_convexHull, simplexSpan_eq_convexHull]
  apply convexHull_mono
  rintro _ ⟨i, rfl⟩
  exact ⟨e i, rfl⟩

/-- The barycentre of a simplex lies in that simplex. -/
private lemma thm3_barycenter_mem {n : ℕ} {F : Set (Fin n → ℝ)} {p : Fin n → ℝ}
    (h : IsBarycenterOfSimplex F p) : p ∈ F := by
  obtain ⟨m, a, _, hF, hp⟩ := h
  rw [hF, hp, mem_simplexSpan_iff_exists_barycentricCoordsOf]
  refine ⟨fun _ => ((m : ℝ) + 1)⁻¹, ?_⟩
  unfold IsBarycentricCoordsOf
  refine ⟨?_, fun j => inv_nonneg.2 (by positivity), rfl⟩
  simp [Finset.sum_const, Finset.card_univ]
  field_simp

/-- Every member of the barycentric subdivision of a simplex `R` lies in `R`. -/
private lemma thm3_subset_of_isBarycentricSubdivisionSimplex {n : ℕ} {R T : Set (Fin n → ℝ)}
    (hR : IsSimplex R) (h : IsBarycentricSubdivisionSimplex R T) : T ⊆ R := by
  obtain ⟨m, a, _, hRa⟩ := hR
  obtain ⟨k, F, b, hF, _, hb, hT⟩ := h
  have hconv : Convex ℝ R := by
    rw [hRa, simplexSpan_eq_convexHull]
    exact convex_convexHull ℝ _
  have hrange : Set.range b ⊆ R := by
    rintro _ ⟨i, rfl⟩
    exact thm3_isFaceOf_subset (hF i) (thm3_barycenter_mem (hb i))
  rw [hT, simplexSpan_eq_convexHull]
  exact convexHull_min hrange hconv

/-- A simplex is bounded in the Euclidean metric. -/
private lemma thm3_exists_bound {n : ℕ} {S : Set (Fin n → ℝ)} (hS : IsSimplex S) :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ x ∈ S, ∀ y ∈ S, euclideanDist x y ≤ K := by
  obtain ⟨m, a, _, rfl⟩ := hS
  rw [simplexSpan_eq_convexHull]
  have hb := ((Set.finite_range a).isCompact_convexHull ℝ).isBounded
  obtain ⟨C, hC⟩ := Metric.isBounded_iff.1 hb
  refine ⟨Real.sqrt (∑ _i : Fin n, C ^ 2), Real.sqrt_nonneg _, fun x hx y hy => ?_⟩
  unfold euclideanDist
  apply Real.sqrt_le_sqrt
  apply Finset.sum_le_sum
  intro i _
  have h1 : dist x y ≤ C := hC hx hy
  have h2 : dist (x i) (y i) ≤ C := (dist_le_pi_dist x y i).trans h1
  rw [Real.dist_eq] at h2
  have h3 := abs_le.1 h2
  exact sq_le_sq' h3.1 h3.2

private lemma thm3_diam_nonneg {n : ℕ} (A : Set (Fin n → ℝ)) : 0 ≤ diamWith euclideanDist A := by
  unfold diamWith
  apply Real.sSup_nonneg
  rintro _ ⟨p, _, rfl⟩
  exact Real.sqrt_nonneg _

private lemma thm3_diam_le {n : ℕ} {A : Set (Fin n → ℝ)} {K : ℝ} (hK : 0 ≤ K)
    (h : ∀ x ∈ A, ∀ y ∈ A, euclideanDist x y ≤ K) : diamWith euclideanDist A ≤ K := by
  unfold diamWith
  apply Real.sSup_le
  · rintro _ ⟨p, hp, rfl⟩
    exact h _ hp.1 _ hp.2
  · exact hK

private lemma thm3_mem_barycentricIterate_one {n : ℕ} (S T : Set (Fin n → ℝ)) :
    T ∈ barycentricIterate S 1 ↔ IsBarycentricSubdivisionSimplex S T := by
  simp [barycentricIterate]

/-- Linearly independent points of `ℝⁿ` number at most `n + 1`. -/
private lemma thm3_le_of_isLinIndepPoints {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    (ha : IsLinIndepPoints a) : m ≤ n := by
  have h := ((isLinIndepPoints_iff_affineIndependent a).1 ha).card_le_finrank_succ
  have h2 := Submodule.finrank_le (vectorSpan ℝ (Set.range a))
  rw [Module.finrank_fin_fun ℝ] at h2
  rw [Fintype.card_fin] at h
  omega

/-- Engelking 7.3.App.thm3. For every simplex `S` of some `ℝⁿ` and every `ε > 0`, some iterated
barycentric subdivision of `S` has mesh less than `ε`. The mesh is `simplicialMesh` of the `l`-th
barycentric subdivision `barycentricIterate S l`, computed with the Euclidean metric. -/
theorem exists_simplicialMesh_barycentricIterate_lt {n : ℕ} (S : Set (Fin n → ℝ)) (hS : IsSimplex S)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ l : ℕ, simplicialMesh (barycentricIterate S l) < ε := by
  obtain ⟨c, hc⟩ : ∃ c : ℝ, c = (n : ℝ) / ((n : ℝ) + 1) := ⟨_, rfl⟩
  obtain ⟨δ0, hδ0⟩ : ∃ d : ℝ, d = diamWith euclideanDist S := ⟨_, rfl⟩
  obtain ⟨K, hK0, hK⟩ := thm3_exists_bound hS
  have hc0 : 0 ≤ c := by rw [hc]; positivity
  have hc1 : c < 1 := by
    rw [hc, div_lt_one (by positivity)]
    linarith
  have hδ0nn : 0 ≤ δ0 := by rw [hδ0]; exact thm3_diam_nonneg S
  -- Every member of the `l`-th subdivision is a simplex inside `S`, with diameter at most `cˡ δ₀`.
  have key : ∀ l : ℕ, ∀ R ∈ barycentricIterate S l,
      IsSimplex R ∧ R ⊆ S ∧ diamWith euclideanDist R ≤ c ^ l * δ0 := by
    intro l
    induction l with
    | zero =>
      intro R hR
      have hRS : R = S := hR
      rw [hRS, pow_zero, one_mul, hδ0]
      exact ⟨hS, subset_rfl, le_rfl⟩
    | succ l ih =>
      intro T hT
      obtain ⟨R, hR, hRT⟩ : ∃ R ∈ barycentricIterate S l, IsBarycentricSubdivisionSimplex R T := hT
      obtain ⟨hRsimp, hRS, hδR⟩ := ih R hR
      obtain ⟨m, a, ha, hRa⟩ := hRsimp
      have hRsimp' : IsSimplex R := by unfold IsSimplex; exact ⟨m, a, ha, hRa⟩
      have hTR : T ⊆ R := thm3_subset_of_isBarycentricSubdivisionSimplex hRsimp' hRT
      have hTmem : T ∈ barycentricIterate R 1 := (thm3_mem_barycentricIterate_one R T).2 hRT
      obtain ⟨k, F, b, hF, hchain, hb, hTb⟩ := hRT
      have hF' : ∀ i, IsFaceOf (F i) (simplexSpan a) := by rw [← hRa]; exact hF
      have hTsimp : IsSimplex T := by
        unfold IsSimplex
        exact ⟨k, b, linIndep_barycenters_of_strictChain_faces a ha k F hF' hchain b hb, hTb⟩
      -- Lemma 2 for `R`, with the bound `m / (m + 1) ≤ n / (n + 1)`.
      have hmn : m ≤ n := thm3_le_of_isLinIndepPoints a ha
      have hL2 := simplicialMesh_barycentricIterate_one_le_of_isLinIndepPoints a ha
      rw [← hRa] at hL2
      have hfrac : (m : ℝ) / ((m : ℝ) + 1) ≤ c := by
        rw [hc, div_le_div_iff₀ (by positivity) (by positivity)]
        have : (m : ℝ) ≤ n := by exact_mod_cast hmn
        nlinarith
      have hδRnn : 0 ≤ diamWith euclideanDist R := thm3_diam_nonneg R
      have hbdd : BddAbove ((fun U : Set (Fin n → ℝ) => diamWith euclideanDist U) ''
          barycentricIterate R 1) := by
        refine ⟨K, ?_⟩
        rintro _ ⟨U, hU, rfl⟩
        have hUR : U ⊆ R := thm3_subset_of_isBarycentricSubdivisionSimplex hRsimp'
          ((thm3_mem_barycentricIterate_one R U).1 hU)
        exact thm3_diam_le hK0 (fun x hx y hy => hK x (hRS (hUR hx)) y (hRS (hUR hy)))
      have hTle : diamWith euclideanDist T ≤ simplicialMesh (barycentricIterate R 1) := by
        unfold simplicialMesh
        exact le_csSup hbdd (Set.mem_image_of_mem _ hTmem)
      have hδT : diamWith euclideanDist T ≤ c * (c ^ l * δ0) := by
        calc diamWith euclideanDist T ≤ simplicialMesh (barycentricIterate R 1) := hTle
          _ ≤ ((m : ℝ) / ((m : ℝ) + 1)) * diamWith euclideanDist R := hL2
          _ ≤ c * diamWith euclideanDist R := mul_le_mul_of_nonneg_right hfrac hδRnn
          _ ≤ c * (c ^ l * δ0) := mul_le_mul_of_nonneg_left hδR hc0
      have hpow : c ^ (l + 1) * δ0 = c * (c ^ l * δ0) := by ring
      refine ⟨hTsimp, hTR.trans hRS, ?_⟩
      rw [hpow]
      exact hδT
  obtain ⟨l, hl⟩ := exists_pow_lt_of_lt_one (show 0 < ε / (δ0 + 1) by positivity) hc1
  refine ⟨l, ?_⟩
  have hmesh : simplicialMesh (barycentricIterate S l) ≤ c ^ l * δ0 := by
    unfold simplicialMesh
    apply Real.sSup_le
    · rintro _ ⟨U, hU, rfl⟩
      exact (key l U hU).2.2
    · exact mul_nonneg (pow_nonneg hc0 l) hδ0nn
  have h1 : c ^ l * (δ0 + 1) < ε := (lt_div_iff₀ (by positivity)).1 hl
  have h2 : c ^ l * δ0 ≤ c ^ l * (δ0 + 1) :=
    mul_le_mul_of_nonneg_left (by linarith) (pow_nonneg hc0 l)
  linarith

end Engelking
