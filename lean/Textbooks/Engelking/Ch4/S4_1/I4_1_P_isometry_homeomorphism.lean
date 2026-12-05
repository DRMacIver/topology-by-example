import Engelking.Glossary.Ch4

open Set Topology

namespace Engelking

universe u

/-- An isometry is continuous for the metric topologies: a ball around `x` of radius `r` is
mapped into a ball around `f x` of the same radius. -/
private theorem continuous_of_isometry_wrt {X : Type u} {Y : Type u} {ρ : X → X → ℝ}
    {σ : Y → Y → ℝ} {f : X → Y} (hiso : IsIsometryWrt ρ σ f) :
    @Continuous X Y (metricTopology ρ) (metricTopology σ) f := by
  refine (@continuous_def X Y (metricTopology ρ) (metricTopology σ) f).2 fun U hU => ?_
  refine (isOpen_metricTopology_iff (ρ := ρ)).2 fun x hx => ?_
  obtain ⟨r, hr, h⟩ := (isOpen_metricTopology_iff (ρ := σ)).1 hU (f x) hx
  refine ⟨r, hr, fun y hy => h (f y) ?_⟩
  rw [hiso x y]
  exact hy

/-- Engelking 4.1.P.isometry-homeomorphism. An isometry of a metric space onto another is a
homeomorphism for the topologies induced by the two metrics. -/
theorem homeomorph_of_isometry_onto {X : Type u} {Y : Type u} {ρ : X → X → ℝ} {σ : Y → Y → ℝ}
    (hρ : IsMetric ρ) (hσ : IsMetric σ) {f : X → Y} (hf : Function.Bijective f)
    (hiso : IsIsometryWrt ρ σ f) :
    ∃ h : @Homeomorph X Y (metricTopology ρ) (metricTopology σ), ⇑h = f := by
  -- The metric hypotheses are not needed: an isometry is automatically a homeomorphism.
  have _ := hρ
  have _ := hσ
  let e : X ≃ Y := Equiv.ofBijective f hf
  have he : ∀ x, e.symm (f x) = x := fun x => e.symm_apply_apply x
  -- The inverse of a surjective isometry is an isometry in the reverse direction.
  have hinv : IsIsometryWrt σ ρ e.symm := by
    intro a b
    obtain ⟨x, rfl⟩ := hf.2 a
    obtain ⟨y, rfl⟩ := hf.2 b
    rw [he x, he y, hiso x y]
  refine ⟨@Homeomorph.mk X Y (metricTopology ρ) (metricTopology σ) e
    (continuous_of_isometry_wrt hiso) (continuous_of_isometry_wrt hinv), rfl⟩

/-- Engelking 4.1.P.isometry-homeomorphism. Isometric metric spaces are homeomorphic, for the
topologies induced by their metrics. -/
theorem nonempty_homeomorph_of_areIsometric {X : Type u} {Y : Type u} {ρ : X → X → ℝ}
    {σ : Y → Y → ℝ} (hρ : IsMetric ρ) (hσ : IsMetric σ) (hiso : AreIsometric ρ σ) :
    Nonempty (@Homeomorph X Y (metricTopology ρ) (metricTopology σ)) := by
  obtain ⟨f, hf, hfiso⟩ := hiso
  obtain ⟨h, -⟩ := homeomorph_of_isometry_onto hρ hσ hf hfiso
  exact ⟨h⟩

end Engelking
