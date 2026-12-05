import Engelking.Glossary.Ch4
import Engelking.Ch1.S1_4.I1_4_7
import Engelking.Ch4.S4_1.I4_1_9
import Engelking.Ch4.S4_1.I4_1_11
open Set Topology
namespace Engelking

universe u

-- LOCAL DEF
/-- Engelking 4.4.6. The series `ρ = ∑ᵢ 2⁻ⁱ ρᵢ` of a countable family `ρ : ℕ+ → X → X → ℝ`
(the indices run over `1, 2, …`, as in the item). -/
noncomputable def seriesPseudometric {X : Type u} (ρ : ℕ+ → X → X → ℝ) : X → X → ℝ :=
  fun x y => ∑' i : ℕ+, (1 / 2 ^ (i : ℕ)) * ρ i x y

/-- Helper: the distance from a point to a set is at most the distance to any member of the set,
for a pseudometric with non-negative values. -/
private theorem distPtSet_le_of_mem_aux {X : Type u} (ρ : X → X → ℝ) (hnn : ∀ x y, 0 ≤ ρ x y)
    {x y : X} {A : Set X} (hy : y ∈ A) : distPtSet ρ x A ≤ ρ x y := by
  have hA : A.Nonempty := ⟨y, hy⟩
  simp only [distPtSet, hA, ↓reduceIte]
  exact csInf_le ⟨0, by rintro _ ⟨a, _, rfl⟩; exact hnn x a⟩ ⟨y, hy, rfl⟩

