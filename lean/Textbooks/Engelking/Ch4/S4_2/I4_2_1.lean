import Engelking.Glossary.Ch4
import Engelking.Ch2.S2_2.I2_2_4
import Engelking.Ch4.S4_1.I4_1_3
open Set Topology
namespace Engelking

universe u

open Classical in
/-- The metric on a disjoint union: inside one summand it is the given metric, and between
two different summands it is `1`. -/
private noncomputable def sigmaDist {S : Type u} {X : S → Type u} (σ : ∀ s, X s → X s → ℝ)
    (p q : Σ s, X s) : ℝ :=
  if h : p.1 = q.1 then σ p.1 p.2 (cast (congrArg X h).symm q.2) else 1

private theorem sigmaDist_same {S : Type u} {X : S → Type u} (σ : ∀ s, X s → X s → ℝ)
    (s : S) (x y : X s) : sigmaDist σ ⟨s, x⟩ ⟨s, y⟩ = σ s x y := by
  simp [sigmaDist]

private theorem sigmaDist_ne {S : Type u} {X : S → Type u} (σ : ∀ s, X s → X s → ℝ)
    {s t : S} (x : X s) (y : X t) (h : s ≠ t) : sigmaDist σ ⟨s, x⟩ ⟨t, y⟩ = 1 := by
  simp [sigmaDist, h]

