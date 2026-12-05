import Engelking.Glossary.Ch4
import Engelking.Ch2.S2_3.I2_3_9
import Engelking.Ch4.S4_1.I4_1_7
open Set Topology
namespace Engelking

universe u

-- LOCAL DEF: formula (5) of the book, the metric on a finite Cartesian product defined by
-- `ρ(x, y) = √(∑ᵢ ρᵢ(xᵢ, yᵢ)²)`. The book's indices `1, …, k` are `Fin k` here, counted from `0`.
/-- Engelking 4.2.11, formula (5): for metrics `ρ i` on the factors `X i` of a finite product, the
distance `ρ(x, y) = √(∑ᵢ (ρ i (x i) (y i))²)` between two points of the product. -/
noncomputable def euclideanProductMetric {k : ℕ} {X : Fin k → Type u}
    (ρ : ∀ i, X i → X i → ℝ) (x y : ∀ i, X i) : ℝ :=
  Real.sqrt (∑ i : Fin k, (ρ i (x i) (y i)) ^ 2)

/-- Minkowski's inequality for the finite Euclidean form: if `0 ≤ aᵢ ≤ bᵢ + cᵢ`, then
`√(∑ aᵢ²) ≤ √(∑ bᵢ²) + √(∑ cᵢ²)`. The proof expands `∑ (bᵢ + cᵢ)²` and bounds the cross term by
the Cauchy inequality of Example 4.1.7. -/
private lemma sqrt_sum_sq_le_add {k : ℕ} (a b c : Fin k → ℝ) (ha : ∀ i, 0 ≤ a i)
    (h : ∀ i, a i ≤ b i + c i) :
    Real.sqrt (∑ i, a i ^ 2) ≤ Real.sqrt (∑ i, b i ^ 2) + Real.sqrt (∑ i, c i ^ 2) := by
  have hA2 : Real.sqrt (∑ i, b i ^ 2) ^ 2 = ∑ i, b i ^ 2 :=
    Real.sq_sqrt (Finset.sum_nonneg fun i _ => sq_nonneg _)
  have hB2 : Real.sqrt (∑ i, c i ^ 2) ^ 2 = ∑ i, c i ^ 2 :=
    Real.sq_sqrt (Finset.sum_nonneg fun i _ => sq_nonneg _)
  have hbc : ∑ i, b i * c i ≤ Real.sqrt (∑ i, b i ^ 2) * Real.sqrt (∑ i, c i ^ 2) :=
    (le_abs_self _).trans (abs_sum_mul_le_sqrt_sum_sq_mul_sqrt_sum_sq k b c)
  have hsq : ∑ i, a i ^ 2 ≤ ∑ i, (b i + c i) ^ 2 :=
    Finset.sum_le_sum fun i _ => by nlinarith [ha i, h i]
  have hexp : ∑ i, (b i + c i) ^ 2 = ∑ i, b i ^ 2 + 2 * ∑ i, b i * c i + ∑ i, c i ^ 2 := by
    rw [Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun i _ => by ring
  have hnn : 0 ≤ Real.sqrt (∑ i, b i ^ 2) + Real.sqrt (∑ i, c i ^ 2) := by positivity
  have key : ∑ i, a i ^ 2 ≤ (Real.sqrt (∑ i, b i ^ 2) + Real.sqrt (∑ i, c i ^ 2)) ^ 2 := by
    nlinarith [hsq, hexp, hA2, hB2, hbc]
  calc Real.sqrt (∑ i, a i ^ 2)
      ≤ Real.sqrt ((Real.sqrt (∑ i, b i ^ 2) + Real.sqrt (∑ i, c i ^ 2)) ^ 2) :=
        Real.sqrt_le_sqrt key
    _ = Real.sqrt (∑ i, b i ^ 2) + Real.sqrt (∑ i, c i ^ 2) := Real.sqrt_sq hnn

/-- Engelking 4.2.11: for metrics `ρ i`, each of which is a metric on the metrizable space `X i`,
the function `euclideanProductMetric ρ` of formula (5) is a metric on the finite product. -/
theorem isMetric_euclideanProductMetric {k : ℕ} {X : Fin k → Type u}
    [∀ i, TopologicalSpace (X i)] (ρ : ∀ i, X i → X i → ℝ) (hρ : ∀ i, IsMetricOn (ρ i)) :
    IsMetric (euclideanProductMetric ρ) := by
  have hm : ∀ i, IsMetric (ρ i) := fun i => (hρ i).1
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · intro x
    have h0 : ∀ i, ρ i (x i) (x i) = 0 := fun i => (hm i).1.1 (x i)
    unfold euclideanProductMetric
    simp [h0]
  · intro x y
    exact Real.sqrt_nonneg _
  · intro x y
    unfold euclideanProductMetric
    congr 1
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [(hm i).1.2.2.1 (x i) (y i)]
  · intro x y z
    unfold euclideanProductMetric
    exact sqrt_sum_sq_le_add (fun i => ρ i (x i) (z i)) (fun i => ρ i (x i) (y i))
      (fun i => ρ i (y i) (z i)) (fun i => (hm i).1.2.1 (x i) (z i))
      (fun i => (hm i).1.2.2.2 (x i) (y i) (z i))
  · intro x y h
    unfold euclideanProductMetric at h
    have hS : ∑ i, ρ i (x i) (y i) ^ 2 ≤ 0 := Real.sqrt_eq_zero'.1 h
    have hS0 : ∑ i, ρ i (x i) (y i) ^ 2 = 0 :=
      le_antisymm hS (Finset.sum_nonneg fun i _ => sq_nonneg _)
    funext i
    have hi := (Finset.sum_eq_zero_iff_of_nonneg fun i _ => sq_nonneg (ρ i (x i) (y i))).1
      hS0 i (Finset.mem_univ i)
    exact (hm i).2 (x i) (y i) ((pow_eq_zero_iff two_ne_zero).1 hi)

/-- A small ball `{z | ρ x z < δ}` of a metric `ρ` on `X` is open for the given topology. -/
private lemma isOpen_ball_of_isMetricOn {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) (x : X) (δ : ℝ) : IsOpen {z | ρ x z < δ} := by
  have h : @IsOpen X (metricTopology ρ) {z | ρ x z < δ} := by
    rw [isOpen_metricTopology_iff]
    intro z hz
    have hz' : ρ x z < δ := hz
    refine ⟨δ - ρ x z, by linarith, fun y hy => ?_⟩
    have htri := hρ.1.1.2.2.2 x z y
    show ρ x y < δ
    linarith
  rwa [hρ.2] at h

/-- Finitely many positive reals have a common positive lower bound. -/
private lemma exists_pos_le_all {k : ℕ} (r : Fin k → ℝ) (hr : ∀ a, 0 < r a) :
    ∃ δ > 0, ∀ a, δ ≤ r a := by
  classical
  have key : ∀ s : Finset (Fin k), ∃ δ > 0, ∀ a ∈ s, δ ≤ r a := by
    intro s
    refine Finset.induction_on s ?_ ?_
    · exact ⟨1, one_pos, fun a ha => by simp at ha⟩
    · intro a s _ ih
      obtain ⟨δ, hδ, hle⟩ := ih
      refine ⟨min δ (r a), lt_min hδ (hr a), fun b hb => ?_⟩
      rcases Finset.mem_insert.1 hb with rfl | hb'
      · exact min_le_right _ _
      · exact (min_le_left _ _).trans (hle b hb')
  obtain ⟨δ, hδ, hle⟩ := key Finset.univ
  exact ⟨δ, hδ, fun a => hle a (Finset.mem_univ a)⟩

/-- If `0 ≤ tₐ < r / (k+1)` for all `a` in a `k`-element index set, then `∑ tₐ² < r²`. -/
private lemma sum_sq_lt_of_lt {k : ℕ} (t : Fin k → ℝ) (hnn : ∀ a, 0 ≤ t a) {r : ℝ} (hr : 0 < r)
    (h : ∀ a, t a < r / ((k : ℝ) + 1)) : ∑ a, t a ^ 2 < r ^ 2 := by
  have hδ : ∀ a, t a ^ 2 ≤ (r / ((k : ℝ) + 1)) ^ 2 := fun a => by
    nlinarith [h a, hnn a]
  calc ∑ a, t a ^ 2 ≤ ∑ _a : Fin k, (r / ((k : ℝ) + 1)) ^ 2 :=
        Finset.sum_le_sum fun a _ => hδ a
    _ = (k : ℝ) * (r / ((k : ℝ) + 1)) ^ 2 := by simp
    _ < r ^ 2 := by
      rw [div_pow, ← mul_div_assoc, div_lt_iff₀ (by positivity)]
      nlinarith [mul_pos (pow_pos hr 2) (by positivity : (0 : ℝ) < (k : ℝ) ^ 2 + k + 1)]

/-- Engelking 4.2.11: the metric of formula (5) induces the Cartesian product topology on the
finite product of the spaces `X i`. -/
theorem metricTopology_euclideanProductMetric_eq_pi {k : ℕ} {X : Fin k → Type u}
    [∀ i, TopologicalSpace (X i)] (ρ : ∀ i, X i → X i → ℝ) (hρ : ∀ i, IsMetricOn (ρ i)) :
    metricTopology (euclideanProductMetric ρ) = (inferInstance : TopologicalSpace (∀ i, X i)) := by
  have hnn : ∀ a (u v : X a), 0 ≤ ρ a u v := fun a u v => (hρ a).1.1.2.1 u v
  ext U
  rw [isOpen_metricTopology_iff, isOpen_pi_iff']
  constructor
  · intro hU p hp
    obtain ⟨r, hr, hball⟩ := hU p hp
    refine ⟨fun a => {z : X a | ρ a (p a) z < r / ((k : ℝ) + 1)}, fun a => ⟨?_, ?_⟩, ?_⟩
    · exact isOpen_ball_of_isMetricOn (hρ a) (p a) _
    · show ρ a (p a) (p a) < _
      rw [(hρ a).1.1.1 (p a)]
      have hk1 : (0 : ℝ) < (k : ℝ) + 1 := by positivity
      exact div_pos hr hk1
    · intro z hz
      have hz' : ∀ a, ρ a (p a) (z a) < r / ((k : ℝ) + 1) := fun a => Set.mem_univ_pi.1 hz a
      apply hball
      unfold euclideanProductMetric
      rw [Real.sqrt_lt' hr]
      exact sum_sq_lt_of_lt (fun a => ρ a (p a) (z a)) (fun a => hnn a _ _) hr hz'
  · intro hU p hp
    obtain ⟨u, hu, hsub⟩ := hU p hp
    have hopen : ∀ a, ∃ r > 0, ∀ z, ρ a (p a) z < r → z ∈ u a := by
      intro a
      have h' : @IsOpen (X a) (metricTopology (ρ a)) (u a) := by
        rw [(hρ a).2]
        exact (hu a).1
      exact isOpen_metricTopology_iff.1 h' (p a) (hu a).2
    choose r hr hball using hopen
    obtain ⟨δ, hδ, hδle⟩ := exists_pos_le_all r hr
    have hterm : ∀ (z : ∀ i, X i) (a : Fin k),
        ρ a (p a) (z a) ≤ euclideanProductMetric ρ p z := by
      intro z a
      unfold euclideanProductMetric
      exact (le_abs_self _).trans (Real.abs_le_sqrt
        (Finset.single_le_sum (f := fun b => ρ b (p b) (z b) ^ 2)
          (fun b _ => sq_nonneg _) (Finset.mem_univ a)))
    refine ⟨δ, hδ, fun z hz => hsub (Set.mem_univ_pi.2 fun a => ?_)⟩
    exact hball a (z a) (lt_of_lt_of_le (lt_of_le_of_lt (hterm z a) hz) (hδle a))

/-- Engelking 4.2.11 (consequence for `ℝ^n`): the Cartesian product topology on Euclidean `n`-space
`ℝ^n = Fin n → ℝ` coincides with the topology induced by the natural metric, that is, the metric of
formula (5) built from `ρ_i(x_i, y_i) = |x_i − y_i|`. -/
theorem metricTopology_euclideanProductMetric_real_eq_pi (n : ℕ) :
    metricTopology (euclideanProductMetric (X := fun _ : Fin n => ℝ)
      (fun _ => (dist : ℝ → ℝ → ℝ))) = (inferInstance : TopologicalSpace (Fin n → ℝ)) := by
  apply metricTopology_euclideanProductMetric_eq_pi
  intro i
  exact ⟨isMetric_dist, metricTopology_dist⟩

/-- Engelking 4.2.11 (consequence for `ℝ^n`): a subset of `ℝ^n` is bounded in the sense of §3.2
(`IsBoundedRn`) if and only if it is bounded in the metric space `(ℝ^n, ρ)` for the natural metric `ρ`
of formula (5) built from `ρ_i(x_i, y_i) = |x_i − y_i|`. -/
theorem isBoundedRn_iff_isBoundedSet_euclideanProductMetric_real (n : ℕ) (A : Set (Fin n → ℝ)) :
    IsBoundedRn A ↔ IsBoundedSet (euclideanProductMetric (X := fun _ : Fin n => ℝ)
      (fun _ => (dist : ℝ → ℝ → ℝ))) A := by
  have hd : ∀ x y : Fin n → ℝ, euclideanProductMetric (X := fun _ : Fin n => ℝ)
      (fun _ => (dist : ℝ → ℝ → ℝ)) x y = Real.sqrt (∑ i, |x i - y i| ^ 2) := by
    intro x y
    simp only [euclideanProductMetric, Real.dist_eq]
  have hterm : ∀ (x y : Fin n → ℝ) (i : Fin n), |x i - y i| ≤
      euclideanProductMetric (X := fun _ : Fin n => ℝ) (fun _ => (dist : ℝ → ℝ → ℝ)) x y := by
    intro x y i
    rw [hd]
    calc |x i - y i| = Real.sqrt (|x i - y i| ^ 2) := (Real.sqrt_sq (abs_nonneg _)).symm
      _ ≤ Real.sqrt (∑ j, |x j - y j| ^ 2) :=
        Real.sqrt_le_sqrt (Finset.single_le_sum (f := fun j => |x j - y j| ^ 2)
          (fun j _ => sq_nonneg _) (Finset.mem_univ i))
  constructor
  · rintro ⟨a, b, h⟩
    unfold IsBoundedSet diam
    refine lt_of_le_of_lt (b := ENNReal.ofReal (Real.sqrt (∑ _i : Fin n, (b - a) ^ 2))) ?_
      ENNReal.ofReal_lt_top
    refine iSup₂_le fun x hx => iSup₂_le fun y hy => ENNReal.ofReal_le_ofReal ?_
    rw [hd]
    refine Real.sqrt_le_sqrt (Finset.sum_le_sum fun i _ => ?_)
    have hxi := Set.mem_Icc.1 (Set.mem_univ_pi.1 (h hx) i)
    have hyi := Set.mem_Icc.1 (Set.mem_univ_pi.1 (h hy) i)
    have h1 : |x i - y i| ≤ b - a :=
      abs_sub_le_iff.2 ⟨by linarith, by linarith⟩
    nlinarith [abs_nonneg (x i - y i), h1]
  · intro hA
    have hA' : diam (euclideanProductMetric (X := fun _ : Fin n => ℝ)
        (fun _ => (dist : ℝ → ℝ → ℝ))) A < ⊤ := hA
    rcases A.eq_empty_or_nonempty with rfl | ⟨x0, hx0⟩
    · exact ⟨0, 0, Set.empty_subset _⟩
    · have key : ∀ x ∈ A, euclideanProductMetric (X := fun _ : Fin n => ℝ)
          (fun _ => (dist : ℝ → ℝ → ℝ)) x0 x ≤ (diam (euclideanProductMetric
            (X := fun _ : Fin n => ℝ) (fun _ => (dist : ℝ → ℝ → ℝ))) A).toReal := by
        intro x hx
        rw [← ENNReal.ofReal_le_iff_le_toReal (ne_of_lt hA')]
        exact le_iSup₂_of_le x0 hx0 (le_iSup₂_of_le x hx le_rfl)
      refine ⟨-(∑ j, |x0 j| + (diam (euclideanProductMetric
          (X := fun _ : Fin n => ℝ) (fun _ => (dist : ℝ → ℝ → ℝ))) A).toReal),
        ∑ j, |x0 j| + (diam (euclideanProductMetric
          (X := fun _ : Fin n => ℝ) (fun _ => (dist : ℝ → ℝ → ℝ))) A).toReal, ?_⟩
      intro x hx
      refine Set.mem_univ_pi.2 fun i => Set.mem_Icc.2 ?_
      have h1 := abs_le.1 ((hterm x0 x i).trans (key x hx))
      have h2 : |x0 i| ≤ ∑ j, |x0 j| :=
        Finset.single_le_sum (f := fun j => |x0 j|) (fun j _ => abs_nonneg _) (Finset.mem_univ i)
      have h3 := le_abs_self (x0 i)
      have h4 := neg_abs_le (x0 i)
      constructor <;> linarith [h1.1, h1.2]

end Engelking
