import Engelking.Glossary.Ch8
import Engelking.Ch4.S4_2.I4_2_14
import Engelking.Ch8.S8_1.I8_1_D_metric_topologies
import Engelking.Ch8.S8_1.I8_1_18
import Engelking.Ch8.S8_2.I8_2_D_bounded_metric_uniformity
open Set Topology
namespace Engelking

/-! ### Helpers for the truncated metric `ρ₁ = min(1, |x - y|)` on `ℝ` -/

private abbrev rho1 : ℝ → ℝ → ℝ := minOneMetric (dist : ℝ → ℝ → ℝ)

private lemma rho1_isMetric : IsMetric rho1 := isMetric_minOneMetric_real

private lemma rho1_self (a : ℝ) : rho1 a a = 0 := by
  show min 1 (dist a a) = 0
  simp

private lemma rho1_le_one (a b : ℝ) : rho1 a b ≤ 1 := min_le_left _ _

private lemma rho1_tri (a b c : ℝ) : rho1 a c ≤ rho1 a b + rho1 b c := by
  obtain ⟨⟨_, _, _, t⟩, _⟩ := rho1_isMetric
  exact t a b c

/-! ### Helpers for the metric `ρ₂ = example4214Rho2` on `ℝ` -/

/-- Squared form of `ρ₂`: `ρ₂(x,y)² = 4(x-y)² / ((1+x²)(1+y²))`. -/
private lemma rho2_sq (x y : ℝ) :
    example4214Rho2 x y ^ 2 = 4 * (x - y) ^ 2 / ((1 + x ^ 2) * (1 + y ^ 2)) := by
  have hx : (1 + x ^ 2) ≠ 0 := by positivity
  have hy : (1 + y ^ 2) ≠ 0 := by positivity
  unfold example4214Rho2
  rw [Real.sq_sqrt (by positivity)]
  field_simp
  ring

private lemma rho2_nonneg (x y : ℝ) : 0 ≤ example4214Rho2 x y := Real.sqrt_nonneg _

private lemma rho2_self (x : ℝ) : example4214Rho2 x x = 0 := by
  unfold example4214Rho2
  simp

/-- The points `(2x/(1+x²), (x²-1)/(1+x²))` of the circle, as complex numbers. -/
private noncomputable def pt2 (x : ℝ) : ℂ :=
  ⟨2 * x / (1 + x ^ 2), (x ^ 2 - 1) / (1 + x ^ 2)⟩

private lemma rho2_eq_dist (x y : ℝ) : example4214Rho2 x y = dist (pt2 x) (pt2 y) := by
  rw [Complex.dist_eq_re_im]
  rfl

private lemma isMetric_rho2 : IsMetric example4214Rho2 := by
  refine ⟨⟨fun x => ?_, fun x y => rho2_nonneg x y, fun x y => ?_, fun x y z => ?_⟩, fun x y h => ?_⟩
  · rw [rho2_eq_dist, dist_self]
  · rw [rho2_eq_dist, rho2_eq_dist, dist_comm]
  · rw [rho2_eq_dist, rho2_eq_dist, rho2_eq_dist]
    exact dist_triangle _ _ _
  · have h2 := rho2_sq x y
    rw [h] at h2
    have h3 : 4 * (x - y) ^ 2 / ((1 + x ^ 2) * (1 + y ^ 2)) = 0 := by
      rw [← h2]
      norm_num
    rcases div_eq_zero_iff.1 h3 with h4 | h4
    · have h5 : (x - y) ^ 2 = 0 := by linarith
      have h6 : x - y = 0 := (pow_eq_zero_iff two_ne_zero).1 h5
      linarith
    · exact absurd h4 (by positivity)

private lemma le_of_sq_le' {a b : ℝ} (hb : 0 ≤ b) (h : a ^ 2 ≤ b ^ 2) : a ≤ b := by
  nlinarith

private lemma lt_of_sq_lt {a b : ℝ} (ha : 0 ≤ a) (hb : 0 < b) (h : a ^ 2 < b ^ 2) : a < b := by
  nlinarith