/-- Helper: the common argument of the three statements. The series `∑ᵢ 2⁻ⁱ ρᵢ` is a metric on
the set `X` (positivity uses `T₀` together with the separation condition on closures of points),
and it induces the topology of `X`: open sets of `X` are unions of balls of the series, and
balls of the series are open because the series is jointly continuous. -/
private theorem isMetricOn_seriesPseudometric_aux {X : Type u} [TopologicalSpace X] [T0Space X]
    (ρ : ℕ+ → X → X → ℝ)
    (hpm : ∀ i, IsPseudometric (ρ i))
    (hbd : ∀ i, diam (ρ i) univ ≤ ENNReal.ofReal 1)
    (hcont : ∀ i, Continuous fun p : X × X => ρ i p.1 p.2)
    (hsep : ∀ (x : X) (A : Set X), A.Nonempty → IsClosed A → x ∉ A →
      ∃ i, 0 < distPtSet (ρ i) x A) :
    IsMetricOn (seriesPseudometric ρ) := by
  have hc0 : ∀ i : ℕ+, (0 : ℝ) ≤ 1 / 2 ^ (i : ℕ) := fun i => by positivity
  have hρ0 : ∀ i x y, 0 ≤ ρ i x y := fun i x y => (hpm i).2.1 x y
  have hρself : ∀ i x, ρ i x x = 0 := fun i x => (hpm i).1 x
  have hρsymm : ∀ i x y, ρ i x y = ρ i y x := fun i x y => (hpm i).2.2.1 x y
  have hρ1 : ∀ i x y, ρ i x y ≤ 1 := by
    intro i x y
    have h1 : ENNReal.ofReal (ρ i x y) ≤ diam (ρ i) univ :=
      le_iSup₂_of_le x (mem_univ x) (le_iSup₂_of_le y (mem_univ y) le_rfl)
    exact (ENNReal.ofReal_le_ofReal_iff zero_le_one).1 (h1.trans (hbd i))
  have hgeom : Summable (fun i : ℕ+ => (1 : ℝ) / 2 ^ (i : ℕ)) := by
    have g : Summable (fun n : ℕ => (1 : ℝ) / 2 ^ n) :=
      summable_geometric_two.congr fun n => by rw [one_div_pow]
    exact g.comp_injective PNat.coe_injective
  have hsum : ∀ x y, Summable (fun i : ℕ+ => (1 / 2 ^ (i : ℕ)) * ρ i x y) := by
    intro x y
    refine Summable.of_nonneg_of_le (fun i => mul_nonneg (hc0 i) (hρ0 i x y)) (fun i => ?_) hgeom
    exact mul_le_of_le_one_right (hc0 i) (hρ1 i x y)
  -- pseudometric axioms
  have hpsd : IsPseudometric (seriesPseudometric ρ) := by
    refine ⟨fun x => ?_, fun x y => ?_, fun x y => ?_, fun x y z => ?_⟩
    · unfold seriesPseudometric
      simp [hρself]
    · unfold seriesPseudometric
      exact tsum_nonneg fun i => mul_nonneg (hc0 i) (hρ0 i x y)
    · unfold seriesPseudometric
      exact tsum_congr fun i => by rw [hρsymm i x y]
    · unfold seriesPseudometric
      calc ∑' i : ℕ+, (1 / 2 ^ (i : ℕ)) * ρ i x z
          ≤ ∑' i : ℕ+, ((1 / 2 ^ (i : ℕ)) * ρ i x y + (1 / 2 ^ (i : ℕ)) * ρ i y z) := by
            refine Summable.tsum_le_tsum (fun i => ?_) (hsum x z) ((hsum x y).add (hsum y z))
            rw [← mul_add]
            exact mul_le_mul_of_nonneg_left ((hpm i).2.2.2 x y z) (hc0 i)
        _ = ∑' i : ℕ+, (1 / 2 ^ (i : ℕ)) * ρ i x y + ∑' i : ℕ+, (1 / 2 ^ (i : ℕ)) * ρ i y z :=
            Summable.tsum_add (hsum x y) (hsum y z)
  -- positivity off the closure of a point
  have hpos : ∀ x y : X, x ∉ closure ({y} : Set X) → 0 < seriesPseudometric ρ x y := by
    intro x y hx
    have hyA : y ∈ closure ({y} : Set X) := subset_closure (mem_singleton y)
    obtain ⟨i, hi⟩ := hsep x (closure ({y} : Set X)) ⟨y, hyA⟩ isClosed_closure hx
    have hle : distPtSet (ρ i) x (closure ({y} : Set X)) ≤ ρ i x y :=
      distPtSet_le_of_mem_aux (ρ i) (hρ0 i) hyA
    have hterm : (1 / 2 ^ (i : ℕ)) * ρ i x y ≤ seriesPseudometric ρ x y :=
      (hsum x y).le_tsum i (fun j _ => mul_nonneg (hc0 j) (hρ0 j x y))
    have hpos_term : 0 < (1 / 2 ^ (i : ℕ)) * ρ i x y :=
      mul_pos (by positivity) (lt_of_lt_of_le hi hle)
    exact lt_of_lt_of_le hpos_term hterm
  -- separation: uses T₀ to get one of the two points outside the closure of the other
  have hsepZ : ∀ x y, seriesPseudometric ρ x y = 0 → x = y := by
    intro x y h
    by_contra hne
    by_cases hxy : x ∈ closure ({y} : Set X)
    · by_cases hyx : y ∈ closure ({x} : Set X)
      · exact hne (Specializes.antisymm (specializes_iff_mem_closure.2 hxy)
          (specializes_iff_mem_closure.2 hyx)).eq.symm
      · linarith [hpos y x hyx, hpsd.2.2.1 x y]
    · linarith [hpos x y hxy]
  have hzero : ∀ x, seriesPseudometric ρ x x = 0 := hpsd.1
  have hcontS : Continuous fun p : X × X => seriesPseudometric ρ p.1 p.2 := by
    refine continuous_tsum (f := fun (i : ℕ+) (p : X × X) => (1 / 2 ^ (i : ℕ)) * ρ i p.1 p.2)
      (u := fun i : ℕ+ => (1 : ℝ) / 2 ^ (i : ℕ)) (fun i => continuous_const.mul (hcont i))
      hgeom (fun i p => ?_)
    show ‖(1 / 2 ^ (i : ℕ)) * ρ i p.1 p.2‖ ≤ 1 / 2 ^ (i : ℕ)
    rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (hc0 i) (hρ0 i p.1 p.2))]
    exact mul_le_of_le_one_right (hc0 i) (hρ1 i p.1 p.2)
  have hcontx : ∀ x : X, Continuous fun y => seriesPseudometric ρ x y := fun x =>
    hcontS.comp (continuous_const.prodMk continuous_id)
  refine ⟨⟨hpsd, hsepZ⟩, ?_⟩
  ext U
  constructor
  · intro hU
    refine isOpen_iff_forall_mem_open.2 fun x hx => ?_
    obtain ⟨r, hr, hball⟩ := (isOpen_metricTopology_iff).1 hU x hx
    refine ⟨{y | seriesPseudometric ρ x y < r}, fun y hy => hball y hy, ?_, ?_⟩
    · exact isOpen_lt (hcontx x) continuous_const
    · show seriesPseudometric ρ x x < r
      rw [hzero x]
      exact hr
  · intro hU
    refine (isOpen_metricTopology_iff).2 fun x hx => ?_
    by_cases hF : Uᶜ.Nonempty
    · have hxF : x ∉ Uᶜ := fun h => h hx
      obtain ⟨i, hi⟩ := hsep x Uᶜ hF hU.isClosed_compl hxF
      refine ⟨(1 / 2 ^ (i : ℕ)) * distPtSet (ρ i) x Uᶜ, mul_pos (by positivity) hi,
        fun y hy => ?_⟩
      by_contra hyU
      have hyF : y ∈ Uᶜ := hyU
      have h1 : distPtSet (ρ i) x Uᶜ ≤ ρ i x y := distPtSet_le_of_mem_aux (ρ i) (hρ0 i) hyF
      have h2 : (1 / 2 ^ (i : ℕ)) * ρ i x y ≤ seriesPseudometric ρ x y :=
        (hsum x y).le_tsum i (fun j _ => mul_nonneg (hc0 j) (hρ0 j x y))
      have h3 : (1 / 2 ^ (i : ℕ)) * distPtSet (ρ i) x Uᶜ ≤ (1 / 2 ^ (i : ℕ)) * ρ i x y :=
        mul_le_mul_of_nonneg_left h1 (hc0 i)
      linarith
    · refine ⟨1, one_pos, fun y _ => ?_⟩
      by_contra hyU
      exact hF ⟨y, hyU⟩

