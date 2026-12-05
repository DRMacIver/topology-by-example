import Engelking.Glossary.Ch4
import Engelking.Ch1.S1_4.I1_4_1

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.1.8. Let `X` carry the topology induced by a metric `ρ` and `Y` the topology
induced by a metric `σ`. A map `f : X → Y` is continuous exactly when, at every point `x`, the
`ε`-`δ` condition holds: for each `ε > 0` there is `δ > 0` such that `σ(f x, f x') < ε` whenever
`ρ(x, x') < δ`. -/
theorem continuous_iff_forall_exists_dist_lt_of_isMetric {X Y : Type u}
    (ρ : X → X → ℝ) (σ : Y → Y → ℝ) (hρ : IsMetric ρ) (hσ : IsMetric σ) (f : X → Y) :
    @Continuous X Y (metricTopology ρ) (metricTopology σ) f ↔
      ∀ x : X, ∀ ε > 0, ∃ δ > 0, ∀ x' : X, ρ x x' < δ → σ (f x) (f x') < ε := by
  -- The argument only needs the metric axioms for `σ`; `hρ` is part of the statement but unused.
  have _hρused := hρ
  obtain ⟨hσ0, -, -, hσtri⟩ := hσ.1
  constructor
  · intro hf x ε hε
    -- The open ball about `f x` of radius `ε` is open in the target.
    have hB : @IsOpen Y (metricTopology σ) {y | σ (f x) y < ε} := by
      refine (isOpen_metricTopology_iff (ρ := σ)).2 ?_
      intro y hy
      have hy' : σ (f x) y < ε := hy
      refine ⟨ε - σ (f x) y, sub_pos.2 hy', fun z hz => ?_⟩
      show σ (f x) z < ε
      have := hσtri (f x) y z
      linarith
    have hpre := (@continuous_def X Y (metricTopology ρ) (metricTopology σ) f).1 hf _ hB
    have hpre' := (isOpen_metricTopology_iff (ρ := ρ)).1 hpre
    have hxmem : f x ∈ ({y | σ (f x) y < ε} : Set Y) := by
      show σ (f x) (f x) < ε
      rw [hσ0]
      exact hε
    obtain ⟨δ, hδ, hball⟩ := hpre' x hxmem
    exact ⟨δ, hδ, fun x' hx' => hball x' hx'⟩
  · intro h
    refine (@continuous_def X Y (metricTopology ρ) (metricTopology σ) f).2 fun V hV => ?_
    have hV' := (isOpen_metricTopology_iff (ρ := σ)).1 hV
    refine (isOpen_metricTopology_iff (ρ := ρ)).2 ?_
    intro x hx
    obtain ⟨r, hr, hrV⟩ := hV' (f x) hx
    obtain ⟨δ, hδ, hδ'⟩ := h x r hr
    exact ⟨δ, hδ, fun y hy => hrV _ (hδ' y hy)⟩

end Engelking
