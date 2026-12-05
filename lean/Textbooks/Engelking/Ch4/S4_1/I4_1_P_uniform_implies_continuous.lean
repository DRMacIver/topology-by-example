import Engelking.Glossary.Ch4

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.1.P.uniform-implies-continuous. Every map between metric spaces that is uniformly
continuous with respect to the two metrics is continuous for the topologies they induce. -/
theorem continuous_of_uniformlyContinuousWrt {X Y : Type u}
    (ρ : X → X → ℝ) (σ : Y → Y → ℝ) (hρ : IsMetric ρ) (hσ : IsMetric σ) (f : X → Y)
    (hf : UniformlyContinuousWrt ρ σ f) :
    @Continuous X Y (metricTopology ρ) (metricTopology σ) f := by
  -- Preimages of open sets: for each point, transport the ball around its image through
  -- the uniform continuity estimate.
  -- The metric axioms are not needed here; touching the hypotheses silences the unused-variable linter.
  have _ := hρ
  have _ := hσ
  refine @Continuous.mk X Y (metricTopology ρ) (metricTopology σ) f (fun U hU => ?_)
  rw [isOpen_metricTopology_iff] at hU ⊢
  intro x hx
  obtain ⟨r, hr, hball⟩ := hU (f x) hx
  obtain ⟨δ, hδ, hδf⟩ := hf r hr
  exact ⟨δ, hδ, fun x' hx' => hball (f x') (hδf x x' hx')⟩

/-- Engelking 4.1.P.uniform-implies-continuous. The converse fails: there are metric spaces and a
map between them that is continuous for the induced topologies but not uniformly continuous. -/
theorem exists_continuous_not_uniformlyContinuousWrt :
    ∃ (X Y : Type u) (ρ : X → X → ℝ) (σ : Y → Y → ℝ) (f : X → Y),
      IsMetric ρ ∧ IsMetric σ ∧
        @Continuous X Y (metricTopology ρ) (metricTopology σ) f ∧
        ¬ UniformlyContinuousWrt ρ σ f := by
  -- Example: the real line with the squaring map, transported into `Type u` via `ULift`.
  refine ⟨ULift.{u} ℝ, ULift.{u} ℝ, dist, dist, fun x => ULift.up (x.down ^ 2),
    isMetric_dist, isMetric_dist, ?_, ?_⟩
  · rw [metricTopology_dist]
    fun_prop
  · intro h
    obtain ⟨δ, hδ, hδf⟩ := h 1 one_pos
    have hδ' : δ ≠ 0 := hδ.ne'
    have hd : dist (ULift.up (1 / δ)) (ULift.up (1 / δ + δ / 2)) < δ := by
      rw [ULift.dist_up_up, Real.dist_eq]
      have h1 : 1 / δ - (1 / δ + δ / 2) = -(δ / 2) := by ring
      rw [h1, abs_neg, abs_of_pos (half_pos hδ)]
      linarith
    have key := hδf _ _ hd
    rw [ULift.dist_up_up, Real.dist_eq] at key
    have h2 : (1 / δ) ^ 2 - (1 / δ + δ / 2) ^ 2 = -(1 + δ ^ 2 / 4) := by
      field_simp
      ring
    rw [h2, abs_lt] at key
    nlinarith [sq_nonneg δ, key.1]

end Engelking
