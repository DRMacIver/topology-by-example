import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_1.I4_1_4a

open Set Topology

namespace Engelking

universe u

-- LOCAL DEF
/-- Engelking 4.1.6. The river metric on the plane `ℝ × ℝ`: two points on the same vertical line
are at the distance of their heights, and two points on different vertical lines are at the sum of
their distances to the horizontal axis plus the horizontal separation. -/
noncomputable def riverMetric : ℝ × ℝ → ℝ × ℝ → ℝ := fun z₁ z₂ =>
  if z₁.1 = z₂.1 then |z₁.2 - z₂.2| else |z₁.2| + |z₂.2| + |z₁.1 - z₂.1|

/-- Helper: the distance from a point to itself is zero. -/
private lemma riverMetric_self (z : ℝ × ℝ) : riverMetric z z = 0 := by
  simp [riverMetric]

/-- Helper: `|p - q| ≤ |p| + |q|`. -/
private lemma abs_sub_le_abs_add_abs (p q : ℝ) : |p - q| ≤ |p| + |q| := by
  rw [abs_le]
  constructor <;> linarith [neg_abs_le p, le_abs_self p, neg_abs_le q, le_abs_self q,
    abs_nonneg p, abs_nonneg q]

/-- Engelking 4.1.6. The river metric is a metric on the plane. -/
theorem isMetric_riverMetric : IsMetric riverMetric := by
  refine ⟨⟨riverMetric_self, fun z w => ?_, fun z w => ?_, fun z w u => ?_⟩, fun z w h => ?_⟩
  · unfold riverMetric
    split_ifs <;> positivity
  · unfold riverMetric
    by_cases h : z.1 = w.1
    · simp [h, abs_sub_comm]
    · simp only [h, Ne.symm h, ↓reduceIte]
      rw [abs_sub_comm z.1 w.1]
      ring
  · rcases z with ⟨a1, a2⟩
    rcases w with ⟨b1, b2⟩
    rcases u with ⟨c1, c2⟩
    dsimp only [riverMetric]
    have t1 : |a1 - c1| ≤ |a1 - b1| + |b1 - c1| := abs_sub_le _ _ _
    have t2 : |a2 - c2| ≤ |a2 - b2| + |b2 - c2| := abs_sub_le _ _ _
    have t3 : |a2| ≤ |a2 - b2| + |b2| := by
      have := abs_sub_le a2 b2 0
      simpa using this
    have t4 : |c2| ≤ |b2 - c2| + |b2| := by
      have := abs_sub_le c2 b2 0
      rw [abs_sub_comm c2 b2] at this
      simpa using this
    have t5 := abs_sub_le_abs_add_abs a2 b2
    have t6 := abs_sub_le_abs_add_abs b2 c2
    have t7 := abs_nonneg a2
    have t8 := abs_nonneg b2
    have t9 := abs_nonneg c2
    have t10 := abs_nonneg (a1 - b1)
    have t11 := abs_nonneg (b1 - c1)
    have t12 := abs_nonneg (a1 - c1)
    split_ifs with h1 h2 h3 <;> (try subst_vars) <;>
      (try simp only [sub_self, abs_zero] at *) <;>
      first
      | linarith
      | (exfalso; simp_all)
  · rcases z with ⟨a1, a2⟩
    rcases w with ⟨b1, b2⟩
    unfold riverMetric at h
    dsimp only at h
    split_ifs at h with h1
    · have h2 : a2 - b2 = 0 := abs_eq_zero.1 h
      exact Prod.ext h1 (sub_eq_zero.1 h2)
    · exfalso
      have : 0 < |a1 - b1| := abs_pos.2 (sub_ne_zero.2 h1)
      have := abs_nonneg a2
      have := abs_nonneg b2
      linarith

/-- Engelking 4.1.6. The topology induced by the river metric on the plane is not equivalent to
that of the discrete metric on the plane from the first part of 4.1.4. -/
theorem not_equivalentMetrics_riverMetric_discreteMetric :
    ¬ EquivalentMetrics riverMetric (discreteMetric (ℝ × ℝ)) := by
  intro h
  unfold EquivalentMetrics at h
  rw [metricTopology_discreteMetric] at h
  have hdisc : @DiscreteTopology (ℝ × ℝ) (metricTopology riverMetric) :=
    @DiscreteTopology.mk (ℝ × ℝ) (metricTopology riverMetric) h
  have hopen : @IsOpen (ℝ × ℝ) (metricTopology riverMetric) {((0:ℝ), (0:ℝ))} :=
    @isOpen_discrete (ℝ × ℝ) (metricTopology riverMetric) hdisc _
  obtain ⟨r, hr, hball⟩ := (isOpen_metricTopology_iff.1 hopen) (0, 0) rfl
  have hd : riverMetric (0, 0) (0, r / 2) = r / 2 := by
    simp [riverMetric, abs_of_pos (half_pos hr)]
  have hy : ((0:ℝ), r / 2) ∈ ({((0:ℝ), (0:ℝ))} : Set (ℝ × ℝ)) :=
    hball _ (by rw [hd]; linarith)
  rw [Set.mem_singleton_iff, Prod.mk.injEq] at hy
  linarith [hy.2]

end Engelking
