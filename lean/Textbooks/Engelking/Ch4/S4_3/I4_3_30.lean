import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

universe u

/-- Engelking 4.3.30. Let `(X, ρ)` be a metric space and let `(Z, σ)` be its completion. Then `(Z, σ)`
is a compact space (in the metric topology of `σ`) if and only if `(X, ρ)` is totally bounded. -/
theorem compactSpace_isCompletionOf_iff_isTotallyBoundedMetric {X Z : Type u}
    (ρ : X → X → ℝ) (hρ : IsMetric ρ) (σ : Z → Z → ℝ) (h : IsCompletionOf ρ σ) :
    @CompactSpace Z (metricTopology σ) ↔ IsTotallyBoundedMetric ρ := by
  -- The hypothesis `hρ` is not needed: the isometry already transports everything.
  have _hρ' := hρ
  obtain ⟨hσ, hcomp, f, hiso, hdense⟩ := h
  -- Put the Mathlib metric space structure on `Z` coming from `σ`; its distance is `σ` by definition.
  let : MetricSpace Z := hσ.toMetricSpace
  have hτ : this.toUniformSpace.toTopologicalSpace = metricTopology σ := hσ.toMetricSpace_topology
  have hdenseM : Dense (Set.range f) := by
    rw [← hτ] at hdense
    exact hdense
  -- Every point of `Z` is approximated by points of `f (X)`.
  have hdens : ∀ z : Z, ∀ r : ℝ, 0 < r → ∃ x : X, σ z (f x) < r := by
    intro z r hr
    obtain ⟨_, hball, x, rfl⟩ := Metric.dense_iff.1 hdenseM z r hr
    refine ⟨x, ?_⟩
    have h1 : dist (f x) z < r := Metric.mem_ball.1 hball
    rw [dist_comm] at h1
    exact h1
  have htri : ∀ a b c : Z, σ a c ≤ σ a b + σ b c := fun a b c => hσ.1.2.2.2 a b c
  constructor
  · -- Compact completion implies totally bounded.
    intro hK
    have hKM : CompactSpace Z := by
      rw [← hτ] at hK
      exact hK
    intro ε hε
    obtain ⟨t, _, htf, hcover⟩ := finite_cover_balls_of_compact (@isCompact_univ Z _ hKM)
      (half_pos hε)
    choose g hg using fun z : Z => hdens z (ε / 2) (half_pos hε)
    refine ⟨g '' t, htf.image g, fun x => ?_⟩
    obtain ⟨z, hz, hball⟩ := mem_iUnion₂.1 (hcover (mem_univ (f x)))
    refine ⟨g z, mem_image_of_mem g hz, ?_⟩
    have h1 : dist (f x) z < ε / 2 := Metric.mem_ball.1 hball
    have h2 : σ (f x) z < ε / 2 := h1
    have h3 := htri (f x) z (f (g z))
    have h4 := hg z
    rw [← hiso x (g z)]
    linarith
  · -- Totally bounded implies compact, via completeness.
    intro hb
    have hcompl : CompleteSpace Z := (@isCompleteMetric_dist_iff Z this.toPseudoMetricSpace).1 hcomp
    have htb : TotallyBounded (univ : Set Z) := by
      rw [Metric.totallyBounded_iff]
      intro ε hε
      obtain ⟨A, hAf, hA⟩ := hb (ε / 2) (half_pos hε)
      refine ⟨f '' A, hAf.image f, fun z _ => ?_⟩
      obtain ⟨x, hx⟩ := hdens z (ε / 2) (half_pos hε)
      obtain ⟨x', hx'A, hxx'⟩ := hA x
      refine mem_iUnion₂.2 ⟨f x', mem_image_of_mem f hx'A, Metric.mem_ball.2 ?_⟩
      have h1 : σ (f x) (f x') = ρ x x' := hiso x x'
      have h2 : σ z (f x') ≤ σ z (f x) + σ (f x) (f x') := htri z (f x) (f x')
      show σ z (f x') < ε
      linarith
    have hcpt : IsCompact (univ : Set Z) := htb.isCompact_of_isClosed isClosed_univ
    have hcptM : CompactSpace Z := isCompact_univ_iff.1 hcpt
    rw [← hτ]
    exact hcptM

end Engelking
