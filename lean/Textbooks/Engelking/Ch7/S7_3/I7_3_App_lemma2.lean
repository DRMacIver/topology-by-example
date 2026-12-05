import Engelking.Glossary.Ch7
open Set Topology
namespace Engelking

/-! Helper lemmas (all private). -/

/-- The Euclidean distance is the distance of the corresponding points of `EuclideanSpace`. -/
private theorem lemma2_euclid_eq_dist {n : ℕ} (x y : Fin n → ℝ) :
    euclideanDist x y = dist (WithLp.toLp 2 x : EuclideanSpace ℝ (Fin n)) (WithLp.toLp 2 y) := by
  rw [EuclideanSpace.dist_eq, euclideanDist]
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  simp [Real.dist_eq, sq_abs]

private theorem lemma2_euclid_comm {n : ℕ} (x y : Fin n → ℝ) :
    euclideanDist x y = euclideanDist y x := by
  rw [lemma2_euclid_eq_dist, lemma2_euclid_eq_dist, dist_comm]

private theorem lemma2_euclid_self {n : ℕ} (x : Fin n → ℝ) : euclideanDist x x = 0 := by
  unfold euclideanDist
  simp

private theorem lemma2_euclid_nonneg {n : ℕ} (x y : Fin n → ℝ) : 0 ≤ euclideanDist x y := by
  unfold euclideanDist
  exact Real.sqrt_nonneg _

private theorem lemma2_diam_nonneg {n : ℕ} (A : Set (Fin n → ℝ)) : 0 ≤ diamWith euclideanDist A := by
  unfold diamWith
  apply Real.sSup_nonneg
  rintro _ ⟨p, _, rfl⟩
  exact lemma2_euclid_nonneg _ _

/-- Every vertex `a j` lies in the simplex it spans. -/
private theorem lemma2_vertex_mem {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) (j : Fin (m + 1)) :
    a j ∈ simplexSpan a :=
  ⟨fun k => if k = j then 1 else 0, by simp, fun k => by by_cases h : k = j <;> simp [h],
    by simp [ite_smul]⟩

