import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_2.I4_2_7
import Engelking.Ch4.S4_3.I4_3_11
open Set Topology Filter
namespace Engelking

universe u

/-- The weights `(1/2)^(i+1)` of the product metric are summable. -/
private theorem summable_half_pow_succ : Summable (fun i : ℕ => (1 / 2 : ℝ) ^ (i + 1)) :=
  (summable_geometric_two.mul_right (1 / 2 : ℝ)).congr (fun i => by ring)

/-- A metric bounded by `1` takes values `≤ 1`. -/
private theorem le_one_of_isBoundedByReal {X : Type u} {ρ : X → X → ℝ} (h : IsBoundedByReal ρ 1)
    (x y : X) : ρ x y ≤ 1 := by
  have h1 : ENNReal.ofReal (ρ x y) ≤ diam ρ univ :=
    le_iSup₂_of_le x (mem_univ x) (le_iSup₂_of_le y (mem_univ y) le_rfl)
  have h2 : ENNReal.ofReal (ρ x y) < ENNReal.ofReal 1 := lt_of_le_of_lt h1 h
  exact ((ENNReal.ofReal_lt_ofReal_iff one_pos).mp h2).le

/-- The diagonal of a metric vanishes. -/
private theorem self_eq_zero_of_isMetric {X : Type u} {ρ : X → X → ℝ} (h : IsMetric ρ) (x : X) :
    ρ x x = 0 := by
  obtain ⟨⟨h1, -, -, -⟩, -⟩ := h
  exact h1 x

/-- A metric is nonnegative. -/
private theorem nonneg_of_isMetric {X : Type u} {ρ : X → X → ℝ} (h : IsMetric ρ) (x y : X) :
    0 ≤ ρ x y := by
  obtain ⟨⟨-, h2, -, -⟩, -⟩ := h
  exact h2 x y

/-- Every summand of the product metric formula is bounded by the corresponding weight. -/
private theorem term_le_weight {X : ℕ → Type u} {ρ : ∀ i, X i → X i → ℝ}
    (hbd : ∀ i, IsBoundedByReal (ρ i) 1) (i : ℕ) (x y : X i) :
    (1 / 2 : ℝ) ^ (i + 1) * ρ i x y ≤ (1 / 2 : ℝ) ^ (i + 1) :=
  mul_le_of_le_one_right (by positivity) (le_one_of_isBoundedByReal (hbd i) x y)

/-- The series defining the product metric converges. -/
private theorem summable_productTerms {X : ℕ → Type u} {ρ : ∀ i, X i → X i → ℝ}
    (hρ : ∀ i, IsMetric (ρ i)) (hbd : ∀ i, IsBoundedByReal (ρ i) 1) (x y : ∀ i, X i) :
    Summable (fun i : ℕ => (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i)) :=
  Summable.of_nonneg_of_le
    (fun i => mul_nonneg (by positivity) (nonneg_of_isMetric (hρ i) _ _))
    (fun i => term_le_weight hbd i (x i) (y i)) summable_half_pow_succ

/-- A single weighted coordinate distance is at most the product distance. -/
private theorem weighted_coord_le_productMetric {X : ℕ → Type u} {ρ : ∀ i, X i → X i → ℝ}
    (hρ : ∀ i, IsMetric (ρ i)) (hbd : ∀ i, IsBoundedByReal (ρ i) 1) (x y : ∀ i, X i) (i : ℕ) :
    (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i) ≤ productMetric ρ x y := by
  unfold productMetric
  exact (summable_productTerms hρ hbd x y).le_tsum i
    (fun j _ => mul_nonneg (by positivity) (nonneg_of_isMetric (hρ j) _ _))