/-- Engelking 4.4.6. A `T₀` space with a countable family of bounded continuous pseudometrics,
such that every point outside a nonempty closed set is at positive distance from that set for
some member of the family, is metrizable. -/
theorem isMetrizable_of_countable_continuous_pseudometrics {X : Type u} [TopologicalSpace X]
    [T0Space X] (ρ : ℕ+ → X → X → ℝ)
    (hpm : ∀ i, IsPseudometric (ρ i))
    (hbd : ∀ i, diam (ρ i) univ ≤ ENNReal.ofReal 1)
    (hcont : ∀ i, Continuous fun p : X × X => ρ i p.1 p.2)
    (hsep : ∀ (x : X) (A : Set X), A.Nonempty → IsClosed A → x ∉ A →
      ∃ i, 0 < distPtSet (ρ i) x A) :
    IsMetrizable X := by
  unfold IsMetrizable
  exact ⟨seriesPseudometric ρ, isMetricOn_seriesPseudometric_aux ρ hpm hbd hcont hsep⟩

/-- Engelking 4.4.6. Under the same hypotheses, the series `∑ᵢ 2⁻ⁱ ρᵢ` is a metric on the
underlying set of `X`. -/
theorem isMetric_seriesPseudometric_of_countable_continuous_pseudometrics {X : Type u}
    [TopologicalSpace X] [T0Space X] (ρ : ℕ+ → X → X → ℝ)
    (hpm : ∀ i, IsPseudometric (ρ i))
    (hbd : ∀ i, diam (ρ i) univ ≤ ENNReal.ofReal 1)
    (hcont : ∀ i, Continuous fun p : X × X => ρ i p.1 p.2)
    (hsep : ∀ (x : X) (A : Set X), A.Nonempty → IsClosed A → x ∉ A →
      ∃ i, 0 < distPtSet (ρ i) x A) :
    IsMetric (seriesPseudometric ρ) := by
  exact (isMetricOn_seriesPseudometric_aux ρ hpm hbd hcont hsep).1

/-- Engelking 4.4.6. Under the same hypotheses, the series `∑ᵢ 2⁻ⁱ ρᵢ` is a metric on the space
`X`, that is, it is a metric on the set `X` inducing the topology of `X`. -/
theorem isMetricOn_seriesPseudometric_of_countable_continuous_pseudometrics {X : Type u}
    [TopologicalSpace X] [T0Space X] (ρ : ℕ+ → X → X → ℝ)
    (hpm : ∀ i, IsPseudometric (ρ i))
    (hbd : ∀ i, diam (ρ i) univ ≤ ENNReal.ofReal 1)
    (hcont : ∀ i, Continuous fun p : X × X => ρ i p.1 p.2)
    (hsep : ∀ (x : X) (A : Set X), A.Nonempty → IsClosed A → x ∉ A →
      ∃ i, 0 < distPtSet (ρ i) x A) :
    IsMetricOn (seriesPseudometric ρ) := by
  exact isMetricOn_seriesPseudometric_aux ρ hpm hbd hcont hsep

end Engelking
