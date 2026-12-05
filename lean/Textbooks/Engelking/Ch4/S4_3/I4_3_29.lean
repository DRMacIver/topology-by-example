import Engelking.Glossary.Ch4
import Engelking.Ch3.S3_10.I3_10_3
import Engelking.Ch4.S4_1.I4_1_17
import Engelking.Ch4.S4_1.I4_1_P_metric_hausdorff
import Engelking.Ch4.S4_3.I4_3_27
import Engelking.Ch4.S4_3.I4_3_28

open Set Topology Filter

namespace Engelking

universe u

/-- Helper (book's `1/2i`-dense covering step): from an infinite `A` and a totally bounded metric, pick an
infinite subset `B ⊆ A` lying in one ball of radius `1/(2(n+1))`. -/
private theorem exists_infinite_small_subset {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) (htb : IsTotallyBoundedMetric ρ) (n : ℕ) (A : Set X) (hA : A.Infinite) :
    ∃ B ⊆ A, B.Infinite ∧ ∃ c : X, ∀ y ∈ B, ρ c y < 1 / (2 * ((n : ℝ) + 1)) := by
  have hε : (0 : ℝ) < 1 / (2 * ((n : ℝ) + 1)) := by positivity
  obtain ⟨F, hFfin, hFdense⟩ := htb _ hε
  have hcover : A ⊆ ⋃ c ∈ F, A ∩ openBall ρ c (1 / (2 * ((n : ℝ) + 1))) := by
    intro a ha
    obtain ⟨c, hcF, hac⟩ := hFdense a
    refine mem_iUnion₂.2 ⟨c, hcF, ha, ?_⟩
    show ρ c a < _
    rw [hρ.1.1.2.2.1 c a]
    exact hac
  have hex : ∃ c ∈ F, (A ∩ openBall ρ c (1 / (2 * ((n : ℝ) + 1)))).Infinite := by
    by_contra hno
    apply hA
    have hfin : ∀ c ∈ F, (A ∩ openBall ρ c (1 / (2 * ((n : ℝ) + 1)))).Finite :=
      fun c hc => Set.not_infinite.1 (fun h => hno ⟨c, hc, h⟩)
    exact (hFfin.biUnion hfin).subset hcover
  obtain ⟨c, _, hcinf⟩ := hex
  exact ⟨A ∩ openBall ρ c (1 / (2 * ((n : ℝ) + 1))), inter_subset_left, hcinf, c, fun y hy => hy.2⟩

/-- Helper (book's nested sets `A_1 ⊇ A_2 ⊇ …` with diameters shrinking, then the accumulation point via
completeness): every infinite subset of a totally bounded complete metric space has an accumulation point. -/
private theorem exists_accPt_of_infinite {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) (htb : IsTotallyBoundedMetric ρ) (hcomp : IsCompleteMetric ρ)
    (A0 : Set X) (hA0 : A0.Infinite) : ∃ x : X, IsAccPt x A0 := by
  -- Step 1: choose the shrinking infinite subsets `A (k+1)`, each inside one ball of radius `1/(2(k+1))`.
  have key : ∀ (n : ℕ) (A : Set X), ∃ B : Set X, A.Infinite →
      (B ⊆ A ∧ B.Infinite ∧ ∃ c : X, ∀ y ∈ B, ρ c y < 1 / (2 * ((n : ℝ) + 1))) := by
    intro n A
    by_cases h : A.Infinite
    · obtain ⟨B, hB1, hB2, hB3⟩ := exists_infinite_small_subset hρ htb n A h
      exact ⟨B, fun _ => ⟨hB1, hB2, hB3⟩⟩
    · exact ⟨∅, fun h' => absurd h' h⟩
  choose g hg using key
  obtain ⟨A, hA0eq, hAsucc⟩ : ∃ A : ℕ → Set X, A 0 = A0 ∧ ∀ k, A (k + 1) = g k (A k) :=
    ⟨fun n => Nat.rec (motive := fun _ => Set X) A0 (fun k S => g k S) n, rfl, fun k => rfl⟩
  have hinf : ∀ n, (A n).Infinite := by
    intro n
    induction n with
    | zero => rw [hA0eq]; exact hA0
    | succ k ih => rw [hAsucc]; exact (hg k (A k) ih).2.1
  have hsub : ∀ k, A (k + 1) ⊆ A k := by
    intro k
    rw [hAsucc]
    exact (hg k (A k) (hinf k)).1
  have hanti : Antitone A := antitone_nat_of_succ_le hsub
  -- Each `A (k+1)` has diameter below `1/(k+1)`.
  have hsmall : ∀ k : ℕ, ∀ y ∈ A (k + 1), ∀ z ∈ A (k + 1), ρ y z < 1 / ((k : ℝ) + 1) := by
    intro k y hy z hz
    rw [hAsucc] at hy hz
    obtain ⟨c, hc⟩ := (hg k (A k) (hinf k)).2.2
    have h1 := hc y hy
    have h2 := hc z hz
    have h3 : ρ y c = ρ c y := hρ.1.1.2.2.1 y c
    have h4 := hρ.1.1.2.2.2 y c z
    have h5 : 2 * (1 / (2 * ((k : ℝ) + 1))) = 1 / ((k : ℝ) + 1) := by
      field_simp
    linarith
  -- Step 2: pick `s n ∈ A n`; it is a Cauchy sequence, so by completeness it converges to some `p`.
  choose s hs using fun n => (hinf n).nonempty
  have hcauchy : IsCauchySeqMetric ρ s := by
    intro ε hε
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε
    refine ⟨k + 1, fun i hi => ?_⟩
    have hi' : s i ∈ A (k + 1) := hanti hi (hs i)
    exact (hsmall k _ hi' _ (hs (k + 1))).le.trans hk.le
  obtain ⟨p, hp⟩ := hcomp s hcauchy
  have hp' : Tendsto (fun i => ρ p (s i)) atTop (nhds 0) := hp
  -- Step 3: `p` is an accumulation point of `A0`.
  refine ⟨p, ?_⟩
  show p ∈ closure (A0 \ {p})
  rw [mem_closure_iff]
  intro U hU hpU
  have hUm : @IsOpen X (metricTopology ρ) U := by
    rw [hρ.2]
    exact hU
  obtain ⟨r, hr, hball⟩ := isOpen_metricTopology_iff.1 hUm p hpU
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hr)
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 hp' (r / 2) (half_pos hr)
  have hsm : ρ p (s (max N (n + 1))) < r / 2 := by
    have := hN (max N (n + 1)) (le_max_left _ _)
    rw [Real.dist_eq, sub_zero] at this
    exact lt_of_le_of_lt (le_abs_self _) this
  have hsmem : s (max N (n + 1)) ∈ A (n + 1) := hanti (le_max_right _ _) (hs _)
  have hsubU : A (n + 1) ⊆ U := by
    intro y hy
    apply hball y
    have h1 := hsmall n _ hsmem y hy
    have h2 := hρ.1.1.2.2.2 p (s (max N (n + 1))) y
    linarith
  have h0 : A (n + 1) ⊆ A0 := by
    have := hanti (Nat.zero_le (n + 1))
    rw [hA0eq] at this
    exact this
  have hne : (A (n + 1) \ {p}).Nonempty :=
    ((hinf (n + 1)).sdiff (Set.finite_singleton p)).nonempty
  obtain ⟨y, hyA, hyne⟩ := hne
  exact ⟨y, hsubU hyA, h0 hyA, hyne⟩

/-- Engelking 4.3.29. A metrizable space `X` is compact if and only if there is a metric `ρ` on `X`
(inducing its topology) which is both totally bounded and complete. -/
theorem isCompactSpace_iff_exists_totallyBounded_complete_metric (X : Type u) [TopologicalSpace X]
    (hX : IsMetrizable X) :
    IsCompactSpace X ↔
      ∃ ρ : X → X → ℝ, IsMetricOn ρ ∧ IsTotallyBoundedMetric ρ ∧ IsCompleteMetric ρ := by
  constructor
  · -- Necessity: a compact space has a metric, every such metric is totally bounded and complete.
    intro hc
    obtain ⟨ρ, hρ⟩ := hX
    have hcs : CompactSpace X := (isCompactSpace_iff.mp hc).2
    exact ⟨ρ, hρ, isTotallyBoundedMetric_of_isCompactSpace hc hρ,
      isCompleteMetric_of_compactSpace ρ hρ⟩
  · -- Sufficiency: every infinite set has an accumulation point, hence `X` is countably compact,
    -- and for metrizable spaces this gives compactness.
    rintro ⟨ρ, hρ, htb, hcomp⟩
    have hT2 : T2Space X := t2Space_of_isMetricOn hρ
    have hcc : IsCountablyCompactSpace X :=
      ((tfae_isCountablyCompactSpace (X := X)).out 1 4).2
        (fun A hA => exists_accPt_of_infinite hρ htb hcomp A hA)
    exact (isCompactSpace_iff_isCountablyCompactSpace_iff_isSequentiallyCompactSpace_of_isMetrizable
      hX).1.2 hcc

end Engelking