/-- Engelking 4.2.1. The topological sum of a family of spaces is metrizable if and only if
every summand is metrizable. -/
theorem isMetrizable_sigma_iff {S : Type u} (X : S → Type u) [∀ s, TopologicalSpace (X s)] :
    IsMetrizable (Sigma X) ↔ ∀ s, IsMetrizable (X s) := by
  constructor
  · intro h s
    rw [isMetrizable_iff_metrizableSpace] at h ⊢
    exact (Topology.IsEmbedding.sigmaMk (i := s)).metrizableSpace
  · intro h
    -- Each summand is metrizable, so it carries a metric inducing its topology.
    have h' : ∀ s, ∃ ρ : X s → X s → ℝ, IsMetric ρ ∧
        metricTopology ρ = (inferInstance : TopologicalSpace (X s)) := h
    choose ρ hρM hρT using h'
    -- By 4.1.3 we may replace each metric by an equivalent one bounded by `1`.
    have hb : ∀ s, ∃ σ₁ : X s → X s → ℝ, IsMetric σ₁ ∧
        EquivalentMetrics (ρ s) σ₁ ∧ IsBoundedByReal σ₁ 1 :=
      fun s => exists_isMetric_equivalent_isBoundedByReal_one (ρ s) (hρM s)
    choose σ hM hEq hB using hb
    have hτ : ∀ s, metricTopology (σ s) = (inferInstance : TopologicalSpace (X s)) :=
      fun s => (Eq.symm (hEq s)).trans (hρT s)
    have hopen : ∀ s (V : Set (X s)), IsOpen V ↔
        ∀ x ∈ V, ∃ r > 0, ∀ y, σ s x y < r → y ∈ V := by
      intro s V
      have e : IsOpen V ↔ @IsOpen (X s) (metricTopology (σ s)) V := by rw [hτ s]
      exact e.trans isOpen_metricTopology_iff
    -- Values of the metric `σ` are bounded by `1` in each summand.
    have hle1 : ∀ s x y, σ s x y ≤ 1 := by
      intro s x y
      have h1 : ENNReal.ofReal (σ s x y) ≤ diam (σ s) univ :=
        le_iSup₂_of_le x (mem_univ x) (le_iSup₂_of_le y (mem_univ y) le_rfl)
      have h2 : ENNReal.ofReal (σ s x y) < ENNReal.ofReal 1 :=
        lt_of_le_of_lt h1 (hB s)
      exact ((ENNReal.ofReal_lt_ofReal_iff one_pos).1 h2).le
    have hP : ∀ s, (∀ x, σ s x x = 0) ∧ (∀ x y, 0 ≤ σ s x y) ∧
        (∀ x y, σ s x y = σ s y x) ∧ (∀ x y z, σ s x z ≤ σ s x y + σ s y z) := by
      intro s
      obtain ⟨p, _⟩ := hM s
      exact p
    have hS : ∀ s x y, σ s x y = 0 → x = y := by
      intro s x y hxy
      obtain ⟨_, q⟩ := hM s
      exact q x y hxy
    have hnn : ∀ p q, 0 ≤ sigmaDist σ p q := by
      rintro ⟨s, x⟩ ⟨t, y⟩
      by_cases h : s = t
      · subst h
        rw [sigmaDist_same]
        exact (hP s).2.1 x y
      · rw [sigmaDist_ne σ x y h]
        norm_num
    have hMetric : IsMetric (sigmaDist σ) := by
      refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩
      · rintro ⟨s, x⟩
        rw [sigmaDist_same]
        exact (hP s).1 x
      · exact hnn
      · rintro ⟨s, x⟩ ⟨t, y⟩
        by_cases h : s = t
        · subst h
          rw [sigmaDist_same, sigmaDist_same]
          exact (hP s).2.2.1 x y
        · rw [sigmaDist_ne σ x y h, sigmaDist_ne σ y x (Ne.symm h)]
      · rintro ⟨s1, x⟩ ⟨s2, y⟩ ⟨s3, z⟩
        by_cases h13 : s1 = s3
        · subst h13
          by_cases h12 : s1 = s2
          · subst h12
            rw [sigmaDist_same, sigmaDist_same, sigmaDist_same]
            exact (hP s1).2.2.2 x y z
          · rw [sigmaDist_same, sigmaDist_ne σ x y h12, sigmaDist_ne σ y z (Ne.symm h12)]
            linarith [hle1 s1 x z]
        · rw [sigmaDist_ne σ x z h13]
          have hn1 := hnn ⟨s1, x⟩ ⟨s2, y⟩
          have hn2 := hnn ⟨s2, y⟩ ⟨s3, z⟩
          by_cases h12 : s1 = s2
          · have h23 : s2 ≠ s3 := by
              rw [← h12]
              exact h13
            rw [sigmaDist_ne σ y z h23]
            linarith
          · rw [sigmaDist_ne σ x y h12]
            linarith
      · rintro ⟨s, x⟩ ⟨t, y⟩ h0
        by_cases h : s = t
        · subst h
          rw [sigmaDist_same] at h0
          rw [hS s x y h0]
        · rw [sigmaDist_ne σ x y h] at h0
          norm_num at h0
    -- The topology induced by the metric is the sum topology.
    have htop : metricTopology (sigmaDist σ) =
        (inferInstance : TopologicalSpace (Σ s, X s)) := by
      refine TopologicalSpace.ext (funext fun U => propext ?_)
      constructor
      · intro hU
        have hU' := isOpen_metricTopology_iff.1 hU
        rw [isOpen_sigma_iff]
        intro s
        rw [hopen s]
        intro x hx
        obtain ⟨r, hr, hball⟩ := hU' ⟨s, x⟩ hx
        refine ⟨r, hr, fun y hy => ?_⟩
        apply hball ⟨s, y⟩
        rw [sigmaDist_same]
        exact hy
      · intro hU
        have hV := isOpen_sigma_iff.1 hU
        apply isOpen_metricTopology_iff.2
        rintro ⟨s, x⟩ hx
        obtain ⟨r, hr, hball⟩ := (hopen s _).1 (hV s) x hx
        refine ⟨min r 1, lt_min hr one_pos, fun q hq => ?_⟩
        obtain ⟨t, y⟩ := q
        by_cases h : s = t
        · subst h
          rw [sigmaDist_same] at hq
          exact hball y (lt_of_lt_of_le hq (min_le_left _ _))
        · rw [sigmaDist_ne σ x y h] at hq
          have := min_le_right r 1
          linarith
    show ∃ ρ : (Σ s, X s) → (Σ s, X s) → ℝ, IsMetric ρ ∧
        metricTopology ρ = (inferInstance : TopologicalSpace (Σ s, X s))
    exact ⟨sigmaDist σ, hMetric, htop⟩

end Engelking