/-- `ρ₂(x,y) ≤ 2|x - y|`. -/
private lemma rho2_le (x y : ℝ) : example4214Rho2 x y ≤ 2 * |x - y| := by
  have hsq := rho2_sq x y
  have hQ : 1 ≤ (1 + x ^ 2) * (1 + y ^ 2) := by
    nlinarith [sq_nonneg x, sq_nonneg y, mul_nonneg (sq_nonneg x) (sq_nonneg y)]
  have h1 : example4214Rho2 x y ^ 2 ≤ (2 * |x - y|) ^ 2 := by
    rw [hsq, mul_pow, sq_abs]
    have hnn : 0 ≤ 4 * (x - y) ^ 2 := by positivity
    calc 4 * (x - y) ^ 2 / ((1 + x ^ 2) * (1 + y ^ 2)) ≤ 4 * (x - y) ^ 2 := div_le_self hnn hQ
      _ = 2 ^ 2 * (x - y) ^ 2 := by norm_num
  exact le_of_sq_le' (by positivity) h1

/-- Lower bound: if `|x - y| ≥ ε` then `ρ₂(x,y)` is at least some `r > 0` depending only on `x, ε`. -/
private lemma rho2_lower (x : ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ r > 0, ∀ y : ℝ, ε ≤ |x - y| → r ≤ example4214Rho2 x y := by
  have hA0 : 0 ≤ |x| := abs_nonneg x
  have hA1 : 0 < 1 + |x| := by linarith
  have hAε : 0 < (1 + |x|) * (1 + |x| + ε) := mul_pos hA1 (by linarith)
  refine ⟨2 * ε / ((1 + |x|) * (1 + |x| + ε)), div_pos (by linarith) hAε, fun y hD => ?_⟩
  have hr : 2 * ε / ((1 + |x|) * (1 + |x| + ε)) * ((1 + |x|) * (1 + |x| + ε)) = 2 * ε :=
    div_mul_cancel₀ _ hAε.ne'
  generalize 2 * ε / ((1 + |x|) * (1 + |x| + ε)) = r at hr ⊢
  have hD0 : 0 ≤ |x - y| := abs_nonneg _
  have hx2 : 1 + x ^ 2 ≤ (1 + |x|) ^ 2 := by nlinarith [sq_abs x]
  have hy_le : |y| ≤ |x| + |x - y| := by
    have h := abs_add_le x (y - x)
    rw [show x + (y - x) = y by ring, abs_sub_comm y x] at h
    exact h
  have hy2' : y ^ 2 ≤ (|x| + |x - y|) ^ 2 := by
    have hm := mul_le_mul hy_le hy_le (abs_nonneg _) (by positivity)
    nlinarith [sq_abs y]
  have hy2 : 1 + y ^ 2 ≤ (1 + |x| + |x - y|) ^ 2 := by
    nlinarith [abs_nonneg x, hD0]
  have hQ : (1 + x ^ 2) * (1 + y ^ 2) ≤ (1 + |x|) ^ 2 * (1 + |x| + |x - y|) ^ 2 :=
    mul_le_mul hx2 hy2 (by positivity) (by positivity)
  have key1 : ε * (1 + |x| + |x - y|) ≤ |x - y| * (1 + |x| + ε) := by
    nlinarith [mul_nonneg hA1.le (sub_nonneg.2 hD)]
  have key2 : (ε * (1 + |x| + |x - y|)) ^ 2 ≤ (|x - y| * (1 + |x| + ε)) ^ 2 := by
    have h0 : 0 ≤ ε * (1 + |x| + |x - y|) := by positivity
    nlinarith [key1, h0]
  have hsq := rho2_sq x y
  apply le_of_sq_le' (rho2_nonneg x y)
  rw [hsq, le_div_iff₀ (by positivity)]
  have hX : (1 + |x| + ε) ^ 2 * (r ^ 2 * (1 + |x|) ^ 2 * (1 + |x| + |x - y|) ^ 2)
      ≤ (1 + |x| + ε) ^ 2 * (4 * (x - y) ^ 2) := by
    have e1 : (1 + |x| + ε) ^ 2 * (r ^ 2 * (1 + |x|) ^ 2 * (1 + |x| + |x - y|) ^ 2)
        = (r * ((1 + |x|) * (1 + |x| + ε))) ^ 2 * (1 + |x| + |x - y|) ^ 2 := by ring
    have e2 : (1 + |x| + ε) ^ 2 * (4 * (x - y) ^ 2) = 4 * (|x - y| * (1 + |x| + ε)) ^ 2 := by
      rw [← sq_abs (x - y)]
      ring
    have e3 : (2 * ε) ^ 2 * (1 + |x| + |x - y|) ^ 2 = 4 * (ε * (1 + |x| + |x - y|)) ^ 2 := by
      ring
    rw [e1, e2, hr, e3]
    linarith [key2]
  have hX' := le_of_mul_le_mul_left hX (by positivity)
  have hfin : r ^ 2 * ((1 + x ^ 2) * (1 + y ^ 2)) ≤ r ^ 2 * ((1 + |x|) ^ 2 * (1 + |x| + |x - y|) ^ 2) :=
    mul_le_mul_of_nonneg_left hQ (sq_nonneg r)
  calc r ^ 2 * ((1 + x ^ 2) * (1 + y ^ 2))
      ≤ r ^ 2 * ((1 + |x|) ^ 2 * (1 + |x| + |x - y|) ^ 2) := hfin
    _ = r ^ 2 * (1 + |x|) ^ 2 * (1 + |x| + |x - y|) ^ 2 := by ring
    _ ≤ 4 * (x - y) ^ 2 := hX'

/-- The topology of `ρ₂` is the usual topology of `ℝ`. -/
private lemma metricTopology_rho2_eq :
    metricTopology example4214Rho2 = (inferInstance : TopologicalSpace ℝ) := by
  ext U
  rw [isOpen_metricTopology_iff, Metric.isOpen_iff]
  constructor
  · intro hU x hx
    obtain ⟨r, hr, hr'⟩ := hU x hx
    refine ⟨r / 2, by positivity, fun y hy => hr' y ?_⟩
    rw [Metric.mem_ball, Real.dist_eq, abs_sub_comm] at hy
    have := rho2_le x y
    linarith
  · intro hU x hx
    obtain ⟨ε, hε, hball⟩ := hU x hx
    obtain ⟨r, hr, hlow⟩ := rho2_lower x hε
    refine ⟨r, hr, fun y hy => hball ?_⟩
    rw [Metric.mem_ball, Real.dist_eq, abs_sub_comm]
    by_contra hc
    have := hlow y (not_lt.mp hc)
    linarith

/-! ### Uniform convergence helpers -/

private lemma isDiag_pe {ρ : ℝ → ℝ → ℝ} (hρ : IsMetric ρ) (i : ℕ) :
    IsDiagEntourage (pseudoEntourage ρ i) := by
  obtain ⟨⟨h0, _, hsymm, _⟩, _⟩ := hρ
  refine ⟨fun p hp => ?_, ?_⟩
  · have hp' : p.1 = p.2 := hp
    show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i
    rw [hp', h0]
    positivity
  · ext p
    show ρ p.2 p.1 < 1 / (2 : ℝ) ^ i ↔ ρ p.1 p.2 < 1 / (2 : ℝ) ^ i
    rw [hsymm p.2 p.1]

private lemma pe_mem {ρ : ℝ → ℝ → ℝ} (hρ : IsMetric ρ) {i : ℕ} (hi : 1 ≤ i) :
    pseudoEntourage ρ i ∈ metricUniformity ρ := by
  unfold metricUniformity uniformityOfPseudometrics
  rw [Set.mem_ofPred_eq]
  exact ⟨isDiag_pe hρ i, ρ, Set.mem_singleton ρ, i, hi, isDiag_pe hρ i, subset_rfl⟩

private lemma isDiag_hat {V : Set (ℝ × ℝ)} (hV : IsDiagEntourage V) :
    IsDiagEntourage (hatEntourage (X := ℕ) V) := by
  obtain ⟨hid, hinv⟩ := hV
  have key : ∀ a b : ℝ, (a, b) ∈ V ↔ (b, a) ∈ V := fun a b => by
    have h := Set.ext_iff.1 hinv (b, a)
    exact h
  refine ⟨fun p hp => ?_, ?_⟩
  · have hp' : p.1 = p.2 := hp
    show ∀ x : ℕ, (p.1 x, p.2 x) ∈ V
    intro x
    have hpx : (p.1 x, p.2 x) ∈ SetRel.id := by
      show p.1 x = p.2 x
      rw [hp']
    exact hid hpx
  · ext p
    show (∀ x : ℕ, (p.2 x, p.1 x) ∈ V) ↔ ∀ x : ℕ, (p.1 x, p.2 x) ∈ V
    exact ⟨fun h x => (key _ _).1 (h x), fun h x => (key _ _).2 (h x)⟩

private lemma hat_mem_metric {ρ : ℝ → ℝ → ℝ} (hρ : IsMetric ρ) {i : ℕ} (hi : 1 ≤ i) :
    hatEntourage (X := ℕ) (pseudoEntourage ρ i) ∈
      uniformityOfUniformConvergence (X := ℕ) (metricUniformity ρ) := by
  unfold uniformityOfUniformConvergence uniformityOfBase
  rw [Set.mem_ofPred_eq]
  refine ⟨isDiag_hat (isDiag_pe hρ i), hatEntourage (pseudoEntourage ρ i), ⟨_, pe_mem hρ hi, rfl⟩, subset_rfl⟩

private lemma exists_one_div_two_pow_lt {d : ℝ} (hd : 0 < d) :
    ∃ i : ℕ, 1 ≤ i ∧ 1 / (2 : ℝ) ^ i < d := by
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hd (by norm_num : (1 / 2 : ℝ) < 1)
  refine ⟨n + 1, by omega, ?_⟩
  have h1 : (1 : ℝ) / 2 ^ (n + 1) = (1 / 2) ^ n * (1 / 2) := by
    rw [← pow_succ, one_div_pow]
  have h0 : (0 : ℝ) ≤ (1 / 2) ^ n := by positivity
  rw [h1]
  nlinarith

/-- The topology of a metric `ρ` is induced by the uniformity `metricUniformity ρ` (proved directly). -/
private lemma inducedBy_metric_top {ρ : ℝ → ℝ → ℝ} (hρ : IsMetric ρ) :
    InducedBy (metricUniformity ρ) (metricTopology ρ) := by
  intro G
  rw [isOpen_metricTopology_iff]
  constructor
  · intro hG x hx
    obtain ⟨r, hr, hball⟩ := hG x hx
    obtain ⟨i, hi, hi_lt⟩ := exists_one_div_two_pow_lt hr
    refine ⟨pseudoEntourage ρ i, pe_mem hρ hi, fun y hy => hball y ?_⟩
    have hy' : ρ x y < 1 / (2 : ℝ) ^ i := hy
    linarith
  · intro h x hx
    obtain ⟨V, hV, hball⟩ := h x hx
    obtain ⟨_, ρ', hρ', i, _, _, hsub⟩ := hV
    rw [Set.mem_singleton_iff.1 hρ'] at hsub
    refine ⟨1 / (2 : ℝ) ^ i, by positivity, fun y hy => hball (mem_ballOf.2 (hsub hy))⟩

private lemma inducedBy_rho1 :
    InducedBy (metricUniformity rho1) (inferInstance : TopologicalSpace ℝ) := by
  have h := inducedBy_metric_top rho1_isMetric
  have e : metricTopology rho1 = (inferInstance : TopologicalSpace ℝ) := by
    ext U
    rw [isOpen_metricTopology_iff, Metric.isOpen_iff]
    constructor
    · intro hU x hx
      obtain ⟨r, hr, hr'⟩ := hU x hx
      refine ⟨min r 1, lt_min hr one_pos, fun y hy => hr' y ?_⟩
      rw [Metric.mem_ball] at hy
      have hd : dist x y < min r 1 := by rw [dist_comm]; exact hy
      show min 1 (dist x y) < r
      exact lt_of_le_of_lt (min_le_right _ _) (lt_of_lt_of_le hd (min_le_left _ _))
    · intro hU x hx
      obtain ⟨ε, hε, hball⟩ := hU x hx
      refine ⟨min ε 1, lt_min hε one_pos, fun y hy => hball ?_⟩
      rw [Metric.mem_ball, dist_comm]
      have hy' : min 1 (dist x y) < min ε 1 := hy
      rcases le_total (dist x y) 1 with h1 | h1
      · rw [min_eq_right h1] at hy'
        exact lt_of_lt_of_le hy' (min_le_left _ _)
      · rw [min_eq_left h1] at hy'
        exact absurd hy' (not_lt.mpr (min_le_right _ _))
  rw [e] at h
  exact h

private lemma inducedBy_rho2 :
    InducedBy (metricUniformity example4214Rho2) (inferInstance : TopologicalSpace ℝ) := by
  have h := inducedBy_metric_top isMetric_rho2
  rw [metricTopology_rho2_eq] at h
  exact h

/-- The sup-distance ball of radius `r` around `f` (for `ρ₁`) is open for the topology induced by
the uniformity of uniform convergence of `ρ₁`. -/
private lemma supBall_isOpen {T : TopologicalSpace C(ℕ, ℝ)}
    (hT : InducedBy (uniformityOfUniformConvergence (X := ℕ) (metricUniformity rho1)) T)
    (f : C(ℕ, ℝ)) (r : ℝ) :
    IsOpen[T] {g : C(ℕ, ℝ) | supMetric rho1 (f : ℕ → ℝ) (g : ℕ → ℝ) < r} := by
  refine (hT _).2 ?_
  intro g hg
  have hg' : supMetric rho1 (f : ℕ → ℝ) (g : ℕ → ℝ) < r := hg
  have hbdd : ∀ k : ℕ, rho1 ((f : ℕ → ℝ) k) ((g : ℕ → ℝ) k) ≤ 1 := fun k => rho1_le_one _ _
  have hbdd' : BddAbove (Set.range fun k : ℕ => rho1 ((f : ℕ → ℝ) k) ((g : ℕ → ℝ) k)) :=
    ⟨1, by rintro _ ⟨k, rfl⟩; exact hbdd k⟩
  obtain ⟨i, hi1, hi⟩ := exists_one_div_two_pow_lt
    (show 0 < r - supMetric rho1 (f : ℕ → ℝ) (g : ℕ → ℝ) by linarith)
  refine ⟨hatEntourage (pseudoEntourage rho1 i), hat_mem_metric rho1_isMetric hi1, ?_⟩
  intro h hh
  have hh' : ∀ k : ℕ, rho1 ((g : ℕ → ℝ) k) ((h : ℕ → ℝ) k) < 1 / (2 : ℝ) ^ i := fun k => hh k
  show supMetric rho1 (f : ℕ → ℝ) (h : ℕ → ℝ) < r
  unfold supMetric at hg' hi ⊢
  have hle : (⨆ k, rho1 ((f : ℕ → ℝ) k) ((h : ℕ → ℝ) k))
      ≤ (⨆ k, rho1 ((f : ℕ → ℝ) k) ((g : ℕ → ℝ) k)) + 1 / (2 : ℝ) ^ i := by
    apply ciSup_le
    intro k
    have hfg : rho1 ((f : ℕ → ℝ) k) ((g : ℕ → ℝ) k) ≤ ⨆ j, rho1 ((f : ℕ → ℝ) j) ((g : ℕ → ℝ) j) :=
      le_ciSup hbdd' k
    have htri := rho1_tri ((f : ℕ → ℝ) k) ((g : ℕ → ℝ) k) ((h : ℕ → ℝ) k)
    linarith [hh' k]
  linarith

/-- If `G` is open for the topology induced by the uniformity of uniform convergence of `ρ₂`
and `f ∈ G`, then for some `m` every `g` pointwise `1/2^m`-close to `f` lies in `G`. -/
private lemma eventually_mem_of_open {T : TopologicalSpace C(ℕ, ℝ)}
    (hT : InducedBy (uniformityOfUniformConvergence (X := ℕ) (metricUniformity example4214Rho2)) T)
    {G : Set C(ℕ, ℝ)} (hG : IsOpen[T] G) {f : C(ℕ, ℝ)} (hf : f ∈ G) :
    ∃ m : ℕ, 1 ≤ m ∧ ∀ g : C(ℕ, ℝ),
      (∀ k : ℕ, example4214Rho2 (f k) (g k) < 1 / (2 : ℝ) ^ m) → g ∈ G := by
  obtain ⟨V, hVU, hball⟩ := (hT G).1 hG f hf
  obtain ⟨_, W, ⟨V₀, hV₀, rfl⟩, hWV⟩ := hVU
  obtain ⟨_, ρ', hρ', i, hi, _, hsub⟩ := hV₀
  rw [Set.mem_singleton_iff.1 hρ'] at hsub
  refine ⟨i, hi, fun g hg => hball ?_⟩
  exact hWV (show (f, g) ∈ hatEntourage V₀ from fun k =>
    hsub (show (f k, g k) ∈ pseudoEntourage example4214Rho2 i from hg k))

/-- The identity sequence `k ↦ k` as a continuous map `ℕ → ℝ`. -/
private def identC : C(ℕ, ℝ) := ⟨ident42, continuous_of_discreteTopology⟩

/-- The perturbed sequence `f_i` of Example 4.2.14 as a continuous map. -/
private def pertC (i : ℕ) : C(ℕ, ℝ) := ⟨perturbed42 i, continuous_of_discreteTopology⟩

private lemma exists_i_small {ε : ℝ} (hε : 0 < ε) :
    ∃ i : ℕ, 1 ≤ i ∧ 4 * (i : ℝ) / (1 + (i : ℝ) ^ 2) < ε := by
  obtain ⟨N, hN⟩ := exists_nat_gt (4 / ε)
  refine ⟨N + 1, by omega, ?_⟩
  push_cast
  have h1 : 4 < (N : ℝ) * ε := by
    rw [div_lt_iff₀ hε] at hN
    exact hN
  have h2 : 4 < ((N : ℝ) + 1) * ε := by nlinarith
  have hN0 : (0 : ℝ) < (N : ℝ) + 1 := by positivity
  rw [div_lt_iff₀ (by positivity)]
  nlinarith [mul_lt_mul_of_pos_left h2 hN0]

private lemma pert_close {ε : ℝ} (hε : 0 < ε) (i : ℕ)
    (hi : 4 * (i : ℝ) / (1 + (i : ℝ) ^ 2) < ε) :
    ∀ k : ℕ, example4214Rho2 (ident42 k) (perturbed42 i k) < ε := by
  intro k
  by_cases hk : k = i
  · subst hk
    have hp : perturbed42 k k = -(k : ℝ) := by simp [perturbed42]
    rw [hp]
    have hsq : example4214Rho2 (ident42 k) (-(k : ℝ)) ^ 2
        = (4 * (k : ℝ) / (1 + (k : ℝ) ^ 2)) ^ 2 := by
      rw [rho2_sq]
      unfold ident42
      field_simp
      ring
    have hc0 : 0 ≤ 4 * (k : ℝ) / (1 + (k : ℝ) ^ 2) := by positivity
    apply lt_of_sq_lt (rho2_nonneg _ _) hε
    rw [hsq]
    nlinarith
  · have hp : perturbed42 i k = ident42 k := Function.update_of_ne hk _ _
    rw [hp, rho2_self]
    exact hε

/-! ### Part 1: the two metrics of 4.2.14 induce the topology of `ℝ` -/

/-- Engelking 8.2.D.uniform-convergence-metric-remark. Example 4.2.14's two metrics on `ℝ` are equivalent,
so the uniformities they induce give the same open sets on `ℝ`. -/
theorem example4214_metricUniformities_induce_same_topology :
    InducedBy (metricUniformity (minOneMetric (dist : ℝ → ℝ → ℝ))) inferInstance ∧
      InducedBy (metricUniformity example4214Rho2) inferInstance := by
  exact ⟨inducedBy_rho1, inducedBy_rho2⟩

/-! ### Part 2: the uniformities of uniform convergence give different topologies -/

/-- Engelking 8.2.D.uniform-convergence-metric-remark. For the two metric uniformities of Example 4.2.14 on
`ℝ`, the topologies on `ℝ^ℕ` induced by the uniformities of uniform convergence are different. -/
theorem example4214_uniformConvergence_topologies_ne :
    ∀ T₁ T₂ : TopologicalSpace C(ℕ, ℝ),
      InducedBy (uniformityOfUniformConvergence (X := ℕ) (metricUniformity (minOneMetric (dist : ℝ → ℝ → ℝ)))) T₁ →
      InducedBy (uniformityOfUniformConvergence (X := ℕ) (metricUniformity example4214Rho2)) T₂ →
      T₁ ≠ T₂ := by
  intro T₁ T₂ h₁ h₂ heq
  subst heq
  have hG := supBall_isOpen h₁ identC (1 / 2)
  have hfG : identC ∈ {g : C(ℕ, ℝ) | supMetric rho1 (identC : ℕ → ℝ) (g : ℕ → ℝ) < 1 / 2} := by
    show supMetric rho1 (identC : ℕ → ℝ) (identC : ℕ → ℝ) < 1 / 2
    unfold supMetric
    simp [rho1_self]
  obtain ⟨m, _, hm⟩ := eventually_mem_of_open h₂ hG hfG
  obtain ⟨i, hi1, hi⟩ := exists_i_small (show (0 : ℝ) < 1 / (2 : ℝ) ^ m by positivity)
  have hmem := hm (pertC i) (pert_close (by positivity) i hi)
  have h' : supMetric rho1 ident42 (perturbed42 i) < 1 / 2 := hmem
  have h2 : supMetric rho1 ident42 (perturbed42 i) = 1 :=
    supMetric_minOneMetric_ident42_perturbed42 i hi1
  rw [h2] at h'
  norm_num at h'

/-! ### Part 3: general existence statement -/

private lemma isUniformity_metric {ρ : ℝ → ℝ → ℝ} (hρ : IsMetric ρ) :
    IsUniformity (metricUniformity ρ) := by
  obtain ⟨hpm, hsep⟩ := hρ
  obtain ⟨h0, hnn, hsymm, htri⟩ := hpm
  have hP : IsUniformPseudometricFamily ({ρ} : Set (ℝ → ℝ → ℝ)) := by
    refine ⟨fun a ha b hb => ?_, fun x y hxy => ⟨ρ, Set.mem_singleton ρ, ?_⟩⟩
    · obtain rfl := Set.mem_singleton_iff.1 ha
      obtain rfl := Set.mem_singleton_iff.1 hb
      exact Set.mem_singleton_iff.2 (funext fun x => funext fun y => max_self _)
    · exact lt_of_le_of_ne (hnn x y) (fun h => hxy (hsep x y h.symm))
  have hpm' : ∀ r ∈ ({ρ} : Set (ℝ → ℝ → ℝ)), IsPseudometric r := by
    intro r hr
    obtain rfl := Set.mem_singleton_iff.1 hr
    exact ⟨h0, hnn, hsymm, htri⟩
  exact isUniformity_uniformityOfPseudometrics {ρ} hP hpm' (Set.singleton_nonempty ρ)

set_option linter.unusedVariables false in
theorem exists_uniformities_same_topology_uniformConvergence_topologies_ne :
    ∃ (X Y : Type) (TX : TopologicalSpace X) (TY : TopologicalSpace Y)
      (U₁ U₂ : Set (Set (Y × Y))),
      IsUniformityOnSpace Y U₁ ∧ IsUniformityOnSpace Y U₂ ∧
      ∀ T₁ T₂ : TopologicalSpace C(X, Y),
        InducedBy (uniformityOfUniformConvergence (X := X) U₁) T₁ →
        InducedBy (uniformityOfUniformConvergence (X := X) U₂) T₂ →
        T₁ ≠ T₂ := by
  refine ⟨ℕ, ℝ, inferInstance, inferInstance, metricUniformity (minOneMetric (dist : ℝ → ℝ → ℝ)),
    metricUniformity example4214Rho2, ⟨isUniformity_metric rho1_isMetric, inducedBy_rho1⟩,
    ⟨isUniformity_metric isMetric_rho2, inducedBy_rho2⟩, ?_⟩
  exact example4214_uniformConvergence_topologies_ne

end Engelking