/-- A point of a simplex is within `R` of `y` when all vertices are (convexity). -/
private theorem lemma2_dist_le_of_mem {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    {x : Fin n → ℝ} (hx : x ∈ simplexSpan a) (y : Fin n → ℝ) (R : ℝ)
    (h : ∀ j, euclideanDist (a j) y ≤ R) : euclideanDist x y ≤ R := by
  obtain ⟨t, ht1, ht0, rfl⟩ := hx
  rw [lemma2_euclid_eq_dist]
  have hmem : ∀ j ∈ (Finset.univ : Finset (Fin (m + 1))),
      (WithLp.toLp 2 (a j) : EuclideanSpace ℝ (Fin n)) ∈
        Metric.closedBall (WithLp.toLp 2 y : EuclideanSpace ℝ (Fin n)) R := by
    intro j _
    rw [Metric.mem_closedBall, ← lemma2_euclid_eq_dist]
    exact h j
  have hc := (convex_closedBall (WithLp.toLp 2 y : EuclideanSpace ℝ (Fin n)) R).sum_mem
    (z := fun j => (WithLp.toLp 2 (a j) : EuclideanSpace ℝ (Fin n)))
    (fun j _ => ht0 j) ht1 hmem
  have hsum : ∑ j, t j • (WithLp.toLp 2 (a j) : EuclideanSpace ℝ (Fin n)) =
      WithLp.toLp 2 (∑ j, t j • a j) := by
    simp [WithLp.toLp_sum]
  rw [Metric.mem_closedBall, hsum] at hc
  exact hc

/-- Pairwise bound on the vertices of a simplex gives the same bound on all of its points. -/
private theorem lemma2_dist_le_of_pairs {n m : ℕ} (b : Fin (m + 1) → (Fin n → ℝ)) (M : ℝ)
    (hb : ∀ i j, euclideanDist (b i) (b j) ≤ M) {x y : Fin n → ℝ} (hx : x ∈ simplexSpan b)
    (hy : y ∈ simplexSpan b) : euclideanDist x y ≤ M := by
  have h1 : ∀ j, euclideanDist (b j) y ≤ M := fun j => by
    rw [lemma2_euclid_comm (b j) y]
    exact lemma2_dist_le_of_mem b hy (b j) M (fun i => hb i j)
  exact lemma2_dist_le_of_mem b hx y M h1

/-- The distance of two points of a simplex is at most its diameter. -/
private theorem lemma2_dist_le_diam {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) {x y : Fin n → ℝ}
    (hx : x ∈ simplexSpan a) (hy : y ∈ simplexSpan a) :
    euclideanDist x y ≤ diamWith euclideanDist (simplexSpan a) := by
  have hM : ∀ i j, euclideanDist (a i) (a j) ≤ ∑ i', ∑ j', euclideanDist (a i') (a j') := by
    intro i j
    calc euclideanDist (a i) (a j)
        ≤ ∑ j', euclideanDist (a i) (a j') :=
          Finset.single_le_sum (f := fun j' => euclideanDist (a i) (a j'))
            (fun j' _ => lemma2_euclid_nonneg _ _) (Finset.mem_univ j)
      _ ≤ ∑ i', ∑ j', euclideanDist (a i') (a j') :=
          Finset.single_le_sum (f := fun i' => ∑ j', euclideanDist (a i') (a j'))
            (fun i' _ => Finset.sum_nonneg fun j' _ => lemma2_euclid_nonneg _ _) (Finset.mem_univ i)
  have hbdd : BddAbove ((fun p : (Fin n → ℝ) × (Fin n → ℝ) => euclideanDist p.1 p.2) ''
      (simplexSpan a ×ˢ simplexSpan a)) := by
    refine ⟨∑ i', ∑ j', euclideanDist (a i') (a j'), ?_⟩
    rintro _ ⟨⟨x', y'⟩, ⟨hx', hy'⟩, rfl⟩
    exact lemma2_dist_le_of_pairs a _ hM hx' hy'
  unfold diamWith
  exact le_csSup hbdd ⟨(x, y), ⟨hx, hy⟩, rfl⟩

/-- A simplex whose vertices are pairwise within `M` has diameter at most `M`. -/
private theorem lemma2_diam_le {n m : ℕ} (b : Fin (m + 1) → (Fin n → ℝ)) (M : ℝ) (hM : 0 ≤ M)
    (hb : ∀ i j, euclideanDist (b i) (b j) ≤ M) :
    diamWith euclideanDist (simplexSpan b) ≤ M := by
  unfold diamWith
  refine Real.sSup_le ?_ hM
  rintro _ ⟨⟨x, y⟩, ⟨hx, hy⟩, rfl⟩
  exact lemma2_dist_le_of_pairs b M hb hx hy

/-- If `x` is a convex combination of the vertices `w t` with weights `1/(d+1)`, then the distance from
`w s` to `x` is at most `d/(d+1)` times a bound `δ` for the distances from `w s` to the other vertices. -/
private theorem lemma2_bary_dist {n d : ℕ} (w : Fin (d + 1) → (Fin n → ℝ)) (s : Fin (d + 1)) (δ : ℝ)
    (hδ : ∀ t, euclideanDist (w t) (w s) ≤ δ) :
    euclideanDist (w s) (barycenterOf w) ≤ ((d : ℝ) / ((d : ℝ) + 1)) * δ := by
  have hsum : ∑ _t : Fin (d + 1), ((d : ℝ) + 1)⁻¹ = 1 := by
    rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    push_cast
    exact mul_inv_cancel₀ (by positivity)
  have hlam0 : 0 ≤ ((d : ℝ) + 1)⁻¹ := by positivity
  have hb : (WithLp.toLp 2 (barycenterOf w) : EuclideanSpace ℝ (Fin n)) =
      ∑ t, ((d : ℝ) + 1)⁻¹ • WithLp.toLp 2 (w t) := by
    simp [barycenterOf, WithLp.toLp_sum]
  have key : (WithLp.toLp 2 (barycenterOf w) : EuclideanSpace ℝ (Fin n))
      - WithLp.toLp 2 (w s)
      = ∑ t, ((d : ℝ) + 1)⁻¹ • (WithLp.toLp 2 (w t) - WithLp.toLp 2 (w s)) := by
    rw [hb]
    simp only [smul_sub, Finset.sum_sub_distrib, ← Finset.sum_smul, hsum, one_smul]
  rw [lemma2_euclid_eq_dist, dist_comm, dist_eq_norm, key]
  calc ‖∑ t, ((d : ℝ) + 1)⁻¹ • (WithLp.toLp 2 (w t) - WithLp.toLp 2 (w s))‖
      ≤ ∑ t, ‖((d : ℝ) + 1)⁻¹ • (WithLp.toLp 2 (w t) - WithLp.toLp 2 (w s))‖ := norm_sum_le _ _
    _ = ∑ t, ((d : ℝ) + 1)⁻¹ * euclideanDist (w t) (w s) :=
        Finset.sum_congr rfl fun t _ => by
          rw [norm_smul, Real.norm_of_nonneg hlam0, lemma2_euclid_eq_dist, dist_eq_norm]
    _ = ∑ t ∈ Finset.univ.erase s, ((d : ℝ) + 1)⁻¹ * euclideanDist (w t) (w s) := by
        rw [← Finset.add_sum_erase Finset.univ (fun t => ((d : ℝ) + 1)⁻¹ * euclideanDist (w t) (w s))
          (Finset.mem_univ s), lemma2_euclid_self, mul_zero, zero_add]
    _ ≤ ∑ _t ∈ Finset.univ.erase s, ((d : ℝ) + 1)⁻¹ * δ :=
        Finset.sum_le_sum fun t _ => mul_le_mul_of_nonneg_left (hδ t) hlam0
    _ = ((d : ℝ) / ((d : ℝ) + 1)) * δ := by
        rw [Finset.sum_const, Finset.card_erase_of_mem (Finset.mem_univ s), Finset.card_univ,
          Fintype.card_fin, Nat.add_sub_cancel, nsmul_eq_mul, div_eq_mul_inv]
        ring

/-- The barycentre of a simplex lies in it. -/
private theorem lemma2_bary_mem {n g : ℕ} (w : Fin (g + 1) → (Fin n → ℝ)) :
    barycenterOf w ∈ simplexSpan w := by
  refine ⟨fun _ => ((g : ℝ) + 1)⁻¹, ?_, fun _ => by positivity, rfl⟩
  show ∑ _j : Fin (g + 1), ((g : ℝ) + 1)⁻¹ = 1
  rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  push_cast
  exact mul_inv_cancel₀ (by positivity)

private theorem lemma2_exists_pos {k : ℕ} (u : Fin (k + 1) → ℝ) (hu : ∑ i, u i = 1) :
    ∃ i, 0 < u i := by
  by_contra hneg
  have : ∑ i, u i ≤ 0 := Finset.sum_nonpos fun i _ =>
    le_of_not_gt fun h => hneg ⟨i, h⟩
  linarith

/-- Extreme-point property of a simplex: if a vertex `c j` of a linearly independent family is a convex
combination of points `x r` of the simplex, then every `x r` with positive weight equals `c j`. -/
private theorem lemma2_vertex_of_convex {n m k : ℕ} (c : Fin (m + 1) → (Fin n → ℝ))
    (hc : IsLinIndepPoints c) (j : Fin (m + 1)) (x : Fin (k + 1) → (Fin n → ℝ))
    (u : Fin (k + 1) → ℝ) (hu0 : ∀ r, 0 ≤ u r) (hu1 : ∑ r, u r = 1)
    (hx : ∀ r, x r ∈ simplexSpan c) (hcj : c j = ∑ r, u r • x r) :
    ∀ r, 0 < u r → x r = c j := by
  have hx' : ∀ r, ∃ t : Fin (m + 1) → ℝ, ∑ i, t i = 1 ∧ (∀ i, 0 ≤ t i) ∧
      x r = ∑ i, t i • c i := fun r => hx r
  choose t ht using hx'
  have e1 : ∑ i, (∑ r, u r * t r i) • c i = ∑ r, u r • x r := by
    simp only [Finset.sum_smul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun r _ => ?_
    rw [(ht r).2.2, Finset.smul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [mul_smul]
  have e2 : ∑ i, (if i = j then (1 : ℝ) else 0) • c i = c j := by
    simp
  have s1 : ∑ i, ∑ r, u r * t r i = 1 := by
    rw [Finset.sum_comm, ← hu1]
    refine Finset.sum_congr rfl fun r _ => ?_
    rw [← Finset.mul_sum, (ht r).1, mul_one]
  have h1 : ∑ i, ((∑ r, u r * t r i) - (if i = j then (1 : ℝ) else 0)) • c i = 0 := by
    simp only [sub_smul, Finset.sum_sub_distrib]
    rw [e1, e2, ← hcj, sub_self]
  have h2 : ∑ i, ((∑ r, u r * t r i) - (if i = j then (1 : ℝ) else 0)) = 0 := by
    rw [Finset.sum_sub_distrib, s1]
    simp
  have hcoef : ∀ i, ∑ r, u r * t r i = if i = j then 1 else 0 := fun i =>
    sub_eq_zero.1 (hc (fun i => (∑ r, u r * t r i) - (if i = j then (1 : ℝ) else 0)) h1 h2 i)
  have hle1 : ∀ r', t r' j ≤ 1 := fun r' => by
    calc t r' j ≤ ∑ i, t r' i := Finset.single_le_sum (fun i _ => (ht r').2.1 i) (Finset.mem_univ j)
      _ = 1 := (ht r').1
  have hjj : ∑ r', u r' * t r' j = 1 := by
    have := hcoef j
    simpa using this
  have hsum0 : ∑ r', u r' * (1 - t r' j) = 0 := by
    simp only [mul_sub, mul_one, Finset.sum_sub_distrib, hjj, hu1, sub_self]
  intro r hr
  have hterm : u r * (1 - t r j) = 0 :=
    (Finset.sum_eq_zero_iff_of_nonneg
      (fun r' _ => mul_nonneg (hu0 r') (by linarith [hle1 r']))).1 hsum0 r (Finset.mem_univ r)
  have hrj : t r j = 1 := by
    have h0 : 1 - t r j = 0 := (mul_eq_zero.1 hterm).resolve_left hr.ne'
    linarith
  have hrest : ∑ i ∈ Finset.univ.erase j, t r i = 0 := by
    have h3 := Finset.add_sum_erase Finset.univ (t r) (Finset.mem_univ j)
    rw [(ht r).1, hrj] at h3
    linarith
  have hz : ∀ i ∈ Finset.univ.erase j, t r i = 0 := fun i hi =>
    (Finset.sum_eq_zero_iff_of_nonneg (fun i' _ => (ht r).2.1 i')).1 hrest i hi
  have hzero_sum : ∑ i ∈ Finset.univ.erase j, t r i • c i = 0 :=
    Finset.sum_eq_zero fun i hi => by rw [hz i hi, zero_smul]
  have hsplit : ∑ i, t r i • c i = t r j • c j + ∑ i ∈ Finset.univ.erase j, t r i • c i :=
    (Finset.add_sum_erase Finset.univ (fun i => t r i • c i) (Finset.mem_univ j)).symm
  rw [(ht r).2.2, hsplit, hzero_sum, add_zero, hrj, one_smul]

/-- The vertices of a face of a simplex `c` form a subfamily of `c`: a face lies in its simplex. -/
private theorem lemma2_comp_subset {n m k : ℕ} (c : Fin (m + 1) → (Fin n → ℝ))
    (e : Fin (k + 1) → Fin (m + 1)) :
    simplexSpan (c ∘ e) ⊆ simplexSpan c := by
  rintro x ⟨t, ht1, ht0, rfl⟩
  refine ⟨fun j => ∑ r, if e r = j then t r else 0, ?_, ?_, ?_⟩
  · rw [Finset.sum_comm]
    simpa using ht1
  · intro j
    exact Finset.sum_nonneg fun r _ => by
      by_cases h : e r = j <;> simp [h, ht0]
  · simp only [Finset.sum_smul, ite_smul, zero_smul]
    rw [Finset.sum_comm]
    simp [Finset.sum_ite_eq]

private theorem lemma2_face_subset {n : ℕ} {G S : Set (Fin n → ℝ)} (hG : IsFaceOf G S) : G ⊆ S := by
  obtain ⟨_, c, _, hSc, _, e, _, hGc⟩ := hG
  rw [hGc, hSc]
  exact lemma2_comp_subset c e

/-- A linearly independent family inside an `m`-simplex has at most `m + 1` members. -/
private theorem lemma2_card_le {n m d : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    (w : Fin (d + 1) → (Fin n → ℝ)) (hw : IsLinIndepPoints w) (hwS : ∀ t, w t ∈ simplexSpan a) :
    d ≤ m := by
  have haff : AffineIndependent ℝ w := (isLinIndepPoints_iff_affineIndependent w).1 hw
  have h1 : d ≤ Module.finrank ℝ (vectorSpan ℝ (Set.range w)) :=
    (affineIndependent_iff_le_finrank_vectorSpan ℝ w (n := d) (Fintype.card_fin _)).1 haff
  have hmem : ∀ t, w t ∈ affineSpan ℝ (Set.range a) := fun t =>
    convexHull_subset_affineSpan (𝕜 := ℝ) (Set.range a)
      (by rw [← simplexSpan_eq_convexHull]; exact hwS t)
  have hle : affineSpan ℝ (Set.range w) ≤ affineSpan ℝ (Set.range a) :=
    affineSpan_le.2 (by rintro _ ⟨t, rfl⟩; exact hmem t)
  have hdir := AffineSubspace.direction_le hle
  rw [direction_affineSpan, direction_affineSpan] at hdir
  have h2 := Submodule.finrank_mono hdir
  have h3 : Module.finrank ℝ (vectorSpan ℝ (Set.range a)) ≤ m :=
    finrank_vectorSpan_range_le ℝ a (Fintype.card_fin _)
  omega

/-- The pairwise estimate for two faces `G ⊆ H` of the simplex with barycentres `p`, `q`. -/
private theorem lemma2_pair {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    {G H : Set (Fin n → ℝ)} (hGH : G ⊆ H) (hHS : H ⊆ simplexSpan a) (hG : IsFaceOf G (simplexSpan a))
    {p q : Fin n → ℝ} (hp : IsBarycenterOfSimplex G p) (hq : IsBarycenterOfSimplex H q) :
    euclideanDist p q ≤ ((m : ℝ) / ((m : ℝ) + 1)) * diamWith euclideanDist (simplexSpan a) := by
  obtain ⟨g, wG, hwG, hGeq, rfl⟩ := hp
  obtain ⟨d, wH, hwH, hHeq, rfl⟩ := hq
  obtain ⟨_, c, hc, hSc, _, e, _, hGc⟩ := hG
  have hwGmem : ∀ r, wG r ∈ G := fun r => by rw [hGeq]; exact lemma2_vertex_mem wG r
  have hwHmem : ∀ t, wH t ∈ H := fun t => by rw [hHeq]; exact lemma2_vertex_mem wH t
  have hwHc : ∀ t, wH t ∈ simplexSpan c := fun t => by
    rw [← hSc]; exact hHS (hwHmem t)
  -- every vertex of the smaller face is a vertex of the larger one
  have hvert : ∀ r, ∃ s, wG r = wH s := by
    intro r
    have hmem : wG r ∈ simplexSpan (c ∘ e) := by rw [← hGc]; exact hwGmem r
    obtain ⟨u, hu1, hu0, hue⟩ := hmem
    have hx : ∀ s, (c ∘ e) s ∈ simplexSpan wG := fun s => by
      rw [← hGeq, hGc]; exact lemma2_vertex_mem (c ∘ e) s
    obtain ⟨s0, hs0⟩ := lemma2_exists_pos u hu1
    have hcs0 : c (e s0) = wG r :=
      lemma2_vertex_of_convex wG hwG r (c ∘ e) u hu0 hu1 hx hue s0 hs0
    have hG0 : c (e s0) ∈ G := by rw [hGc]; exact lemma2_vertex_mem (c ∘ e) s0
    have hH0 : c (e s0) ∈ simplexSpan wH := by rw [← hHeq]; exact hGH hG0
    obtain ⟨v, hv1, hv0, hve⟩ := hH0
    obtain ⟨t0, ht0⟩ := lemma2_exists_pos v hv1
    have hwt : wH t0 = c (e s0) :=
      lemma2_vertex_of_convex c hc (e s0) wH v hv0 hv1 hwHc hve t0 ht0
    exact ⟨t0, by rw [hwt, hcs0]⟩
  set δ := diamWith euclideanDist (simplexSpan a) with hδdef
  have hδ0 : 0 ≤ δ := lemma2_diam_nonneg _
  have hdm : d ≤ m := lemma2_card_le a wH hwH (fun t => hHS (hwHmem t))
  have hfrac : (d : ℝ) / ((d : ℝ) + 1) ≤ (m : ℝ) / ((m : ℝ) + 1) := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have : (d : ℝ) ≤ m := by exact_mod_cast hdm
    nlinarith
  refine lemma2_dist_le_of_mem wG (lemma2_bary_mem wG) (barycenterOf wH)
    (((m : ℝ) / ((m : ℝ) + 1)) * δ) ?_
  intro r
  obtain ⟨s, hs⟩ := hvert r
  rw [hs]
  have hδs : ∀ t, euclideanDist (wH t) (wH s) ≤ δ := fun t =>
    lemma2_dist_le_diam a (hHS (hwHmem t)) (hHS (hwHmem s))
  calc euclideanDist (wH s) (barycenterOf wH) ≤ ((d : ℝ) / ((d : ℝ) + 1)) * δ :=
        lemma2_bary_dist wH s δ hδs
    _ ≤ ((m : ℝ) / ((m : ℝ) + 1)) * δ := mul_le_mul_of_nonneg_right hfrac hδ0

/-! Main result. -/

/-- Engelking 7.3.App.lemma2. The mesh of the barycentric subdivision of an `m`-dimensional simplex `S` (with
linearly independent vertices `a₀, …, a_m` in `ℝⁿ`) is at most `m / (m + 1)` times the Euclidean diameter of `S`.
The barycentric subdivision is the stage-one family `barycentricIterate S 1`. -/
theorem simplicialMesh_barycentricIterate_one_le_of_isLinIndepPoints {n m : ℕ}
    (a : Fin (m + 1) → (Fin n → ℝ)) (ha : IsLinIndepPoints a) :
    simplicialMesh (barycentricIterate (simplexSpan a) 1) ≤
      ((m : ℝ) / ((m : ℝ) + 1)) * diamWith euclideanDist (simplexSpan a) := by
  -- the argument uses only the faces' own witnesses, so this hypothesis is not needed
  have _ha := ha
  have hM0 : 0 ≤ ((m : ℝ) / ((m : ℝ) + 1)) * diamWith euclideanDist (simplexSpan a) :=
    mul_nonneg (by positivity) (lemma2_diam_nonneg _)
  unfold simplicialMesh
  refine Real.sSup_le ?_ hM0
  rintro _ ⟨T, hT, rfl⟩
  obtain ⟨R, hR, hRT⟩ := hT
  have hRS : R = simplexSpan a := by simpa [barycentricIterate] using hR
  subst hRS
  obtain ⟨k, F, b, hF, hFlt, hFb, hTb⟩ := hRT
  show diamWith euclideanDist T ≤ _
  rw [hTb]
  refine lemma2_diam_le b _ hM0 ?_
  intro i j
  rcases lt_trichotomy i j with hij | rfl | hij
  · rw [lemma2_euclid_comm]
    exact lemma2_pair a (hFlt i j hij).subset (lemma2_face_subset (hF i)) (hF j) (hFb j) (hFb i)
  · rw [lemma2_euclid_self]
    exact hM0
  · exact lemma2_pair a (hFlt j i hij).subset (lemma2_face_subset (hF j)) (hF i) (hFb i) (hFb j)

end Engelking