/-- Engelking 4.3.12. Let `(X i, ρ i)` be a sequence of nonempty metric spaces whose metrics are bounded by `1`.
The product `∏ X i`, with the metric `productMetric ρ` of formula (2), is complete if and only if every
`(X i, ρ i)` is complete. -/
theorem isCompleteMetric_productMetric_iff {X : ℕ → Type u}
    (hne : ∀ i, Nonempty (X i))
    (ρ : ∀ i, X i → X i → ℝ)
    (hρ : ∀ i, IsMetric (ρ i))
    (hbd : ∀ i, IsBoundedByReal (ρ i) 1) :
    IsCompleteMetric (productMetric ρ) ↔ ∀ i, IsCompleteMetric (ρ i) := by
  constructor
  · -- Necessity: embed a Cauchy sequence of `X j` into the product by padding with fixed points.
    intro hcomp j s hs
    let a : ∀ i, X i := fun i => (hne i).some
    let t : ℕ → ∀ i, X i := fun n => Function.update a j (s n)
    have ht_self : ∀ n k, productMetric ρ (t n) (t k) = (1 / 2 : ℝ) ^ (j + 1) * ρ j (s n) (s k) := by
      intro n k
      unfold productMetric
      rw [tsum_eq_single j]
      · simp only [t, Function.update_self]
      · intro i hi
        simp only [t, Function.update_of_ne hi, self_eq_zero_of_isMetric (hρ i), mul_zero]
    have hCauchy : IsCauchySeqMetric (productMetric ρ) t := by
      intro ε hε
      have hc : (0 : ℝ) < (1 / 2) ^ (j + 1) := by positivity
      obtain ⟨k, hk⟩ := hs (ε / (1 / 2) ^ (j + 1)) (div_pos hε hc)
      refine ⟨k, fun i hi => ?_⟩
      rw [ht_self]
      have h1 := mul_le_mul_of_nonneg_left (hk i hi) hc.le
      have h2 : (1 / 2 : ℝ) ^ (j + 1) * (ε / (1 / 2) ^ (j + 1)) = ε := by
        field_simp
      linarith
    obtain ⟨p, hp⟩ := hcomp t hCauchy
    have hp' : Tendsto (fun n => productMetric ρ p (t n)) atTop (𝓝 0) := hp
    refine ⟨p j, ?_⟩
    have hup : ∀ n, (1 / 2 : ℝ) ^ (j + 1) * ρ j (p j) (s n) ≤ productMetric ρ p (t n) := by
      intro n
      have h := weighted_coord_le_productMetric hρ hbd p (t n) j
      simpa only [t, Function.update_self] using h
    have hlim : Tendsto (fun n => (2 : ℝ) ^ (j + 1) * productMetric ρ p (t n)) atTop (𝓝 0) := by
      simpa using hp'.const_mul ((2 : ℝ) ^ (j + 1))
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hlim
      (fun n => nonneg_of_isMetric (hρ j) _ _) (fun n => ?_)
    have e : (2 : ℝ) ^ (j + 1) * ((1 / 2 : ℝ) ^ (j + 1) * ρ j (p j) (s n)) = ρ j (p j) (s n) := by
      rw [← mul_assoc, ← mul_pow]
      norm_num
    rw [← e]
    exact mul_le_mul_of_nonneg_left (hup n) (by positivity)
  · -- Sufficiency: coordinatewise limits give the limit in the product.
    intro hcomp s hs
    have hcoord : ∀ i, IsCauchySeqMetric (ρ i) (fun n => s n i) := by
      intro i ε hε
      have hδ : (0 : ℝ) < (1 / 2) ^ (i + 1) * ε := by positivity
      obtain ⟨K, hK⟩ := hs _ hδ
      refine ⟨K, fun n hn => ?_⟩
      have h1 := weighted_coord_le_productMetric hρ hbd (s n) (s K) i
      have h3 : (1 / 2 : ℝ) ^ (i + 1) * ρ i (s n i) (s K i) ≤ (1 / 2 : ℝ) ^ (i + 1) * ε :=
        le_trans h1 (hK n hn)
      exact le_of_mul_le_mul_left h3 (by positivity)
    choose L hL using fun i => hcomp i (fun n => s n i) (hcoord i)
    refine ⟨L, ?_⟩
    show Tendsto (fun n => productMetric ρ L (s n)) atTop (𝓝 0)
    unfold productMetric
    have key := tendsto_tsum_of_dominated_convergence
      (𝓕 := atTop) (f := fun n i => (1 / 2 : ℝ) ^ (i + 1) * ρ i (L i) (s n i))
      (g := fun _ => (0 : ℝ)) (bound := fun i => (1 / 2 : ℝ) ^ (i + 1))
      summable_half_pow_succ
      (fun i => by
        have h := (hL i : Tendsto (fun n => ρ i (L i) (s n i)) atTop (𝓝 0))
        simpa using h.const_mul ((1 / 2 : ℝ) ^ (i + 1)))
      (Eventually.of_forall fun n i => by
        rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (by positivity) (nonneg_of_isMetric (hρ i) _ _))]
        exact term_le_weight hbd i (L i) (s n i))
    simpa using key

end Engelking
